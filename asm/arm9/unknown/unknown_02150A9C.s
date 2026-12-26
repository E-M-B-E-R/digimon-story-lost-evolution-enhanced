; unknown/unknown_02150A9C.s  0x02150A9C-0x0215B2C0  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


Sub_02150A9C::
; Leaf function (calls nothing)
; thumb at 0x02150A9C, 0xB4 bytes
; called from 0 known site(s)
	.thumb
	push     {r1, r3, r6, lr}         ; 02150A9C 4ab5
	lsls     r5, r5, #0x19            ; 02150A9E 6d06
	str      r0, [r0, #0x38]          ; 02150AA0 8063
	stm      r4!, {r0, r3, r4, r5}    ; 02150AA2 39c4
	ldrsh    r2, [r4, r2]             ; 02150AA4 a25e
	lsls     r0, r7, #0xc             ; 02150AA6 3803
	movs     r1, r0                   ; 02150AA8 0100
	bx       r0                       ; 02150AAA 0147
	.word    0x61626F6C          ; 02150AAC
	.word    0x6769536C          ; 02150AB0
	.word    0x6F52206E          ; 02150AB4
	.word    0x4320746F          ; 02150AB8
	.word    0x202D2041          ; 02150ABC
	.word    0x202C3252          ; 02150AC0
	.word    0x626F6C47          ; 02150AC4
	.word    0x69536C61          ; 02150AC8
	.word    0x202C6E67          ; 02150ACC
	.word    0x626F6C47          ; 02150AD0
	.word    0x69536C61          ; 02150AD4
	.word    0x00006E67          ; 02150AD8
	; ptr to string "GlobalSign Root CA - R2, GlobalSign, GlobalSign"
	.word    0x02150AAB          ; 02150ADC
	.word    0x00000100          ; 02150AE0
	.word    0x02150AF0          ; 02150AE4
	.word    0x00000003          ; 02150AE8
	.word    0x02150AA8          ; 02150AEC
	.word    0x0E24CFA6          ; 02150AF0
	.word    0x286F2EBE          ; 02150AF4
	.word    0xC4424599          ; 02150AF8
	.word    0x54213EAB          ; 02150AFC
	.word    0x7FD30B9B          ; 02150B00
	.word    0x12FA7084          ; 02150B04
	.word    0x87BFCBB3          ; 02150B08
	.word    0x867FC65F          ; 02150B0C
	.word    0x5C30B2D3          ; 02150B10
	.word    0xF1ADFDD6          ; 02150B14
	.word    0xF8E5DC7B          ; 02150B18
	.word    0x92099660          ; 02150B1C
	.word    0x53D0F510          ; 02150B20
	.word    0x7E7BFBDE          ; 02150B24
	.hword   0x8873              ; 02150B28
.loc_02150B2A:
	strh     r4, [r5, r2]             ; 02150B2A ac52
	ldrb     r0, [r1, #0xe]           ; 02150B2C 887b
	adr      r6, #0x128               ; 02150B2E 4aa6
	ldr      r1, [pc, #0x328]         ; 02150B30 ca49
	ldrsh    r6, [r4, r2]             ; 02150B32 a65e
	adr      r7, #0x2a0               ; 02150B34 a8a7
	ldrh     r4, [r1, r2]             ; 02150B36 8c5a
	pop      {r0, r4}                 ; 02150B38 11bc
	strh     r2, [r7, #0x12]          ; 02150B3A 7a82
	bkpt     #0xeb                    ; 02150B3C ebbe
	.hword   0xE98C              ; 02150B3E
	.word    0x2596ACB3          ; 02150B40
	.word    0x994A9707          ; 02150B44
	.word    0xB42F072A          ; 02150B48
	.word    0x8ABF771E          ; 02150B4C


Sub_02150B50::
; Leaf function (calls nothing)
; thumb at 0x02150B50, 0x33A bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r1, r2, r3, lr}     ; 02150B50 0fb5
	ldrb     r2, [r0, #0x10]          ; 02150B52 027c
	str      r6, [sp, #0x6c]          ; 02150B54 1b96
	stm      r5!, {r3, r4, r5, r7}    ; 02150B56 b8c5
	subs     r2, #0xb9                ; 02150B58 b93a
	pop      {r2, r3, r5}             ; 02150B5A 2cbc
	asrs     r6, r2, #0xb             ; 02150B5C d612
	subs.w   sp, sb, sb, lsr #29      ; 02150B5E b9eb597d
	beq      .loc_02150B2A            ; 02150B62 e2d0
	strh     r6, [r0, #0x30]          ; 02150B64 0686
	ldrsh    r7, [r3, r1]             ; 02150B66 5f5e
	ldr      r1, [r1, #0x24]          ; 02150B68 496a
	subs     r1, #0xb5                ; 02150B6A b539
	ldrh     r6, [r3, #2]             ; 02150B6C 5e88
	ldc      p8, c7, [r4], #-0x2f0    ; 02150B6E 34ecbc78
	lsrs     r4, r1, #0x20            ; 02150B72 0c08
	strh     r0, [r3, #0x24]          ; 02150B74 9884
	add      r0, sp, #0x1b0           ; 02150B76 6ca8
	ldr      r3, [pc, #0x334]         ; 02150B78 cd4b
	adr      r0, #0x2d0               ; 02150B7A b4a0
	lsrs     r5, r7, #0x11            ; 02150B7C 7d0c
	ldr      r5, [pc, #0x1e4]         ; 02150B7E 794d
	.word    0xCB2DB8F0          ; 02150B80
	.word    0x6CD5CA21          ; 02150B84
	.word    0xA0E17D5B          ; 02150B88
	.word    0xF9A18429          ; 02150B8C
	.word    0xCB4994D3          ; 02150B90
	.word    0x20916224          ; 02150B94
	.word    0xD50BDDBC          ; 02150B98
	.word    0xEAF9CCD9          ; 02150B9C
	.word    0x732B0A27          ; 02150BA0
	.word    0x1B9DC691          ; 02150BA4
	.word    0xE8CBC8AC          ; 02150BA8
	.word    0x2FF4A0E0          ; 02150BAC
	.word    0xFB4D8B90          ; 02150BB0
	.word    0xF61B36B0          ; 02150BB4
	.word    0xE0857A19          ; 02150BB8
	.word    0x1361F26D          ; 02150BBC
	.word    0xE09F5C88          ; 02150BC0
	.word    0x97510A93          ; 02150BC4
	.word    0xAFCE5A8A          ; 02150BC8
	.word    0xAAF7D5AB          ; 02150BCC
	.word    0xBD60AA09          ; 02150BD0
	.word    0xDF5FD9DC          ; 02150BD4
	.word    0x1360A972          ; 02150BD8
	.word    0xC901005E          ; 02150BDC
	.word    0xA43FFA4A          ; 02150BE0
	.word    0x210307EA          ; 02150BE4
	.word    0xCA828E02          ; 02150BE8
	.word    0x8F9BC203          ; 02150BEC
	.word    0x00010001          ; 02150BF0
	; ptr to string "US, Washington, Nintendo of America Inc, NOA, Ni"
	.word    0x02150C08          ; 02150BF4
	.word    0x00000080          ; 02150BF8
	.word    0x02150C58          ; 02150BFC
	.word    0x00000003          ; 02150C00
	.word    0x02150BF0          ; 02150C04
	.word    0x202C5355          ; 02150C08
	.word    0x68736157          ; 02150C0C
	.word    0x74676E69          ; 02150C10
	.word    0x202C6E6F          ; 02150C14
	.word    0x746E694E          ; 02150C18
	.word    0x6F646E65          ; 02150C1C
	.word    0x20666F20          ; 02150C20
	.word    0x72656D41          ; 02150C24
	.word    0x20616369          ; 02150C28
	.word    0x2C636E49          ; 02150C2C
	.word    0x414F4E20          ; 02150C30
	.word    0x694E202C          ; 02150C34
	.word    0x6E65746E          ; 02150C38
	.word    0x43206F64          ; 02150C3C
	.word    0x63202C41          ; 02150C40
	.word    0x6F6E4061          ; 02150C44
	.word    0x696E2E61          ; 02150C48
	.word    0x6E65746E          ; 02150C4C
	.word    0x632E6F64          ; 02150C50
	.word    0x00006D6F          ; 02150C54
	.word    0x9779CDB3          ; 02150C58
	.word    0xAF8A5D77          ; 02150C5C
	.word    0xD7E8A886          ; 02150C60
	.word    0xDF771C73          ; 02150C64
	.word    0x811F9010          ; 02150C68
	.word    0x219E41F8          ; 02150C6C
	.word    0xFCBCDF55          ; 02150C70
	.word    0x4319FB63          ; 02150C74
	.word    0x72C4F6F1          ; 02150C78
	.word    0xADBD4942          ; 02150C7C
	.word    0xF34E6844          ; 02150C80
	.word    0x4DE61DDA          ; 02150C84
	.word    0x8859F9D8          ; 02150C88
	.word    0x9B3EAEDC          ; 02150C8C
	.word    0x7FCA0938          ; 02150C90
	.word    0xA224DCFF          ; 02150C94
	.word    0x49787844          ; 02150C98
	.word    0x4084D493          ; 02150C9C
	.word    0x3EECB810          ; 02150CA0
	.word    0xC8932DDB          ; 02150CA4
	.word    0x78FDC811          ; 02150CA8
	.word    0x31AD612D          ; 02150CAC
	.word    0xB02686AE          ; 02150CB0
	.word    0xA13F5AFD          ; 02150CB4
	.word    0x4BE2BF3D          ; 02150CB8
	.word    0x66CEEC49          ; 02150CBC
	.word    0x12265898          ; 02150CC0
	.word    0x77F4FBC0          ; 02150CC4
	.word    0xFBEA1B65          ; 02150CC8
	.word    0x8CE07FCB          ; 02150CCC
	.word    0x4EA302CB          ; 02150CD0
	.word    0x9BEA8C5E          ; 02150CD4
	.word    0x00010001          ; 02150CD8
	; ptr to string "ZA, Western Cape, Cape Town, Thawte Consulting c"
	.word    0x02150D70          ; 02150CDC
	.word    0x00000080          ; 02150CE0
	.word    0x02150CF0          ; 02150CE4
	.word    0x00000003          ; 02150CE8
	.word    0x02150CD8          ; 02150CEC
	.word    0x6A3636D2          ; 02150CF0
	.word    0x5BC2D78B          ; 02150CF4
	.word    0x4181DA9E          ; 02150CF8
	.word    0xEE388F62          ; 02150CFC
	.word    0xD6550449          ; 02150D00
	.word    0x1B1CEFD0          ; 02150D04
	.word    0xEF471695          ; 02150D08
	.word    0x3A354818          ; 02150D0C
	.word    0x6A2BF452          ; 02150D10
	.word    0x2F3B8F06          ; 02150D14
	.word    0xAFE356EA          ; 02150D18
	.word    0x179E8D86          ; 02150D1C
	.word    0x65B49EF7          ; 02150D20
	.word    0xEF4D0275          ; 02150D24
	.word    0x21A209CB          ; 02150D28
	.word    0xD09BD851          ; 02150D2C
	.word    0x0DBAD067          ; 02150D30
	.word    0x73140692          ; 02150D34
	.word    0x97CB93D4          ; 02150D38
	.word    0x5C9C002A          ; 02150D3C
	.word    0xFABC0C4E          ; 02150D40
	.word    0xF2FC5215          ; 02150D44
	.word    0x11DA6E44          ; 02150D48
	.word    0x9F086E4A          ; 02150D4C
	.word    0xF9E32D2F          ; 02150D50
	.word    0x73863AAA          ; 02150D54
	.word    0x585346B6          ; 02150D58
	.word    0xBD0589C8          ; 02150D5C
	.word    0x73B81183          ; 02150D60
	.word    0x8D07AA3F          ; 02150D64
	.word    0xE74D42F4          ; 02150D68
	.word    0x371C9D40          ; 02150D6C
	.word    0x202C415A          ; 02150D70
	.word    0x74736557          ; 02150D74
	.word    0x206E7265          ; 02150D78
	.word    0x65706143          ; 02150D7C
	.word    0x6143202C          ; 02150D80
	.word    0x54206570          ; 02150D84
	.word    0x2C6E776F          ; 02150D88
	.word    0x61685420          ; 02150D8C
	.word    0x20657477          ; 02150D90
	.word    0x736E6F43          ; 02150D94
	.word    0x69746C75          ; 02150D98
	.word    0x6320676E          ; 02150D9C
	.word    0x43202C63          ; 02150DA0
	.word    0x69747265          ; 02150DA4
	.word    0x61636966          ; 02150DA8
	.word    0x6E6F6974          ; 02150DAC
	.word    0x72655320          ; 02150DB0
	.word    0x65636976          ; 02150DB4
	.word    0x69442073          ; 02150DB8
	.word    0x69736976          ; 02150DBC
	.word    0x202C6E6F          ; 02150DC0
	.word    0x77616854          ; 02150DC4
	.word    0x50206574          ; 02150DC8
	.word    0x696D6572          ; 02150DCC
	.word    0x53206D75          ; 02150DD0
	.word    0x65767265          ; 02150DD4
	.word    0x41432072          ; 02150DD8
	.word    0x7270202C          ; 02150DDC
	.word    0x75696D65          ; 02150DE0
	.word    0x65732D6D          ; 02150DE4
	.word    0x72657672          ; 02150DE8
	.word    0x61687440          ; 02150DEC
	.word    0x2E657477          ; 02150DF0
	.word    0x006D6F63          ; 02150DF4
	.word    0x00010001          ; 02150DF8
	; ptr to string "ZA, Western Cape, Cape Town, Thawte Consulting c"
	.word    0x02150E10          ; 02150DFC
	.word    0x00000080          ; 02150E00
	.word    0x02150E90          ; 02150E04
	.word    0x00000003          ; 02150E08
	.word    0x02150DF8          ; 02150E0C
	.word    0x202C415A          ; 02150E10
	.word    0x74736557          ; 02150E14
	.word    0x206E7265          ; 02150E18
	.word    0x65706143          ; 02150E1C
	.word    0x6143202C          ; 02150E20
	.word    0x54206570          ; 02150E24
	.word    0x2C6E776F          ; 02150E28
	.word    0x61685420          ; 02150E2C
	.word    0x20657477          ; 02150E30
	.word    0x736E6F43          ; 02150E34
	.word    0x69746C75          ; 02150E38
	.word    0x6320676E          ; 02150E3C
	.word    0x43202C63          ; 02150E40
	.word    0x69747265          ; 02150E44
	.word    0x61636966          ; 02150E48
	.word    0x6E6F6974          ; 02150E4C
	.word    0x72655320          ; 02150E50
	.word    0x65636976          ; 02150E54
	.word    0x69442073          ; 02150E58
	.word    0x69736976          ; 02150E5C
	.word    0x202C6E6F          ; 02150E60
	.word    0x77616854          ; 02150E64
	.word    0x53206574          ; 02150E68
	.word    0x65767265          ; 02150E6C
	.word    0x41432072          ; 02150E70
	.word    0x6573202C          ; 02150E74
	.word    0x72657672          ; 02150E78
	.word    0x7265632D          ; 02150E7C
	.word    0x74407374          ; 02150E80
	.word    0x74776168          ; 02150E84
	.hword   0x2E65              ; 02150E88


Sub_02150E8A::
; Leaf function (calls nothing)
; thumb at 0x02150E8A, 0x7E bytes
; called from 1 known site(s)
	.thumb
	ldr      r3, [r4, #0x74]          ; 02150E8A 636f
	lsls     r5, r5, #1               ; 02150E8C 6d00
	movs     r0, r0                   ; 02150E8E 0000
	adr      r4, #0x34c               ; 02150E90 d3a4
	ldr      r0, [r2, #0x64]          ; 02150E92 506e
	.word    0x6B56FFC8          ; 02150E94
	.word    0xB65DCFE6          ; 02150E98
	.word    0x75680CEA          ; 02150E9C
	.word    0xC2AAA247          ; 02150EA0
	.word    0xFC2584DA          ; 02150EA4
	.word    0x5147F4A8          ; 02150EA8
	.word    0x20B585DA          ; 02150EAC
	.word    0x1E869474          ; 02150EB0
	.word    0xE9C9750F          ; 02150EB4
	; HW: VRAM
	.word    0x06F56108          ; 02150EB8
	.word    0x156E306D          ; 02150EBC
	.word    0x52E90219          ; 02150EC0
	.word    0x4DDB62C0          ; 02150EC4
	.word    0x6AE29E99          ; 02150EC8
	.word    0xCD38440C          ; 02150ECC
	.word    0x64E3BEFE          ; 02150ED0
	.word    0xFEC57009          ; 02150ED4
	.word    0xB6296BB1          ; 02150ED8
	.word    0x3BC8492F          ; 02150EDC
	.word    0x250427D4          ; 02150EE0
	.word    0xE72F9710          ; 02150EE4
	.word    0x28C06D90          ; 02150EE8
	.word    0x4CD79942          ; 02150EEC
	.word    0xF5C3DE43          ; 02150EF0
	.word    0x9F546D21          ; 02150EF4
	.word    0xE158C35D          ; 02150EF8
	.word    0x5BD9E4C0          ; 02150EFC
	.word    0xB4DCB8B0          ; 02150F00
	.word    0x3A36DF7B          ; 02150F04


Sub_02150F08::
; General logic (not yet identified)
; thumb at 0x02150F08, 0x9284 bytes
; calls: Sub_02150E8A
; called from 0 known site(s)
	.thumb
	push     {r1, r6, r7, lr}         ; 02150F08 c2b5
	movs     r2, #0x66                ; 02150F0A 6622
	bvs      .loc_02150F34            ; 02150F0C 12d6
	lsrs     r7, r0, #0x16            ; 02150F0E 870d
	movs     r1, r0                   ; 02150F10 0100
	movs     r1, r0                   ; 02150F12 0100
	lsrs     r0, r5, #0x1e            ; 02150F14 a80f
	lsls     r5, r2, #8               ; 02150F16 1502
	lsls     r0, r0, #2               ; 02150F18 8000
	movs     r0, r0                   ; 02150F1A 0000
	lsrs     r0, r5, #0x1c            ; 02150F1C 280f
	lsls     r5, r2, #8               ; 02150F1E 1502
	movs     r3, r0                   ; 02150F20 0300
	movs     r0, r0                   ; 02150F22 0000
	lsrs     r0, r2, #0x1c            ; 02150F24 100f
	lsls     r5, r2, #8               ; 02150F26 1502
	ldrsh    r4, [r1, r3]             ; 02150F28 cc5e
	asrs     r1, r2, #7               ; 02150F2A d111
	ldrb     r5, [r3, r1]             ; 02150F2C 5d5c
	beq      .loc_02151004            ; 02150F2E 69d0
	blo      Sub_02150E8A             ; 02150F30 abd3
	ldr      r1, [r7, #0x28]          ; 02150F32 b96a
.loc_02150F34:
	ldr      r1, [sp, #0x130]         ; 02150F34 4c99
	ldr      r7, [r3, r4]             ; 02150F36 1f59
	adds     r0, #0x98                ; 02150F38 9830
	asrs     r6, r1, #0x1a            ; 02150F3A 8e16
	movs     r0, #0x85                ; 02150F3C 8520
	ldr      r6, [r0, #0x54]          ; 02150F3E 466d
	subs     r7, #0x47                ; 02150F40 473f
	strh     r4, [r2, #0x2e]          ; 02150F42 d485
	strh     r0, [r4, #0x20]          ; 02150F44 2084
	ldr      r1, [r4, #0x5c]          ; 02150F46 e16d
	ldrh.w   lr, [r3, #0xda4]         ; 02150F48 b3f8a4ed
	add.w    pc, ip, #0x17            ; 02150F4C 0cf1170f
	.word    0xF9A7F93B          ; 02150F50
	.word    0xCFC1D725          ; 02150F54
	.word    0x7CF26384          ; 02150F58
	.word    0x47A2CF63          ; 02150F5C
	.word    0x335BC6F2          ; 02150F60
	.word    0x0440648E          ; 02150F64
	.word    0xB980C168          ; 02150F68
	.word    0x77451C64          ; 02150F6C
	.word    0xF56ED8C7          ; 02150F70
	.word    0x503C2995          ; 02150F74
	.word    0x78D734E8          ; 02150F78
	.word    0x6DBAA81F          ; 02150F7C
	.word    0x8F959143          ; 02150F80
	.word    0x7E5E5745          ; 02150F84
	.word    0xA4CAFBC5          ; 02150F88
	.word    0x97EAEB04          ; 02150F8C
	.word    0x6F305437          ; 02150F90
	.word    0x324701BB          ; 02150F94
	.word    0x57DCCD33          ; 02150F98
	.word    0x6169649B          ; 02150F9C
	.word    0x1C1D9BF8          ; 02150FA0
	.word    0x675C4F89          ; 02150FA4
	.word    0x202C5355          ; 02150FA8
	.word    0x69726556          ; 02150FAC
	.word    0x6E676953          ; 02150FB0
	.word    0x6E49202C          ; 02150FB4
	.word    0x202C2E63          ; 02150FB8
	.word    0x73616C43          ; 02150FBC
	.word    0x20332073          ; 02150FC0
	.word    0x6C627550          ; 02150FC4
	.word    0x50206369          ; 02150FC8
	.word    0x616D6972          ; 02150FCC
	.word    0x43207972          ; 02150FD0
	.word    0x69747265          ; 02150FD4
	.word    0x61636966          ; 02150FD8
	.word    0x6E6F6974          ; 02150FDC
	.word    0x74754120          ; 02150FE0
	.word    0x69726F68          ; 02150FE4
	.word    0x2D207974          ; 02150FE8
	.word    0x2C324720          ; 02150FEC
	.word    0x29632820          ; 02150FF0
	.word    0x39393120          ; 02150FF4
	.word    0x65562038          ; 02150FF8
	.word    0x69536972          ; 02150FFC
	.word    0x202C6E67          ; 02151000
.loc_02151004:
	ldr      r1, [r1, #0x64]          ; 02151004 496e
	cmp      r6, #0x63                ; 02151006 632e
	cmp      r5, #0x20                ; 02151008 202d
	mov      r0, r4                   ; 0215100A 2046
	strb     r7, [r5, #9]             ; 0215100C 6f72
	str      r0, [r4, #0x10]          ; 0215100E 2061
	strb     r5, [r6, #0x11]          ; 02151010 7574
	ldr      r0, [r5, #0x74]          ; 02151012 686f
	ldr      r2, [r6, #0x14]          ; 02151014 7269
	str      r2, [r7, #0x54]          ; 02151016 7a65
	movs     r0, #0x64                ; 02151018 6420
	strb     r5, [r6, #0xd]           ; 0215101A 7573
	movs     r0, #0x65                ; 0215101C 6520
	ldr      r7, [r5, #0x64]          ; 0215101E 6f6e
	ldrb     r4, [r5, #5]             ; 02151020 6c79
	movs     r0, #0x2c                ; 02151022 2c20
	str      r6, [r2, #0x54]          ; 02151024 5665
	ldr      r2, [r6, #0x14]          ; 02151026 7269
	ldr      r3, [r2, #0x14]          ; 02151028 5369
	ldr      r7, [r4, #0x64]          ; 0215102A 676e
	strb     r0, [r4, r0]             ; 0215102C 2054
	strb     r2, [r6, #0x15]          ; 0215102E 7275
	strb     r3, [r6, #0x11]          ; 02151030 7374
	ldr      r6, [pc, #0x80]          ; 02151032 204e
	strb     r5, [r4, #0x11]          ; 02151034 6574
	ldr      r7, [r6, #0x74]          ; 02151036 776f
	ldr      r2, [r6, #0x34]          ; 02151038 726b
	movs     r0, r0                   ; 0215103A 0000
	movs     r1, r0                   ; 0215103C 0100
	movs     r1, r0                   ; 0215103E 0100
	asrs     r4, r2, #1               ; 02151040 5410
	lsls     r5, r2, #8               ; 02151042 1502
	lsls     r0, r0, #4               ; 02151044 0001
	movs     r0, r0                   ; 02151046 0000
	asrs     r0, r6, #3               ; 02151048 f010
	lsls     r5, r2, #8               ; 0215104A 1502
	movs     r3, r0                   ; 0215104C 0300
	movs     r0, r0                   ; 0215104E 0000
	asrs     r4, r7, #0x20            ; 02151050 3c10
	lsls     r5, r2, #8               ; 02151052 1502
	strh     r5, [r2, r5]             ; 02151054 5553
	movs     r0, #0x2c                ; 02151056 2c20
	str      r6, [r2, #0x54]          ; 02151058 5665
	ldr      r2, [r6, #0x14]          ; 0215105A 7269
	ldr      r3, [r2, #0x14]          ; 0215105C 5369
	ldr      r7, [r4, #0x64]          ; 0215105E 676e
	movs     r0, #0x2c                ; 02151060 2c20
	ldr      r1, [r1, #0x64]          ; 02151062 496e
	cmp      r6, #0x63                ; 02151064 632e
	movs     r0, #0x2c                ; 02151066 2c20
	str      r6, [r2, #0x54]          ; 02151068 5665
	ldr      r2, [r6, #0x14]          ; 0215106A 7269
	ldr      r3, [r2, #0x14]          ; 0215106C 5369
	ldr      r7, [r4, #0x64]          ; 0215106E 676e
	strb     r0, [r4, r0]             ; 02151070 2054
	strb     r2, [r6, #0x15]          ; 02151072 7275
	strb     r3, [r6, #0x11]          ; 02151074 7374
	ldr      r6, [pc, #0x80]          ; 02151076 204e
	strb     r5, [r4, #0x11]          ; 02151078 6574
	ldr      r7, [r6, #0x74]          ; 0215107A 776f
	ldr      r2, [r6, #0x34]          ; 0215107C 726b
	movs     r0, #0x2c                ; 0215107E 2c20
	str      r0, [r5, #0x30]          ; 02151080 2863
	movs     r0, #0x29                ; 02151082 2920
	subs     r1, #0x31                ; 02151084 3139
	subs     r1, #0x39                ; 02151086 3939
	ldrsb    r0, [r4, r0]             ; 02151088 2056
	strb     r5, [r4, #9]             ; 0215108A 6572
	strh     r1, [r5, r5]             ; 0215108C 6953
	str      r1, [r5, #0x74]          ; 0215108E 6967
	cmp      r4, #0x6e                ; 02151090 6e2c
	ldr      r1, [pc, #0x80]          ; 02151092 2049
	str      r6, [r5, #0x34]          ; 02151094 6e63
	movs     r0, #0x2e                ; 02151096 2e20
	movs     r0, #0x2d                ; 02151098 2d20
	ldr      r6, [r0, #0x74]          ; 0215109A 466f
	movs     r0, #0x72                ; 0215109C 7220
	strb     r1, [r4, #0x15]          ; 0215109E 6175
	ldr      r4, [r6, #4]             ; 021510A0 7468
	strb     r7, [r5, #9]             ; 021510A2 6f72
	ldrb     r1, [r5, #9]             ; 021510A4 697a
	str      r5, [r4, #0x44]          ; 021510A6 6564
	strb     r0, [r4, #0x14]          ; 021510A8 2075
	str      r3, [r6, #0x54]          ; 021510AA 7365
	ldr      r0, [r4, #0x70]          ; 021510AC 206f
	ldr      r6, [r5, #0x44]          ; 021510AE 6e6c
	cmp      r4, #0x79                ; 021510B0 792c
	ldrsb    r0, [r4, r0]             ; 021510B2 2056
	strb     r5, [r4, #9]             ; 021510B4 6572
	strh     r1, [r5, r5]             ; 021510B6 6953
	str      r1, [r5, #0x74]          ; 021510B8 6967
	movs     r0, #0x6e                ; 021510BA 6e20
	ldr      r3, [r0, #0x44]          ; 021510BC 436c
	strb     r1, [r4, #0xd]           ; 021510BE 6173
	movs     r0, #0x73                ; 021510C0 7320
	movs     r0, #0x33                ; 021510C2 3320
	strb     r0, [r2, #0x15]          ; 021510C4 5075
	ldr      r2, [r4, #0x44]          ; 021510C6 626c
	str      r1, [r5, #0x34]          ; 021510C8 6963
	str      r0, [r4, r0]             ; 021510CA 2050
	ldr      r2, [r6, #0x14]          ; 021510CC 7269
	str      r5, [r5, #0x14]          ; 021510CE 6d61
	ldrb     r2, [r6, #5]             ; 021510D0 7279
	orrs     r0, r4                   ; 021510D2 2043
	strb     r5, [r4, #9]             ; 021510D4 6572
	ldr      r4, [r6, #0x14]          ; 021510D6 7469
	ldr      r6, [r4, #0x14]          ; 021510D8 6669
	str      r3, [r4, #0x14]          ; 021510DA 6361
	ldr      r4, [r6, #0x14]          ; 021510DC 7469
	ldr      r7, [r5, #0x64]          ; 021510DE 6f6e
	asrs     r0, r4                   ; 021510E0 2041
	strb     r5, [r6, #0x11]          ; 021510E2 7574
	ldr      r0, [r5, #0x74]          ; 021510E4 686f
	ldr      r2, [r6, #0x14]          ; 021510E6 7269
	ldrb     r4, [r6, #5]             ; 021510E8 7479
	cmp      r5, #0x20                ; 021510EA 202d
	bx       r4                       ; 021510EC 2047
	.hword   0x0033              ; 021510EE
	.word    0x529CBACB          ; 021510F0
	.word    0x1A1F78FC          ; 021510F4
	.word    0x371B6F1E          ; 021510F8
	.word    0xC9F8BD73          ; 021510FC
	.word    0x3012946B          ; 02151100
	.word    0x4736F04F          ; 02151104
	.word    0x0A91D0F5          ; 02151108
	.word    0xA5C817F5          ; 0215110C
	.word    0x4016C161          ; 02151110
	.word    0x618AFB4D          ; 02151114
	.word    0x2076E590          ; 02151118
	.word    0x7D0611C1          ; 0215111C
	.word    0xA66E2CAB          ; 02151120
	.word    0x8E4111F5          ; 02151124
	.word    0x2AAD2DFA          ; 02151128
	.word    0x67A45961          ; 0215112C
	.word    0xE8D04C26          ; 02151130
	.word    0x705B52BC          ; 02151134
	.word    0xD1580420          ; 02151138
	.word    0x69A4C97A          ; 0215113C
	.word    0x641783BC          ; 02151140
	.word    0xBC8B05AD          ; 02151144
	.word    0x8DCE58D0          ; 02151148
	.word    0xF0EBF58C          ; 0215114C
	.word    0x9D0B4942          ; 02151150
	.word    0x32672797          ; 02151154
	.word    0x93AEE16E          ; 02151158
	.word    0xBC701C15          ; 0215115C
	.word    0x182F4D20          ; 02151160
	.word    0xE88892DE          ; 02151164
	.word    0x1157856C          ; 02151168
	.word    0xE37EE91A          ; 0215116C
	.word    0xA2541126          ; 02151170
	.word    0x83559645          ; 02151174
	.word    0xE88930CA          ; 02151178
	.word    0xEDA3D8DC          ; 0215117C
	.word    0x7F3F802A          ; 02151180
	.word    0x3E576579          ; 02151184
	.word    0x08662015          ; 02151188
	.word    0xBF93952F          ; 0215118C
	.word    0xA82F47AA          ; 02151190
	.word    0x12F09746          ; 02151194
	.word    0x0AC2FEE2          ; 02151198
	.word    0x76E6512B          ; 0215119C
	.word    0xB746B7E6          ; 021511A0
	.word    0xCCA60DE2          ; 021511A4
	.word    0x594CC3A8          ; 021511A8
	.word    0xE8E68955          ; 021511AC
	.word    0xEA1C5C53          ; 021511B0
	.word    0x1662F09D          ; 021511B4
	.word    0x5FC9A70B          ; 021511B8
	.word    0xC2DEF00C          ; 021511BC
	.word    0xF7AFCE76          ; 021511C0
	.word    0x41FAF26A          ; 021511C4
	.word    0x1433A2A6          ; 021511C8
	.word    0x637AE5C9          ; 021511CC
	.word    0x37629ED3          ; 021511D0
	.word    0x9E6585D5          ; 021511D4
	.word    0x2453E60E          ; 021511D8
	.word    0x1D5E1B74          ; 021511DC
	.word    0xC75B5312          ; 021511E0
	.word    0x4983E72C          ; 021511E4
	.word    0x8AAE153B          ; 021511E8
	.word    0x9757B968          ; 021511EC
	.word    0x00010001          ; 021511F0
	; ptr to string "US, VeriSign, Inc., Class 3 Public Primary Certi"
	.word    0x02151208          ; 021511F4
	.word    0x00000080          ; 021511F8
	.word    0x0215124C          ; 021511FC
	.word    0x00000003          ; 02151200
	.word    0x021511F0          ; 02151204
	.word    0x202C5355          ; 02151208
	.word    0x69726556          ; 0215120C
	.word    0x6E676953          ; 02151210
	.word    0x6E49202C          ; 02151214
	.word    0x202C2E63          ; 02151218
	.word    0x73616C43          ; 0215121C
	.word    0x20332073          ; 02151220
	.word    0x6C627550          ; 02151224
	.word    0x50206369          ; 02151228
	.word    0x616D6972          ; 0215122C
	.word    0x43207972          ; 02151230
	.word    0x69747265          ; 02151234
	.word    0x61636966          ; 02151238
	.word    0x6E6F6974          ; 0215123C
	.word    0x74754120          ; 02151240
	.word    0x69726F68          ; 02151244
	.word    0x00007974          ; 02151248
	.word    0x9E595CC9          ; 0215124C
	.word    0x018A1BF2          ; 02151250
	.word    0xDF10B414          ; 02151254
	.word    0xE3DB4004          ; 02151258
	.word    0x456AAF57          ; 0215125C
	.word    0x0C848F40          ; 02151260
	.word    0xD933D10B          ; 02151264
	.word    0xEECF11D9          ; 02151268
	.word    0x251F5802          ; 0215126C
	.word    0x44A82AF7          ; 02151270
	.word    0x03ECAA05          ; 02151274
	.word    0x9E7F781F          ; 02151278
	.word    0x009AB993          ; 0215127C
	.word    0xD67D23AA          ; 02151280
	.word    0x63A285AC          ; 02151284
	.word    0x2772C745          ; 02151288
	.word    0xC64CF4CC          ; 0215128C
	.word    0x39D27175          ; 02151290
	.word    0xF0424FEF          ; 02151294
	.word    0x900ADF75          ; 02151298
	.word    0x6F208EC6          ; 0215129C
	.word    0xACF80F98          ; 021512A0
	.word    0x29705F23          ; 021512A4
	.word    0x86C9A436          ; 021512A8
	.word    0x209AB1E7          ; 021512AC
	.word    0x85A553CB          ; 021512B0
	.word    0x7DBE3DE7          ; 021512B4
	.word    0x4524FE9A          ; 021512B8
	.word    0x1576DC33          ; 021512BC
	.word    0x71A20FED          ; 021512C0
	.word    0x2E654C64          ; 021512C4
	.word    0xA7456881          ; 021512C8
	.word    0x00010001          ; 021512CC
	; ptr to string "US, RSA Data Security, Inc., Secure Server Certi"
	.word    0x021512E4          ; 021512D0
	.word    0x0000007D          ; 021512D4
	.word    0x02151328          ; 021512D8
	.word    0x00000003          ; 021512DC
	.word    0x021512CC          ; 021512E0
	.word    0x202C5355          ; 021512E4
	.word    0x20415352          ; 021512E8
	.word    0x61746144          ; 021512EC
	.word    0x63655320          ; 021512F0
	.word    0x74697275          ; 021512F4
	.word    0x49202C79          ; 021512F8
	.word    0x2C2E636E          ; 021512FC
	.word    0x63655320          ; 02151300
	.word    0x20657275          ; 02151304
	.word    0x76726553          ; 02151308
	.word    0x43207265          ; 0215130C
	.word    0x69747265          ; 02151310
	.word    0x61636966          ; 02151314
	.word    0x6E6F6974          ; 02151318
	.word    0x74754120          ; 0215131C
	.word    0x69726F68          ; 02151320
	.word    0x00007974          ; 02151324
	.word    0xC17ACE92          ; 02151328
	.word    0x5A3E83AE          ; 0215132C
	.word    0x578389AA          ; 02151330
	.word    0x760125AC          ; 02151334
	.word    0x8EAEAD0C          ; 02151338
	.word    0xEBCE372C          ; 0215133C
	.word    0x54647835          ; 02151340
	.word    0x4084E503          ; 02151344
	.word    0x8FBFC951          ; 02151348
	.word    0x828AE208          ; 0215134C
	.word    0x8616D208          ; 02151350
	.word    0xB1E95537          ; 02151354
	.word    0x76AD0221          ; 02151358
	.word    0x059A8168          ; 0215135C
	.word    0x4BC94BA2          ; 02151360
	.word    0x56226625          ; 02151364
	.word    0x8F07886C          ; 02151368
	.word    0x6D5981F7          ; 0215136C
	.word    0x70650784          ; 02151370
	.word    0x3E767113          ; 02151374
	.word    0xE34C779B          ; 02151378
	.word    0x98568950          ; 0215137C
	.word    0xA71DB948          ; 02151380
	.word    0x2E131A29          ; 02151384
	.word    0x9C59114A          ; 02151388
	.word    0x49D5151E          ; 0215138C
	.word    0x3A732C54          ; 02151390
	.word    0x97B18269          ; 02151394
	.word    0x706D9C39          ; 02151398
	.word    0xDDE54867          ; 0215139C
	.word    0x1EC8D62D          ; 021513A0
	.word    0x0000007B          ; 021513A4
	; ptr to string "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuv"
	.word    0x021513AC          ; 021513A8
	.word    0x44434241          ; 021513AC
	.word    0x48474645          ; 021513B0
	.word    0x4C4B4A49          ; 021513B4
	.word    0x504F4E4D          ; 021513B8
	.word    0x54535251          ; 021513BC
	.word    0x58575655          ; 021513C0
	.word    0x62615A59          ; 021513C4
	.word    0x66656463          ; 021513C8
	.word    0x6A696867          ; 021513CC
	.word    0x6E6D6C6B          ; 021513D0
	.word    0x7271706F          ; 021513D4
	.word    0x76757473          ; 021513D8
	.word    0x7A797877          ; 021513DC
	.word    0x33323130          ; 021513E0
	.word    0x37363534          ; 021513E4
	.word    0x2D2E3938          ; 021513E8
	.word    0x00000000          ; 021513EC
	.word    0x646B6473          ; 021513F0
	.word    0x672E7665          ; 021513F4
	.word    0x73656D61          ; 021513F8
	.word    0x632E7970          ; 021513FC
	.word    0x00006D6F          ; 02151400
	.word    0x656D6167          ; 02151404
	.word    0x74617473          ; 02151408
	.word    0x73672E73          ; 0215140C
	.word    0x6E696E2E          ; 02151410
	.word    0x646E6574          ; 02151414
	.word    0x6669776F          ; 02151418
	.word    0x656E2E69          ; 0215141C
	.word    0x00000074          ; 02151420
	.word    0x73256325          ; 02151424
	.word    0x73256325          ; 02151428
	.word    0x00000000          ; 0215142C
	.word    0x004D4353          ; 02151430
	.word    0x004E4353          ; 02151434
	.word    0x00000000          ; 02151438
	.word    0x63256325          ; 0215143C
	.word    0x63256325          ; 02151440
	.word    0x00000000          ; 02151444
	.word    0x253A7325          ; 02151448
	.word    0x6C363130          ; 0215144C
	.word    0x0000756C          ; 02151450
	.word    0x4D435047          ; 02151454
	.word    0x00000000          ; 02151458
	.word    0x0054414D          ; 0215145C
	.word    0xFFFFFFFE          ; 02151460
	.word    0x00000005          ; 02151464
	.word    0x646E6120          ; 02151468
	.word    0x00292820          ; 0215146C
	.word    0x74696E49          ; 02151470
	.word    0x61747320          ; 02151474
	.word    0x00006574          ; 02151478
	.word    0x76726553          ; 0215147C
	.word    0x66207265          ; 02151480
	.word    0x006C6C75          ; 02151484
	.word    0x6E6B6E55          ; 02151488
	.word    0x206E776F          ; 0215148C
	.word    0x6E6E6F63          ; 02151490
	.word    0x20746365          ; 02151494
	.word    0x65747461          ; 02151498
	.word    0x0074706D          ; 0215149C
	.word    0x00007525          ; 021514A0
	.word    0x004D4353          ; 021514A4
	.word    0x004E4353          ; 021514A8
	.word    0x00524556          ; 021514AC
	.word    0x004B434C          ; 021514B0
	.word    0x646E6120          ; 021514B4
	.word    0x73252820          ; 021514B8
	.word    0x00000029          ; 021514BC
	.word    0x3D207325          ; 021514C0
	.word    0x00752520          ; 021514C4
	.word    0x5F637764          ; 021514C8
	.word    0x00646970          ; 021514CC
	.word    0x20732528          ; 021514D0
	.word    0x7525203D          ; 021514D4
	.word    0x6E612029          ; 021514D8
	.word    0x25282064          ; 021514DC
	.word    0x203D2073          ; 021514E0
	.word    0x20297525          ; 021514E4
	.word    0x20646E61          ; 021514E8
	.word    0x20732528          ; 021514EC
	.word    0x25203D21          ; 021514F0
	.word    0x00002975          ; 021514F4
	.word    0x5F637764          ; 021514F8
	.word    0x756F7267          ; 021514FC
	.word    0x00646970          ; 02151500
	.word    0x5F637764          ; 02151504
	.word    0x74736F68          ; 02151508
	.word    0x74617473          ; 0215150C
	.word    0x00000065          ; 02151510
	.word    0x20732528          ; 02151514
	.word    0x7525203D          ; 02151518
	.word    0x20726F20          ; 0215151C
	.word    0x3D207325          ; 02151520
	.word    0x29752520          ; 02151524
	.word    0x00000000          ; 02151528
	.word    0x3D207325          ; 0215152C
	.word    0x20642520          ; 02151530
	.word    0x20646E61          ; 02151534
	.word    0x21207325          ; 02151538
	.word    0x7525203D          ; 0215153C
	.word    0x646E6120          ; 02151540
	.word    0x78616D20          ; 02151544
	.word    0x79616C70          ; 02151548
	.word    0x20737265          ; 0215154C
	.word    0x6425203D          ; 02151550
	.word    0x646E6120          ; 02151554
	.word    0x6D756E20          ; 02151558
	.word    0x79616C70          ; 0215155C
	.word    0x20737265          ; 02151560
	.word    0x6425203C          ; 02151564
	.word    0x646E6120          ; 02151568
	.word    0x20732520          ; 0215156C
	.word    0x6425203D          ; 02151570
	.word    0x646E6120          ; 02151574
	.word    0x20732520          ; 02151578
	.word    0x7525203D          ; 0215157C
	.word    0x646E6120          ; 02151580
	.word    0x00732520          ; 02151584
	.word    0x5F637764          ; 02151588
	.word    0x7265766D          ; 0215158C
	.word    0x00000000          ; 02151590
	.word    0x5F637764          ; 02151594
	.word    0x7079746D          ; 02151598
	.word    0x00000065          ; 0215159C
	.word    0x5F637764          ; 021515A0
	.word    0x70737573          ; 021515A4
	.word    0x00646E65          ; 021515A8
	.word    0x4DCC49BB          ; 021515AC
	.word    0x00000000          ; 021515B0
	.word    0x64257325          ; 021515B4
	.word    0x00732576          ; 021515B8
	.word    0x4D435047          ; 021515BC
	.word    0x00000000          ; 021515C0
	.word    0x0054414D          ; 021515C4
	.word    0x706D756E          ; 021515C8
	.word    0x6579616C          ; 021515CC
	.word    0x00007372          ; 021515D0
	.word    0x7078616D          ; 021515D4
	.word    0x6579616C          ; 021515D8
	.word    0x00007372          ; 021515DC
	.word    0x5F637764          ; 021515E0
	.word    0x6C617665          ; 021515E4
	.word    0x00000000          ; 021515E8
	.word    0x656D6147          ; 021515EC
	.word    0x72657320          ; 021515F0
	.word    0x20726576          ; 021515F4
	.word    0x66207369          ; 021515F8
	.word    0x796C6C75          ; 021515FC
	.word    0x63636F20          ; 02151600
	.word    0x65697075          ; 02151604
	.word    0x00002E64          ; 02151608
	.word    0x73696854          ; 0215160C
	.word    0x6D6F4420          ; 02151610
	.word    0x206E6961          ; 02151614
	.word    0x61207369          ; 02151618
	.word    0x6165726C          ; 0215161C
	.word    0x63207964          ; 02151620
	.word    0x65736F6C          ; 02151624
	.word    0x00002E64          ; 02151628
	.word    0x20656854          ; 0215162C
	.word    0x646E6F63          ; 02151630
	.word    0x6F697469          ; 02151634
	.word    0x6177206E          ; 02151638
	.word    0x6F6E2073          ; 0215163C
	.word    0x61732074          ; 02151640
	.word    0x66736974          ; 02151644
	.word    0x2E646569          ; 02151648
	.word    0x00000000          ; 0215164C
	.word    0x73696854          ; 02151650
	.word    0x6D6F4420          ; 02151654
	.word    0x206E6961          ; 02151658
	.word    0x61207369          ; 0215165C
	.word    0x6165726C          ; 02151660
	.word    0x6C207964          ; 02151664
	.word    0x656B636F          ; 02151668
	.word    0x00002E64          ; 0215166C
	.word    0x74207449          ; 02151670
	.word    0x64656972          ; 02151674
	.word    0x206F7420          ; 02151678
	.word    0x74206F67          ; 0215167C
	.word    0x6874206F          ; 02151680
	.word    0x6C632065          ; 02151684
	.word    0x746E6569          ; 02151688
	.word    0x726F6620          ; 0215168C
	.word    0x65687420          ; 02151690
	.word    0x73657220          ; 02151694
	.word    0x61767265          ; 02151698
	.word    0x6E6F6974          ; 0215169C
	.word    0x0000002E          ; 021516A0
	.word    0x69207449          ; 021516A4
	.word    0x20612073          ; 021516A8
	.word    0x65736572          ; 021516AC
	.word    0x74617672          ; 021516B0
	.word    0x206E6F69          ; 021516B4
	.word    0x74206F74          ; 021516B8
	.word    0x66206568          ; 021516BC
	.word    0x6E656972          ; 021516C0
	.word    0x68772064          ; 021516C4
	.word    0x6F64206F          ; 021516C8
	.word    0x276E7365          ; 021516CC
	.word    0x78652074          ; 021516D0
	.word    0x20747369          ; 021516D4
	.word    0x74206E69          ; 021516D8
	.word    0x6C206568          ; 021516DC
	.word    0x2E747369          ; 021516E0
	.word    0x00000000          ; 021516E4
	.word    0x77207449          ; 021516E8
	.word    0x72207361          ; 021516EC
	.word    0x63656A65          ; 021516F0
	.word    0x20646574          ; 021516F4
	.word    0x74207962          ; 021516F8
	.word    0x61206568          ; 021516FC
	.word    0x6D657474          ; 02151700
	.word    0x63207470          ; 02151704
	.word    0x626C6C61          ; 02151708
	.word    0x2E6B6361          ; 0215170C
	.word    0x00000000          ; 02151710
	.word    0x20656854          ; 02151714
	.word    0x65736572          ; 02151718
	.word    0x74617672          ; 0215171C
	.word    0x206E6F69          ; 02151720
	.word    0x656D6163          ; 02151724
	.word    0x6F726620          ; 02151728
	.word    0x2061206D          ; 0215172C
	.word    0x66666964          ; 02151730
	.word    0x6E657265          ; 02151734
	.word    0x746F2074          ; 02151738
	.word    0x20726568          ; 0215173C
	.word    0x74736F68          ; 02151740
	.word    0x0000002E          ; 02151744
	.word    0x656C6C49          ; 02151748
	.word    0x206C6167          ; 0215174C
	.word    0x6873656D          ; 02151750
	.word    0x73657220          ; 02151754
	.word    0x61767265          ; 02151758
	.word    0x6E6F6974          ; 0215175C
	.word    0x0000002E          ; 02151760
	.word    0x00000000          ; 02151764
	.word    0x00005444          ; 02151768
	.word    0x0057FC46          ; 0215176C
	.word    0x4DCC49BB          ; 02151770
	.word    0x00000000          ; 02151774
	.word    0x006E754A          ; 02151778
	.word    0x006C754A          ; 0215177C
	.word    0x00636544          ; 02151780
	.word    0x00706553          ; 02151784
	.word    0x00677541          ; 02151788
	.word    0x00766F4E          ; 0215178C
	.word    0x0074634F          ; 02151790
	.word    0x0079614D          ; 02151794
	.word    0x00727041          ; 02151798
	.word    0x0072614D          ; 0215179C
	.word    0x00626546          ; 021517A0
	.word    0x006E614A          ; 021517A4
	.word    0x021517A4          ; 021517A8
	.word    0x021517A0          ; 021517AC
	.word    0x0215179C          ; 021517B0
	.word    0x02151798          ; 021517B4
	.word    0x02151794          ; 021517B8
	.word    0x02151778          ; 021517BC
	.word    0x0215177C          ; 021517C0
	.word    0x02151788          ; 021517C4
	.word    0x02151784          ; 021517C8
	.word    0x02151790          ; 021517CC
	.word    0x0215178C          ; 021517D0
	.word    0x02151780          ; 021517D4
	.word    0x2C697246          ; 021517D8
	.word    0x20333020          ; 021517DC
	.word    0x2072614D          ; 021517E0
	.word    0x36303032          ; 021517E4
	.word    0x3A313020          ; 021517E8
	.word    0x313A3832          ; 021517EC
	.word    0x4D472033          ; 021517F0
	.word    0x00000054          ; 021517F4
	.word    0x0053444E          ; 021517F8
	.word    0x00000000          ; 021517FC
	.word    0x00004000          ; 02151800
	.word    0xFFFFFFE6          ; 02151804
	.word    0x05C00101          ; 02151808
	.word    0x00000001          ; 0215180C
	.word    0x00000000          ; 02151810
	.word    0x08000000          ; 02151814
	.word    0x200C0800          ; 02151818
	.word    0x00000000          ; 0215181C
	.word    0x00000100          ; 02151820
	.word    0x0B9E0000          ; 02151824
	.word    0x00000000          ; 02151828
	.word    0x000016D1          ; 0215182C
	.word    0x200C0800          ; 02151830
	.word    0x200D0800          ; 02151834
	.word    0x00000002          ; 02151838
	.word    0x05EA0000          ; 0215183C
	.word    0x00000000          ; 02151840
	.word    0x000006EB          ; 02151844
	.word    0x00000000          ; 02151848
	.word    0x200D0800          ; 0215184C
	.word    0x252E6425          ; 02151850
	.word    0x64252E64          ; 02151854
	.word    0x0064252E          ; 02151858
	.word    0x00030455          ; 0215185C
	.word    0x00FFFFFF          ; 02151860
	.word    0x00050004          ; 02151864
	.word    0xFFFFFFFF          ; 02151868
	.word    0x02151860          ; 0215186C
	.word    0x0215188C          ; 02151870
	.word    0x02151884          ; 02151874
	.word    0x02151898          ; 02151878
	.word    0x021518A4          ; 0215187C
	.word    0x0215185C          ; 02151880
	.word    0x01010855          ; 02151884
	.word    0x00000000          ; 02151888
	.word    0x8648862A          ; 0215188C
	.word    0x01010DF7          ; 02151890
	.word    0x00000001          ; 02151894
	.word    0x8648862A          ; 02151898
	.word    0x01010DF7          ; 0215189C
	.word    0x00000004          ; 021518A0
	.word    0x8648862A          ; 021518A4
	.word    0x01010DF7          ; 021518A8
	.word    0x00000005          ; 021518AC
	.word    0x00000041          ; 021518B0
	.word    0x00004242          ; 021518B4
	.word    0x00434343          ; 021518B8
	.word    0x52565253          ; 021518BC
	.word    0x00000000          ; 021518C0
	.word    0x544E4C43          ; 021518C4
	.word    0x00000000          ; 021518C8
	.word    0x03020100          ; 021518CC
	.word    0x07060504          ; 021518D0
	.word    0x0B0A0908          ; 021518D4
	.word    0x0F0E0D0C          ; 021518D8
	.word    0x000B0601          ; 021518DC
	.word    0x040F0A05          ; 021518E0
	.word    0x08030E09          ; 021518E4
	.word    0x0C07020D          ; 021518E8
	.word    0x0E0B0805          ; 021518EC
	.word    0x0A070401          ; 021518F0
	; HW: VRAM
	.word    0x0603000D          ; 021518F4
	.word    0x020F0C09          ; 021518F8
	.word    0x050E0700          ; 021518FC
	.word    0x010A030C          ; 02151900
	.word    0x0D060F08          ; 02151904
	.word    0x09020B04          ; 02151908
	.word    0x00000080          ; 0215190C
	.word    0x00000000          ; 02151910
	.word    0x00000000          ; 02151914
	.word    0x00000000          ; 02151918
	.word    0x00000000          ; 0215191C
	.word    0x00000000          ; 02151920
	.word    0x00000000          ; 02151924
	.word    0x00000000          ; 02151928
	.word    0x00000000          ; 0215192C
	.word    0x00000000          ; 02151930
	.word    0x00000000          ; 02151934
	.word    0x00000000          ; 02151938
	.word    0x00000000          ; 0215193C
	.word    0x00000000          ; 02151940
	.word    0x00000000          ; 02151944
	.word    0x00000000          ; 02151948
	.word    0xD76AA478          ; 0215194C
	.word    0xE8C7B756          ; 02151950
	.word    0x242070DB          ; 02151954
	.word    0xC1BDCEEE          ; 02151958
	.word    0xF57C0FAF          ; 0215195C
	.word    0x4787C62A          ; 02151960
	.word    0xA8304613          ; 02151964
	.word    0xFD469501          ; 02151968
	.word    0x698098D8          ; 0215196C
	.word    0x8B44F7AF          ; 02151970
	.word    0xFFFF5BB1          ; 02151974
	.word    0x895CD7BE          ; 02151978
	.word    0x6B901122          ; 0215197C
	.word    0xFD987193          ; 02151980
	.word    0xA679438E          ; 02151984
	.word    0x49B40821          ; 02151988
	.word    0xF61E2562          ; 0215198C
	.word    0xC040B340          ; 02151990
	.word    0x265E5A51          ; 02151994
	.word    0xE9B6C7AA          ; 02151998
	.word    0xD62F105D          ; 0215199C
	.word    0x02441453          ; 021519A0
	.word    0xD8A1E681          ; 021519A4
	.word    0xE7D3FBC8          ; 021519A8
	.word    0x21E1CDE6          ; 021519AC
	.word    0xC33707D6          ; 021519B0
	.word    0xF4D50D87          ; 021519B4
	.word    0x455A14ED          ; 021519B8
	.word    0xA9E3E905          ; 021519BC
	.word    0xFCEFA3F8          ; 021519C0
	.word    0x676F02D9          ; 021519C4
	.word    0x8D2A4C8A          ; 021519C8
	.word    0xFFFA3942          ; 021519CC
	.word    0x8771F681          ; 021519D0
	.word    0x6D9D6122          ; 021519D4
	.word    0xFDE5380C          ; 021519D8
	.word    0xA4BEEA44          ; 021519DC
	.word    0x4BDECFA9          ; 021519E0
	.word    0xF6BB4B60          ; 021519E4
	.word    0xBEBFBC70          ; 021519E8
	.word    0x289B7EC6          ; 021519EC
	.word    0xEAA127FA          ; 021519F0
	.word    0xD4EF3085          ; 021519F4
	.word    0x04881D05          ; 021519F8
	.word    0xD9D4D039          ; 021519FC
	.word    0xE6DB99E5          ; 02151A00
	.word    0x1FA27CF8          ; 02151A04
	.word    0xC4AC5665          ; 02151A08
	.word    0xF4292244          ; 02151A0C
	.word    0x432AFF97          ; 02151A10
	.word    0xAB9423A7          ; 02151A14
	.word    0xFC93A039          ; 02151A18
	.word    0x655B59C3          ; 02151A1C
	.word    0x8F0CCC92          ; 02151A20
	.word    0xFFEFF47D          ; 02151A24
	.word    0x85845DD1          ; 02151A28
	.word    0x6FA87E4F          ; 02151A2C
	.word    0xFE2CE6E0          ; 02151A30
	.word    0xA3014314          ; 02151A34
	.word    0x4E0811A1          ; 02151A38
	.word    0xF7537E82          ; 02151A3C
	.word    0xBD3AF235          ; 02151A40
	.word    0x2AD7D2BB          ; 02151A44
	.word    0xEB86D391          ; 02151A48
	.word    0x00000080          ; 02151A4C
	.word    0x00000000          ; 02151A50
	.word    0x00000000          ; 02151A54
	.word    0x00000000          ; 02151A58
	.word    0x00000000          ; 02151A5C
	.word    0x00000000          ; 02151A60
	.word    0x00000000          ; 02151A64
	.word    0x00000000          ; 02151A68
	.word    0x00000000          ; 02151A6C
	.word    0x00000000          ; 02151A70
	.word    0x00000000          ; 02151A74
	.word    0x00000000          ; 02151A78
	.word    0x00000000          ; 02151A7C
	.word    0x00000000          ; 02151A80
	.word    0x00000000          ; 02151A84
	.word    0x00000000          ; 02151A88
	.word    0x02169C30          ; 02151A8C
	.word    0x7F6E5D4D          ; 02151A90
	.word    0x756F732F          ; 02151A94
	.word    0x645F646E          ; 02151A98
	.word    0x2E617461          ; 02151A9C
	.word    0x74616473          ; 02151AA0
	.word    0x00000000          ; 02151AA4
	.word    0x756F732F          ; 02151AA8
	.word    0x645F646E          ; 02151AAC
	.word    0x2E617461          ; 02151AB0
	.word    0x74616473          ; 02151AB4
	.word    0x00000000          ; 02151AB8
	.word    0x0207CAC4          ; 02151ABC
	.word    0x0207CAB4          ; 02151AC0
	.word    0x0207CAA4          ; 02151AC4
	.word    0x0207CA94          ; 02151AC8
	.word    0x0207CA84          ; 02151ACC
	.word    0x0207CA74          ; 02151AD0
	.word    0x0207CA50          ; 02151AD4
	.word    0x0207CA2C          ; 02151AD8
	.word    0x0207CA1C          ; 02151ADC
	.word    0x0207CA0C          ; 02151AE0
	.word    0x0207C9FC          ; 02151AE4
	.word    0x0207C9EC          ; 02151AE8
	.word    0x0207C9DC          ; 02151AEC
	.word    0x0207C9CC          ; 02151AF0
	.word    0x0207C9A8          ; 02151AF4
	.word    0x0207C984          ; 02151AF8
	.word    0x0207C974          ; 02151AFC
	.word    0x0207C964          ; 02151B00
	.word    0x0207C954          ; 02151B04
	.word    0x0207C944          ; 02151B08
	.word    0xFFFFFFFF          ; 02151B0C
	; func pointer -> Display_020816F0
	.word    0x020816F0          ; 02151B10
	; func pointer -> Display_02081918
	.word    0x02081918          ; 02151B14
	; func pointer -> Display_02081934
	.word    0x02081934          ; 02151B18
	; func pointer -> Display_02081B50
	.word    0x02081B50          ; 02151B1C
	; func pointer -> Display_02081B74
	.word    0x02081B74          ; 02151B20
	; func pointer -> Display_02081DAC
	.word    0x02081DAC          ; 02151B24
	; func pointer -> Display_02081DC8
	.word    0x02081DC8          ; 02151B28
	; func pointer -> Display_02081FE8
	.word    0x02081FE8          ; 02151B2C
	; func pointer -> Display_02082004
	.word    0x02082004          ; 02151B30
	; func pointer -> Display_02082228
	.word    0x02082228          ; 02151B34
	; func pointer -> Display_02082244
	.word    0x02082244          ; 02151B38
	; func pointer -> Display_0208245C
	.word    0x0208245C          ; 02151B3C
	; func pointer -> Display_02082478
	.word    0x02082478          ; 02151B40
	; func pointer -> Display_02082698
	.word    0x02082698          ; 02151B44
	; func pointer -> Display_020826B4
	.word    0x020826B4          ; 02151B48
	; func pointer -> Display_020828E4
	.word    0x020828E4          ; 02151B4C
	; func pointer -> Display_02082900
	.word    0x02082900          ; 02151B50
	; func pointer -> Display_02082B24
	.word    0x02082B24          ; 02151B54
	; func pointer -> Display_02082B40
	.word    0x02082B40          ; 02151B58
	; func pointer -> Display_02082D68
	.word    0x02082D68          ; 02151B5C
	; func pointer -> Display_02082D84
	.word    0x02082D84          ; 02151B60
	; func pointer -> Display_02082FA4
	.word    0x02082FA4          ; 02151B64
	; func pointer -> Display_02082FC0
	.word    0x02082FC0          ; 02151B68
	; func pointer -> Display_020831E0
	.word    0x020831E0          ; 02151B6C
	; func pointer -> Display_020831FC
	.word    0x020831FC          ; 02151B70
	; func pointer -> Display_02083420
	.word    0x02083420          ; 02151B74
	; func pointer -> Display_0208343C
	.word    0x0208343C          ; 02151B78
	; func pointer -> Display_02083674
	.word    0x02083674          ; 02151B7C
	; func pointer -> Display_02083690
	.word    0x02083690          ; 02151B80
	; func pointer -> Display_020838B8
	.word    0x020838B8          ; 02151B84
	; func pointer -> Display_020838D4
	.word    0x020838D4          ; 02151B88
	; func pointer -> Display_02083AF0
	.word    0x02083AF0          ; 02151B8C
	.word    0x5250532F          ; 02151B90
	.word    0x45434E5F          ; 02151B94
	.word    0x41502E52          ; 02151B98
	.word    0x0000004B          ; 02151B9C
	.word    0x5250532F          ; 02151BA0
	.word    0x4E414E5F          ; 02151BA4
	.word    0x41502E52          ; 02151BA8
	.word    0x0000004B          ; 02151BAC
	.word    0x5250532F          ; 02151BB0
	.word    0x47434E5F          ; 02151BB4
	.word    0x41502E52          ; 02151BB8
	.word    0x0000004B          ; 02151BBC
	.word    0x5250532F          ; 02151BC0
	.word    0x42434E5F          ; 02151BC4
	.word    0x41502E52          ; 02151BC8
	.word    0x0000004B          ; 02151BCC
	.word    0x5250532F          ; 02151BD0
	.word    0x4C434E5F          ; 02151BD4
	.word    0x41502E52          ; 02151BD8
	.word    0x0000004B          ; 02151BDC
	.word    0x00000100          ; 02151BE0
	.word    0x5F443250          ; 02151BE4
	.word    0x41544144          ; 02151BE8
	.word    0x4B41502E          ; 02151BEC
	.word    0x00000000          ; 02151BF0
	.word    0x00000000          ; 02151BF4
	.word    0x00000000          ; 02151BF8
	.word    0x00000000          ; 02151BFC
	.word    0x00000001          ; 02151C00
	.word    0x00000001          ; 02151C04
	.word    0x00000001          ; 02151C08
	.word    0x00000002          ; 02151C0C
	.word    0x00000002          ; 02151C10
	.word    0x00000002          ; 02151C14
	.word    0x00000003          ; 02151C18
	.word    0x00000003          ; 02151C1C
	.word    0x00000003          ; 02151C20
	.word    0x00000004          ; 02151C24
	.word    0x00000004          ; 02151C28
	.word    0x00000004          ; 02151C2C
	.word    0x00000005          ; 02151C30
	.word    0x00000005          ; 02151C34
	.word    0x00000005          ; 02151C38
	.word    0x00000006          ; 02151C3C
	.word    0x00000006          ; 02151C40
	.word    0x00000006          ; 02151C44
	.word    0x00000007          ; 02151C48
	.word    0x00000007          ; 02151C4C
	.word    0x00000007          ; 02151C50
	.word    0x00000008          ; 02151C54
	.word    0x00000008          ; 02151C58
	.word    0x00000007          ; 02151C5C
	.word    0x00000009          ; 02151C60
	.word    0x00000009          ; 02151C64
	.word    0x00000008          ; 02151C68
	.word    0x0000000A          ; 02151C6C
	.word    0x0000000A          ; 02151C70
	.word    0x00000008          ; 02151C74
	.word    0x0000000B          ; 02151C78
	.word    0x0000000B          ; 02151C7C
	.word    0x00000009          ; 02151C80
	.word    0x0000000C          ; 02151C84
	.word    0x0000000B          ; 02151C88
	.word    0x00000009          ; 02151C8C
	.word    0x0000000D          ; 02151C90
	.word    0x0000000C          ; 02151C94
	.word    0x00000009          ; 02151C98
	.word    0x0000000E          ; 02151C9C
	.word    0x0000000D          ; 02151CA0
	.word    0x0000000A          ; 02151CA4
	.word    0x0000000F          ; 02151CA8
	.word    0x0000000E          ; 02151CAC
	.word    0x0000000B          ; 02151CB0
	.word    0x00000010          ; 02151CB4
	.word    0x0000000F          ; 02151CB8
	.word    0x0000000C          ; 02151CBC
	.word    0x00000011          ; 02151CC0
	.word    0x00000010          ; 02151CC4
	.word    0x0000000D          ; 02151CC8
	.word    0x00000012          ; 02151CCC
	.word    0x00000011          ; 02151CD0
	.word    0x0000000E          ; 02151CD4
	.word    0x00000013          ; 02151CD8
	.word    0x00000012          ; 02151CDC
	.word    0x0000000F          ; 02151CE0
	.word    0x00000014          ; 02151CE4
	.word    0x00000013          ; 02151CE8
	.word    0x00000010          ; 02151CEC
	.word    0x00000015          ; 02151CF0
	.word    0x00000014          ; 02151CF4
	.word    0x00000011          ; 02151CF8
	.word    0x00000016          ; 02151CFC
	.word    0x00000014          ; 02151D00
	.word    0x00000011          ; 02151D04
	.word    0x00000017          ; 02151D08
	.word    0x00000014          ; 02151D0C
	.word    0x00000011          ; 02151D10
	.word    0x00000018          ; 02151D14
	.word    0x00000014          ; 02151D18
	.word    0x00000011          ; 02151D1C
	.word    0x00000019          ; 02151D20
	.word    0x00000014          ; 02151D24
	.word    0x00000011          ; 02151D28
	.word    0x0000001A          ; 02151D2C
	.word    0x00000014          ; 02151D30
	.word    0x00000011          ; 02151D34
	.word    0x0000001B          ; 02151D38
	.word    0x00000014          ; 02151D3C
	.word    0x00000011          ; 02151D40
	.word    0x0000001C          ; 02151D44
	.word    0x00000014          ; 02151D48
	.word    0x00000011          ; 02151D4C
	.word    0x0000001D          ; 02151D50
	.word    0x00000014          ; 02151D54
	.word    0x00000011          ; 02151D58
	.word    0x0000001E          ; 02151D5C
	.word    0x00000014          ; 02151D60
	.word    0x00000011          ; 02151D64
	.word    0x0000001F          ; 02151D68
	.word    0x00000014          ; 02151D6C
	.word    0x00000011          ; 02151D70
	.word    0x00000020          ; 02151D74
	.word    0x00000014          ; 02151D78
	.word    0x00000011          ; 02151D7C
	.word    0x00000021          ; 02151D80
	.word    0x00000014          ; 02151D84
	.word    0x00000011          ; 02151D88
	.word    0x00000022          ; 02151D8C
	.word    0x00000014          ; 02151D90
	.word    0x00000011          ; 02151D94
	.word    0x00000023          ; 02151D98
	.word    0x00000014          ; 02151D9C
	.word    0x00000011          ; 02151DA0
	.word    0x00000024          ; 02151DA4
	.word    0x00000014          ; 02151DA8
	.word    0x00000011          ; 02151DAC
	.word    0x00000025          ; 02151DB0
	.word    0x00000014          ; 02151DB4
	.word    0x00000011          ; 02151DB8
	.word    0x00000026          ; 02151DBC
	.word    0x00000014          ; 02151DC0
	.word    0x00000011          ; 02151DC4
	.word    0x00000027          ; 02151DC8
	.word    0x00000014          ; 02151DCC
	.word    0x00000011          ; 02151DD0
	.word    0x00000028          ; 02151DD4
	.word    0x00000014          ; 02151DD8
	.word    0x00000011          ; 02151DDC
	.word    0x00000029          ; 02151DE0
	.word    0x00000014          ; 02151DE4
	.word    0x00000011          ; 02151DE8
	.word    0x0000002A          ; 02151DEC
	.word    0x00000014          ; 02151DF0
	.word    0x00000011          ; 02151DF4
	.word    0x0000002B          ; 02151DF8
	.word    0x00000014          ; 02151DFC
	.word    0x00000011          ; 02151E00
	.word    0x0000002C          ; 02151E04
	.word    0x00000014          ; 02151E08
	.word    0x00000011          ; 02151E0C
	.word    0x0000002D          ; 02151E10
	.word    0x00000014          ; 02151E14
	.word    0x00000011          ; 02151E18
	.word    0x0000002E          ; 02151E1C
	.word    0x00000014          ; 02151E20
	.word    0x00000011          ; 02151E24
	.word    0x0000002F          ; 02151E28
	.word    0x00000014          ; 02151E2C
	.word    0x00000011          ; 02151E30
	.word    0x00000030          ; 02151E34
	.word    0x00000015          ; 02151E38
	.word    0x00000012          ; 02151E3C
	.word    0x00000031          ; 02151E40
	.word    0x00000016          ; 02151E44
	.word    0x00000013          ; 02151E48
	.word    0x00000032          ; 02151E4C
	.word    0x00000017          ; 02151E50
	.word    0x00000014          ; 02151E54
	.word    0x00000033          ; 02151E58
	.word    0x00000018          ; 02151E5C
	.word    0x00000015          ; 02151E60
	.word    0x00000034          ; 02151E64
	.word    0x00000019          ; 02151E68
	.word    0x00000016          ; 02151E6C
	.word    0x00000035          ; 02151E70
	.word    0x0000001A          ; 02151E74
	.word    0x00000017          ; 02151E78
	.word    0x00000036          ; 02151E7C
	.word    0x0000001B          ; 02151E80
	.word    0x00000018          ; 02151E84
	.word    0x00000037          ; 02151E88
	.word    0x0000001C          ; 02151E8C
	.word    0x00000019          ; 02151E90
	.word    0x00000038          ; 02151E94
	.word    0x0000001D          ; 02151E98
	.word    0x0000001A          ; 02151E9C
	.word    0x00000039          ; 02151EA0
	.word    0x0000001E          ; 02151EA4
	.word    0x0000001B          ; 02151EA8
	.word    0x0000003A          ; 02151EAC
	.word    0x0000001F          ; 02151EB0
	.word    0x0000001C          ; 02151EB4
	.word    0x0000003B          ; 02151EB8
	.word    0x00000020          ; 02151EBC
	.word    0x0000001D          ; 02151EC0
	.word    0x0000003C          ; 02151EC4
	.word    0x00000021          ; 02151EC8
	.word    0x0000001E          ; 02151ECC
	.word    0x0000003D          ; 02151ED0
	.word    0x00000022          ; 02151ED4
	.word    0x0000001F          ; 02151ED8
	.word    0x0000003E          ; 02151EDC
	.word    0x00000023          ; 02151EE0
	.word    0x00000020          ; 02151EE4
	.word    0x0000003F          ; 02151EE8
	.word    0x00000024          ; 02151EEC
	.word    0x00000021          ; 02151EF0
	.word    0x00000040          ; 02151EF4
	.word    0x00000025          ; 02151EF8
	.word    0x00000022          ; 02151EFC
	.word    0x00000041          ; 02151F00
	.word    0x00000026          ; 02151F04
	.word    0x00000023          ; 02151F08
	.word    0x00000042          ; 02151F0C
	.word    0x00000027          ; 02151F10
	.word    0x00000024          ; 02151F14
	.word    0x00000043          ; 02151F18
	.word    0x00000028          ; 02151F1C
	.word    0x00000025          ; 02151F20
	.word    0x00000044          ; 02151F24
	.word    0x00000029          ; 02151F28
	.word    0x00000026          ; 02151F2C
	.word    0x00000045          ; 02151F30
	.word    0x0000002A          ; 02151F34
	.word    0x00000026          ; 02151F38
	.word    0x00000046          ; 02151F3C
	.word    0x0000002B          ; 02151F40
	.word    0x00000026          ; 02151F44
	.word    0x00000047          ; 02151F48
	.word    0x0000002C          ; 02151F4C
	.word    0x00000026          ; 02151F50
	.word    0x00000048          ; 02151F54
	.word    0x0000002D          ; 02151F58
	.word    0x00000026          ; 02151F5C
	.word    0x00000049          ; 02151F60
	.word    0x0000002E          ; 02151F64
	.word    0x00000026          ; 02151F68
	.word    0x0000004A          ; 02151F6C
	.word    0x0000002F          ; 02151F70
	.word    0x00000026          ; 02151F74
	.word    0x0000004B          ; 02151F78
	.word    0x00000030          ; 02151F7C
	.word    0x00000027          ; 02151F80
	.word    0x0000004C          ; 02151F84
	.word    0x00000031          ; 02151F88
	.word    0x00000027          ; 02151F8C
	.word    0x0000004D          ; 02151F90
	.word    0x00000032          ; 02151F94
	.word    0x00000027          ; 02151F98
	.word    0x0000004E          ; 02151F9C
	.word    0x00000033          ; 02151FA0
	.word    0x00000028          ; 02151FA4
	.word    0x0000004F          ; 02151FA8
	.word    0x00000034          ; 02151FAC
	.word    0x00000028          ; 02151FB0
	.word    0x00000050          ; 02151FB4
	.word    0x00000035          ; 02151FB8
	.word    0x00000028          ; 02151FBC
	.word    0x00000051          ; 02151FC0
	.word    0x00000036          ; 02151FC4
	.word    0x00000029          ; 02151FC8
	.word    0x00000052          ; 02151FCC
	.word    0x00000037          ; 02151FD0
	.word    0x0000002A          ; 02151FD4
	.word    0x00000053          ; 02151FD8
	.word    0x00000038          ; 02151FDC
	.word    0x0000002B          ; 02151FE0
	.word    0x00000054          ; 02151FE4
	.word    0x00000039          ; 02151FE8
	.word    0x0000002C          ; 02151FEC
	.word    0x00000055          ; 02151FF0
	.word    0x0000003A          ; 02151FF4
	.word    0x00000012          ; 02151FF8
	.word    0x00000056          ; 02151FFC
	.word    0x0000003B          ; 02152000
	.word    0x00000024          ; 02152004
	.word    0x00000057          ; 02152008
	.word    0x0000003C          ; 0215200C
	.word    0x0000002D          ; 02152010
	.word    0x00000058          ; 02152014
	.word    0x0000003D          ; 02152018
	.word    0x0000002E          ; 0215201C
	.word    0x00000059          ; 02152020
	.word    0x0000003E          ; 02152024
	.word    0x0000002F          ; 02152028
	.word    0x0000005A          ; 0215202C
	.word    0x0000003F          ; 02152030
	.word    0x00000030          ; 02152034
	.word    0x0000005B          ; 02152038
	.word    0x00000040          ; 0215203C
	.word    0x00000031          ; 02152040
	.word    0x0000005C          ; 02152044
	.word    0x00000041          ; 02152048
	.word    0x00000032          ; 0215204C
	.word    0x0000005D          ; 02152050
	.word    0x00000042          ; 02152054
	.word    0x00000033          ; 02152058
	.word    0x0000005E          ; 0215205C
	.word    0x00000043          ; 02152060
	.word    0x00000034          ; 02152064
	.word    0x0000005F          ; 02152068
	.word    0x00000044          ; 0215206C
	.word    0x00000035          ; 02152070
	.word    0x00000060          ; 02152074
	.word    0x00000045          ; 02152078
	.word    0x00000036          ; 0215207C
	.word    0x00000061          ; 02152080
	.word    0x00000046          ; 02152084
	.word    0x00000037          ; 02152088
	.word    0x00000062          ; 0215208C
	.word    0x00000047          ; 02152090
	.word    0x00000038          ; 02152094
	.word    0x00000063          ; 02152098
	.word    0x00000048          ; 0215209C
	.word    0x00000038          ; 021520A0
	.word    0x00000064          ; 021520A4
	.word    0x00000049          ; 021520A8
	.word    0x00000039          ; 021520AC
	.word    0x00000065          ; 021520B0
	.word    0x0000004A          ; 021520B4
	.word    0x0000003A          ; 021520B8
	.word    0x00000066          ; 021520BC
	.word    0x0000004B          ; 021520C0
	.word    0x0000003B          ; 021520C4
	.word    0x00000067          ; 021520C8
	.word    0x0000004C          ; 021520CC
	.word    0x0000003C          ; 021520D0
	.word    0x00000068          ; 021520D4
	.word    0x0000004D          ; 021520D8
	.word    0x0000003D          ; 021520DC
	.word    0x00000069          ; 021520E0
	.word    0x0000004E          ; 021520E4
	.word    0x0000003E          ; 021520E8
	.word    0x0000006A          ; 021520EC
	.word    0x0000004F          ; 021520F0
	.word    0x0000003F          ; 021520F4
	.word    0x0000006B          ; 021520F8
	.word    0x00000050          ; 021520FC
	.word    0x00000040          ; 02152100
	.word    0x0000006C          ; 02152104
	.word    0x00000051          ; 02152108
	.word    0x00000041          ; 0215210C
	.word    0x0000006D          ; 02152110
	.word    0x00000052          ; 02152114
	.word    0x00000042          ; 02152118
	.word    0x0000006E          ; 0215211C
	.word    0x00000053          ; 02152120
	.word    0x00000043          ; 02152124
	.word    0x0000006F          ; 02152128
	.word    0x00000054          ; 0215212C
	.word    0x00000044          ; 02152130
	.word    0x00000070          ; 02152134
	.word    0x00000055          ; 02152138
	.word    0x00000045          ; 0215213C
	.word    0x00000071          ; 02152140
	.word    0x00000056          ; 02152144
	.word    0x00000046          ; 02152148
	.word    0x00000072          ; 0215214C
	.word    0x00000057          ; 02152150
	.word    0x00000047          ; 02152154
	.word    0x00000073          ; 02152158
	.word    0x00000058          ; 0215215C
	.word    0x00000048          ; 02152160
	.word    0x00000074          ; 02152164
	.word    0x00000059          ; 02152168
	.word    0x00000049          ; 0215216C
	.word    0x00000075          ; 02152170
	.word    0x0000005A          ; 02152174
	.word    0x0000004A          ; 02152178
	.word    0x00000076          ; 0215217C
	.word    0x0000005B          ; 02152180
	.word    0x0000004B          ; 02152184
	.word    0x00000077          ; 02152188
	.word    0x0000005C          ; 0215218C
	.word    0x0000004C          ; 02152190
	.word    0x00000078          ; 02152194
	.word    0x0000005D          ; 02152198
	.word    0x0000004C          ; 0215219C
	.word    0x00000079          ; 021521A0
	.word    0x0000005E          ; 021521A4
	.word    0x0000004D          ; 021521A8
	.word    0x0000007A          ; 021521AC
	.word    0x0000005F          ; 021521B0
	.word    0x0000004E          ; 021521B4
	.word    0x0000007B          ; 021521B8
	.word    0x00000060          ; 021521BC
	.word    0x0000004F          ; 021521C0
	.word    0x0000007C          ; 021521C4
	.word    0x00000061          ; 021521C8
	.word    0x00000050          ; 021521CC
	.word    0x0000007D          ; 021521D0
	.word    0x00000062          ; 021521D4
	.word    0x00000051          ; 021521D8
	.word    0x0000007E          ; 021521DC
	.word    0x00000063          ; 021521E0
	.word    0x00000052          ; 021521E4
	.word    0x0000007F          ; 021521E8
	.word    0x00000064          ; 021521EC
	.word    0x00000053          ; 021521F0
	.word    0x00000080          ; 021521F4
	.word    0x00000065          ; 021521F8
	.word    0x00000054          ; 021521FC
	.word    0x00000081          ; 02152200
	.word    0x00000066          ; 02152204
	.word    0x00000055          ; 02152208
	.word    0x00000082          ; 0215220C
	.word    0x00000067          ; 02152210
	.word    0x00000056          ; 02152214
	.word    0x00000083          ; 02152218
	.word    0x00000068          ; 0215221C
	.word    0x00000057          ; 02152220
	.word    0x00000084          ; 02152224
	.word    0x00000069          ; 02152228
	.word    0x00000057          ; 0215222C
	.word    0x00000085          ; 02152230
	.word    0x0000006A          ; 02152234
	.word    0x00000058          ; 02152238
	.word    0x00000086          ; 0215223C
	.word    0x0000006B          ; 02152240
	.word    0x00000059          ; 02152244
	.word    0x00000087          ; 02152248
	.word    0x0000006C          ; 0215224C
	.word    0x0000005A          ; 02152250
	.word    0x00000088          ; 02152254
	.word    0x0000006D          ; 02152258
	.word    0x0000005B          ; 0215225C
	.word    0x00000089          ; 02152260
	.word    0x0000006E          ; 02152264
	.word    0x00000048          ; 02152268
	.word    0x0000008A          ; 0215226C
	.word    0x0000006F          ; 02152270
	.word    0x0000005C          ; 02152274
	.word    0x0000008B          ; 02152278
	.word    0x00000070          ; 0215227C
	.word    0x0000005C          ; 02152280
	.word    0x0000008C          ; 02152284
	.word    0x00000071          ; 02152288
	.word    0x0000005C          ; 0215228C
	.word    0x0000008D          ; 02152290
	.word    0x00000072          ; 02152294
	.word    0x0000005C          ; 02152298
	.word    0x0000008E          ; 0215229C
	.word    0x00000073          ; 021522A0
	.word    0x0000005C          ; 021522A4
	.word    0x0000008F          ; 021522A8
	.word    0x00000074          ; 021522AC
	.word    0x0000005C          ; 021522B0
	.word    0x00000090          ; 021522B4
	.word    0x00000075          ; 021522B8
	.word    0x0000005C          ; 021522BC
	.word    0x00000091          ; 021522C0
	.word    0x00000076          ; 021522C4
	.word    0x0000005C          ; 021522C8
	.word    0x00000092          ; 021522CC
	.word    0x00000077          ; 021522D0
	.word    0x0000005C          ; 021522D4
	.word    0x00000093          ; 021522D8
	.word    0x00000078          ; 021522DC
	.word    0x0000005C          ; 021522E0
	.word    0x00000094          ; 021522E4
	.word    0x00000079          ; 021522E8
	.word    0x0000005C          ; 021522EC
	.word    0x00000095          ; 021522F0
	.word    0x0000007A          ; 021522F4
	.word    0x0000005C          ; 021522F8
	.word    0x00000096          ; 021522FC
	.word    0x0000007B          ; 02152300
	.word    0x0000005C          ; 02152304
	.word    0x00000097          ; 02152308
	.word    0x0000007C          ; 0215230C
	.word    0x0000005C          ; 02152310
	.word    0x00000098          ; 02152314
	.word    0x0000007D          ; 02152318
	.word    0x0000005C          ; 0215231C
	.word    0x00000099          ; 02152320
	.word    0x0000007E          ; 02152324
	.word    0x0000005C          ; 02152328
	.word    0x0000009A          ; 0215232C
	.word    0x0000007F          ; 02152330
	.word    0x0000005C          ; 02152334
	.word    0x0000009B          ; 02152338
	.word    0x00000080          ; 0215233C
	.word    0x0000005C          ; 02152340
	.word    0x0000009C          ; 02152344
	.word    0x00000081          ; 02152348
	.word    0x0000005C          ; 0215234C
	.word    0x0000009D          ; 02152350
	.word    0x00000082          ; 02152354
	.word    0x0000005C          ; 02152358
	.word    0x0000009E          ; 0215235C
	.word    0x00000083          ; 02152360
	.word    0x0000005C          ; 02152364
	.word    0x0000009F          ; 02152368
	.word    0x00000084          ; 0215236C
	.word    0x0000005C          ; 02152370
	.word    0x000000A0          ; 02152374
	.word    0x00000085          ; 02152378
	.word    0x0000005C          ; 0215237C
	.word    0x000000A1          ; 02152380
	.word    0x00000086          ; 02152384
	.word    0x0000005C          ; 02152388
	.word    0x000000A2          ; 0215238C
	.word    0x00000087          ; 02152390
	.word    0x0000005C          ; 02152394
	.word    0x000000A3          ; 02152398
	.word    0x00000088          ; 0215239C
	.word    0x0000005C          ; 021523A0
	.word    0x000000A4          ; 021523A4
	.word    0x00000089          ; 021523A8
	.word    0x0000005C          ; 021523AC
	.word    0x000000A5          ; 021523B0
	.word    0x0000008A          ; 021523B4
	.word    0x0000005C          ; 021523B8
	.word    0x000000A6          ; 021523BC
	.word    0x0000008B          ; 021523C0
	.word    0x0000005D          ; 021523C4
	.word    0x000000A7          ; 021523C8
	.word    0x0000008C          ; 021523CC
	.word    0x0000005E          ; 021523D0
	.word    0x000000A8          ; 021523D4
	.word    0x0000008D          ; 021523D8
	.word    0x0000005F          ; 021523DC
	.word    0x000000A9          ; 021523E0
	.word    0x0000008E          ; 021523E4
	.word    0x00000060          ; 021523E8
	.word    0x000000AA          ; 021523EC
	.word    0x0000008F          ; 021523F0
	.word    0x00000061          ; 021523F4
	.word    0x000000AB          ; 021523F8
	.word    0x00000090          ; 021523FC
	.word    0x00000062          ; 02152400
	.word    0x000000AC          ; 02152404
	.word    0x00000091          ; 02152408
	.word    0x00000063          ; 0215240C
	.word    0x000000AD          ; 02152410
	.word    0x00000092          ; 02152414
	.word    0x00000064          ; 02152418
	.word    0x000000AE          ; 0215241C
	.word    0x00000093          ; 02152420
	.word    0x00000065          ; 02152424
	.word    0x000000AF          ; 02152428
	.word    0x00000094          ; 0215242C
	.word    0x00000066          ; 02152430
	.word    0x000000B0          ; 02152434
	.word    0x00000095          ; 02152438
	.word    0x00000067          ; 0215243C
	.word    0x000000B1          ; 02152440
	.word    0x00000096          ; 02152444
	.word    0x00000068          ; 02152448
	.word    0x000000B2          ; 0215244C
	.word    0x00000097          ; 02152450
	.word    0x00000069          ; 02152454
	.word    0x000000B3          ; 02152458
	.word    0x00000098          ; 0215245C
	.word    0x0000006A          ; 02152460
	.word    0x000000B4          ; 02152464
	.word    0x00000099          ; 02152468
	.word    0x0000006B          ; 0215246C
	.word    0x000000B5          ; 02152470
	.word    0x0000009A          ; 02152474
	.word    0x0000006C          ; 02152478
	.word    0x000000B6          ; 0215247C
	.word    0x0000009B          ; 02152480
	.word    0x0000006D          ; 02152484
	.word    0x000000B7          ; 02152488
	.word    0x0000009C          ; 0215248C
	.word    0x0000006E          ; 02152490
	.word    0x000000B8          ; 02152494
	.word    0x0000009D          ; 02152498
	.word    0x0000006F          ; 0215249C
	.word    0x000000B9          ; 021524A0
	.word    0x0000009E          ; 021524A4
	.word    0x00000070          ; 021524A8
	.word    0x000000BA          ; 021524AC
	.word    0x0000009F          ; 021524B0
	.word    0x00000071          ; 021524B4
	.word    0x000000BB          ; 021524B8
	.word    0x000000A0          ; 021524BC
	.word    0x00000072          ; 021524C0
	.word    0x000000BC          ; 021524C4
	.word    0x000000A1          ; 021524C8
	.word    0x00000073          ; 021524CC
	.word    0x000000BD          ; 021524D0
	.word    0x000000A2          ; 021524D4
	.word    0x00000074          ; 021524D8
	.word    0x000000BE          ; 021524DC
	.word    0x000000A3          ; 021524E0
	.word    0x00000075          ; 021524E4
	.word    0x000000BF          ; 021524E8
	.word    0x000000A4          ; 021524EC
	.word    0x00000076          ; 021524F0
	.word    0x000000C0          ; 021524F4
	.word    0x000000A5          ; 021524F8
	.word    0x00000077          ; 021524FC
	.word    0x000000C1          ; 02152500
	.word    0x000000A6          ; 02152504
	.word    0x00000078          ; 02152508
	.word    0x000000C2          ; 0215250C
	.word    0x000000A7          ; 02152510
	.word    0x00000079          ; 02152514
	.word    0x000000C3          ; 02152518
	.word    0x000000A8          ; 0215251C
	.word    0x0000007A          ; 02152520
	.word    0x000000C4          ; 02152524
	.word    0x000000A9          ; 02152528
	.word    0x0000007B          ; 0215252C
	.word    0x000000C5          ; 02152530
	.word    0x000000AA          ; 02152534
	.word    0x0000007C          ; 02152538
	.word    0x000000C6          ; 0215253C
	.word    0x000000AB          ; 02152540
	.word    0x0000007D          ; 02152544
	.word    0x000000C7          ; 02152548
	.word    0x000000AC          ; 0215254C
	.word    0x0000007E          ; 02152550
	.word    0x000000C8          ; 02152554
	.word    0x000000AD          ; 02152558
	.word    0x0000007F          ; 0215255C
	.word    0x000000C9          ; 02152560
	.word    0x000000AE          ; 02152564
	.word    0x00000080          ; 02152568
	.word    0x000000CA          ; 0215256C
	.word    0x000000AF          ; 02152570
	.word    0x00000081          ; 02152574
	.word    0x000000CB          ; 02152578
	.word    0x000000B0          ; 0215257C
	.word    0x00000082          ; 02152580
	.word    0x000000CC          ; 02152584
	.word    0x000000B1          ; 02152588
	.word    0x00000081          ; 0215258C
	.word    0x000000CD          ; 02152590
	.word    0x000000B2          ; 02152594
	.word    0x00000083          ; 02152598
	.word    0x000000CE          ; 0215259C
	.word    0x000000B3          ; 021525A0
	.word    0x00000084          ; 021525A4
	.word    0x000000CF          ; 021525A8
	.word    0x000000B4          ; 021525AC
	.word    0x00000085          ; 021525B0
	.word    0x000000D0          ; 021525B4
	.word    0x000000B5          ; 021525B8
	.word    0x00000086          ; 021525BC
	.word    0x000000D1          ; 021525C0
	.word    0x000000B6          ; 021525C4
	.word    0x00000087          ; 021525C8
	.word    0x000000D2          ; 021525CC
	.word    0x000000B7          ; 021525D0
	.word    0x00000088          ; 021525D4
	.word    0x000000D3          ; 021525D8
	.word    0x000000B8          ; 021525DC
	.word    0x00000089          ; 021525E0
	.word    0x000000D4          ; 021525E4
	.word    0x000000B9          ; 021525E8
	.word    0x0000008A          ; 021525EC
	.word    0x000000D5          ; 021525F0
	.word    0x000000BA          ; 021525F4
	.word    0x0000008B          ; 021525F8
	.word    0x000000D6          ; 021525FC
	.word    0x000000BB          ; 02152600
	.word    0x0000008C          ; 02152604
	.word    0x000000D7          ; 02152608
	.word    0x000000BC          ; 0215260C
	.word    0x0000008D          ; 02152610
	.word    0x000000D8          ; 02152614
	.word    0x000000BD          ; 02152618
	.word    0x0000008E          ; 0215261C
	.word    0x000000D9          ; 02152620
	.word    0x000000BE          ; 02152624
	.word    0x0000008F          ; 02152628
	.word    0x000000DA          ; 0215262C
	.word    0x000000BF          ; 02152630
	.word    0x00000090          ; 02152634
	.word    0x000000DB          ; 02152638
	.word    0x000000C0          ; 0215263C
	.word    0x00000091          ; 02152640
	.word    0x000000DC          ; 02152644
	.word    0x000000C1          ; 02152648
	.word    0x00000092          ; 0215264C
	.word    0x000000DD          ; 02152650
	.word    0x000000C2          ; 02152654
	.word    0x00000093          ; 02152658
	.word    0x000000DE          ; 0215265C
	.word    0x000000C3          ; 02152660
	.word    0x00000094          ; 02152664
	.word    0x000000DF          ; 02152668
	.word    0x000000C4          ; 0215266C
	.word    0x00000095          ; 02152670
	.word    0x000000E0          ; 02152674
	.word    0x000000C5          ; 02152678
	.word    0x00000096          ; 0215267C
	.word    0x000000E1          ; 02152680
	.word    0x000000C6          ; 02152684
	.word    0x00000097          ; 02152688
	.word    0x000000E2          ; 0215268C
	.word    0x000000C7          ; 02152690
	.word    0x00000098          ; 02152694
	.word    0x000000E3          ; 02152698
	.word    0x000000C8          ; 0215269C
	.word    0x00000099          ; 021526A0
	.word    0x000000E4          ; 021526A4
	.word    0x000000C9          ; 021526A8
	.word    0x0000009A          ; 021526AC
	.word    0x000000E5          ; 021526B0
	.word    0x000000CA          ; 021526B4
	.word    0x0000009B          ; 021526B8
	.word    0x000000E6          ; 021526BC
	.word    0x000000CB          ; 021526C0
	.word    0x0000009C          ; 021526C4
	.word    0x000000E7          ; 021526C8
	.word    0x000000CC          ; 021526CC
	.word    0x0000009D          ; 021526D0
	.word    0x000000E8          ; 021526D4
	.word    0x000000CD          ; 021526D8
	.word    0x0000009E          ; 021526DC
	.word    0x000000E9          ; 021526E0
	.word    0x000000CE          ; 021526E4
	.word    0x0000009F          ; 021526E8
	.word    0x000000EA          ; 021526EC
	.word    0x000000CF          ; 021526F0
	.word    0x000000A0          ; 021526F4
	.word    0x000000EB          ; 021526F8
	.word    0x000000D0          ; 021526FC
	.word    0x000000A1          ; 02152700
	.word    0x000000EC          ; 02152704
	.word    0x000000D1          ; 02152708
	.word    0x000000A2          ; 0215270C
	.word    0x000000ED          ; 02152710
	.word    0x000000D2          ; 02152714
	.word    0x000000A3          ; 02152718
	.word    0x000000EE          ; 0215271C
	.word    0x000000D3          ; 02152720
	.word    0x000000A4          ; 02152724
	.word    0x000000EF          ; 02152728
	.word    0x000000D4          ; 0215272C
	.word    0x000000A5          ; 02152730
	.word    0x000000F0          ; 02152734
	.word    0x000000D5          ; 02152738
	.word    0x000000A6          ; 0215273C
	.word    0x5F47422F          ; 02152740
	.word    0x5243534E          ; 02152744
	.word    0x4B41502E          ; 02152748
	.word    0x00000000          ; 0215274C
	.word    0x5F47422F          ; 02152750
	.word    0x5247434E          ; 02152754
	.word    0x4B41502E          ; 02152758
	.word    0x00000000          ; 0215275C
	.word    0x5F47422F          ; 02152760
	.word    0x524C434E          ; 02152764
	.word    0x4B41502E          ; 02152768
	.word    0x00000000          ; 0215276C
	.word    0x4E4F462F          ; 02152770
	.word    0x464E5F54          ; 02152774
	.word    0x502E5254          ; 02152778
	.word    0x00004B41          ; 0215277C
	; ptr to string "/NCG_MOVIE/MV0002.BIN"
	.word    0x02152788          ; 02152780
	; ptr to string "/NCG_MOVIE/MV0001.BIN"
	.word    0x021527A0          ; 02152784
	.word    0x47434E2F          ; 02152788
	.word    0x564F4D5F          ; 0215278C
	.word    0x4D2F4549          ; 02152790
	.word    0x30303056          ; 02152794
	.word    0x49422E32          ; 02152798
	.word    0x0000004E          ; 0215279C
	.word    0x47434E2F          ; 021527A0
	.word    0x564F4D5F          ; 021527A4
	.word    0x4D2F4549          ; 021527A8
	.word    0x30303056          ; 021527AC
	.word    0x49422E31          ; 021527B0
	.word    0x0000004E          ; 021527B4
	.word    0x00000000          ; 021527B8
	; func pointer -> Sub_0208B1A8
	.word    0x0208B1A8          ; 021527BC
	; func pointer -> Sub_0208B3D0
	.word    0x0208B3D0          ; 021527C0
	; func pointer -> Sub_0208B6B0
	.word    0x0208B6B0          ; 021527C4
	; func pointer -> Sub_0208B9F8
	.word    0x0208B9F8          ; 021527C8
	; func pointer -> Sub_0208BBDC
	.word    0x0208BBDC          ; 021527CC
	.word    0x00000000          ; 021527D0
	; func pointer -> Sub_0208B2A8
	.word    0x0208B2A8          ; 021527D4
	; func pointer -> Sub_0208B4F8
	.word    0x0208B4F8          ; 021527D8
	; func pointer -> Sub_0208B7D4
	.word    0x0208B7D4          ; 021527DC
	; func pointer -> Sub_0208BB54
	.word    0x0208BB54          ; 021527E0
	; func pointer -> Sub_0208BCAC
	.word    0x0208BCAC          ; 021527E4
	.word    0x00000000          ; 021527E8
	.word    0x00000001          ; 021527EC
	.word    0x00000002          ; 021527F0
	.word    0x00000003          ; 021527F4
	.word    0x0208CB68          ; 021527F8
	.word    0x0208CB34          ; 021527FC
	.word    0x0208CB00          ; 02152800
	.word    0x0208CACC          ; 02152804
	.word    0x0208CAA4          ; 02152808
	.word    0x0208CA7C          ; 0215280C
	.word    0x0208CA54          ; 02152810
	.word    0x0208CA2C          ; 02152814
	.word    0x0208CA04          ; 02152818
	.word    0x0208C9DC          ; 0215281C
	.word    0x0208C9C4          ; 02152820
	.word    0x0208C9A8          ; 02152824
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000010          ; 02152828
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000014          ; 0215282C
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000018          ; 02152830
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400001C          ; 02152834
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000012          ; 02152838
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000016          ; 0215283C
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400001A          ; 02152840
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400001E          ; 02152844
	; HW: Engine B display regs
	.word    0x04001010          ; 02152848
	; HW: Engine B display regs
	.word    0x04001014          ; 0215284C
	; HW: Engine B display regs
	.word    0x04001018          ; 02152850
	; HW: Engine B display regs
	.word    0x0400101C          ; 02152854
	; HW: Engine B display regs
	.word    0x04001012          ; 02152858
	; HW: Engine B display regs
	.word    0x04001016          ; 0215285C
	; HW: Engine B display regs
	.word    0x0400101A          ; 02152860
	; HW: Engine B display regs
	.word    0x0400101E          ; 02152864
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000040          ; 02152868
	; HW: Engine B display regs
	.word    0x04001040          ; 0215286C
	.word    0x5243535B          ; 02152870
	.word    0x3230254E          ; 02152874
	.word    0x00005D64          ; 02152878
	.word    0x47434E5B          ; 0215287C
	.word    0x32302544          ; 02152880
	.word    0x00005D64          ; 02152884
	.word    0x4C434E5B          ; 02152888
	.word    0x32302544          ; 0215288C
	.word    0x00005D64          ; 02152890
	.word    0x48814881          ; 02152894
	.word    0x48814881          ; 02152898
	.word    0x48814881          ; 0215289C
	.word    0x48814881          ; 021528A0
	.word    0x81488100          ; 021528A4
	.word    0x81488148          ; 021528A8
	.word    0x81488148          ; 021528AC
	.word    0x81488148          ; 021528B0
	.word    0x48810048          ; 021528B4
	.word    0x48814881          ; 021528B8
	.word    0x48814881          ; 021528BC
	.word    0x48814881          ; 021528C0
	.word    0x48814881          ; 021528C4
	.word    0x48814881          ; 021528C8
	.word    0x48814881          ; 021528CC
	.word    0x48814881          ; 021528D0
	.word    0x81004881          ; 021528D4
	.word    0x81488148          ; 021528D8
	.word    0x81488148          ; 021528DC
	.word    0x81488148          ; 021528E0
	.word    0x81488148          ; 021528E4
	.word    0x81488148          ; 021528E8
	.word    0x81488148          ; 021528EC
	.word    0x81488148          ; 021528F0
	.word    0x00488148          ; 021528F4
	.word    0x92817325          ; 021528F8
	.word    0x00000000          ; 021528FC
	.word    0x73259882          ; 02152900
	.word    0x00000000          ; 02152904
	.word    0x73259882          ; 02152908
	.word    0x00000000          ; 0215290C
	.word    0x73259882          ; 02152910
	.word    0x00000000          ; 02152914
	.word    0x92817325          ; 02152918
	.word    0x00000000          ; 0215291C
	.word    0x00004081          ; 02152920
	.word    0x73259882          ; 02152924
	.word    0x00000000          ; 02152928
	.word    0x73259882          ; 0215292C
	.word    0x00000000          ; 02152930
	.word    0x92817325          ; 02152934
	.word    0x00000000          ; 02152938
	.word    0x7C817C81          ; 0215293C
	.word    0x7C817C81          ; 02152940
	.word    0x00000000          ; 02152944
	.word    0x92817325          ; 02152948
	.word    0x00000000          ; 0215294C
	.word    0x48814881          ; 02152950
	.word    0x00004881          ; 02152954
	.word    0x48814881          ; 02152958
	.word    0x00004881          ; 0215295C
	; func pointer -> Display_02001FD0
	.word    0x02001FD0          ; 02152960
	; func pointer -> Display_02002024
	.word    0x02002024          ; 02152964
	; func pointer -> Display_02002078
	.word    0x02002078          ; 02152968
	; func pointer -> Display_02002170
	.word    0x02002170          ; 0215296C
	; func pointer -> Display_02002004
	.word    0x02002004          ; 02152970
	; func pointer -> Display_02002058
	.word    0x02002058          ; 02152974
	; func pointer -> Display_020020FC
	.word    0x020020FC          ; 02152978
	; func pointer -> Display_020021F4
	.word    0x020021F4          ; 0215297C
	.word    0x00004081          ; 02152980
	.word    0x4F824081          ; 02152984
	.word    0x73255E81          ; 02152988
	.word    0x00000000          ; 0215298C
	.word    0x4F824081          ; 02152990
	.word    0x40815E81          ; 02152994
	.word    0x00004F82          ; 02152998
	.word    0x5E817325          ; 0215299C
	.word    0x00007325          ; 021529A0
	.word    0x40814081          ; 021529A4
	.word    0x5E814F82          ; 021529A8
	.word    0x00007325          ; 021529AC
	.word    0x40814081          ; 021529B0
	.word    0x5E814F82          ; 021529B4
	.word    0x40814081          ; 021529B8
	.word    0x00004F82          ; 021529BC
	.word    0x5E817325          ; 021529C0
	.word    0x00007325          ; 021529C4
	.word    0x00090000          ; 021529C8
	.word    0x00010004          ; 021529CC
	.word    0x00040018          ; 021529D0
	.word    0x00000004          ; 021529D4
	.word    0x00000001          ; 021529D8
	.word    0x00090000          ; 021529DC
	.word    0x00010004          ; 021529E0
	.word    0x00040018          ; 021529E4
	.word    0x00000000          ; 021529E8
	.word    0x00000001          ; 021529EC
	.word    0x00070000          ; 021529F0
	.word    0x00010001          ; 021529F4
	.word    0x0008001E          ; 021529F8
	.word    0x00000000          ; 021529FC
	.word    0x00000001          ; 02152A00
	.word    0x00050000          ; 02152A04
	.word    0x00010001          ; 02152A08
	.word    0x0004001E          ; 02152A0C
	.word    0x00000000          ; 02152A10
	.word    0x00000001          ; 02152A14
	.word    0x000D0000          ; 02152A18
	.word    0x00010001          ; 02152A1C
	.word    0x0004001E          ; 02152A20
	.word    0x00000000          ; 02152A24
	.word    0x00000001          ; 02152A28
	.word    0x00000014          ; 02152A2C
	.word    0x00000000          ; 02152A30
	.word    0x00000000          ; 02152A34
	.word    0x00000000          ; 02152A38
	.word    0x00060020          ; 02152A3C
	.word    0x00000000          ; 02152A40
	.word    0x00060020          ; 02152A44
	.word    0x021529DC          ; 02152A48
	.word    0x0001FFFF          ; 02152A4C
	.word    0x00000000          ; 02152A50
	.word    0x00000011          ; 02152A54
	.word    0x00000000          ; 02152A58
	.word    0x00000000          ; 02152A5C
	.word    0x00340000          ; 02152A60
	.word    0x000A0020          ; 02152A64
	.word    0x00340000          ; 02152A68
	.word    0x000A0020          ; 02152A6C
	.word    0x021529F0          ; 02152A70
	.word    0x0001FFFF          ; 02152A74
	.word    0x00000000          ; 02152A78
	.word    0x00000014          ; 02152A7C
	.word    0xFFFFFFFF          ; 02152A80
	.word    0xFFFFFFFF          ; 02152A84
	.word    0x00070000          ; 02152A88
	.word    0x00040020          ; 02152A8C
	.word    0x000C0000          ; 02152A90
	.word    0x00040020          ; 02152A94
	.word    0x02152E58          ; 02152A98
	.word    0x0004FFFF          ; 02152A9C
	.word    0x00000000          ; 02152AA0
	.word    0x00000061          ; 02152AA4
	.word    0xFFFFFFFF          ; 02152AA8
	.word    0xFFFFFFFF          ; 02152AAC
	.word    0x00000000          ; 02152AB0
	.word    0x00020020          ; 02152AB4
	.word    0x00030000          ; 02152AB8
	.word    0x00020020          ; 02152ABC
	.word    0x02152FD4          ; 02152AC0
	.word    0x0003FFFF          ; 02152AC4
	.word    0x00000003          ; 02152AC8
	.word    0x00000014          ; 02152ACC
	.word    0x00000000          ; 02152AD0
	.word    0x00000000          ; 02152AD4
	.word    0x00000000          ; 02152AD8
	.word    0x00060020          ; 02152ADC
	.word    0x00000000          ; 02152AE0
	.word    0x00060020          ; 02152AE4
	.word    0x021529C8          ; 02152AE8
	.word    0x0001FFFF          ; 02152AEC
	.word    0x00000000          ; 02152AF0
	.word    0x00000061          ; 02152AF4
	.word    0xFFFFFFFF          ; 02152AF8
	.word    0xFFFFFFFF          ; 02152AFC
	.word    0x00000000          ; 02152B00
	.word    0x00020020          ; 02152B04
	.word    0x00030000          ; 02152B08
	.word    0x00020020          ; 02152B0C
	.word    0x02152FD4          ; 02152B10
	.word    0x0005FFFF          ; 02152B14
	.word    0x00000001          ; 02152B18
	.word    0x00000014          ; 02152B1C
	.word    0x00000000          ; 02152B20
	.word    0x00060020          ; 02152B24
	.word    0x00070000          ; 02152B28
	.word    0x00040020          ; 02152B2C
	.word    0x000C0000          ; 02152B30
	.word    0x00040020          ; 02152B34
	.word    0x02152C68          ; 02152B38
	.word    0x00020000          ; 02152B3C
	.word    0x00000001          ; 02152B40
	.word    0x00000061          ; 02152B44
	.word    0xFFFFFFFF          ; 02152B48
	.word    0xFFFFFFFF          ; 02152B4C
	.word    0x00000000          ; 02152B50
	.word    0x00020020          ; 02152B54
	.word    0x00030000          ; 02152B58
	.word    0x00020020          ; 02152B5C
	.word    0x02152FD4          ; 02152B60
	.word    0x0006FFFF          ; 02152B64
	.word    0x00000000          ; 02152B68
	.word    0x00000014          ; 02152B6C
	.word    0x00000000          ; 02152B70
	.word    0x00060020          ; 02152B74
	.word    0x00070000          ; 02152B78
	.word    0x00040020          ; 02152B7C
	.word    0x000C0000          ; 02152B80
	.word    0x00040020          ; 02152B84
	.word    0x02152D1C          ; 02152B88
	.word    0x00020000          ; 02152B8C
	.word    0x00000001          ; 02152B90
	.word    0x00000061          ; 02152B94
	.word    0xFFFFFFFF          ; 02152B98
	.word    0xFFFFFFFF          ; 02152B9C
	.word    0x00000000          ; 02152BA0
	.word    0x00020020          ; 02152BA4
	.word    0x00030000          ; 02152BA8
	.word    0x00020020          ; 02152BAC
	.word    0x02152FD4          ; 02152BB0
	.word    0x0004FFFF          ; 02152BB4
	.word    0x00000002          ; 02152BB8
	.word    0x00000014          ; 02152BBC
	.word    0xFFFFFFFF          ; 02152BC0
	.word    0xFFFFFFFF          ; 02152BC4
	.word    0x00000000          ; 02152BC8
	.word    0x00060020          ; 02152BCC
	.word    0x00110000          ; 02152BD0
	.word    0x00060020          ; 02152BD4
	.word    0x02152A04          ; 02152BD8
	.word    0x0002FFFF          ; 02152BDC
	.word    0x00000000          ; 02152BE0
	.word    0x00000011          ; 02152BE4
	.word    0x00000000          ; 02152BE8
	.word    0x00000000          ; 02152BEC
	.word    0x00000020          ; 02152BF0
	.word    0x00120020          ; 02152BF4
	.word    0x00000020          ; 02152BF8
	.word    0x00120020          ; 02152BFC
	.word    0x021529F0          ; 02152C00
	.word    0x0001FFFF          ; 02152C04
	.word    0x00000000          ; 02152C08
	.word    0x00000014          ; 02152C0C
	.word    0xFFFFFFFF          ; 02152C10
	.word    0xFFFFFFFF          ; 02152C14
	.word    0x00000000          ; 02152C18
	.word    0x00060020          ; 02152C1C
	.word    0x00110000          ; 02152C20
	.word    0x00060020          ; 02152C24
	.word    0x02152CA4          ; 02152C28
	.word    0x0003FFFF          ; 02152C2C
	.word    0x00000000          ; 02152C30
	.word    0x02152ACC          ; 02152C34
	.word    0x02152A2C          ; 02152C38
	.word    0x02152A54          ; 02152C3C
	.word    0x02152BE4          ; 02152C40
	.word    0x02152B6C          ; 02152C44
	.word    0x02152B1C          ; 02152C48
	.word    0x02152BBC          ; 02152C4C
	.word    0x02152C0C          ; 02152C50
	.word    0x02152A7C          ; 02152C54
	.word    0x02152AA4          ; 02152C58
	.word    0x02152B94          ; 02152C5C
	.word    0x02152AF4          ; 02152C60
	.word    0x02152B44          ; 02152C64
	.word    0x00030000          ; 02152C68
	.word    0x00010001          ; 02152C6C
	.word    0x0004001E          ; 02152C70
	.word    0x00000004          ; 02152C74
	.word    0x00000003          ; 02152C78
	.word    0x000B0000          ; 02152C7C
	.word    0x00010001          ; 02152C80
	.word    0x0002001E          ; 02152C84
	.word    0x00000000          ; 02152C88
	.word    0x00000001          ; 02152C8C
	.word    0x00100000          ; 02152C90
	.word    0x00010001          ; 02152C94
	.word    0x0002001E          ; 02152C98
	.word    0x00000000          ; 02152C9C
	.word    0x00000001          ; 02152CA0
	.word    0x00020000          ; 02152CA4
	.word    0x00010001          ; 02152CA8
	.word    0x0004001E          ; 02152CAC
	.word    0x00000000          ; 02152CB0
	.word    0x00000001          ; 02152CB4
	.word    0x00090000          ; 02152CB8
	.word    0x00010001          ; 02152CBC
	.word    0x0004001E          ; 02152CC0
	.word    0x00000000          ; 02152CC4
	.word    0x00000001          ; 02152CC8
	.word    0x00100000          ; 02152CCC
	.word    0x00010001          ; 02152CD0
	.word    0x0004001E          ; 02152CD4
	.word    0x00000000          ; 02152CD8
	.word    0x00000001          ; 02152CDC
	.word    0x00080004          ; 02152CE0
	.word    0x00010001          ; 02152CE4
	.word    0x00020016          ; 02152CE8
	.word    0x00000000          ; 02152CEC
	.word    0xFFFFFFFF          ; 02152CF0
	.word    0x000B0004          ; 02152CF4
	.word    0x00000001          ; 02152CF8
	.word    0x00020016          ; 02152CFC
	.word    0x00000000          ; 02152D00
	.word    0xFFFFFFFF          ; 02152D04
	.word    0x000D0004          ; 02152D08
	.word    0x00000001          ; 02152D0C
	.word    0x00020016          ; 02152D10
	.word    0x00000000          ; 02152D14
	.word    0xFFFFFFFF          ; 02152D18
	.word    0x00030000          ; 02152D1C
	.word    0x00010001          ; 02152D20
	.word    0x0004001E          ; 02152D24
	.word    0x00000000          ; 02152D28
	.word    0x00000001          ; 02152D2C
	.word    0x000B0000          ; 02152D30
	.word    0x00010001          ; 02152D34
	.word    0x0002001E          ; 02152D38
	.word    0x00000000          ; 02152D3C
	.word    0x00000001          ; 02152D40
	.word    0x00100000          ; 02152D44
	.word    0x00010001          ; 02152D48
	.word    0x0002001E          ; 02152D4C
	.word    0x00000000          ; 02152D50
	.word    0x00000001          ; 02152D54
	.word    0x00000035          ; 02152D58
	.word    0x00120000          ; 02152D5C
	.word    0x00030018          ; 02152D60
	.word    0x00150000          ; 02152D64
	.word    0x00020018          ; 02152D68
	.word    0x00170000          ; 02152D6C
	.word    0x00020018          ; 02152D70
	.word    0x00190000          ; 02152D74
	.word    0x00020018          ; 02152D78
	.word    0x001B0000          ; 02152D7C
	.word    0x00030018          ; 02152D80
	.word    0x00000000          ; 02152D84
	.word    0x00000000          ; 02152D88
	.word    0x02152EF8          ; 02152D8C
	.word    0x00040000          ; 02152D90
	.word    0x00000001          ; 02152D94
	.word    0x00000035          ; 02152D98
	.word    0x001E0000          ; 02152D9C
	.word    0x00030018          ; 02152DA0
	.word    0x00210000          ; 02152DA4
	.word    0x00020018          ; 02152DA8
	.word    0x00230000          ; 02152DAC
	.word    0x00020018          ; 02152DB0
	.word    0x00250000          ; 02152DB4
	.word    0x00020018          ; 02152DB8
	.word    0x00270000          ; 02152DBC
	.word    0x00020018          ; 02152DC0
	.word    0x00290000          ; 02152DC4
	.word    0x00030018          ; 02152DC8
	.word    0x02152F5C          ; 02152DCC
	.word    0x00050000          ; 02152DD0
	.word    0x00000001          ; 02152DD4
	.word    0x00000035          ; 02152DD8
	.word    0x00000000          ; 02152DDC
	.word    0x00030018          ; 02152DE0
	.word    0x00030000          ; 02152DE4
	.word    0x00020018          ; 02152DE8
	.word    0x00050000          ; 02152DEC
	.word    0x00030018          ; 02152DF0
	.word    0x00000000          ; 02152DF4
	.word    0x00000000          ; 02152DF8
	.word    0x00000000          ; 02152DFC
	.word    0x00000000          ; 02152E00
	.word    0x00000000          ; 02152E04
	.word    0x00000000          ; 02152E08
	.word    0x02152CE0          ; 02152E0C
	.word    0x00020000          ; 02152E10
	.word    0x00000001          ; 02152E14
	.word    0x00000035          ; 02152E18
	.word    0x00080000          ; 02152E1C
	.word    0x00030018          ; 02152E20
	.word    0x000B0000          ; 02152E24
	.word    0x00020018          ; 02152E28
	.word    0x000D0000          ; 02152E2C
	.word    0x00020018          ; 02152E30
	.word    0x000F0000          ; 02152E34
	.word    0x00030018          ; 02152E38
	.word    0x00000000          ; 02152E3C
	.word    0x00000000          ; 02152E40
	.word    0x00000000          ; 02152E44
	.word    0x00000000          ; 02152E48
	.word    0x02152EA8          ; 02152E4C
	.word    0x00030000          ; 02152E50
	.word    0x00000001          ; 02152E54
	.word    0x00020000          ; 02152E58
	.word    0x00010001          ; 02152E5C
	.word    0x0002001E          ; 02152E60
	.word    0x00000000          ; 02152E64
	.word    0x00000001          ; 02152E68
	.word    0x00070000          ; 02152E6C
	.word    0x00010001          ; 02152E70
	.word    0x0002001E          ; 02152E74
	.word    0x00000000          ; 02152E78
	.word    0x00000001          ; 02152E7C
	.word    0x000C0000          ; 02152E80
	.word    0x00010001          ; 02152E84
	.word    0x0002001E          ; 02152E88
	.word    0x00000000          ; 02152E8C
	.word    0x00000001          ; 02152E90
	.word    0x00110000          ; 02152E94
	.word    0x00010001          ; 02152E98
	.word    0x0002001E          ; 02152E9C
	.word    0x00000000          ; 02152EA0
	.word    0x00000001          ; 02152EA4
	.word    0x00080004          ; 02152EA8
	.word    0x00010001          ; 02152EAC
	.word    0x00020016          ; 02152EB0
	.word    0x00000000          ; 02152EB4
	.word    0xFFFFFFFF          ; 02152EB8
	.word    0x000B0004          ; 02152EBC
	.word    0x00000001          ; 02152EC0
	.word    0x00020016          ; 02152EC4
	.word    0x00000000          ; 02152EC8
	.word    0xFFFFFFFF          ; 02152ECC
	.word    0x000D0004          ; 02152ED0
	.word    0x00000001          ; 02152ED4
	.word    0x00020016          ; 02152ED8
	.word    0x00000000          ; 02152EDC
	.word    0xFFFFFFFF          ; 02152EE0
	.word    0x000F0004          ; 02152EE4
	.word    0x00000001          ; 02152EE8
	.word    0x00020016          ; 02152EEC
	.word    0x00000000          ; 02152EF0
	.word    0xFFFFFFFF          ; 02152EF4
	.word    0x00080004          ; 02152EF8
	.word    0x00010001          ; 02152EFC
	.word    0x00020016          ; 02152F00
	.word    0x00000000          ; 02152F04
	.word    0xFFFFFFFF          ; 02152F08
	.word    0x000B0004          ; 02152F0C
	.word    0x00000001          ; 02152F10
	.word    0x00020016          ; 02152F14
	.word    0x00000000          ; 02152F18
	.word    0xFFFFFFFF          ; 02152F1C
	.word    0x000D0004          ; 02152F20
	.word    0x00000001          ; 02152F24
	.word    0x00020016          ; 02152F28
	.word    0x00000000          ; 02152F2C
	.word    0xFFFFFFFF          ; 02152F30
	.word    0x000F0004          ; 02152F34
	.word    0x00000001          ; 02152F38
	.word    0x00020016          ; 02152F3C
	.word    0x00000000          ; 02152F40
	.word    0xFFFFFFFF          ; 02152F44
	.word    0x00110004          ; 02152F48
	.word    0x00000001          ; 02152F4C
	.word    0x00020016          ; 02152F50
	.word    0x00000000          ; 02152F54
	.word    0xFFFFFFFF          ; 02152F58
	.word    0x00060004          ; 02152F5C
	.word    0x00010001          ; 02152F60
	.word    0x00020016          ; 02152F64
	.word    0x00000000          ; 02152F68
	.word    0xFFFFFFFF          ; 02152F6C
	.word    0x00090004          ; 02152F70
	.word    0x00000001          ; 02152F74
	.word    0x00020016          ; 02152F78
	.word    0x00000000          ; 02152F7C
	.word    0xFFFFFFFF          ; 02152F80
	.word    0x000B0004          ; 02152F84
	.word    0x00000001          ; 02152F88
	.word    0x00020016          ; 02152F8C
	.word    0x00000000          ; 02152F90
	.word    0xFFFFFFFF          ; 02152F94
	.word    0x000D0004          ; 02152F98
	.word    0x00000001          ; 02152F9C
	.word    0x00020016          ; 02152FA0
	.word    0x00000000          ; 02152FA4
	.word    0xFFFFFFFF          ; 02152FA8
	.word    0x000F0004          ; 02152FAC
	.word    0x00000001          ; 02152FB0
	.word    0x00020016          ; 02152FB4
	.word    0x00000000          ; 02152FB8
	.word    0xFFFFFFFF          ; 02152FBC
	.word    0x00110004          ; 02152FC0
	.word    0x00000001          ; 02152FC4
	.word    0x00020016          ; 02152FC8
	.word    0x00000000          ; 02152FCC
	.word    0xFFFFFFFF          ; 02152FD0
	.word    0x000C0000          ; 02152FD4
	.word    0x00000001          ; 02152FD8
	.word    0x0002001E          ; 02152FDC
	.word    0x00000006          ; 02152FE0
	.word    0x00000006          ; 02152FE4
	.word    0x000E0000          ; 02152FE8
	.word    0x00000001          ; 02152FEC
	.word    0x0002001E          ; 02152FF0
	.word    0x00000006          ; 02152FF4
	.word    0x00000006          ; 02152FF8
	.word    0x00100000          ; 02152FFC
	.word    0x00000001          ; 02153000
	.word    0x0002001E          ; 02153004
	.word    0x00000006          ; 02153008
	.word    0x00000006          ; 0215300C
	.word    0x00120000          ; 02153010
	.word    0x00000001          ; 02153014
	.word    0x0002001E          ; 02153018
	.word    0x00000006          ; 0215301C
	.word    0x00000006          ; 02153020
	.word    0x00140000          ; 02153024
	.word    0x00000001          ; 02153028
	.word    0x0002001E          ; 0215302C
	.word    0x00000006          ; 02153030
	.word    0x00000006          ; 02153034
	.word    0x00160000          ; 02153038
	.word    0x00000001          ; 0215303C
	.word    0x0002001E          ; 02153040
	.word    0x00000006          ; 02153044
	.word    0x00000006          ; 02153048
	; ptr to string "DM3_000"
	.word    0x02153050          ; 0215304C
	.word    0x5F334D44          ; 02153050
	.word    0x00303030          ; 02153054
	.word    0x0000FFFF          ; 02153058
	; func pointer -> Sub_0209DF58
	.word    0x0209DF58          ; 0215305C
	.word    0x106F106E          ; 02153060
	.word    0x10711070          ; 02153064
	.word    0x00970000          ; 02153068
	.word    0x01C5012E          ; 0215306C
	.word    0x02F3025C          ; 02153070
	; func pointer -> ScriptOp000Exit
	.word    0x0209D3C4          ; 02153074
	; func pointer -> ScriptOp001Jump
	.word    0x0209D440          ; 02153078
	; func pointer -> ScriptOp002Branch2
	.word    0x0209D458          ; 0215307C
	; func pointer -> ScriptOp003Branch3
	.word    0x0209D470          ; 02153080
	; func pointer -> ScriptOp004Branch4
	.word    0x0209D488          ; 02153084
	; func pointer -> ScriptOp005Branch5
	.word    0x0209D4BC          ; 02153088
	; func pointer -> ScriptOp006Call
	.word    0x0209D4D4          ; 0215308C
	; func pointer -> ScriptOp007Ret
	.word    0x0209D4F4          ; 02153090
	; func pointer -> ScriptOp008Spawn
	.word    0x0209D524          ; 02153094
	; func pointer -> ScriptOp009
	.word    0x0209D548          ; 02153098
	; func pointer -> ScriptOp010Goto
	.word    0x0209D56C          ; 0215309C
	; func pointer -> ScriptOp011WaitFrames
	.word    0x0209D3EC          ; 021530A0
	; func pointer -> ScriptOp012
	.word    0x0209D584          ; 021530A4
	; func pointer -> ScriptOp013
	.word    0x0209D5B8          ; 021530A8
	; func pointer -> ScriptOp014
	.word    0x0209D690          ; 021530AC
	; func pointer -> ScriptOp015
	.word    0x0209D70C          ; 021530B0
	; func pointer -> ScriptOp016
	.word    0x0209D730          ; 021530B4
	; func pointer -> ScriptOp017
	.word    0x0209D754          ; 021530B8
	; func pointer -> ScriptOp018
	.word    0x0209D780          ; 021530BC
	; func pointer -> ScriptOp019
	.word    0x0209D7AC          ; 021530C0
	; func pointer -> ScriptOp020
	.word    0x0209D7D0          ; 021530C4
	; func pointer -> ScriptOp021IfVarGoto
	.word    0x0209D80C          ; 021530C8
	; func pointer -> ScriptOp022SpawnSlot
	.word    0x0209D908          ; 021530CC
	; func pointer -> ScriptOp023SpawnFileSlot
	.word    0x0209D974          ; 021530D0
	; func pointer -> ScriptOp024
	.word    0x0209D9E8          ; 021530D4
	; func pointer -> ScriptOp025
	.word    0x0209DA08          ; 021530D8
	; func pointer -> ScriptOp026
	.word    0x0209DA28          ; 021530DC
	; func pointer -> ScriptOp027
	.word    0x0209DA94          ; 021530E0
	; func pointer -> ScriptOp028
	.word    0x0209DB08          ; 021530E4
	; func pointer -> ScriptOp029
	.word    0x0209DB34          ; 021530E8
	.word    0x0209DB6C          ; 021530EC
	.word    0x0209DB70          ; 021530F0
	; func pointer -> ScriptOp032ModeChange
	.word    0x0209DB74          ; 021530F4
	; func pointer -> ScriptOp033
	.word    0x0209DB90          ; 021530F8
	; func pointer -> ScriptOp034
	.word    0x0209DBB4          ; 021530FC
	; func pointer -> ScriptOp035
	.word    0x0209DBF8          ; 02153100
	; func pointer -> ScriptOp036
	.word    0x0209DC08          ; 02153104
	; func pointer -> ScriptOp037
	.word    0x0209DC3C          ; 02153108
	.word    0x0209DC4C          ; 0215310C
	.word    0x0209DC58          ; 02153110
	; func pointer -> Sub_0209DC64
	.word    0x0209DC64          ; 02153114
	; func pointer -> ScriptOp041
	.word    0x0209DC74          ; 02153118
	; func pointer -> ScriptOp042
	.word    0x0209DCE0          ; 0215311C
	; func pointer -> ScriptOp043SoundPlay
	.word    0x0209DD0C          ; 02153120
	; func pointer -> ScriptOp044SoundWait
	.word    0x0209DD50          ; 02153124
	; func pointer -> ScriptOp045FlagSet
	.word    0x0209DD80          ; 02153128
	; func pointer -> ScriptOp046FlagClear
	.word    0x0209DD90          ; 0215312C
	; func pointer -> ScriptOp047FlagGoto
	.word    0x0209DDE0          ; 02153130
	; func pointer -> ScriptOp048FlagsAllGoto
	.word    0x0209DE20          ; 02153134
	; func pointer -> ScriptOp049FlagsAnyGoto
	.word    0x0209DE7C          ; 02153138
	; func pointer -> ScriptOp050
	.word    0x0209DEE4          ; 0215313C
	; func pointer -> ScriptOp051ObjDestroy
	.word    0x0209E018          ; 02153140
	; func pointer -> ScriptOp052
	.word    0x0209E0C4          ; 02153144
	; func pointer -> ScriptOp053ActorSpawn
	.word    0x0209E1E4          ; 02153148
	; func pointer -> ScriptOp054
	.word    0x0209E3A8          ; 0215314C
	; func pointer -> Sub_0209E60C
	.word    0x0209E60C          ; 02153150
	; func pointer -> ScriptOp056RunHandler
	.word    0x0209E624          ; 02153154
	; func pointer -> ScriptOp057
	.word    0x0209E5C0          ; 02153158
	.word    0x0209E5F8          ; 0215315C
	; func pointer -> ScriptOp059ObjCreate
	.word    0x0209E660          ; 02153160
	; func pointer -> ScriptOp060
	.word    0x0209E814          ; 02153164
	; func pointer -> ScriptOp061
	.word    0x0209E84C          ; 02153168
	; func pointer -> ScriptOp062ObjSetPosition
	.word    0x0209E884          ; 0215316C
	; func pointer -> ScriptOp063
	.word    0x0209E8B8          ; 02153170
	; func pointer -> ScriptOp064
	.word    0x0209E930          ; 02153174
	; func pointer -> ScriptOp065
	.word    0x0209E8F8          ; 02153178
	; func pointer -> ScriptOp066ObjFlagsSet
	.word    0x0209EAD0          ; 0215317C
	; func pointer -> ScriptOp067ObjFlagsClear
	.word    0x0209EAF8          ; 02153180
	; func pointer -> ScriptOp068Draw
	.word    0x0209EB64          ; 02153184
	; func pointer -> ScriptOp069
	.word    0x0209ECE4          ; 02153188
	; func pointer -> ScriptOp070Warp
	.word    0x0209ED88          ; 0215318C
	; func pointer -> Sub_0209EE90
	.word    0x0209EE90          ; 02153190
	; func pointer -> ScriptOp072CameraSet
	.word    0x0209EEAC          ; 02153194
	; func pointer -> ScriptOp073WaitCamera
	.word    0x0209EFBC          ; 02153198
	; func pointer -> ScriptOp074CameraLookAt
	.word    0x0209EEE0          ; 0215319C
	; func pointer -> ScriptOp075
	.word    0x0209EFE8          ; 021531A0
	; func pointer -> ScriptOp076ActorMoveRel
	.word    0x0209F10C          ; 021531A4
	; func pointer -> ScriptOp077ActorPlace
	.word    0x0209F1B4          ; 021531A8
	; func pointer -> ScriptOp078WaitActorIdle
	.word    0x0209F224          ; 021531AC
	; func pointer -> ScriptOp079ActorSetFrame
	.word    0x0209F278          ; 021531B0
	; func pointer -> ScriptOp080
	.word    0x0209F2BC          ; 021531B4
	; func pointer -> ScriptOp081
	.word    0x0209F2F8          ; 021531B8
	; func pointer -> ScriptOp082
	.word    0x0209F320          ; 021531BC
	; func pointer -> Sub_0209E38C
	.word    0x0209E38C          ; 021531C0
	; func pointer -> ScriptOp084
	.word    0x0209F408          ; 021531C4
	; func pointer -> ScriptOp085
	.word    0x0209F424          ; 021531C8
	; func pointer -> ScriptOp086ScreenFade
	.word    0x0209F484          ; 021531CC
	; func pointer -> ScriptOp087WaitFade
	.word    0x0209F50C          ; 021531D0
	; func pointer -> ScriptOp088
	.word    0x0209F538          ; 021531D4
	; func pointer -> ScriptOp089Draw
	.word    0x0209EBF8          ; 021531D8
	; func pointer -> ScriptOp090TextboxOpen
	.word    0x0209F604          ; 021531DC
	; func pointer -> Sub_0209F984
	.word    0x0209F984          ; 021531E0
	; func pointer -> ScriptOp092TextboxClose
	.word    0x0209F9A4          ; 021531E4
	; func pointer -> ScriptOp093Say
	.word    0x0209FCAC          ; 021531E8
	; func pointer -> ScriptOp094
	.word    0x020A029C          ; 021531EC
	; func pointer -> ScriptOp095
	.word    0x020A0330          ; 021531F0
	; func pointer -> ScriptOp096EncounterStart
	.word    0x020A0360          ; 021531F4
	; func pointer -> ScriptOp097
	.word    0x020A0D00          ; 021531F8
	; func pointer -> ScriptOp098
	.word    0x020A0D18          ; 021531FC
	; func pointer -> ScriptOp099StageTrigger
	.word    0x020A0D2C          ; 02153200
	; func pointer -> ScriptOp100
	.word    0x0209E7EC          ; 02153204
	; func pointer -> ScriptOp101
	.word    0x020A0BA0          ; 02153208
	; func pointer -> ScriptOp102
	.word    0x020A0C20          ; 0215320C
	; func pointer -> Sub_020A0CAC
	.word    0x020A0CAC          ; 02153210
	; func pointer -> Sub_020A0CC8
	.word    0x020A0CC8          ; 02153214
	; func pointer -> Sub_020A0CE4
	.word    0x020A0CE4          ; 02153218
	; func pointer -> ScriptOp106
	.word    0x020A0E2C          ; 0215321C
	; func pointer -> ScriptOp107
	.word    0x0209ECC4          ; 02153220
	; func pointer -> ScriptOp108
	.word    0x0209ECD4          ; 02153224
	; func pointer -> ScriptOp109SpawnTask
	.word    0x020A0E74          ; 02153228
	; func pointer -> ScriptOp110MsgSetup
	.word    0x020A1108          ; 0215322C
	; func pointer -> ScriptOp111Touch
	.word    0x020A12CC          ; 02153230
	; func pointer -> ScriptOp112Touch
	.word    0x020A13BC          ; 02153234
	; func pointer -> ScriptOp113
	.word    0x020A1480          ; 02153238
	; func pointer -> ScriptOp114ActorSetPose
	.word    0x020A14E0          ; 0215323C
	; func pointer -> ScriptOp115
	.word    0x020A1514          ; 02153240
	; func pointer -> ScriptOp116SpawnTask
	.word    0x020A17DC          ; 02153244
	; func pointer -> ScriptOp117
	.word    0x020A1B20          ; 02153248
	; func pointer -> Sub_020A1B10
	.word    0x020A1B10          ; 0215324C
	; func pointer -> ScriptOp119SpawnTask
	.word    0x020A15D4          ; 02153250
	; func pointer -> ScriptOp120SpawnTask
	.word    0x020A1B30          ; 02153254
	; func pointer -> ScriptOp121GiveItem
	.word    0x020A1E0C          ; 02153258
	; func pointer -> ScriptOp122
	.word    0x020A1E54          ; 0215325C
	; func pointer -> ScriptOp123
	.word    0x020A1E74          ; 02153260
	; func pointer -> ScriptOp124
	.word    0x020A1E94          ; 02153264
	; func pointer -> ScriptOp125PartyActorsPlace
	.word    0x020A1F88          ; 02153268
	.word    0x020A1F78          ; 0215326C
	; func pointer -> ScriptOp127ActorMoveToPart
	.word    0x0209F03C          ; 02153270
	; func pointer -> ScriptOp128ObjCreate
	.word    0x0209E71C          ; 02153274
	.word    0x020A1FD4          ; 02153278
	; func pointer -> ScriptOp130
	.word    0x020A2234          ; 0215327C
	; func pointer -> ScriptOp131
	.word    0x020A2548          ; 02153280
	; func pointer -> ScriptOp132
	.word    0x020A2588          ; 02153284
	; func pointer -> ScriptOp133
	.word    0x020A2680          ; 02153288
	; func pointer -> ScriptOp134ActorShow
	.word    0x020A2D84          ; 0215328C
	; func pointer -> ScriptOp135
	.word    0x0209ED58          ; 02153290
	; func pointer -> ScriptOp136
	.word    0x020A2DB0          ; 02153294
	; func pointer -> ScriptOp137NameSlot
	.word    0x020A2E30          ; 02153298
	; func pointer -> ScriptOp138
	.word    0x020A2EBC          ; 0215329C
	; func pointer -> ScriptOp139
	.word    0x020A2EF0          ; 021532A0
	; func pointer -> ScriptOp140SpawnTask
	.word    0x020A2F14          ; 021532A4
	; func pointer -> ScriptOp141
	.word    0x020A31DC          ; 021532A8
	.word    0x020A3214          ; 021532AC
	; func pointer -> ScriptOp143GiveDigimon
	.word    0x020A3234          ; 021532B0
	; func pointer -> ScriptOp144
	.word    0x020A330C          ; 021532B4
	; func pointer -> Sub_020A3274
	.word    0x020A3274          ; 021532B8
	; func pointer -> ScriptOp146
	.word    0x020A3C04          ; 021532BC
	; func pointer -> ScriptOp147
	.word    0x020A3DE8          ; 021532C0
	; func pointer -> ScriptOp148
	.word    0x020A3E08          ; 021532C4
	; func pointer -> ScriptOp149
	.word    0x020A3E78          ; 021532C8
	; func pointer -> ScriptOp150
	.word    0x020A0348          ; 021532CC
	; func pointer -> ScriptOp151
	.word    0x020A1FE4          ; 021532D0
	; func pointer -> ScriptOp152
	.word    0x020A205C          ; 021532D4
	; func pointer -> ScriptOp153
	.word    0x020A2170          ; 021532D8
	; func pointer -> ScriptOp154
	.word    0x020A3F3C          ; 021532DC
	; func pointer -> ScriptOp155
	.word    0x020A3F80          ; 021532E0
	.word    0x020A410C          ; 021532E4
	; func pointer -> ScriptOp157
	.word    0x020A4134          ; 021532E8
	.word    0x020A4170          ; 021532EC
	; func pointer -> ScriptOp159
	.word    0x020A4180          ; 021532F0
	; func pointer -> ScriptOp160
	.word    0x020A4210          ; 021532F4
	; func pointer -> ScriptOp161
	.word    0x020A4248          ; 021532F8
	.word    0x020A4270          ; 021532FC
	.word    0x020A487C          ; 02153300
	.word    0x020A4884          ; 02153304
	.word    0x020A488C          ; 02153308
	.word    0x020A4890          ; 0215330C
	; func pointer -> ScriptOp167
	.word    0x0209EF4C          ; 02153310
	.word    0x020A4888          ; 02153314
	; func pointer -> ScriptOp169
	.word    0x020A28DC          ; 02153318
	; func pointer -> ScriptOp170
	.word    0x020A2914          ; 0215331C
	; func pointer -> ScriptOp171FlagTest
	.word    0x020A2934          ; 02153320
	; func pointer -> ScriptOp172
	.word    0x020A2A18          ; 02153324
	; func pointer -> ScriptOp173
	.word    0x020A2C24          ; 02153328
	; func pointer -> ScriptOp174
	.word    0x020A2BF4          ; 0215332C
	; func pointer -> ScriptOp175
	.word    0x020A2C48          ; 02153330
	; func pointer -> ScriptOp176
	.word    0x020A2CE4          ; 02153334
	; func pointer -> ScriptOp177
	.word    0x0209F358          ; 02153338
	; func pointer -> ScriptOp178
	.word    0x0209F384          ; 0215333C
	; func pointer -> ScriptOp179
	.word    0x0209F3CC          ; 02153340
	.word    0x020A4880          ; 02153344
	; func pointer -> ScriptOp181
	.word    0x020A3530          ; 02153348
	; func pointer -> ScriptOp182
	.word    0x020A427C          ; 0215334C
	; func pointer -> ScriptOp183
	.word    0x020A3E28          ; 02153350
	.word    0x020A4878          ; 02153354
	; func pointer -> ScriptOp185
	.word    0x020A20E4          ; 02153358
	; func pointer -> ScriptOp186ObjCreate
	.word    0x020A433C          ; 0215335C
	; func pointer -> ScriptOp187
	.word    0x020A4414          ; 02153360
	; func pointer -> ScriptOp188
	.word    0x020A4568          ; 02153364
	; func pointer -> ScriptOp189
	.word    0x020A45C4          ; 02153368
	.word    0x020A4894          ; 0215336C
	; func pointer -> ScriptOp191
	.word    0x0209EB20          ; 02153370
	; func pointer -> ScriptOp192FlagTest
	.word    0x0209DDA0          ; 02153374
	; func pointer -> ScriptOp193
	.word    0x020A4710          ; 02153378
	; func pointer -> ScriptOp194
	.word    0x020A47A8          ; 0215337C
	; func pointer -> ScriptOp195
	.word    0x020A47E4          ; 02153380
	; func pointer -> ScriptOp196
	.word    0x0209F5C0          ; 02153384
	; func pointer -> ScriptOp197
	.word    0x020A42D8          ; 02153388
	; func pointer -> ScriptOp198
	.word    0x020A4688          ; 0215338C
	.word    0x5243532F          ; 02153390
	.word    0x5F545049          ; 02153394
	.word    0x41544144          ; 02153398
	.word    0x4D4F525F          ; 0215339C
	.word    0x4B41502E          ; 021533A0
	.word    0x00000000          ; 021533A4
	.word    0x5243532F          ; 021533A8
	.word    0x5F545049          ; 021533AC
	.word    0x41544144          ; 021533B0
	.word    0x4D4F525F          ; 021533B4
	.word    0x4B41502E          ; 021533B8
	.word    0x00000000          ; 021533BC
	.word    0x5243532F          ; 021533C0
	.word    0x5F545049          ; 021533C4
	.word    0x41544144          ; 021533C8
	.word    0x4D4F525F          ; 021533CC
	.word    0x4B41502E          ; 021533D0
	.word    0x00000000          ; 021533D4
	.word    0x0000003C          ; 021533D8
	.word    0x00000011          ; 021533DC
	.word    0x00000000          ; 021533E0
	.word    0x00000000          ; 021533E4
	.word    0x00090020          ; 021533E8
	.word    0x00060015          ; 021533EC
	.word    0x0002000A          ; 021533F0
	.word    0x00010001          ; 021533F4
	.word    0x00040019          ; 021533F8
	.word    0x000800D6          ; 021533FC
	.word    0x00000007          ; 02153400
	.word    0x00000011          ; 02153404
	.word    0x000F0000          ; 02153408
	.word    0x00000000          ; 0215340C
	.word    0x00090020          ; 02153410
	.word    0x00060015          ; 02153414
	.word    0x0002000A          ; 02153418
	.word    0x00010001          ; 0215341C
	.word    0x00040019          ; 02153420
	.word    0x000800D6          ; 02153424
	.word    0x00000007          ; 02153428
	.word    0x00000011          ; 0215342C
	.word    0x00000000          ; 02153430
	.word    0x00090000          ; 02153434
	.word    0x00090020          ; 02153438
	.word    0x00060001          ; 0215343C
	.word    0x0002000A          ; 02153440
	.word    0x00010006          ; 02153444
	.word    0x00040019          ; 02153448
	.word    0x00080000          ; 0215344C
	.word    0x00000007          ; 02153450
	.word    0x00000011          ; 02153454
	.word    0x000F0000          ; 02153458
	.word    0x00090000          ; 0215345C
	.word    0x00090020          ; 02153460
	.word    0x00060001          ; 02153464
	.word    0x0002000A          ; 02153468
	.word    0x00010006          ; 0215346C
	.word    0x00040019          ; 02153470
	.word    0x00080000          ; 02153474
	.word    0x00000007          ; 02153478
	.word    0x00000011          ; 0215347C
	.word    0x00000000          ; 02153480
	.word    0x00120000          ; 02153484
	.word    0x00090020          ; 02153488
	.word    0x00010001          ; 0215348C
	.word    0x0002000A          ; 02153490
	.word    0x00040003          ; 02153494
	.word    0x00040019          ; 02153498
	.word    0xFFF8FFF8          ; 0215349C
	.word    0x00000006          ; 021534A0
	.word    0x00000011          ; 021534A4
	.word    0x000F0000          ; 021534A8
	.word    0x00120000          ; 021534AC
	.word    0x00090020          ; 021534B0
	.word    0x00010001          ; 021534B4
	.word    0x0002000A          ; 021534B8
	.word    0x00040003          ; 021534BC
	.word    0x00040019          ; 021534C0
	.word    0xFFF8FFF8          ; 021534C4
	.word    0x00000006          ; 021534C8
	.word    0x00000011          ; 021534CC
	.word    0x00000000          ; 021534D0
	.word    0x001B0000          ; 021534D4
	.word    0x00090020          ; 021534D8
	.word    0x00010001          ; 021534DC
	.word    0x0002000A          ; 021534E0
	.word    0x00040006          ; 021534E4
	.word    0x00040019          ; 021534E8
	.word    0x00200000          ; 021534EC
	.word    0x00000007          ; 021534F0
	.word    0x00000011          ; 021534F4
	.word    0x000F0000          ; 021534F8
	.word    0x001B0000          ; 021534FC
	.word    0x00090020          ; 02153500
	.word    0x00010001          ; 02153504
	.word    0x0002000A          ; 02153508
	.word    0x00040006          ; 0215350C
	.word    0x00040019          ; 02153510
	.word    0x00200000          ; 02153514
	.word    0x00000007          ; 02153518
	.word    0x00000011          ; 0215351C
	.word    0x00000000          ; 02153520
	.word    0x00240000          ; 02153524
	.word    0x00090020          ; 02153528
	.word    0x00010015          ; 0215352C
	.word    0x0002000A          ; 02153530
	.word    0x00040001          ; 02153534
	.word    0x00040019          ; 02153538
	.word    0x002000D6          ; 0215353C
	.word    0x00000007          ; 02153540
	.word    0x00000011          ; 02153544
	.word    0x000F0000          ; 02153548
	.word    0x00240000          ; 0215354C
	.word    0x00090020          ; 02153550
	.word    0x00010015          ; 02153554
	.word    0x0002000A          ; 02153558
	.word    0x00040001          ; 0215355C
	.word    0x00040019          ; 02153560
	.word    0x002000D6          ; 02153564
	.word    0x00000007          ; 02153568
	.word    0x00000011          ; 0215356C
	.word    0x00000000          ; 02153570
	.word    0x002E0000          ; 02153574
	.word    0x00060020          ; 02153578
	.word    0x00000000          ; 0215357C
	.word    0x00000000          ; 02153580
	.word    0x00010001          ; 02153584
	.word    0x0004001E          ; 02153588
	.word    0x00000000          ; 0215358C
	.word    0x00000004          ; 02153590
	.word    0x00000011          ; 02153594
	.word    0x00000000          ; 02153598
	.word    0x002E0000          ; 0215359C
	.word    0x00060020          ; 021535A0
	.word    0x00000000          ; 021535A4
	.word    0x00000000          ; 021535A8
	.word    0x00010001          ; 021535AC
	.word    0x0004001E          ; 021535B0
	.word    0x00000000          ; 021535B4
	.word    0x0000000C          ; 021535B8
	.word    0x00000011          ; 021535BC
	.word    0x00000000          ; 021535C0
	.word    0x002E0000          ; 021535C4
	.word    0x00060020          ; 021535C8
	.word    0x00000000          ; 021535CC
	.word    0x00000000          ; 021535D0
	.word    0x00010001          ; 021535D4
	.word    0x0004001E          ; 021535D8
	.word    0x00000000          ; 021535DC
	.word    0x000000EC          ; 021535E0
	.word    0x00000011          ; 021535E4
	.word    0x00000000          ; 021535E8
	.word    0x00340000          ; 021535EC
	.word    0x000A0020          ; 021535F0
	.word    0x00000000          ; 021535F4
	.word    0x00000000          ; 021535F8
	.word    0x00010001          ; 021535FC
	.word    0x0008001E          ; 02153600
	.word    0x00000000          ; 02153604
	.word    0x000000EC          ; 02153608
	.word    0x00000011          ; 0215360C
	.word    0x00000000          ; 02153610
	.word    0x00000020          ; 02153614
	.word    0x00120020          ; 02153618
	.word    0x00000000          ; 0215361C
	.word    0x00000000          ; 02153620
	.word    0x00010001          ; 02153624
	.word    0x0010001E          ; 02153628
	.word    0x00000000          ; 0215362C
	.word    0x000000EC          ; 02153630
	.word    0x5053454D          ; 02153634
	.word    0x30304B41          ; 02153638
	.word    0x4B41502E          ; 0215363C
	.word    0x00000000          ; 02153640
	.word    0x5053454D          ; 02153644
	.word    0x31304B41          ; 02153648
	.word    0x4B41502E          ; 0215364C
	.word    0x00000000          ; 02153650
	.word    0x5053454D          ; 02153654
	.word    0x35304B41          ; 02153658
	.word    0x4B41502E          ; 0215365C
	.word    0x00000000          ; 02153660
	.word    0x5053454D          ; 02153664
	.word    0x34304B41          ; 02153668
	.word    0x4B41502E          ; 0215366C
	.word    0x00000000          ; 02153670
	.word    0x5053454D          ; 02153674
	.word    0x33304B41          ; 02153678
	.word    0x4B41502E          ; 0215367C
	.word    0x00000000          ; 02153680
	.word    0x5053454D          ; 02153684
	.word    0x32304B41          ; 02153688
	.word    0x4B41502E          ; 0215368C
	.word    0x00000000          ; 02153690
	; ptr to string "MESPAK00.PAK"
	.word    0x02153634          ; 02153694
	; ptr to string "MESPAK01.PAK"
	.word    0x02153644          ; 02153698
	; ptr to string "MESPAK02.PAK"
	.word    0x02153684          ; 0215369C
	; ptr to string "MESPAK03.PAK"
	.word    0x02153674          ; 021536A0
	; ptr to string "MESPAK04.PAK"
	.word    0x02153664          ; 021536A4
	; ptr to string "MESPAK05.PAK"
	.word    0x02153654          ; 021536A8
	.word    0x73257325          ; 021536AC
	.word    0x00000000          ; 021536B0
	.word    0x47534D2F          ; 021536B4
	.word    0x0000002F          ; 021536B8
	.word    0x73257325          ; 021536BC
	.word    0x00000000          ; 021536C0
	.word    0x47534D2F          ; 021536C4
	.word    0x0000002F          ; 021536C8
	.word    0x50414D2F          ; 021536CC
	.word    0x464E495F          ; 021536D0
	.word    0x41502E4F          ; 021536D4
	.word    0x0000004B          ; 021536D8
	.word    0x50414D2F          ; 021536DC
	.word    0x4C4F435F          ; 021536E0
	.word    0x41502E4C          ; 021536E4
	.word    0x0000004B          ; 021536E8
	.word    0x50414D2F          ; 021536EC
	.word    0x43534E5F          ; 021536F0
	.word    0x41502E52          ; 021536F4
	.word    0x0000004B          ; 021536F8
	.word    0x50414D2F          ; 021536FC
	.word    0x47434E5F          ; 02153700
	.word    0x41502E52          ; 02153704
	.word    0x0000004B          ; 02153708
	.word    0x50414D2F          ; 0215370C
	.word    0x4C434E5F          ; 02153710
	.word    0x41502E52          ; 02153714
	.word    0x0000004B          ; 02153718
	; func pointer -> Sub_020AC1A8
	.word    0x020AC1A8          ; 0215371C
	; func pointer -> Sub_020AC278
	.word    0x020AC278          ; 02153720
	.word    0x020AC494          ; 02153724
	; func pointer -> Sub_020AC3B0
	.word    0x020AC3B0          ; 02153728
	; func pointer -> Sub_020AC49C
	.word    0x020AC49C          ; 0215372C
	.word    0x00000000          ; 02153730
	.word    0x00000001          ; 02153734
	.word    0x00000002          ; 02153738
	.word    0x00000003          ; 0215373C
	.word    0x00000004          ; 02153740
	.word    0x00000005          ; 02153744
	.word    0x00000006          ; 02153748
	.word    0x00000007          ; 0215374C
	.word    0x00000008          ; 02153750
	.word    0x00000009          ; 02153754
	.word    0x0000000A          ; 02153758
	.word    0x0000000B          ; 0215375C
	.word    0x0000000C          ; 02153760
	.word    0x0000000D          ; 02153764
	.word    0x0000000E          ; 02153768
	.word    0x0000000F          ; 0215376C
	.word    0x00000010          ; 02153770
	.word    0x00000011          ; 02153774
	.word    0x00000012          ; 02153778
	.word    0x00000013          ; 0215377C
	.word    0x00000014          ; 02153780
	.word    0x00000015          ; 02153784
	.word    0x00000016          ; 02153788
	.word    0x00000017          ; 0215378C
	.word    0x00000018          ; 02153790
	.word    0x00000019          ; 02153794
	.word    0x0000001A          ; 02153798
	.word    0x0000001B          ; 0215379C
	.word    0x0000001C          ; 021537A0
	.word    0x0000001D          ; 021537A4
	.word    0x0000001E          ; 021537A8
	.word    0x0000001F          ; 021537AC
	.word    0x00000020          ; 021537B0
	.word    0x00000021          ; 021537B4
	.word    0x00000022          ; 021537B8
	.word    0x00000023          ; 021537BC
	.word    0x00000024          ; 021537C0
	.word    0x00000025          ; 021537C4
	.word    0x00000026          ; 021537C8
	.word    0x00000027          ; 021537CC
	.word    0x00000028          ; 021537D0
	.word    0x00000029          ; 021537D4
	.word    0x0000002A          ; 021537D8
	.word    0x0000002B          ; 021537DC
	.word    0x0000002C          ; 021537E0
	.word    0x0000002D          ; 021537E4
	.word    0x0000002E          ; 021537E8
	.word    0x0000002F          ; 021537EC
	.word    0x00000030          ; 021537F0
	.word    0x00000031          ; 021537F4
	.word    0x00000032          ; 021537F8
	.word    0x00000033          ; 021537FC
	.word    0x00000034          ; 02153800
	.word    0x00000035          ; 02153804
	.word    0x00000036          ; 02153808
	.word    0x00000037          ; 0215380C
	.word    0x00000038          ; 02153810
	.word    0x00000039          ; 02153814
	.word    0x0000003A          ; 02153818
	.word    0x0000003B          ; 0215381C
	.word    0x0000003C          ; 02153820
	.word    0x0000003D          ; 02153824
	.word    0x0000003E          ; 02153828
	.word    0x0000003F          ; 0215382C
	.word    0x00000040          ; 02153830
	.word    0x00000041          ; 02153834
	.word    0x00000042          ; 02153838
	.word    0x00000043          ; 0215383C
	.word    0x00000044          ; 02153840
	.word    0x00000045          ; 02153844
	.word    0x00000046          ; 02153848
	.word    0x00000047          ; 0215384C
	.word    0x00000000          ; 02153850
	.word    0x00000001          ; 02153854
	.word    0x00000002          ; 02153858
	.word    0x00000003          ; 0215385C
	.word    0x00000004          ; 02153860
	.word    0x00000005          ; 02153864
	.word    0x00000006          ; 02153868
	.word    0x00000007          ; 0215386C
	.word    0x00000008          ; 02153870
	.word    0x00000009          ; 02153874
	.word    0x0000000A          ; 02153878
	.word    0x0000000B          ; 0215387C
	.word    0x0000000C          ; 02153880
	.word    0x0000000D          ; 02153884
	.word    0x0000000E          ; 02153888
	.word    0x0000000F          ; 0215388C
	.word    0x00000010          ; 02153890
	.word    0x00000011          ; 02153894
	.word    0x00000012          ; 02153898
	.word    0x00000013          ; 0215389C
	.word    0x00000014          ; 021538A0
	.word    0x00000015          ; 021538A4
	.word    0x00000016          ; 021538A8
	.word    0x00000017          ; 021538AC
	.word    0x00000018          ; 021538B0
	.word    0x00000019          ; 021538B4
	.word    0x0000001A          ; 021538B8
	.word    0x0000001B          ; 021538BC
	.word    0x0000001C          ; 021538C0
	.word    0x0000001D          ; 021538C4
	.word    0x0000001E          ; 021538C8
	.word    0x0000001F          ; 021538CC
	.word    0x00000020          ; 021538D0
	.word    0x00000021          ; 021538D4
	.word    0x00000022          ; 021538D8
	.word    0x00000023          ; 021538DC
	.word    0x00000024          ; 021538E0
	.word    0x00000025          ; 021538E4
	.word    0x00000026          ; 021538E8
	.word    0x00000027          ; 021538EC
	.word    0x00000028          ; 021538F0
	.word    0x00000029          ; 021538F4
	.word    0x0000002A          ; 021538F8
	.word    0x0000002B          ; 021538FC
	.word    0x0000002C          ; 02153900
	.word    0x0000002D          ; 02153904
	.word    0x0000002E          ; 02153908
	.word    0x0000002F          ; 0215390C
	.word    0x00000030          ; 02153910
	.word    0x00000031          ; 02153914
	.word    0x00000032          ; 02153918
	.word    0x00000033          ; 0215391C
	.word    0x00000034          ; 02153920
	.word    0x00000035          ; 02153924
	.word    0x00000036          ; 02153928
	.word    0x00000037          ; 0215392C
	.word    0x00000038          ; 02153930
	.word    0x00000039          ; 02153934
	.word    0x0000003A          ; 02153938
	.word    0x0000003B          ; 0215393C
	.word    0x0000003C          ; 02153940
	.word    0x0000003D          ; 02153944
	.word    0x0000003E          ; 02153948
	.word    0x0000003F          ; 0215394C
	.word    0x00000040          ; 02153950
	.word    0x00000041          ; 02153954
	.word    0x00000042          ; 02153958
	.word    0x00000043          ; 0215395C
	.word    0x00000044          ; 02153960
	.word    0x00000045          ; 02153964
	.word    0x00000046          ; 02153968
	.word    0x00000047          ; 0215396C
	.word    0x00000048          ; 02153970
	.word    0x00000049          ; 02153974
	.word    0x0000004A          ; 02153978
	.word    0x0000004B          ; 0215397C
	.word    0x0000004C          ; 02153980
	.word    0x0000004D          ; 02153984
	.word    0x0000004E          ; 02153988
	.word    0x0000004F          ; 0215398C
	.word    0x00000050          ; 02153990
	.word    0x00000051          ; 02153994
	.word    0x00000052          ; 02153998
	.word    0x00000053          ; 0215399C
	.word    0x00000054          ; 021539A0
	.word    0x00000055          ; 021539A4
	.word    0x00000056          ; 021539A8
	.word    0x00000057          ; 021539AC
	.word    0x00000058          ; 021539B0
	.word    0x00000059          ; 021539B4
	.word    0x0000005A          ; 021539B8
	.word    0x0000005B          ; 021539BC
	.word    0x0000005C          ; 021539C0
	.word    0x0000005D          ; 021539C4
	.word    0x0000005E          ; 021539C8
	.word    0x0000005F          ; 021539CC
	.word    0x00000060          ; 021539D0
	.word    0x00000061          ; 021539D4
	.word    0x00000062          ; 021539D8
	.word    0x00000063          ; 021539DC
	.word    0x00000064          ; 021539E0
	.word    0x00000065          ; 021539E4
	.word    0x00000066          ; 021539E8
	.word    0x00000067          ; 021539EC
	.word    0x00000068          ; 021539F0
	.word    0x00000069          ; 021539F4
	.word    0x0000006A          ; 021539F8
	.word    0x0000006B          ; 021539FC
	.word    0x0000006C          ; 02153A00
	.word    0x0000006D          ; 02153A04
	.word    0x0000006E          ; 02153A08
	.word    0x0000006F          ; 02153A0C
	.word    0x00000070          ; 02153A10
	.word    0x00000071          ; 02153A14
	.word    0x00000072          ; 02153A18
	.word    0x00000073          ; 02153A1C
	.word    0x00000074          ; 02153A20
	.word    0x00000075          ; 02153A24
	.word    0x00000076          ; 02153A28
	.word    0x00000077          ; 02153A2C
	.word    0x00000078          ; 02153A30
	.word    0x00000079          ; 02153A34
	.word    0x0000007A          ; 02153A38
	.word    0x0000007B          ; 02153A3C
	.word    0x0000007C          ; 02153A40
	.word    0x0000007D          ; 02153A44
	.word    0x0000007E          ; 02153A48
	.word    0x0000007F          ; 02153A4C
	.word    0x00000080          ; 02153A50
	.word    0x00000081          ; 02153A54
	.word    0x00000082          ; 02153A58
	.word    0x00000083          ; 02153A5C
	.word    0x00000084          ; 02153A60
	.word    0x00000085          ; 02153A64
	.word    0x00000086          ; 02153A68
	.word    0x00000087          ; 02153A6C
	.word    0x00000088          ; 02153A70
	.word    0x00000089          ; 02153A74
	.word    0x0000008A          ; 02153A78
	.word    0x0000008B          ; 02153A7C
	.word    0x0000008C          ; 02153A80
	.word    0x0000008D          ; 02153A84
	.word    0x0000008E          ; 02153A88
	.word    0x0000008F          ; 02153A8C
	.word    0x00000090          ; 02153A90
	.word    0x00000091          ; 02153A94
	.word    0x00000092          ; 02153A98
	.word    0x00000093          ; 02153A9C
	.word    0x00000094          ; 02153AA0
	.word    0x00000095          ; 02153AA4
	.word    0x00000096          ; 02153AA8
	.word    0x00000097          ; 02153AAC
	.word    0x00000098          ; 02153AB0
	.word    0x00000099          ; 02153AB4
	.word    0x0000009A          ; 02153AB8
	.word    0x0000009B          ; 02153ABC
	.word    0x0000009C          ; 02153AC0
	.word    0x0000009D          ; 02153AC4
	.word    0x0000009E          ; 02153AC8
	.word    0x0000009F          ; 02153ACC
	.word    0x000000A0          ; 02153AD0
	.word    0x000000A1          ; 02153AD4
	.word    0x000000A2          ; 02153AD8
	.word    0x000000A3          ; 02153ADC
	.word    0x000000A4          ; 02153AE0
	.word    0x000000A5          ; 02153AE4
	.word    0x000000A6          ; 02153AE8
	.word    0x000000A7          ; 02153AEC
	.word    0x000000A8          ; 02153AF0
	.word    0x000000A9          ; 02153AF4
	.word    0x000000AA          ; 02153AF8
	.word    0x000000AB          ; 02153AFC
	.word    0x000000AC          ; 02153B00
	.word    0x000000AD          ; 02153B04
	.word    0x000000AE          ; 02153B08
	.word    0x000000AF          ; 02153B0C
	.word    0x000000B0          ; 02153B10
	.word    0x000000B1          ; 02153B14
	.word    0x000000B2          ; 02153B18
	.word    0x000000B3          ; 02153B1C
	.word    0x000000B4          ; 02153B20
	.word    0x000000B5          ; 02153B24
	.word    0x000000B6          ; 02153B28
	.word    0x000000B7          ; 02153B2C
	.word    0x000000B8          ; 02153B30
	.word    0x000000B9          ; 02153B34
	.word    0x000000BA          ; 02153B38
	.word    0x000000BB          ; 02153B3C
	.word    0x000000BC          ; 02153B40
	.word    0x000000BD          ; 02153B44
	.word    0x000000BE          ; 02153B48
	.word    0x000000BF          ; 02153B4C
	.word    0x000000C0          ; 02153B50
	.word    0x000000C1          ; 02153B54
	.word    0x000000C2          ; 02153B58
	.word    0x000000C3          ; 02153B5C
	.word    0x000000C4          ; 02153B60
	.word    0x000000C5          ; 02153B64
	.word    0x000000C6          ; 02153B68
	.word    0x000000C7          ; 02153B6C
	.word    0x000000C8          ; 02153B70
	.word    0x000000C9          ; 02153B74
	.word    0x000000CA          ; 02153B78
	.word    0x000000CB          ; 02153B7C
	.word    0x000000CC          ; 02153B80
	.word    0x000000CD          ; 02153B84
	.word    0x000000CE          ; 02153B88
	.word    0x000000CF          ; 02153B8C
	.word    0x000000D0          ; 02153B90
	.word    0x000000D1          ; 02153B94
	.word    0x000000D2          ; 02153B98
	.word    0x000000D3          ; 02153B9C
	.word    0x000000D4          ; 02153BA0
	.word    0x000000D5          ; 02153BA4
	.word    0x000000D6          ; 02153BA8
	.word    0x000000D7          ; 02153BAC
	.word    0x000000D8          ; 02153BB0
	.word    0x000000D9          ; 02153BB4
	.word    0x000000DA          ; 02153BB8
	.word    0x000000DB          ; 02153BBC
	.word    0x000000DC          ; 02153BC0
	.word    0x000000DD          ; 02153BC4
	.word    0x000000DE          ; 02153BC8
	.word    0x000000DF          ; 02153BCC
	.word    0x000000E0          ; 02153BD0
	.word    0x000000E1          ; 02153BD4
	.word    0x000000E2          ; 02153BD8
	.word    0x000000E3          ; 02153BDC
	.word    0x000000E4          ; 02153BE0
	.word    0x000000E5          ; 02153BE4
	.word    0x000000E6          ; 02153BE8
	.word    0x000000E7          ; 02153BEC
	.word    0x000000E8          ; 02153BF0
	.word    0x000000E9          ; 02153BF4
	.word    0x000000EA          ; 02153BF8
	.word    0x000000EB          ; 02153BFC
	.word    0x000000EC          ; 02153C00
	.word    0x000000ED          ; 02153C04
	.word    0x000000EE          ; 02153C08
	.word    0x000000EF          ; 02153C0C
	.word    0x000000F0          ; 02153C10
	.word    0x000000F1          ; 02153C14
	.word    0x000000F2          ; 02153C18
	.word    0x000000F3          ; 02153C1C
	.word    0x000000F4          ; 02153C20
	.word    0x000000F5          ; 02153C24
	.word    0x000000F6          ; 02153C28
	.word    0x000000F7          ; 02153C2C
	.word    0x000000F8          ; 02153C30
	.word    0x000000F9          ; 02153C34
	.word    0x000000FA          ; 02153C38
	.word    0x000000FB          ; 02153C3C
	.word    0x000000FC          ; 02153C40
	.word    0x000000FD          ; 02153C44
	.word    0x000000FE          ; 02153C48
	.word    0x000000FF          ; 02153C4C
	.word    0x00000100          ; 02153C50
	.word    0x00000101          ; 02153C54
	.word    0x00000102          ; 02153C58
	.word    0x00000103          ; 02153C5C
	.word    0x00000104          ; 02153C60
	.word    0x00000105          ; 02153C64
	.word    0x00000106          ; 02153C68
	.word    0x00000107          ; 02153C6C
	.word    0x00000108          ; 02153C70
	.word    0x00000109          ; 02153C74
	.word    0x0000010A          ; 02153C78
	.word    0x0000010B          ; 02153C7C
	.word    0x0000010C          ; 02153C80
	.word    0x0000010D          ; 02153C84
	.word    0x0000010E          ; 02153C88
	.word    0x0000010F          ; 02153C8C
	.word    0x00000110          ; 02153C90
	.word    0x00000111          ; 02153C94
	.word    0x00000112          ; 02153C98
	.word    0x00000113          ; 02153C9C
	.word    0x00000114          ; 02153CA0
	.word    0x00000115          ; 02153CA4
	.word    0x00000116          ; 02153CA8
	.word    0x00000117          ; 02153CAC
	.word    0x00000118          ; 02153CB0
	.word    0x00000119          ; 02153CB4
	.word    0x0000011A          ; 02153CB8
	.word    0x0000011B          ; 02153CBC
	.word    0x0000011C          ; 02153CC0
	.word    0x0000011D          ; 02153CC4
	.word    0x0000011E          ; 02153CC8
	.word    0x0000011F          ; 02153CCC
	.word    0x00000120          ; 02153CD0
	.word    0x00000121          ; 02153CD4
	.word    0x00000122          ; 02153CD8
	.word    0x00000123          ; 02153CDC
	.word    0x00000124          ; 02153CE0
	.word    0x00000125          ; 02153CE4
	.word    0x00000126          ; 02153CE8
	.word    0x00000127          ; 02153CEC
	.word    0x00000128          ; 02153CF0
	.word    0x00000129          ; 02153CF4
	.word    0x0000012A          ; 02153CF8
	.word    0x0000012B          ; 02153CFC
	.word    0x0000012C          ; 02153D00
	.word    0x0000012D          ; 02153D04
	.word    0x0000012E          ; 02153D08
	.word    0x0000012F          ; 02153D0C
	.word    0x00000130          ; 02153D10
	.word    0x00000131          ; 02153D14
	.word    0x00000132          ; 02153D18
	.word    0x00000133          ; 02153D1C
	.word    0x00000134          ; 02153D20
	.word    0x00000135          ; 02153D24
	.word    0x00000136          ; 02153D28
	.word    0x00000137          ; 02153D2C
	.word    0x00000138          ; 02153D30
	.word    0x00000139          ; 02153D34
	.word    0x0000013A          ; 02153D38
	.word    0x0000013B          ; 02153D3C
	.word    0x0000013C          ; 02153D40
	.word    0x0000013D          ; 02153D44
	.word    0x0000013E          ; 02153D48
	.word    0x0000013F          ; 02153D4C
	.word    0x00000140          ; 02153D50
	.word    0x00000141          ; 02153D54
	.word    0x00000142          ; 02153D58
	.word    0x00000143          ; 02153D5C
	.word    0x00000144          ; 02153D60
	.word    0x00000145          ; 02153D64
	.word    0x00000146          ; 02153D68
	.word    0x00000147          ; 02153D6C
	.word    0x00000148          ; 02153D70
	.word    0x00000149          ; 02153D74
	.word    0x0000014A          ; 02153D78
	.word    0x0000014B          ; 02153D7C
	.word    0x0000014C          ; 02153D80
	.word    0x0000014D          ; 02153D84
	.word    0x0000014E          ; 02153D88
	.word    0x0000014F          ; 02153D8C
	.word    0x00000150          ; 02153D90
	.word    0x00000151          ; 02153D94
	.word    0x00000152          ; 02153D98
	.word    0x00000153          ; 02153D9C
	.word    0x00000154          ; 02153DA0
	.word    0x00000155          ; 02153DA4
	.word    0x00000156          ; 02153DA8
	.word    0x00000157          ; 02153DAC
	.word    0x00000158          ; 02153DB0
	.word    0x00000159          ; 02153DB4
	.word    0x0000015A          ; 02153DB8
	.word    0x0000015B          ; 02153DBC
	.word    0x0000015C          ; 02153DC0
	.word    0x0000015D          ; 02153DC4
	.word    0x0000015E          ; 02153DC8
	.word    0x0000015F          ; 02153DCC
	.word    0x00000160          ; 02153DD0
	.word    0x00000161          ; 02153DD4
	.word    0x00000162          ; 02153DD8
	.word    0x00000163          ; 02153DDC
	.word    0x00000164          ; 02153DE0
	.word    0x00000165          ; 02153DE4
	.word    0x00000166          ; 02153DE8
	.word    0x00000167          ; 02153DEC
	.word    0x00000168          ; 02153DF0
	.word    0x00000169          ; 02153DF4
	.word    0x0000016A          ; 02153DF8
	.word    0x0000016B          ; 02153DFC
	.word    0x0000016C          ; 02153E00
	.word    0x0000016D          ; 02153E04
	.word    0x0000016E          ; 02153E08
	.word    0x0000016F          ; 02153E0C
	.word    0x00000170          ; 02153E10
	.word    0x00000171          ; 02153E14
	.word    0x00000172          ; 02153E18
	.word    0x00000173          ; 02153E1C
	.word    0x00000174          ; 02153E20
	.word    0x00000175          ; 02153E24
	.word    0x00000176          ; 02153E28
	.word    0x00000177          ; 02153E2C
	.word    0x00000178          ; 02153E30
	.word    0x00000179          ; 02153E34
	.word    0x0000017A          ; 02153E38
	.word    0x0000017B          ; 02153E3C
	.word    0x0000017C          ; 02153E40
	.word    0x0000017D          ; 02153E44
	.word    0x0000017E          ; 02153E48
	.word    0x0000017F          ; 02153E4C
	.word    0x00000180          ; 02153E50
	.word    0x00000181          ; 02153E54
	.word    0x00000182          ; 02153E58
	.word    0x00000183          ; 02153E5C
	.word    0x00000184          ; 02153E60
	.word    0x00000185          ; 02153E64
	.word    0x00000186          ; 02153E68
	.word    0x00000187          ; 02153E6C
	.word    0x00000188          ; 02153E70
	.word    0x00000189          ; 02153E74
	.word    0x0000018A          ; 02153E78
	.word    0x0000018B          ; 02153E7C
	.word    0x0000018C          ; 02153E80
	.word    0x0000018D          ; 02153E84
	.word    0x0000018E          ; 02153E88
	.word    0x0000018F          ; 02153E8C
	.word    0x00000190          ; 02153E90
	.word    0x00000191          ; 02153E94
	.word    0x00000192          ; 02153E98
	.word    0x00000193          ; 02153E9C
	.word    0x00000194          ; 02153EA0
	.word    0x00000195          ; 02153EA4
	.word    0x00000196          ; 02153EA8
	.word    0x00000197          ; 02153EAC
	.word    0x00000198          ; 02153EB0
	.word    0x00000199          ; 02153EB4
	.word    0x0000019A          ; 02153EB8
	.word    0x0000019B          ; 02153EBC
	.word    0x0000019C          ; 02153EC0
	.word    0x0000019D          ; 02153EC4
	.word    0x0000019E          ; 02153EC8
	.word    0x0000019F          ; 02153ECC
	.word    0x000001A0          ; 02153ED0
	.word    0x000001A1          ; 02153ED4
	.word    0x000001A2          ; 02153ED8
	.word    0x000001A3          ; 02153EDC
	.word    0x000001A4          ; 02153EE0
	.word    0x000001A5          ; 02153EE4
	.word    0x000001A6          ; 02153EE8
	.word    0x000001A7          ; 02153EEC
	.word    0x000001A8          ; 02153EF0
	.word    0x000001A9          ; 02153EF4
	.word    0x000001AA          ; 02153EF8
	.word    0x000001AB          ; 02153EFC
	.word    0x000001AC          ; 02153F00
	.word    0x000001AD          ; 02153F04
	.word    0x000001AE          ; 02153F08
	.word    0x000001AF          ; 02153F0C
	.word    0x000001B0          ; 02153F10
	.word    0x000001B1          ; 02153F14
	.word    0x000001B2          ; 02153F18
	.word    0x000001B3          ; 02153F1C
	.word    0x000001B4          ; 02153F20
	.word    0x000001B5          ; 02153F24
	.word    0x000001B6          ; 02153F28
	.word    0x000001B7          ; 02153F2C
	.word    0x000001B8          ; 02153F30
	.word    0x000001B9          ; 02153F34
	.word    0x000001BA          ; 02153F38
	.word    0x000001BB          ; 02153F3C
	.word    0x000001BC          ; 02153F40
	.word    0x000001BD          ; 02153F44
	.word    0x000001BE          ; 02153F48
	.word    0x000001BF          ; 02153F4C
	.word    0x000001C0          ; 02153F50
	.word    0x000001C1          ; 02153F54
	.word    0x000001C2          ; 02153F58
	.word    0x000001C3          ; 02153F5C
	.word    0x000001C4          ; 02153F60
	.word    0x000001C5          ; 02153F64
	.word    0x000001C6          ; 02153F68
	.word    0x000001C7          ; 02153F6C
	.word    0x000001C8          ; 02153F70
	.word    0x000001C9          ; 02153F74
	.word    0x000001CA          ; 02153F78
	.word    0x000001CB          ; 02153F7C
	.word    0x000001CC          ; 02153F80
	.word    0x000001CD          ; 02153F84
	.word    0x000001CE          ; 02153F88
	.word    0x000001CF          ; 02153F8C
	.word    0x000001D0          ; 02153F90
	.word    0x000001D1          ; 02153F94
	.word    0x000001D2          ; 02153F98
	.word    0x000001D3          ; 02153F9C
	.word    0x000001D4          ; 02153FA0
	.word    0x000001D5          ; 02153FA4
	.word    0x000001D6          ; 02153FA8
	.word    0x000001D7          ; 02153FAC
	.word    0x000001D8          ; 02153FB0
	.word    0x000001D9          ; 02153FB4
	.word    0x000001DA          ; 02153FB8
	.word    0x000001DB          ; 02153FBC
	.word    0x000001DC          ; 02153FC0
	.word    0x000001DD          ; 02153FC4
	.word    0x000001DE          ; 02153FC8
	.word    0x000001DF          ; 02153FCC
	.word    0x000001E0          ; 02153FD0
	.word    0x000001E1          ; 02153FD4
	.word    0x000001E2          ; 02153FD8
	.word    0x000001E3          ; 02153FDC
	.word    0x000001E4          ; 02153FE0
	.word    0x000001E5          ; 02153FE4
	.word    0x000001E6          ; 02153FE8
	.word    0x000001E7          ; 02153FEC
	.word    0x000001E8          ; 02153FF0
	.word    0x000001E9          ; 02153FF4
	.word    0x000001EA          ; 02153FF8
	.word    0x000001EB          ; 02153FFC
	.word    0x000001EC          ; 02154000
	.word    0x000001ED          ; 02154004
	.word    0x000001EE          ; 02154008
	.word    0x000001EF          ; 0215400C
	.word    0x000001F0          ; 02154010
	.word    0x000001F1          ; 02154014
	.word    0x000001F2          ; 02154018
	.word    0x000001F3          ; 0215401C
	.word    0x000001F4          ; 02154020
	.word    0x000001F5          ; 02154024
	.word    0x000001F6          ; 02154028
	.word    0x000001F7          ; 0215402C
	.word    0x000001F8          ; 02154030
	.word    0x000001F9          ; 02154034
	.word    0x000001FA          ; 02154038
	.word    0x000001FB          ; 0215403C
	.word    0x000001FC          ; 02154040
	.word    0x000001FD          ; 02154044
	.word    0x000001FE          ; 02154048
	.word    0x000001FF          ; 0215404C
	.word    0x00000200          ; 02154050
	.word    0x00000201          ; 02154054
	.word    0x00000202          ; 02154058
	.word    0x00000203          ; 0215405C
	.word    0x00000204          ; 02154060
	.word    0x00000205          ; 02154064
	.word    0x00000206          ; 02154068
	.word    0x00000207          ; 0215406C
	.word    0x00000208          ; 02154070
	.word    0x00000209          ; 02154074
	.word    0x0000020A          ; 02154078
	.word    0x0000020B          ; 0215407C
	.word    0x0000020C          ; 02154080
	.word    0x0000020D          ; 02154084
	.word    0x0000020E          ; 02154088
	.word    0x0000020F          ; 0215408C
	.word    0x00000210          ; 02154090
	.word    0x00000211          ; 02154094
	.word    0x00000212          ; 02154098
	.word    0x00000213          ; 0215409C
	.word    0x00000214          ; 021540A0
	.word    0x00000215          ; 021540A4
	.word    0x00000216          ; 021540A8
	.word    0x00000217          ; 021540AC
	.word    0x00000218          ; 021540B0
	.word    0x00000219          ; 021540B4
	.word    0x0000021A          ; 021540B8
	.word    0x0000021B          ; 021540BC
	.word    0x0000021C          ; 021540C0
	.word    0x0000021D          ; 021540C4
	.word    0x0000021E          ; 021540C8
	.word    0x0000021F          ; 021540CC
	.word    0x00000220          ; 021540D0
	.word    0x00000221          ; 021540D4
	.word    0x00000222          ; 021540D8
	.word    0x00000223          ; 021540DC
	.word    0x00000224          ; 021540E0
	.word    0x00000225          ; 021540E4
	.word    0x00000226          ; 021540E8
	.word    0x00000227          ; 021540EC
	.word    0x00000228          ; 021540F0
	.word    0x00000229          ; 021540F4
	.word    0x0000022A          ; 021540F8
	.word    0x0000022B          ; 021540FC
	.word    0x0000022C          ; 02154100
	.word    0x0000022D          ; 02154104
	.word    0x0000022E          ; 02154108
	.word    0x0000022F          ; 0215410C
	.word    0x00000230          ; 02154110
	.word    0x00000231          ; 02154114
	.word    0x00000232          ; 02154118
	.word    0x00000233          ; 0215411C
	.word    0x00000234          ; 02154120
	.word    0x00000235          ; 02154124
	.word    0x00000236          ; 02154128
	.word    0x00000237          ; 0215412C
	.word    0x00000238          ; 02154130
	.word    0x00000239          ; 02154134
	.word    0x0000023A          ; 02154138
	.word    0x0000023B          ; 0215413C
	.word    0x0000023C          ; 02154140
	.word    0x0000023D          ; 02154144
	.word    0x0000023E          ; 02154148
	.word    0x0000023F          ; 0215414C
	.word    0x00000240          ; 02154150
	.word    0x00000241          ; 02154154
	.word    0x00000242          ; 02154158
	.word    0x00000243          ; 0215415C
	.word    0x00000244          ; 02154160
	.word    0x00000245          ; 02154164
	.word    0x00000246          ; 02154168
	.word    0x00000247          ; 0215416C
	.word    0x00000248          ; 02154170
	.word    0x00000249          ; 02154174
	.word    0x0000024A          ; 02154178
	.word    0x0000024B          ; 0215417C
	.word    0x0000024C          ; 02154180
	.word    0x0000024D          ; 02154184
	.word    0x0000024E          ; 02154188
	.word    0x0000024F          ; 0215418C
	.word    0x00000250          ; 02154190
	.word    0x00000251          ; 02154194
	.word    0x00000252          ; 02154198
	.word    0x00000253          ; 0215419C
	.word    0x00000254          ; 021541A0
	.word    0x00000255          ; 021541A4
	.word    0x00000256          ; 021541A8
	.word    0x00000257          ; 021541AC
	.word    0x00000258          ; 021541B0
	.word    0x00000259          ; 021541B4
	.word    0x0000025A          ; 021541B8
	.word    0x0000025B          ; 021541BC
	.word    0x0000025C          ; 021541C0
	.word    0x0000025D          ; 021541C4
	.word    0x0000025E          ; 021541C8
	.word    0x0000025F          ; 021541CC
	.word    0x00000260          ; 021541D0
	.word    0x00000261          ; 021541D4
	.word    0x00000262          ; 021541D8
	.word    0x00000263          ; 021541DC
	.word    0x00000264          ; 021541E0
	.word    0x00000265          ; 021541E4
	.word    0x00000266          ; 021541E8
	.word    0x00000267          ; 021541EC
	.word    0x00000268          ; 021541F0
	.word    0x00000269          ; 021541F4
	.word    0x0000026A          ; 021541F8
	.word    0x0000026B          ; 021541FC
	.word    0x0000026C          ; 02154200
	.word    0x0000026D          ; 02154204
	.word    0x0000026E          ; 02154208
	.word    0x0000026F          ; 0215420C
	.word    0x00000270          ; 02154210
	.word    0x00000271          ; 02154214
	.word    0x00000272          ; 02154218
	.word    0x00000273          ; 0215421C
	.word    0x00000274          ; 02154220
	.word    0x00000275          ; 02154224
	.word    0x00000276          ; 02154228
	.word    0x00000277          ; 0215422C
	.word    0x00000278          ; 02154230
	.word    0x00000279          ; 02154234
	.word    0x0000027A          ; 02154238
	.word    0x0000027B          ; 0215423C
	.word    0x0000027C          ; 02154240
	.word    0x0000027D          ; 02154244
	.word    0x0000027E          ; 02154248
	.word    0x0000027F          ; 0215424C
	.word    0x00000280          ; 02154250
	.word    0x00000281          ; 02154254
	.word    0x00000282          ; 02154258
	.word    0x00000283          ; 0215425C
	.word    0x00000284          ; 02154260
	.word    0x00000285          ; 02154264
	.word    0x00000286          ; 02154268
	.word    0x00000287          ; 0215426C
	.word    0x00000288          ; 02154270
	.word    0x00000289          ; 02154274
	.word    0x00000000          ; 02154278
	.word    0x00000000          ; 0215427C
	.word    0x00000001          ; 02154280
	.word    0x00000001          ; 02154284
	.word    0x00000002          ; 02154288
	.word    0x00000002          ; 0215428C
	.word    0x00000003          ; 02154290
	.word    0x00000003          ; 02154294
	.word    0x00000004          ; 02154298
	.word    0x00000004          ; 0215429C
	.word    0x00000005          ; 021542A0
	.word    0x00000005          ; 021542A4
	.word    0x00000006          ; 021542A8
	.word    0x00000006          ; 021542AC
	.word    0x00000007          ; 021542B0
	.word    0x00000007          ; 021542B4
	.word    0x00000008          ; 021542B8
	.word    0x00000008          ; 021542BC
	.word    0x00000009          ; 021542C0
	.word    0x00000009          ; 021542C4
	.word    0x0000000A          ; 021542C8
	.word    0x0000000A          ; 021542CC
	.word    0x0000000B          ; 021542D0
	.word    0x0000000B          ; 021542D4
	.word    0x0000000C          ; 021542D8
	.word    0x0000000C          ; 021542DC
	.word    0x0000000D          ; 021542E0
	.word    0x0000000D          ; 021542E4
	.word    0x0000000E          ; 021542E8
	.word    0x0000000E          ; 021542EC
	.word    0x0000000F          ; 021542F0
	.word    0x0000000F          ; 021542F4
	.word    0x00000010          ; 021542F8
	.word    0x00000010          ; 021542FC
	.word    0x00000011          ; 02154300
	.word    0x00000011          ; 02154304
	.word    0x00000012          ; 02154308
	.word    0x00000012          ; 0215430C
	.word    0x00000013          ; 02154310
	.word    0x00000013          ; 02154314
	.word    0x00000014          ; 02154318
	.word    0x00000014          ; 0215431C
	.word    0x00000015          ; 02154320
	.word    0x00000015          ; 02154324
	.word    0x00000016          ; 02154328
	.word    0x00000016          ; 0215432C
	.word    0x00000017          ; 02154330
	.word    0x00000017          ; 02154334
	.word    0x00000018          ; 02154338
	.word    0x00000018          ; 0215433C
	.word    0x00000019          ; 02154340
	.word    0x00000019          ; 02154344
	.word    0x0000001A          ; 02154348
	.word    0x0000001A          ; 0215434C
	.word    0x0000001B          ; 02154350
	.word    0x0000001B          ; 02154354
	.word    0x0000001C          ; 02154358
	.word    0x0000001C          ; 0215435C
	.word    0x0000001D          ; 02154360
	.word    0x0000001D          ; 02154364
	.word    0x0000001E          ; 02154368
	.word    0x0000001E          ; 0215436C
	.word    0x0000001F          ; 02154370
	.word    0x0000001F          ; 02154374
	.word    0x00000020          ; 02154378
	.word    0x00000020          ; 0215437C
	.word    0x00000021          ; 02154380
	.word    0x00000021          ; 02154384
	.word    0x00000022          ; 02154388
	.word    0x00000022          ; 0215438C
	.word    0x00000023          ; 02154390
	.word    0x00000023          ; 02154394
	.word    0x00000024          ; 02154398
	.word    0x00000024          ; 0215439C
	.word    0x00000025          ; 021543A0
	.word    0x00000025          ; 021543A4
	.word    0x00000026          ; 021543A8
	.word    0x00000026          ; 021543AC
	.word    0x00000027          ; 021543B0
	.word    0x00000027          ; 021543B4
	.word    0x00000028          ; 021543B8
	.word    0x00000028          ; 021543BC
	.word    0x00000029          ; 021543C0
	.word    0x00000029          ; 021543C4
	.word    0x0000002A          ; 021543C8
	.word    0x0000002A          ; 021543CC
	.word    0x0000002B          ; 021543D0
	.word    0x0000002B          ; 021543D4
	.word    0x0000002C          ; 021543D8
	.word    0x0000002C          ; 021543DC
	.word    0x0000002D          ; 021543E0
	.word    0x0000002D          ; 021543E4
	.word    0x0000002E          ; 021543E8
	.word    0x0000002E          ; 021543EC
	.word    0x0000002F          ; 021543F0
	.word    0x0000002F          ; 021543F4
	.word    0x00000030          ; 021543F8
	.word    0x00000030          ; 021543FC
	.word    0x00000031          ; 02154400
	.word    0x00000031          ; 02154404
	.word    0x00000032          ; 02154408
	.word    0x00000032          ; 0215440C
	.word    0x00000033          ; 02154410
	.word    0x00000033          ; 02154414
	.word    0x00000034          ; 02154418
	.word    0x00000034          ; 0215441C
	.word    0x00000035          ; 02154420
	.word    0x00000035          ; 02154424
	.word    0x00000036          ; 02154428
	.word    0x00000036          ; 0215442C
	.word    0x00000037          ; 02154430
	.word    0x00000037          ; 02154434
	.word    0x00000038          ; 02154438
	.word    0x00000038          ; 0215443C
	.word    0x00000039          ; 02154440
	.word    0x00000039          ; 02154444
	.word    0x0000003A          ; 02154448
	.word    0x0000003A          ; 0215444C
	.word    0x0000003B          ; 02154450
	.word    0x0000003B          ; 02154454
	.word    0x0000003C          ; 02154458
	.word    0x0000003C          ; 0215445C
	.word    0x0000003D          ; 02154460
	.word    0x0000003D          ; 02154464
	.word    0x0000003E          ; 02154468
	.word    0x0000003E          ; 0215446C
	.word    0x0000003F          ; 02154470
	.word    0x0000003F          ; 02154474
	.word    0x00000040          ; 02154478
	.word    0x00000040          ; 0215447C
	.word    0x00000041          ; 02154480
	.word    0x00000041          ; 02154484
	.word    0x00000042          ; 02154488
	.word    0x00000042          ; 0215448C
	.word    0x00000043          ; 02154490
	.word    0x00000043          ; 02154494
	.word    0x00000044          ; 02154498
	.word    0x00000044          ; 0215449C
	.word    0x00000045          ; 021544A0
	.word    0x00000045          ; 021544A4
	.word    0x00000046          ; 021544A8
	.word    0x00000046          ; 021544AC
	.word    0x00000047          ; 021544B0
	.word    0x00000047          ; 021544B4
	.word    0x00000048          ; 021544B8
	.word    0x00000048          ; 021544BC
	.word    0x00000049          ; 021544C0
	.word    0x00000049          ; 021544C4
	.word    0x0000004A          ; 021544C8
	.word    0x0000004A          ; 021544CC
	.word    0x0000004B          ; 021544D0
	.word    0x0000004B          ; 021544D4
	.word    0x0000004C          ; 021544D8
	.word    0x0000004C          ; 021544DC
	.word    0x0000004D          ; 021544E0
	.word    0x0000004D          ; 021544E4
	.word    0x0000004E          ; 021544E8
	.word    0x0000004E          ; 021544EC
	.word    0x0000004F          ; 021544F0
	.word    0x0000004F          ; 021544F4
	.word    0x00000050          ; 021544F8
	.word    0x00000050          ; 021544FC
	.word    0x00000051          ; 02154500
	.word    0x00000051          ; 02154504
	.word    0x00000052          ; 02154508
	.word    0x00000052          ; 0215450C
	.word    0x00000053          ; 02154510
	.word    0x00000053          ; 02154514
	.word    0x00000054          ; 02154518
	.word    0x00000054          ; 0215451C
	.word    0x00000055          ; 02154520
	.word    0x00000055          ; 02154524
	.word    0x00000056          ; 02154528
	.word    0x00000056          ; 0215452C
	.word    0x00000057          ; 02154530
	.word    0x00000057          ; 02154534
	.word    0x00000058          ; 02154538
	.word    0x00000058          ; 0215453C
	.word    0x00000059          ; 02154540
	.word    0x00000059          ; 02154544
	.word    0x0000005A          ; 02154548
	.word    0x0000005A          ; 0215454C
	.word    0x0000005B          ; 02154550
	.word    0x0000005B          ; 02154554
	.word    0x0000005C          ; 02154558
	.word    0x0000005C          ; 0215455C
	.word    0x0000005D          ; 02154560
	.word    0x0000005D          ; 02154564
	.word    0x0000005E          ; 02154568
	.word    0x0000005E          ; 0215456C
	.word    0x0000005F          ; 02154570
	.word    0x0000005F          ; 02154574
	.word    0x00000060          ; 02154578
	.word    0x00000060          ; 0215457C
	.word    0x00000061          ; 02154580
	.word    0x00000061          ; 02154584
	.word    0x00000062          ; 02154588
	.word    0x00000062          ; 0215458C
	.word    0x00000063          ; 02154590
	.word    0x00000063          ; 02154594
	.word    0x00000064          ; 02154598
	.word    0x00000064          ; 0215459C
	.word    0x00000065          ; 021545A0
	.word    0x00000065          ; 021545A4
	.word    0x00000066          ; 021545A8
	.word    0x00000066          ; 021545AC
	.word    0x00000067          ; 021545B0
	.word    0x00000067          ; 021545B4
	.word    0x00000068          ; 021545B8
	.word    0x00000068          ; 021545BC
	.word    0x00000069          ; 021545C0
	.word    0x00000069          ; 021545C4
	.word    0x0000006A          ; 021545C8
	.word    0x0000006A          ; 021545CC
	.word    0x0000006B          ; 021545D0
	.word    0x0000006B          ; 021545D4
	.word    0x0000006C          ; 021545D8
	.word    0x0000006C          ; 021545DC
	.word    0x0000006D          ; 021545E0
	.word    0x0000006D          ; 021545E4
	.word    0x0000006E          ; 021545E8
	.word    0x0000006E          ; 021545EC
	.word    0x0000006F          ; 021545F0
	.word    0x0000006F          ; 021545F4
	.word    0x00000070          ; 021545F8
	.word    0x00000070          ; 021545FC
	.word    0x00000071          ; 02154600
	.word    0x00000071          ; 02154604
	.word    0x00000072          ; 02154608
	.word    0x00000072          ; 0215460C
	.word    0x00000073          ; 02154610
	.word    0x00000073          ; 02154614
	.word    0x00000074          ; 02154618
	.word    0x00000074          ; 0215461C
	.word    0x00000075          ; 02154620
	.word    0x00000075          ; 02154624
	.word    0x00000076          ; 02154628
	.word    0x00000076          ; 0215462C
	.word    0x00000077          ; 02154630
	.word    0x00000077          ; 02154634
	.word    0x00000078          ; 02154638
	.word    0x00000078          ; 0215463C
	.word    0x00000079          ; 02154640
	.word    0x00000079          ; 02154644
	.word    0x0000007A          ; 02154648
	.word    0x0000007A          ; 0215464C
	.word    0x0000007B          ; 02154650
	.word    0x0000007B          ; 02154654
	.word    0x0000007C          ; 02154658
	.word    0x0000007C          ; 0215465C
	.word    0x0000007D          ; 02154660
	.word    0x0000007D          ; 02154664
	.word    0x0000007E          ; 02154668
	.word    0x0000007E          ; 0215466C
	.word    0x0000007F          ; 02154670
	.word    0x0000007F          ; 02154674
	.word    0x00000080          ; 02154678
	.word    0x00000080          ; 0215467C
	.word    0x00000081          ; 02154680
	.word    0x00000081          ; 02154684
	.word    0x00000082          ; 02154688
	.word    0x00000082          ; 0215468C
	.word    0x00000083          ; 02154690
	.word    0x00000083          ; 02154694
	.word    0x00000084          ; 02154698
	.word    0x00000084          ; 0215469C
	.word    0x00000085          ; 021546A0
	.word    0x00000085          ; 021546A4
	.word    0x00000086          ; 021546A8
	.word    0x00000086          ; 021546AC
	.word    0x00000087          ; 021546B0
	.word    0x00000087          ; 021546B4
	.word    0x00000088          ; 021546B8
	.word    0x00000088          ; 021546BC
	.word    0x00000089          ; 021546C0
	.word    0x00000089          ; 021546C4
	.word    0x0000008A          ; 021546C8
	.word    0x0000008A          ; 021546CC
	.word    0x0000008B          ; 021546D0
	.word    0x0000008B          ; 021546D4
	.word    0x0000008C          ; 021546D8
	.word    0x0000008C          ; 021546DC
	.word    0x0000008D          ; 021546E0
	.word    0x0000008D          ; 021546E4
	.word    0x0000008E          ; 021546E8
	.word    0x0000008E          ; 021546EC
	.word    0x0000008F          ; 021546F0
	.word    0x0000008F          ; 021546F4
	.word    0x00000090          ; 021546F8
	.word    0x00000090          ; 021546FC
	.word    0x00000091          ; 02154700
	.word    0x00000091          ; 02154704
	.word    0x00000092          ; 02154708
	.word    0x00000092          ; 0215470C
	.word    0x00000093          ; 02154710
	.word    0x00000093          ; 02154714
	.word    0x00000094          ; 02154718
	.word    0x00000094          ; 0215471C
	.word    0x00000095          ; 02154720
	.word    0x00000095          ; 02154724
	.word    0x00000096          ; 02154728
	.word    0x00000096          ; 0215472C
	.word    0x00000097          ; 02154730
	.word    0x00000097          ; 02154734
	.word    0x00000098          ; 02154738
	.word    0x00000098          ; 0215473C
	.word    0x00000099          ; 02154740
	.word    0x00000099          ; 02154744
	.word    0x0000009A          ; 02154748
	.word    0x0000009A          ; 0215474C
	.word    0x0000009B          ; 02154750
	.word    0x0000009B          ; 02154754
	.word    0x0000009C          ; 02154758
	.word    0x0000009C          ; 0215475C
	.word    0x0000009D          ; 02154760
	.word    0x0000009D          ; 02154764
	.word    0x0000009E          ; 02154768
	.word    0x0000009E          ; 0215476C
	.word    0x0000009F          ; 02154770
	.word    0x0000009F          ; 02154774
	.word    0x000000A0          ; 02154778
	.word    0x000000A0          ; 0215477C
	.word    0x000000A1          ; 02154780
	.word    0x000000A1          ; 02154784
	.word    0x000000A2          ; 02154788
	.word    0x000000A2          ; 0215478C
	.word    0x000000A3          ; 02154790
	.word    0x000000A3          ; 02154794
	.word    0x000000A4          ; 02154798
	.word    0x000000A4          ; 0215479C
	.word    0x000000A5          ; 021547A0
	.word    0x000000A5          ; 021547A4
	.word    0x000000A6          ; 021547A8
	.word    0x000000A6          ; 021547AC
	.word    0x000000A7          ; 021547B0
	.word    0x000000A7          ; 021547B4
	.word    0x000000A8          ; 021547B8
	.word    0x000000A8          ; 021547BC
	.word    0x000000A9          ; 021547C0
	.word    0x000000A9          ; 021547C4
	.word    0x000000AA          ; 021547C8
	.word    0x000000AA          ; 021547CC
	.word    0x000000AB          ; 021547D0
	.word    0x000000AB          ; 021547D4
	.word    0x000000AC          ; 021547D8
	.word    0x000000AC          ; 021547DC
	.word    0x000000AD          ; 021547E0
	.word    0x000000AD          ; 021547E4
	.word    0x000000AE          ; 021547E8
	.word    0x000000AE          ; 021547EC
	.word    0x000000AF          ; 021547F0
	.word    0x000000AF          ; 021547F4
	.word    0x000000B0          ; 021547F8
	.word    0x000000B0          ; 021547FC
	.word    0x000000B1          ; 02154800
	.word    0x000000B1          ; 02154804
	.word    0x000000B2          ; 02154808
	.word    0x000000B2          ; 0215480C
	.word    0x000000B3          ; 02154810
	.word    0x000000B3          ; 02154814
	.word    0x000000B4          ; 02154818
	.word    0x000000B4          ; 0215481C
	.word    0x000000B5          ; 02154820
	.word    0x000000B5          ; 02154824
	.word    0x000000B6          ; 02154828
	.word    0x000000B6          ; 0215482C
	.word    0x000000B7          ; 02154830
	.word    0x000000B7          ; 02154834
	.word    0x000000B8          ; 02154838
	.word    0x000000B8          ; 0215483C
	.word    0x000000B9          ; 02154840
	.word    0x000000B9          ; 02154844
	.word    0x000000BA          ; 02154848
	.word    0x000000BA          ; 0215484C
	.word    0x000000BB          ; 02154850
	.word    0x000000BB          ; 02154854
	.word    0x000000BC          ; 02154858
	.word    0x000000BC          ; 0215485C
	.word    0x000000BD          ; 02154860
	.word    0x000000BD          ; 02154864
	.word    0x000000BE          ; 02154868
	.word    0x000000BE          ; 0215486C
	.word    0x000000BF          ; 02154870
	.word    0x000000BF          ; 02154874
	.word    0x000000C0          ; 02154878
	.word    0x000000C0          ; 0215487C
	.word    0x000000C1          ; 02154880
	.word    0x000000C1          ; 02154884
	.word    0x000000C2          ; 02154888
	.word    0x000000C2          ; 0215488C
	.word    0x000000C3          ; 02154890
	.word    0x000000C3          ; 02154894
	.word    0x000000C4          ; 02154898
	.word    0x000000C4          ; 0215489C
	.word    0x000000C5          ; 021548A0
	.word    0x000000C5          ; 021548A4
	.word    0x000000C6          ; 021548A8
	.word    0x000000C6          ; 021548AC
	.word    0x000000C7          ; 021548B0
	.word    0x000000C7          ; 021548B4
	.word    0x000000C8          ; 021548B8
	.word    0x000000C8          ; 021548BC
	.word    0x000000C9          ; 021548C0
	.word    0x000000C9          ; 021548C4
	.word    0x000000CA          ; 021548C8
	.word    0x000000CA          ; 021548CC
	.word    0x000000CB          ; 021548D0
	.word    0x000000CB          ; 021548D4
	.word    0x000000CC          ; 021548D8
	.word    0x000000CC          ; 021548DC
	.word    0x000000CD          ; 021548E0
	.word    0x000000CD          ; 021548E4
	.word    0x000000CE          ; 021548E8
	.word    0x000000CE          ; 021548EC
	.word    0x000000CF          ; 021548F0
	.word    0x000000CF          ; 021548F4
	.word    0x000000D0          ; 021548F8
	.word    0x000000D0          ; 021548FC
	.word    0x000000D1          ; 02154900
	.word    0x000000D1          ; 02154904
	.word    0x000000D2          ; 02154908
	.word    0x000000D2          ; 0215490C
	.word    0x000000D3          ; 02154910
	.word    0x000000D3          ; 02154914
	.word    0x000000D4          ; 02154918
	.word    0x000000D4          ; 0215491C
	.word    0x000000D5          ; 02154920
	.word    0x000000D5          ; 02154924
	.word    0x000000D6          ; 02154928
	.word    0x000000D6          ; 0215492C
	.word    0x000000D7          ; 02154930
	.word    0x000000D7          ; 02154934
	.word    0x000000D8          ; 02154938
	.word    0x000000D8          ; 0215493C
	.word    0x000000D9          ; 02154940
	.word    0x000000D9          ; 02154944
	.word    0x000000DA          ; 02154948
	.word    0x000000DA          ; 0215494C
	.word    0x000000DB          ; 02154950
	.word    0x000000DB          ; 02154954
	.word    0x000000DC          ; 02154958
	.word    0x000000DC          ; 0215495C
	.word    0x000000DD          ; 02154960
	.word    0x000000DD          ; 02154964
	.word    0x000000DE          ; 02154968
	.word    0x000000DE          ; 0215496C
	.word    0x000000DF          ; 02154970
	.word    0x000000DF          ; 02154974
	.word    0x000000E0          ; 02154978
	.word    0x000000E0          ; 0215497C
	.word    0x000000E1          ; 02154980
	.word    0x000000E1          ; 02154984
	.word    0x000000E2          ; 02154988
	.word    0x000000E2          ; 0215498C
	.word    0x000000E3          ; 02154990
	.word    0x000000E3          ; 02154994
	.word    0x000000E4          ; 02154998
	.word    0x000000E4          ; 0215499C
	.word    0x000000E5          ; 021549A0
	.word    0x000000E5          ; 021549A4
	.word    0x000000E6          ; 021549A8
	.word    0x000000E6          ; 021549AC
	.word    0x000000E7          ; 021549B0
	.word    0x000000E7          ; 021549B4
	.word    0x000000E8          ; 021549B8
	.word    0x000000E8          ; 021549BC
	.word    0x000000E9          ; 021549C0
	.word    0x000000E9          ; 021549C4
	.word    0x000000EA          ; 021549C8
	.word    0x000000EA          ; 021549CC
	.word    0x000000EB          ; 021549D0
	.word    0x000000EB          ; 021549D4
	.word    0x000000EC          ; 021549D8
	.word    0x000000EC          ; 021549DC
	.word    0x000000ED          ; 021549E0
	.word    0x000000ED          ; 021549E4
	.word    0x000000EE          ; 021549E8
	.word    0x000000EE          ; 021549EC
	.word    0x000000EF          ; 021549F0
	.word    0x000000EF          ; 021549F4
	.word    0x000000F0          ; 021549F8
	.word    0x000000F0          ; 021549FC
	.word    0x000000F1          ; 02154A00
	.word    0x000000F1          ; 02154A04
	.word    0x000000F2          ; 02154A08
	.word    0x000000F2          ; 02154A0C
	.word    0x000000F3          ; 02154A10
	.word    0x000000F3          ; 02154A14
	.word    0x000000F4          ; 02154A18
	.word    0x000000F4          ; 02154A1C
	.word    0x000000F5          ; 02154A20
	.word    0x000000F5          ; 02154A24
	.word    0x000000F6          ; 02154A28
	.word    0x000000F6          ; 02154A2C
	.word    0x000000F7          ; 02154A30
	.word    0x000000F7          ; 02154A34
	.word    0x000000F8          ; 02154A38
	.word    0x000000F8          ; 02154A3C
	.word    0x000000F9          ; 02154A40
	.word    0x000000F9          ; 02154A44
	.word    0x000000FA          ; 02154A48
	.word    0x000000FA          ; 02154A4C
	.word    0x000000FB          ; 02154A50
	.word    0x000000FB          ; 02154A54
	.word    0x000000FC          ; 02154A58
	.word    0x000000FC          ; 02154A5C
	.word    0x000000FD          ; 02154A60
	.word    0x000000FD          ; 02154A64
	.word    0x000000FE          ; 02154A68
	.word    0x000000FE          ; 02154A6C
	.word    0x000000FF          ; 02154A70
	.word    0x000000FF          ; 02154A74
	.word    0x00000100          ; 02154A78
	.word    0x00000100          ; 02154A7C
	.word    0x00000101          ; 02154A80
	.word    0x00000101          ; 02154A84
	.word    0x00000102          ; 02154A88
	.word    0x00000102          ; 02154A8C
	.word    0x00000103          ; 02154A90
	.word    0x00000103          ; 02154A94
	.word    0x00000104          ; 02154A98
	.word    0x00000104          ; 02154A9C
	.word    0x00000105          ; 02154AA0
	.word    0x00000105          ; 02154AA4
	.word    0x00000106          ; 02154AA8
	.word    0x00000106          ; 02154AAC
	.word    0x00000107          ; 02154AB0
	.word    0x00000107          ; 02154AB4
	.word    0x00000108          ; 02154AB8
	.word    0x00000108          ; 02154ABC
	.word    0x00000109          ; 02154AC0
	.word    0x00000109          ; 02154AC4
	.word    0x0000010A          ; 02154AC8
	.word    0x0000010A          ; 02154ACC
	.word    0x0000010B          ; 02154AD0
	.word    0x0000010B          ; 02154AD4
	.word    0x0000010C          ; 02154AD8
	.word    0x0000010C          ; 02154ADC
	.word    0x0000010D          ; 02154AE0
	.word    0x0000010D          ; 02154AE4
	.word    0x0000010E          ; 02154AE8
	.word    0x0000010E          ; 02154AEC
	.word    0x0000010F          ; 02154AF0
	.word    0x0000010F          ; 02154AF4
	.word    0x00000110          ; 02154AF8
	.word    0x00000110          ; 02154AFC
	.word    0x00000111          ; 02154B00
	.word    0x00000111          ; 02154B04
	.word    0x00000112          ; 02154B08
	.word    0x00000112          ; 02154B0C
	.word    0x00000113          ; 02154B10
	.word    0x00000113          ; 02154B14
	.word    0x00000114          ; 02154B18
	.word    0x00000114          ; 02154B1C
	.word    0x00000115          ; 02154B20
	.word    0x00000115          ; 02154B24
	.word    0x00000116          ; 02154B28
	.word    0x00000116          ; 02154B2C
	.word    0x00000117          ; 02154B30
	.word    0x00000117          ; 02154B34
	.word    0x00000118          ; 02154B38
	.word    0x00000118          ; 02154B3C
	.word    0x00000119          ; 02154B40
	.word    0x00000119          ; 02154B44
	.word    0x0000011A          ; 02154B48
	.word    0x0000011A          ; 02154B4C
	.word    0x0000011B          ; 02154B50
	.word    0x0000011B          ; 02154B54
	.word    0x0000011C          ; 02154B58
	.word    0x0000011C          ; 02154B5C
	.word    0x0000011D          ; 02154B60
	.word    0x0000011D          ; 02154B64
	.word    0x0000011E          ; 02154B68
	.word    0x0000011E          ; 02154B6C
	.word    0x0000011F          ; 02154B70
	.word    0x0000011F          ; 02154B74
	.word    0x00000120          ; 02154B78
	.word    0x00000120          ; 02154B7C
	.word    0x00000121          ; 02154B80
	.word    0x00000121          ; 02154B84
	.word    0x00000122          ; 02154B88
	.word    0x00000122          ; 02154B8C
	.word    0x00000123          ; 02154B90
	.word    0x00000123          ; 02154B94
	.word    0x00000124          ; 02154B98
	.word    0x00000124          ; 02154B9C
	.word    0x00000125          ; 02154BA0
	.word    0x00000125          ; 02154BA4
	.word    0x00000126          ; 02154BA8
	.word    0x00000126          ; 02154BAC
	.word    0x00000127          ; 02154BB0
	.word    0x00000127          ; 02154BB4
	.word    0x00000128          ; 02154BB8
	.word    0x00000128          ; 02154BBC
	.word    0x00000129          ; 02154BC0
	.word    0x00000129          ; 02154BC4
	.word    0x0000012A          ; 02154BC8
	.word    0x0000012A          ; 02154BCC
	.word    0x0000012B          ; 02154BD0
	.word    0x0000012B          ; 02154BD4
	.word    0x0000012C          ; 02154BD8
	.word    0x0000012C          ; 02154BDC
	.word    0x0000012D          ; 02154BE0
	.word    0x0000012D          ; 02154BE4
	.word    0x0000012E          ; 02154BE8
	.word    0x0000012E          ; 02154BEC
	.word    0x0000012F          ; 02154BF0
	.word    0x0000012F          ; 02154BF4
	.word    0x00000130          ; 02154BF8
	.word    0x00000130          ; 02154BFC
	.word    0x00000131          ; 02154C00
	.word    0x00000131          ; 02154C04
	.word    0x00000132          ; 02154C08
	.word    0x00000132          ; 02154C0C
	.word    0x00000133          ; 02154C10
	.word    0x00000133          ; 02154C14
	.word    0x00000134          ; 02154C18
	.word    0x00000134          ; 02154C1C
	.word    0x00000135          ; 02154C20
	.word    0x00000135          ; 02154C24
	.word    0x00000136          ; 02154C28
	.word    0x00000136          ; 02154C2C
	.word    0x00000137          ; 02154C30
	.word    0x00000137          ; 02154C34
	.word    0x00000138          ; 02154C38
	.word    0x00000138          ; 02154C3C
	.word    0x00000139          ; 02154C40
	.word    0x00000139          ; 02154C44
	.word    0x0000013A          ; 02154C48
	.word    0x0000013A          ; 02154C4C
	.word    0x0000013B          ; 02154C50
	.word    0x0000013B          ; 02154C54
	.word    0x0000013C          ; 02154C58
	.word    0x0000013C          ; 02154C5C
	.word    0x0000013D          ; 02154C60
	.word    0x0000013D          ; 02154C64
	.word    0x0000013E          ; 02154C68
	.word    0x0000013E          ; 02154C6C
	.word    0x0000013F          ; 02154C70
	.word    0x0000013F          ; 02154C74
	.word    0x00000140          ; 02154C78
	.word    0x00000140          ; 02154C7C
	.word    0x00000141          ; 02154C80
	.word    0x00000141          ; 02154C84
	.word    0x00000142          ; 02154C88
	.word    0x00000142          ; 02154C8C
	.word    0x00000143          ; 02154C90
	.word    0x00000143          ; 02154C94
	.word    0x00000144          ; 02154C98
	.word    0x00000144          ; 02154C9C
	.word    0x00000145          ; 02154CA0
	.word    0x00000145          ; 02154CA4
	.word    0x00000146          ; 02154CA8
	.word    0x00000146          ; 02154CAC
	.word    0x00000147          ; 02154CB0
	.word    0x00000147          ; 02154CB4
	.word    0x00000148          ; 02154CB8
	.word    0x00000148          ; 02154CBC
	.word    0x00000149          ; 02154CC0
	.word    0x00000149          ; 02154CC4
	.word    0x0000014A          ; 02154CC8
	.word    0x0000014A          ; 02154CCC
	.word    0x0000014B          ; 02154CD0
	.word    0x0000014B          ; 02154CD4
	.word    0x0000014C          ; 02154CD8
	.word    0x0000014C          ; 02154CDC
	.word    0x0000014D          ; 02154CE0
	.word    0x0000014D          ; 02154CE4
	.word    0x0000014E          ; 02154CE8
	.word    0x0000014E          ; 02154CEC
	.word    0x0000014F          ; 02154CF0
	.word    0x0000014F          ; 02154CF4
	.word    0x00000150          ; 02154CF8
	.word    0x00000150          ; 02154CFC
	.word    0x00000151          ; 02154D00
	.word    0x00000151          ; 02154D04
	.word    0x00000152          ; 02154D08
	.word    0x00000152          ; 02154D0C
	.word    0x00000153          ; 02154D10
	.word    0x00000153          ; 02154D14
	.word    0x00000154          ; 02154D18
	.word    0x00000154          ; 02154D1C
	.word    0x00000155          ; 02154D20
	.word    0x00000155          ; 02154D24
	.word    0x00000156          ; 02154D28
	.word    0x00000156          ; 02154D2C
	.word    0x00000157          ; 02154D30
	.word    0x00000157          ; 02154D34
	.word    0x00000158          ; 02154D38
	.word    0x00000158          ; 02154D3C
	.word    0x00000159          ; 02154D40
	.word    0x00000159          ; 02154D44
	.word    0x0000015A          ; 02154D48
	.word    0x0000015A          ; 02154D4C
	.word    0x0000015B          ; 02154D50
	.word    0x0000015B          ; 02154D54
	.word    0x0000015C          ; 02154D58
	.word    0x0000015C          ; 02154D5C
	.word    0x0000015D          ; 02154D60
	.word    0x0000015D          ; 02154D64
	.word    0x0000015E          ; 02154D68
	.word    0x0000015E          ; 02154D6C
	.word    0x0000015F          ; 02154D70
	.word    0x0000015F          ; 02154D74
	.word    0x00000160          ; 02154D78
	.word    0x00000160          ; 02154D7C
	.word    0x00000161          ; 02154D80
	.word    0x00000161          ; 02154D84
	.word    0x00000162          ; 02154D88
	.word    0x00000162          ; 02154D8C
	.word    0x00000163          ; 02154D90
	.word    0x00000163          ; 02154D94
	.word    0x00000164          ; 02154D98
	.word    0x00000164          ; 02154D9C
	.word    0x00000165          ; 02154DA0
	.word    0x00000165          ; 02154DA4
	.word    0x00000166          ; 02154DA8
	.word    0x00000166          ; 02154DAC
	.word    0x00000167          ; 02154DB0
	.word    0x00000167          ; 02154DB4
	.word    0x00000168          ; 02154DB8
	.word    0x00000168          ; 02154DBC
	.word    0x00000169          ; 02154DC0
	.word    0x00000169          ; 02154DC4
	.word    0x0000016A          ; 02154DC8
	.word    0x0000016A          ; 02154DCC
	.word    0x0000016B          ; 02154DD0
	.word    0x0000016B          ; 02154DD4
	.word    0x0000016C          ; 02154DD8
	.word    0x0000016C          ; 02154DDC
	.word    0x0000016D          ; 02154DE0
	.word    0x0000016D          ; 02154DE4
	.word    0x0000016E          ; 02154DE8
	.word    0x0000016E          ; 02154DEC
	.word    0x0000016F          ; 02154DF0
	.word    0x0000016F          ; 02154DF4
	.word    0x00000170          ; 02154DF8
	.word    0x00000170          ; 02154DFC
	.word    0x00000171          ; 02154E00
	.word    0x00000171          ; 02154E04
	.word    0x00000172          ; 02154E08
	.word    0x00000172          ; 02154E0C
	.word    0x00000173          ; 02154E10
	.word    0x00000173          ; 02154E14
	.word    0x00000174          ; 02154E18
	.word    0x00000174          ; 02154E1C
	.word    0x00000175          ; 02154E20
	.word    0x00000175          ; 02154E24
	.word    0x00000176          ; 02154E28
	.word    0x00000176          ; 02154E2C
	.word    0x00000177          ; 02154E30
	.word    0x00000177          ; 02154E34
	.word    0xFFFFFFFF          ; 02154E38
	.word    0x00000178          ; 02154E3C
	.word    0xFFFFFFFF          ; 02154E40
	.word    0x00000179          ; 02154E44
	.word    0xFFFFFFFF          ; 02154E48
	.word    0x0000017A          ; 02154E4C
	.word    0xFFFFFFFF          ; 02154E50
	.word    0x0000017B          ; 02154E54
	.word    0xFFFFFFFF          ; 02154E58
	.word    0x0000017C          ; 02154E5C
	.word    0xFFFFFFFF          ; 02154E60
	.word    0x0000017D          ; 02154E64
	.word    0xFFFFFFFF          ; 02154E68
	.word    0x0000017E          ; 02154E6C
	.word    0xFFFFFFFF          ; 02154E70
	.word    0x0000017F          ; 02154E74
	.word    0xFFFFFFFF          ; 02154E78
	.word    0x00000180          ; 02154E7C
	.word    0xFFFFFFFF          ; 02154E80
	.word    0x00000181          ; 02154E84
	.word    0xFFFFFFFF          ; 02154E88
	.word    0x00000182          ; 02154E8C
	.word    0xFFFFFFFF          ; 02154E90
	.word    0x00000183          ; 02154E94
	.word    0xFFFFFFFF          ; 02154E98
	.word    0x00000184          ; 02154E9C
	.word    0xFFFFFFFF          ; 02154EA0
	.word    0x00000185          ; 02154EA4
	.word    0xFFFFFFFF          ; 02154EA8
	.word    0x00000186          ; 02154EAC
	.word    0xFFFFFFFF          ; 02154EB0
	.word    0x00000187          ; 02154EB4
	.word    0xFFFFFFFF          ; 02154EB8
	.word    0x00000188          ; 02154EBC
	.word    0xFFFFFFFF          ; 02154EC0
	.word    0x00000189          ; 02154EC4
	.word    0xFFFFFFFF          ; 02154EC8
	.word    0x0000018A          ; 02154ECC
	.word    0xFFFFFFFF          ; 02154ED0
	.word    0x0000018B          ; 02154ED4
	.word    0xFFFFFFFF          ; 02154ED8
	.word    0x0000018C          ; 02154EDC
	.word    0xFFFFFFFF          ; 02154EE0
	.word    0x0000018D          ; 02154EE4
	.word    0xFFFFFFFF          ; 02154EE8
	.word    0x0000018E          ; 02154EEC
	.word    0xFFFFFFFF          ; 02154EF0
	.word    0x0000018F          ; 02154EF4
	.word    0xFFFFFFFF          ; 02154EF8
	.word    0x00000190          ; 02154EFC
	.word    0xFFFFFFFF          ; 02154F00
	.word    0x00000191          ; 02154F04
	.word    0xFFFFFFFF          ; 02154F08
	.word    0x00000192          ; 02154F0C
	.word    0xFFFFFFFF          ; 02154F10
	.word    0x00000193          ; 02154F14
	.word    0xFFFFFFFF          ; 02154F18
	.word    0x00000194          ; 02154F1C
	.word    0xFFFFFFFF          ; 02154F20
	.word    0x00000195          ; 02154F24
	.word    0xFFFFFFFF          ; 02154F28
	.word    0x00000196          ; 02154F2C
	.word    0xFFFFFFFF          ; 02154F30
	.word    0x00000197          ; 02154F34
	.word    0xFFFFFFFF          ; 02154F38
	.word    0x00000198          ; 02154F3C
	.word    0xFFFFFFFF          ; 02154F40
	.word    0x00000199          ; 02154F44
	.word    0xFFFFFFFF          ; 02154F48
	.word    0x0000019A          ; 02154F4C
	.word    0xFFFFFFFF          ; 02154F50
	.word    0x0000019B          ; 02154F54
	.word    0xFFFFFFFF          ; 02154F58
	.word    0x0000019C          ; 02154F5C
	.word    0xFFFFFFFF          ; 02154F60
	.word    0x0000019D          ; 02154F64
	.word    0xFFFFFFFF          ; 02154F68
	.word    0x0000019E          ; 02154F6C
	.word    0xFFFFFFFF          ; 02154F70
	.word    0x0000019F          ; 02154F74
	.word    0xFFFFFFFF          ; 02154F78
	.word    0x000001A0          ; 02154F7C
	.word    0xFFFFFFFF          ; 02154F80
	.word    0x000001A1          ; 02154F84
	.word    0xFFFFFFFF          ; 02154F88
	.word    0x000001A2          ; 02154F8C
	.word    0xFFFFFFFF          ; 02154F90
	.word    0x000001A3          ; 02154F94
	.word    0xFFFFFFFF          ; 02154F98
	.word    0x000001A4          ; 02154F9C
	.word    0xFFFFFFFF          ; 02154FA0
	.word    0x000001A5          ; 02154FA4
	.word    0xFFFFFFFF          ; 02154FA8
	.word    0x000001A6          ; 02154FAC
	.word    0xFFFFFFFF          ; 02154FB0
	.word    0x000001A7          ; 02154FB4
	.word    0xFFFFFFFF          ; 02154FB8
	.word    0x000001A8          ; 02154FBC
	.word    0xFFFFFFFF          ; 02154FC0
	.word    0x000001A9          ; 02154FC4
	.word    0xFFFFFFFF          ; 02154FC8
	.word    0x000001AA          ; 02154FCC
	.word    0xFFFFFFFF          ; 02154FD0
	.word    0x000001AB          ; 02154FD4
	.word    0xFFFFFFFF          ; 02154FD8
	.word    0x000001AC          ; 02154FDC
	.word    0xFFFFFFFF          ; 02154FE0
	.word    0x000001AD          ; 02154FE4
	.word    0xFFFFFFFF          ; 02154FE8
	.word    0x000001AE          ; 02154FEC
	.word    0xFFFFFFFF          ; 02154FF0
	.word    0x000001AF          ; 02154FF4
	.word    0xFFFFFFFF          ; 02154FF8
	.word    0x000001B0          ; 02154FFC
	.word    0xFFFFFFFF          ; 02155000
	.word    0x000001B1          ; 02155004
	.word    0xFFFFFFFF          ; 02155008
	.word    0x000001B2          ; 0215500C
	.word    0xFFFFFFFF          ; 02155010
	.word    0x000001B3          ; 02155014
	.word    0xFFFFFFFF          ; 02155018
	.word    0x000001B4          ; 0215501C
	.word    0xFFFFFFFF          ; 02155020
	.word    0x000001B5          ; 02155024
	.word    0xFFFFFFFF          ; 02155028
	.word    0x000001B6          ; 0215502C
	.word    0xFFFFFFFF          ; 02155030
	.word    0x000001B7          ; 02155034
	.word    0xFFFFFFFF          ; 02155038
	.word    0x000001B8          ; 0215503C
	.word    0xFFFFFFFF          ; 02155040
	.word    0x000001B9          ; 02155044
	.word    0xFFFFFFFF          ; 02155048
	.word    0x000001BA          ; 0215504C
	.word    0xFFFFFFFF          ; 02155050
	.word    0x000001BB          ; 02155054
	.word    0xFFFFFFFF          ; 02155058
	.word    0x000001BC          ; 0215505C
	.word    0xFFFFFFFF          ; 02155060
	.word    0x000001BD          ; 02155064
	.word    0xFFFFFFFF          ; 02155068
	.word    0x000001BE          ; 0215506C
	.word    0xFFFFFFFF          ; 02155070
	.word    0x000001BF          ; 02155074
	.word    0xFFFFFFFF          ; 02155078
	.word    0x000001C0          ; 0215507C
	.word    0xFFFFFFFF          ; 02155080
	.word    0x000001C1          ; 02155084
	.word    0xFFFFFFFF          ; 02155088
	.word    0x000001C2          ; 0215508C
	.word    0xFFFFFFFF          ; 02155090
	.word    0x000001C3          ; 02155094
	.word    0xFFFFFFFF          ; 02155098
	.word    0x000001C4          ; 0215509C
	.word    0xFFFFFFFF          ; 021550A0
	.word    0x000001C5          ; 021550A4
	.word    0xFFFFFFFF          ; 021550A8
	.word    0x000001C6          ; 021550AC
	.word    0xFFFFFFFF          ; 021550B0
	.word    0x000001C7          ; 021550B4
	.word    0xFFFFFFFF          ; 021550B8
	.word    0x000001C8          ; 021550BC
	.word    0xFFFFFFFF          ; 021550C0
	.word    0x000001C9          ; 021550C4
	.word    0xFFFFFFFF          ; 021550C8
	.word    0x000001CA          ; 021550CC
	.word    0xFFFFFFFF          ; 021550D0
	.word    0x000001CB          ; 021550D4
	.word    0xFFFFFFFF          ; 021550D8
	.word    0x000001CC          ; 021550DC
	.word    0xFFFFFFFF          ; 021550E0
	.word    0x000001CD          ; 021550E4
	.word    0xFFFFFFFF          ; 021550E8
	.word    0x000001CE          ; 021550EC
	.word    0xFFFFFFFF          ; 021550F0
	.word    0x000001CF          ; 021550F4
	.word    0xFFFFFFFF          ; 021550F8
	.word    0x000001D0          ; 021550FC
	.word    0xFFFFFFFF          ; 02155100
	.word    0x000001D1          ; 02155104
	.word    0xFFFFFFFF          ; 02155108
	.word    0x000001D2          ; 0215510C
	.word    0xFFFFFFFF          ; 02155110
	.word    0x000001D3          ; 02155114
	.word    0xFFFFFFFF          ; 02155118
	.word    0x000001D4          ; 0215511C
	.word    0xFFFFFFFF          ; 02155120
	.word    0x000001D5          ; 02155124
	.word    0xFFFFFFFF          ; 02155128
	.word    0x000001D6          ; 0215512C
	.word    0xFFFFFFFF          ; 02155130
	.word    0x000001D7          ; 02155134
	.word    0xFFFFFFFF          ; 02155138
	.word    0x000001D8          ; 0215513C
	.word    0xFFFFFFFF          ; 02155140
	.word    0x000001D9          ; 02155144
	.word    0xFFFFFFFF          ; 02155148
	.word    0x000001DA          ; 0215514C
	.word    0xFFFFFFFF          ; 02155150
	.word    0x000001DB          ; 02155154
	.word    0xFFFFFFFF          ; 02155158
	.word    0x000001DC          ; 0215515C
	.word    0xFFFFFFFF          ; 02155160
	.word    0x000001DD          ; 02155164
	.word    0xFFFFFFFF          ; 02155168
	.word    0x000001DE          ; 0215516C
	.word    0xFFFFFFFF          ; 02155170
	.word    0x000001DF          ; 02155174
	.word    0xFFFFFFFF          ; 02155178
	.word    0x000001E0          ; 0215517C
	.word    0xFFFFFFFF          ; 02155180
	.word    0x000001E1          ; 02155184
	.word    0xFFFFFFFF          ; 02155188
	.word    0x000001E2          ; 0215518C
	.word    0xFFFFFFFF          ; 02155190
	.word    0x000001E3          ; 02155194
	.word    0xFFFFFFFF          ; 02155198
	.word    0x000001E4          ; 0215519C
	.word    0xFFFFFFFF          ; 021551A0
	.word    0x000001E5          ; 021551A4
	.word    0xFFFFFFFF          ; 021551A8
	.word    0x000001E6          ; 021551AC
	.word    0xFFFFFFFF          ; 021551B0
	.word    0x000001E7          ; 021551B4
	.word    0xFFFFFFFF          ; 021551B8
	.word    0x000001E8          ; 021551BC
	.word    0xFFFFFFFF          ; 021551C0
	.word    0x000001E9          ; 021551C4
	.word    0xFFFFFFFF          ; 021551C8
	.word    0x000001EA          ; 021551CC
	.word    0xFFFFFFFF          ; 021551D0
	.word    0x000001EB          ; 021551D4
	.word    0xFFFFFFFF          ; 021551D8
	.word    0x000001EC          ; 021551DC
	.word    0xFFFFFFFF          ; 021551E0
	.word    0x000001ED          ; 021551E4
	.word    0xFFFFFFFF          ; 021551E8
	.word    0x000001EE          ; 021551EC
	.word    0xFFFFFFFF          ; 021551F0
	.word    0x000001EF          ; 021551F4
	.word    0xFFFFFFFF          ; 021551F8
	.word    0x000001F0          ; 021551FC
	.word    0xFFFFFFFF          ; 02155200
	.word    0x000001F1          ; 02155204
	.word    0xFFFFFFFF          ; 02155208
	.word    0x000001F2          ; 0215520C
	.word    0xFFFFFFFF          ; 02155210
	.word    0x000001F3          ; 02155214
	.word    0xFFFFFFFF          ; 02155218
	.word    0x000001F4          ; 0215521C
	.word    0xFFFFFFFF          ; 02155220
	.word    0x000001F5          ; 02155224
	.word    0xFFFFFFFF          ; 02155228
	.word    0x000001F6          ; 0215522C
	.word    0xFFFFFFFF          ; 02155230
	.word    0x000001F7          ; 02155234
	.word    0xFFFFFFFF          ; 02155238
	.word    0x000001F8          ; 0215523C
	.word    0xFFFFFFFF          ; 02155240
	.word    0x000001F9          ; 02155244
	.word    0xFFFFFFFF          ; 02155248
	.word    0x000001FA          ; 0215524C
	.word    0xFFFFFFFF          ; 02155250
	.word    0x000001FB          ; 02155254
	.word    0xFFFFFFFF          ; 02155258
	.word    0x000001FC          ; 0215525C
	.word    0xFFFFFFFF          ; 02155260
	.word    0x000001FD          ; 02155264
	.word    0xFFFFFFFF          ; 02155268
	.word    0x000001FE          ; 0215526C
	.word    0xFFFFFFFF          ; 02155270
	.word    0x000001FF          ; 02155274
	.word    0xFFFFFFFF          ; 02155278
	.word    0x00000200          ; 0215527C
	.word    0xFFFFFFFF          ; 02155280
	.word    0x00000201          ; 02155284
	.word    0xFFFFFFFF          ; 02155288
	.word    0x00000202          ; 0215528C
	.word    0xFFFFFFFF          ; 02155290
	.word    0x00000203          ; 02155294
	.word    0xFFFFFFFF          ; 02155298
	.word    0x00000204          ; 0215529C
	.word    0xFFFFFFFF          ; 021552A0
	.word    0x00000205          ; 021552A4
	.word    0xFFFFFFFF          ; 021552A8
	.word    0x00000206          ; 021552AC
	.word    0xFFFFFFFF          ; 021552B0
	.word    0x00000207          ; 021552B4
	.word    0xFFFFFFFF          ; 021552B8
	.word    0x00000208          ; 021552BC
	.word    0xFFFFFFFF          ; 021552C0
	.word    0x00000209          ; 021552C4
	.word    0xFFFFFFFF          ; 021552C8
	.word    0x0000020A          ; 021552CC
	.word    0xFFFFFFFF          ; 021552D0
	.word    0x0000020B          ; 021552D4
	.word    0xFFFFFFFF          ; 021552D8
	.word    0x0000020C          ; 021552DC
	.word    0xFFFFFFFF          ; 021552E0
	.word    0x0000020D          ; 021552E4
	.word    0xFFFFFFFF          ; 021552E8
	.word    0x0000020E          ; 021552EC
	.word    0xFFFFFFFF          ; 021552F0
	.word    0x0000020F          ; 021552F4
	.word    0xFFFFFFFF          ; 021552F8
	.word    0x00000210          ; 021552FC
	.word    0xFFFFFFFF          ; 02155300
	.word    0x00000211          ; 02155304
	.word    0xFFFFFFFF          ; 02155308
	.word    0x00000212          ; 0215530C
	.word    0xFFFFFFFF          ; 02155310
	.word    0x00000213          ; 02155314
	.word    0xFFFFFFFF          ; 02155318
	.word    0x00000214          ; 0215531C
	.word    0xFFFFFFFF          ; 02155320
	.word    0x00000215          ; 02155324
	.word    0xFFFFFFFF          ; 02155328
	.word    0x00000216          ; 0215532C
	.word    0xFFFFFFFF          ; 02155330
	.word    0x00000217          ; 02155334
	.word    0xFFFFFFFF          ; 02155338
	.word    0x00000218          ; 0215533C
	.word    0xFFFFFFFF          ; 02155340
	.word    0x00000219          ; 02155344
	.word    0xFFFFFFFF          ; 02155348
	.word    0x0000021A          ; 0215534C
	.word    0xFFFFFFFF          ; 02155350
	.word    0x0000021B          ; 02155354
	.word    0xFFFFFFFF          ; 02155358
	.word    0x0000021C          ; 0215535C
	.word    0xFFFFFFFF          ; 02155360
	.word    0x0000021D          ; 02155364
	.word    0xFFFFFFFF          ; 02155368
	.word    0x0000021E          ; 0215536C
	.word    0xFFFFFFFF          ; 02155370
	.word    0x0000021F          ; 02155374
	.word    0xFFFFFFFF          ; 02155378
	.word    0x00000220          ; 0215537C
	.word    0xFFFFFFFF          ; 02155380
	.word    0x00000221          ; 02155384
	.word    0xFFFFFFFF          ; 02155388
	.word    0x00000222          ; 0215538C
	.word    0xFFFFFFFF          ; 02155390
	.word    0x00000223          ; 02155394
	.word    0xFFFFFFFF          ; 02155398
	.word    0x00000224          ; 0215539C
	.word    0xFFFFFFFF          ; 021553A0
	.word    0x00000225          ; 021553A4
	.word    0xFFFFFFFF          ; 021553A8
	.word    0x00000226          ; 021553AC
	.word    0xFFFFFFFF          ; 021553B0
	.word    0x00000227          ; 021553B4
	.word    0xFFFFFFFF          ; 021553B8
	.word    0x00000228          ; 021553BC
	.word    0xFFFFFFFF          ; 021553C0
	.word    0x00000229          ; 021553C4
	.word    0xFFFFFFFF          ; 021553C8
	.word    0x0000022A          ; 021553CC
	.word    0xFFFFFFFF          ; 021553D0
	.word    0x0000022B          ; 021553D4
	.word    0xFFFFFFFF          ; 021553D8
	.word    0x0000022C          ; 021553DC
	.word    0xFFFFFFFF          ; 021553E0
	.word    0x0000022D          ; 021553E4
	.word    0xFFFFFFFF          ; 021553E8
	.word    0x0000022E          ; 021553EC
	.word    0xFFFFFFFF          ; 021553F0
	.word    0x0000022F          ; 021553F4
	.word    0xFFFFFFFF          ; 021553F8
	.word    0x00000230          ; 021553FC
	.word    0xFFFFFFFF          ; 02155400
	.word    0x00000231          ; 02155404
	.word    0xFFFFFFFF          ; 02155408
	.word    0x00000232          ; 0215540C
	.word    0xFFFFFFFF          ; 02155410
	.word    0x00000233          ; 02155414
	.word    0xFFFFFFFF          ; 02155418
	.word    0x00000234          ; 0215541C
	.word    0xFFFFFFFF          ; 02155420
	.word    0x00000235          ; 02155424
	.word    0xFFFFFFFF          ; 02155428
	.word    0x00000236          ; 0215542C
	.word    0xFFFFFFFF          ; 02155430
	.word    0x00000237          ; 02155434
	.word    0xFFFFFFFF          ; 02155438
	.word    0x00000238          ; 0215543C
	.word    0xFFFFFFFF          ; 02155440
	.word    0x00000239          ; 02155444
	.word    0xFFFFFFFF          ; 02155448
	.word    0x0000023A          ; 0215544C
	.word    0xFFFFFFFF          ; 02155450
	.word    0x0000023B          ; 02155454
	.word    0xFFFFFFFF          ; 02155458
	.word    0x0000023C          ; 0215545C
	.word    0xFFFFFFFF          ; 02155460
	.word    0x0000023D          ; 02155464
	.word    0xFFFFFFFF          ; 02155468
	.word    0x0000023E          ; 0215546C
	.word    0xFFFFFFFF          ; 02155470
	.word    0x0000023F          ; 02155474
	.word    0xFFFFFFFF          ; 02155478
	.word    0x00000240          ; 0215547C
	.word    0xFFFFFFFF          ; 02155480
	.word    0x00000241          ; 02155484
	.word    0xFFFFFFFF          ; 02155488
	.word    0x00000242          ; 0215548C
	.word    0xFFFFFFFF          ; 02155490
	.word    0x00000243          ; 02155494
	.word    0xFFFFFFFF          ; 02155498
	.word    0x00000244          ; 0215549C
	.word    0xFFFFFFFF          ; 021554A0
	.word    0x00000245          ; 021554A4
	.word    0xFFFFFFFF          ; 021554A8
	.word    0x00000246          ; 021554AC
	.word    0xFFFFFFFF          ; 021554B0
	.word    0x00000247          ; 021554B4
	.word    0xFFFFFFFF          ; 021554B8
	.word    0x00000248          ; 021554BC
	.word    0xFFFFFFFF          ; 021554C0
	.word    0x00000249          ; 021554C4
	.word    0xFFFFFFFF          ; 021554C8
	.word    0x0000024A          ; 021554CC
	.word    0xFFFFFFFF          ; 021554D0
	.word    0x0000024B          ; 021554D4
	.word    0xFFFFFFFF          ; 021554D8
	.word    0x0000024C          ; 021554DC
	.word    0xFFFFFFFF          ; 021554E0
	.word    0x0000024D          ; 021554E4
	.word    0xFFFFFFFF          ; 021554E8
	.word    0x0000024E          ; 021554EC
	.word    0xFFFFFFFF          ; 021554F0
	.word    0x0000024F          ; 021554F4
	.word    0xFFFFFFFF          ; 021554F8
	.word    0x00000250          ; 021554FC
	.word    0xFFFFFFFF          ; 02155500
	.word    0x00000251          ; 02155504
	.word    0xFFFFFFFF          ; 02155508
	.word    0x00000252          ; 0215550C
	.word    0xFFFFFFFF          ; 02155510
	.word    0x00000253          ; 02155514
	.word    0xFFFFFFFF          ; 02155518
	.word    0x00000254          ; 0215551C
	.word    0xFFFFFFFF          ; 02155520
	.word    0x00000255          ; 02155524
	.word    0xFFFFFFFF          ; 02155528
	.word    0x00000256          ; 0215552C
	.word    0xFFFFFFFF          ; 02155530
	.word    0x00000257          ; 02155534
	.word    0xFFFFFFFF          ; 02155538
	.word    0x00000258          ; 0215553C
	.word    0xFFFFFFFF          ; 02155540
	.word    0x00000259          ; 02155544
	.word    0xFFFFFFFF          ; 02155548
	.word    0x0000025A          ; 0215554C
	.word    0xFFFFFFFF          ; 02155550
	.word    0x0000025B          ; 02155554
	.word    0xFFFFFFFF          ; 02155558
	.word    0x0000025C          ; 0215555C
	.word    0xFFFFFFFF          ; 02155560
	.word    0x0000025D          ; 02155564
	.word    0xFFFFFFFF          ; 02155568
	.word    0x0000025E          ; 0215556C
	.word    0xFFFFFFFF          ; 02155570
	.word    0x0000025F          ; 02155574
	.word    0xFFFFFFFF          ; 02155578
	.word    0x00000260          ; 0215557C
	.word    0xFFFFFFFF          ; 02155580
	.word    0x00000261          ; 02155584
	.word    0xFFFFFFFF          ; 02155588
	.word    0x00000262          ; 0215558C
	.word    0xFFFFFFFF          ; 02155590
	.word    0x00000263          ; 02155594
	.word    0xFFFFFFFF          ; 02155598
	.word    0x00000264          ; 0215559C
	.word    0xFFFFFFFF          ; 021555A0
	.word    0x00000265          ; 021555A4
	.word    0xFFFFFFFF          ; 021555A8
	.word    0x00000266          ; 021555AC
	.word    0xFFFFFFFF          ; 021555B0
	.word    0x00000267          ; 021555B4
	.word    0xFFFFFFFF          ; 021555B8
	.word    0x00000268          ; 021555BC
	.word    0xFFFFFFFF          ; 021555C0
	.word    0x00000269          ; 021555C4
	.word    0xFFFFFFFF          ; 021555C8
	.word    0x0000026A          ; 021555CC
	.word    0xFFFFFFFF          ; 021555D0
	.word    0x0000026B          ; 021555D4
	.word    0xFFFFFFFF          ; 021555D8
	.word    0x0000026C          ; 021555DC
	.word    0xFFFFFFFF          ; 021555E0
	.word    0x0000026D          ; 021555E4
	.word    0xFFFFFFFF          ; 021555E8
	.word    0x0000026E          ; 021555EC
	.word    0xFFFFFFFF          ; 021555F0
	.word    0x0000026F          ; 021555F4
	.word    0xFFFFFFFF          ; 021555F8
	.word    0x00000270          ; 021555FC
	.word    0xFFFFFFFF          ; 02155600
	.word    0x00000271          ; 02155604
	.word    0xFFFFFFFF          ; 02155608
	.word    0x00000272          ; 0215560C
	.word    0xFFFFFFFF          ; 02155610
	.word    0x00000273          ; 02155614
	.word    0xFFFFFFFF          ; 02155618
	.word    0x00000274          ; 0215561C
	.word    0xFFFFFFFF          ; 02155620
	.word    0x00000275          ; 02155624
	.word    0xFFFFFFFF          ; 02155628
	.word    0x00000276          ; 0215562C
	.word    0xFFFFFFFF          ; 02155630
	.word    0x00000277          ; 02155634
	.word    0xFFFFFFFF          ; 02155638
	.word    0x00000278          ; 0215563C
	.word    0xFFFFFFFF          ; 02155640
	.word    0x00000279          ; 02155644
	.word    0xFFFFFFFF          ; 02155648
	.word    0x0000027A          ; 0215564C
	.word    0xFFFFFFFF          ; 02155650
	.word    0x0000027B          ; 02155654
	.word    0xFFFFFFFF          ; 02155658
	.word    0x0000027C          ; 0215565C
	.word    0xFFFFFFFF          ; 02155660
	.word    0x0000027D          ; 02155664
	.word    0xFFFFFFFF          ; 02155668
	.word    0x0000027E          ; 0215566C
	.word    0xFFFFFFFF          ; 02155670
	.word    0x0000027F          ; 02155674
	.word    0xFFFFFFFF          ; 02155678
	.word    0x00000280          ; 0215567C
	.word    0xFFFFFFFF          ; 02155680
	.word    0x00000281          ; 02155684
	.word    0xFFFFFFFF          ; 02155688
	.word    0x00000282          ; 0215568C
	.word    0xFFFFFFFF          ; 02155690
	.word    0x00000283          ; 02155694
	.word    0xFFFFFFFF          ; 02155698
	.word    0x00000284          ; 0215569C
	.word    0xFFFFFFFF          ; 021556A0
	.word    0x00000285          ; 021556A4
	.word    0xFFFFFFFF          ; 021556A8
	.word    0x00000286          ; 021556AC
	.word    0xFFFFFFFF          ; 021556B0
	.word    0x00000287          ; 021556B4
	.word    0xFFFFFFFF          ; 021556B8
	.word    0x00000288          ; 021556BC
	.word    0xFFFFFFFF          ; 021556C0
	.word    0x00000289          ; 021556C4
	.word    0xFFFFFFFF          ; 021556C8
	.word    0x0000028A          ; 021556CC
	.word    0xFFFFFFFF          ; 021556D0
	.word    0x0000028B          ; 021556D4
	.word    0xFFFFFFFF          ; 021556D8
	.word    0x0000028C          ; 021556DC
	.word    0xFFFFFFFF          ; 021556E0
	.word    0x0000028D          ; 021556E4
	.word    0xFFFFFFFF          ; 021556E8
	.word    0x0000028E          ; 021556EC
	.word    0xFFFFFFFF          ; 021556F0
	.word    0x0000028F          ; 021556F4
	.word    0xFFFFFFFF          ; 021556F8
	.word    0x00000290          ; 021556FC
	.word    0xFFFFFFFF          ; 02155700
	.word    0x00000291          ; 02155704
	.word    0xFFFFFFFF          ; 02155708
	.word    0x00000292          ; 0215570C
	.word    0xFFFFFFFF          ; 02155710
	.word    0x00000293          ; 02155714
	.word    0xFFFFFFFF          ; 02155718
	.word    0x00000294          ; 0215571C
	.word    0xFFFFFFFF          ; 02155720
	.word    0x00000295          ; 02155724
	.word    0xFFFFFFFF          ; 02155728
	.word    0x00000296          ; 0215572C
	.word    0xFFFFFFFF          ; 02155730
	.word    0x00000297          ; 02155734
	.word    0xFFFFFFFF          ; 02155738
	.word    0x00000298          ; 0215573C
	.word    0xFFFFFFFF          ; 02155740
	.word    0x00000299          ; 02155744
	.word    0xFFFFFFFF          ; 02155748
	.word    0x0000029A          ; 0215574C
	.word    0xFFFFFFFF          ; 02155750
	.word    0x0000029B          ; 02155754
	.word    0xFFFFFFFF          ; 02155758
	.word    0x0000029C          ; 0215575C
	.word    0xFFFFFFFF          ; 02155760
	.word    0x0000029D          ; 02155764
	.word    0xFFFFFFFF          ; 02155768
	.word    0x0000029E          ; 0215576C
	.word    0xFFFFFFFF          ; 02155770
	.word    0x0000029F          ; 02155774
	.word    0xFFFFFFFF          ; 02155778
	.word    0x000002A0          ; 0215577C
	.word    0xFFFFFFFF          ; 02155780
	.word    0x000002A1          ; 02155784
	.word    0xFFFFFFFF          ; 02155788
	.word    0x000002A2          ; 0215578C
	.word    0xFFFFFFFF          ; 02155790
	.word    0x000002A3          ; 02155794
	.word    0xFFFFFFFF          ; 02155798
	.word    0x000002A4          ; 0215579C
	.word    0xFFFFFFFF          ; 021557A0
	.word    0x000002A5          ; 021557A4
	.word    0xFFFFFFFF          ; 021557A8
	.word    0x000002A6          ; 021557AC
	.word    0xFFFFFFFF          ; 021557B0
	.word    0x000002A7          ; 021557B4
	.word    0xFFFFFFFF          ; 021557B8
	.word    0x000002A8          ; 021557BC
	.word    0xFFFFFFFF          ; 021557C0
	.word    0x000002A9          ; 021557C4
	.word    0xFFFFFFFF          ; 021557C8
	.word    0x000002AA          ; 021557CC
	.word    0xFFFFFFFF          ; 021557D0
	.word    0x000002AB          ; 021557D4
	.word    0xFFFFFFFF          ; 021557D8
	.word    0x000002AC          ; 021557DC
	.word    0xFFFFFFFF          ; 021557E0
	.word    0x000002AD          ; 021557E4
	.word    0xFFFFFFFF          ; 021557E8
	.word    0x000002AE          ; 021557EC
	.word    0xFFFFFFFF          ; 021557F0
	.word    0x000002AF          ; 021557F4
	.word    0xFFFFFFFF          ; 021557F8
	.word    0x000002B0          ; 021557FC
	.word    0xFFFFFFFF          ; 02155800
	.word    0x000002B1          ; 02155804
	.word    0xFFFFFFFF          ; 02155808
	.word    0x000002B2          ; 0215580C
	.word    0xFFFFFFFF          ; 02155810
	.word    0x000002B3          ; 02155814
	.word    0xFFFFFFFF          ; 02155818
	.word    0x000002B4          ; 0215581C
	.word    0xFFFFFFFF          ; 02155820
	.word    0x000002B5          ; 02155824
	.word    0xFFFFFFFF          ; 02155828
	.word    0x000002B6          ; 0215582C
	.word    0xFFFFFFFF          ; 02155830
	.word    0x000002B7          ; 02155834
	.word    0xFFFFFFFF          ; 02155838
	.word    0x000002B8          ; 0215583C
	.word    0xFFFFFFFF          ; 02155840
	.word    0x000002B9          ; 02155844
	.word    0xFFFFFFFF          ; 02155848
	.word    0x000002BA          ; 0215584C
	.word    0xFFFFFFFF          ; 02155850
	.word    0x000002BB          ; 02155854
	.word    0xFFFFFFFF          ; 02155858
	.word    0x000002BC          ; 0215585C
	.word    0xFFFFFFFF          ; 02155860
	.word    0x000002BD          ; 02155864
	.word    0xFFFFFFFF          ; 02155868
	.word    0x000002BE          ; 0215586C
	.word    0xFFFFFFFF          ; 02155870
	.word    0x000002BF          ; 02155874
	.word    0xFFFFFFFF          ; 02155878
	.word    0x000002C0          ; 0215587C
	.word    0xFFFFFFFF          ; 02155880
	.word    0x000002C1          ; 02155884
	.word    0xFFFFFFFF          ; 02155888
	.word    0x000002C2          ; 0215588C
	.word    0xFFFFFFFF          ; 02155890
	.word    0x000002C3          ; 02155894
	.word    0xFFFFFFFF          ; 02155898
	.word    0x000002C4          ; 0215589C
	.word    0xFFFFFFFF          ; 021558A0
	.word    0x000002C5          ; 021558A4
	.word    0xFFFFFFFF          ; 021558A8
	.word    0x000002C6          ; 021558AC
	.word    0xFFFFFFFF          ; 021558B0
	.word    0x000002C7          ; 021558B4
	.word    0xFFFFFFFF          ; 021558B8
	.word    0x000002C8          ; 021558BC
	.word    0xFFFFFFFF          ; 021558C0
	.word    0x000002C9          ; 021558C4
	.word    0xFFFFFFFF          ; 021558C8
	.word    0x000002CA          ; 021558CC
	.word    0xFFFFFFFF          ; 021558D0
	.word    0x000002CB          ; 021558D4
	.word    0xFFFFFFFF          ; 021558D8
	.word    0x000002CC          ; 021558DC
	.word    0xFFFFFFFF          ; 021558E0
	.word    0x000002CD          ; 021558E4
	.word    0xFFFFFFFF          ; 021558E8
	.word    0x000002CE          ; 021558EC
	.word    0xFFFFFFFF          ; 021558F0
	.word    0x000002CF          ; 021558F4
	.word    0xFFFFFFFF          ; 021558F8
	.word    0x000002D0          ; 021558FC
	.word    0xFFFFFFFF          ; 02155900
	.word    0x000002D1          ; 02155904
	.word    0xFFFFFFFF          ; 02155908
	.word    0x000002D2          ; 0215590C
	.word    0xFFFFFFFF          ; 02155910
	.word    0x000002D3          ; 02155914
	.word    0xFFFFFFFF          ; 02155918
	.word    0x000002D4          ; 0215591C
	.word    0xFFFFFFFF          ; 02155920
	.word    0x000002D5          ; 02155924
	.word    0xFFFFFFFF          ; 02155928
	.word    0x000002D6          ; 0215592C
	.word    0xFFFFFFFF          ; 02155930
	.word    0x000002D7          ; 02155934
	.word    0xFFFFFFFF          ; 02155938
	.word    0x000002D8          ; 0215593C
	.word    0xFFFFFFFF          ; 02155940
	.word    0x000002D9          ; 02155944
	.word    0xFFFFFFFF          ; 02155948
	.word    0x000002DA          ; 0215594C
	.word    0xFFFFFFFF          ; 02155950
	.word    0x000002DB          ; 02155954
	.word    0xFFFFFFFF          ; 02155958
	.word    0x000002DC          ; 0215595C
	.word    0xFFFFFFFF          ; 02155960
	.word    0x000002DD          ; 02155964
	.word    0xFFFFFFFF          ; 02155968
	.word    0x000002DE          ; 0215596C
	.word    0xFFFFFFFF          ; 02155970
	.word    0x000002DF          ; 02155974
	.word    0xFFFFFFFF          ; 02155978
	.word    0x000002E0          ; 0215597C
	.word    0xFFFFFFFF          ; 02155980
	.word    0x000002E1          ; 02155984
	.word    0xFFFFFFFF          ; 02155988
	.word    0x000002E2          ; 0215598C
	.word    0xFFFFFFFF          ; 02155990
	.word    0x000002E3          ; 02155994
	.word    0xFFFFFFFF          ; 02155998
	.word    0x000002E4          ; 0215599C
	.word    0xFFFFFFFF          ; 021559A0
	.word    0x000002E5          ; 021559A4
	.word    0xFFFFFFFF          ; 021559A8
	.word    0xFFFFFFFF          ; 021559AC
	.word    0x00000300          ; 021559B0
	.word    0x04660653          ; 021559B4
	.word    0x00000032          ; 021559B8
	.word    0x00000000          ; 021559BC
	.word    0x00010300          ; 021559C0
	.word    0x04670654          ; 021559C4
	.word    0x000000F0          ; 021559C8
	.word    0x00000001          ; 021559CC
	.word    0x00020300          ; 021559D0
	.word    0x04680655          ; 021559D4
	.word    0x00000258          ; 021559D8
	.word    0x00000002          ; 021559DC
	.word    0x00030300          ; 021559E0
	.word    0x04690656          ; 021559E4
	.word    0x000003E8          ; 021559E8
	.word    0x00000003          ; 021559EC
	.word    0x00040300          ; 021559F0
	.word    0x046A0657          ; 021559F4
	.word    0x000007D0          ; 021559F8
	.word    0x00000004          ; 021559FC
	.word    0x00000300          ; 02155A00
	.word    0x046B0658          ; 02155A04
	.word    0x00000028          ; 02155A08
	.word    0x00000005          ; 02155A0C
	.word    0x00010300          ; 02155A10
	.word    0x046C0659          ; 02155A14
	.word    0x000000BE          ; 02155A18
	.word    0x00000006          ; 02155A1C
	.word    0x00020300          ; 02155A20
	.word    0x046D065A          ; 02155A24
	.word    0x000001F4          ; 02155A28
	.word    0x00000007          ; 02155A2C
	.word    0x00030300          ; 02155A30
	.word    0x046E065B          ; 02155A34
	.word    0x00000320          ; 02155A38
	.word    0x00000008          ; 02155A3C
	.word    0x00040300          ; 02155A40
	.word    0x046F065C          ; 02155A44
	.word    0x00000708          ; 02155A48
	.word    0x00000009          ; 02155A4C
	.word    0x00050300          ; 02155A50
	.word    0x0470065D          ; 02155A54
	.word    0x00002710          ; 02155A58
	.word    0x0000000A          ; 02155A5C
	.word    0x00060300          ; 02155A60
	.word    0x0471065E          ; 02155A64
	.word    0x0000C350          ; 02155A68
	.word    0x0000000B          ; 02155A6C
	.word    0x00010300          ; 02155A70
	.word    0x0472065F          ; 02155A74
	.word    0x00000064          ; 02155A78
	.word    0x0000000C          ; 02155A7C
	.word    0x00010300          ; 02155A80
	.word    0x04730660          ; 02155A84
	.word    0x00000064          ; 02155A88
	.word    0x0000000D          ; 02155A8C
	.word    0x00010300          ; 02155A90
	.word    0x04740661          ; 02155A94
	.word    0x00000064          ; 02155A98
	.word    0x0000000E          ; 02155A9C
	.word    0x00010300          ; 02155AA0
	.word    0x04750662          ; 02155AA4
	.word    0x00000064          ; 02155AA8
	.word    0x0000000F          ; 02155AAC
	.word    0x00020300          ; 02155AB0
	.word    0x04760663          ; 02155AB4
	.word    0x000003E8          ; 02155AB8
	.word    0x00000010          ; 02155ABC
	.word    0x00020300          ; 02155AC0
	.word    0x04770664          ; 02155AC4
	.word    0x000001F4          ; 02155AC8
	.word    0x00000011          ; 02155ACC
	.word    0x00000300          ; 02155AD0
	.word    0x04780665          ; 02155AD4
	.word    0x000000C8          ; 02155AD8
	.word    0x00000012          ; 02155ADC
	.word    0x00000300          ; 02155AE0
	.word    0x04790666          ; 02155AE4
	.word    0x000000C8          ; 02155AE8
	.word    0x00000013          ; 02155AEC
	.word    0x00000300          ; 02155AF0
	.word    0x047A0667          ; 02155AF4
	.word    0x0000003C          ; 02155AF8
	.word    0x00000014          ; 02155AFC
	.word    0x00050300          ; 02155B00
	.word    0x047B0668          ; 02155B04
	.word    0x00000064          ; 02155B08
	.word    0x00000015          ; 02155B0C
	.word    0x00050300          ; 02155B10
	.word    0x047C0669          ; 02155B14
	.word    0x00000064          ; 02155B18
	.word    0x00000016          ; 02155B1C
	.word    0x00060300          ; 02155B20
	.word    0x047D066A          ; 02155B24
	.word    0x00000064          ; 02155B28
	.word    0x00000017          ; 02155B2C
	.word    0x00000301          ; 02155B30
	.word    0x047E066B          ; 02155B34
	.word    0x000001F4          ; 02155B38
	.word    0x00000000          ; 02155B3C
	.word    0x00010301          ; 02155B40
	.word    0x047F066C          ; 02155B44
	.word    0x000003E8          ; 02155B48
	.word    0x00000001          ; 02155B4C
	.word    0x00020301          ; 02155B50
	; HW: WiFi hardware
	.word    0x0480066D          ; 02155B54
	.word    0x000007D0          ; 02155B58
	.word    0x00000002          ; 02155B5C
	.word    0x00040301          ; 02155B60
	.word    0x0481066E          ; 02155B64
	.word    0x00001388          ; 02155B68
	.word    0x00000003          ; 02155B6C
	.word    0x00060301          ; 02155B70
	.word    0x0482066F          ; 02155B74
	.word    0x000000C8          ; 02155B78
	.word    0x00000004          ; 02155B7C
	.word    0x00030301          ; 02155B80
	.word    0x04830670          ; 02155B84
	.word    0x00000320          ; 02155B88
	.word    0x00000005          ; 02155B8C
	.word    0x00050301          ; 02155B90
	.word    0x04840671          ; 02155B94
	.word    0x000007D0          ; 02155B98
	.word    0x00000006          ; 02155B9C
	.word    0x00060301          ; 02155BA0
	.word    0x04850672          ; 02155BA4
	.word    0x00001770          ; 02155BA8
	.word    0x00000007          ; 02155BAC
	.word    0x00060301          ; 02155BB0
	.word    0x04860673          ; 02155BB4
	.word    0x00013880          ; 02155BB8
	.word    0x00000008          ; 02155BBC
	.word    0x00050301          ; 02155BC0
	.word    0x04870674          ; 02155BC4
	.word    0x00002710          ; 02155BC8
	.word    0x00000009          ; 02155BCC
	.word    0x00020301          ; 02155BD0
	.word    0x04880675          ; 02155BD4
	.word    0x00000064          ; 02155BD8
	.word    0x0000000A          ; 02155BDC
	.word    0x00020301          ; 02155BE0
	.word    0x04890676          ; 02155BE4
	.word    0x00000078          ; 02155BE8
	.word    0x0000000B          ; 02155BEC
	.word    0x00020301          ; 02155BF0
	.word    0x048A0677          ; 02155BF4
	.word    0x000000C8          ; 02155BF8
	.word    0x0000000C          ; 02155BFC
	.word    0x00030301          ; 02155C00
	.word    0x048B0678          ; 02155C04
	.word    0x000000F0          ; 02155C08
	.word    0x0000000D          ; 02155C0C
	.word    0x00030301          ; 02155C10
	.word    0x048C0679          ; 02155C14
	.word    0x00000118          ; 02155C18
	.word    0x0000000E          ; 02155C1C
	.word    0x00030301          ; 02155C20
	.word    0x048D067A          ; 02155C24
	.word    0x00000190          ; 02155C28
	.word    0x0000000F          ; 02155C2C
	.word    0x00040301          ; 02155C30
	.word    0x048E067B          ; 02155C34
	.word    0x00000208          ; 02155C38
	.word    0x00000010          ; 02155C3C
	.word    0x00040301          ; 02155C40
	.word    0x048F067C          ; 02155C44
	.word    0x00000258          ; 02155C48
	.word    0x00000011          ; 02155C4C
	.word    0x00040301          ; 02155C50
	.word    0x0490067D          ; 02155C54
	.word    0x000002BC          ; 02155C58
	.word    0x00000012          ; 02155C5C
	.word    0x00050301          ; 02155C60
	.word    0x0491067E          ; 02155C64
	.word    0x000005DC          ; 02155C68
	.word    0x00000013          ; 02155C6C
	.word    0x00050301          ; 02155C70
	.word    0x0492067F          ; 02155C74
	.word    0x000006A4          ; 02155C78
	.word    0x00000014          ; 02155C7C
	.word    0x00050301          ; 02155C80
	.word    0x04930680          ; 02155C84
	.word    0x000009C4          ; 02155C88
	.word    0x00000015          ; 02155C8C
	.word    0x00060301          ; 02155C90
	.word    0x04940681          ; 02155C94
	.word    0x00000BB8          ; 02155C98
	.word    0x00000016          ; 02155C9C
	.word    0x00060301          ; 02155CA0
	.word    0x04950682          ; 02155CA4
	.word    0x00000D48          ; 02155CA8
	.word    0x00000017          ; 02155CAC
	.word    0x00060301          ; 02155CB0
	.word    0x04960683          ; 02155CB4
	.word    0x00001388          ; 02155CB8
	.word    0x00000018          ; 02155CBC
	.word    0x00060301          ; 02155CC0
	.word    0x04970684          ; 02155CC4
	.word    0x00013880          ; 02155CC8
	.word    0x00000019          ; 02155CCC
	.word    0x00040301          ; 02155CD0
	.word    0x04980685          ; 02155CD4
	.word    0x000003E8          ; 02155CD8
	.word    0x0000001A          ; 02155CDC
	.word    0x00060301          ; 02155CE0
	.word    0x04990686          ; 02155CE4
	.word    0x00000002          ; 02155CE8
	.word    0x0000001B          ; 02155CEC
	.word    0x00020301          ; 02155CF0
	.word    0x049A0687          ; 02155CF4
	.word    0x00000064          ; 02155CF8
	.word    0x0000001C          ; 02155CFC
	.word    0x00020301          ; 02155D00
	.word    0x049B0688          ; 02155D04
	.word    0x00000078          ; 02155D08
	.word    0x0000001D          ; 02155D0C
	.word    0x00020301          ; 02155D10
	.word    0x049C0689          ; 02155D14
	.word    0x000000C8          ; 02155D18
	.word    0x0000001E          ; 02155D1C
	.word    0x00030301          ; 02155D20
	.word    0x049D068A          ; 02155D24
	.word    0x000000F0          ; 02155D28
	.word    0x0000001F          ; 02155D2C
	.word    0x00030301          ; 02155D30
	.word    0x049E068B          ; 02155D34
	.word    0x00000118          ; 02155D38
	.word    0x00000020          ; 02155D3C
	.word    0x00030301          ; 02155D40
	.word    0x049F068C          ; 02155D44
	.word    0x00000190          ; 02155D48
	.word    0x00000021          ; 02155D4C
	.word    0x00040301          ; 02155D50
	.word    0x04A0068D          ; 02155D54
	.word    0x00000208          ; 02155D58
	.word    0x00000022          ; 02155D5C
	.word    0x00040301          ; 02155D60
	.word    0x04A1068E          ; 02155D64
	.word    0x00000258          ; 02155D68
	.word    0x00000023          ; 02155D6C
	.word    0x00040301          ; 02155D70
	.word    0x04A2068F          ; 02155D74
	.word    0x000002BC          ; 02155D78
	.word    0x00000024          ; 02155D7C
	.word    0x00050301          ; 02155D80
	.word    0x04A30690          ; 02155D84
	.word    0x000005DC          ; 02155D88
	.word    0x00000025          ; 02155D8C
	.word    0x00050301          ; 02155D90
	.word    0x04A40691          ; 02155D94
	.word    0x000006A4          ; 02155D98
	.word    0x00000026          ; 02155D9C
	.word    0x00050301          ; 02155DA0
	.word    0x04A50692          ; 02155DA4
	.word    0x000009C4          ; 02155DA8
	.word    0x00000027          ; 02155DAC
	.word    0x00060301          ; 02155DB0
	.word    0x04A60693          ; 02155DB4
	.word    0x00000BB8          ; 02155DB8
	.word    0x00000028          ; 02155DBC
	.word    0x00060301          ; 02155DC0
	.word    0x04A70694          ; 02155DC4
	.word    0x00000D48          ; 02155DC8
	.word    0x00000029          ; 02155DCC
	.word    0x00060301          ; 02155DD0
	.word    0x04A80695          ; 02155DD4
	.word    0x00001388          ; 02155DD8
	.word    0x0000002A          ; 02155DDC
	.word    0x00060301          ; 02155DE0
	.word    0x04A90696          ; 02155DE4
	.word    0x00013880          ; 02155DE8
	.word    0x0000002B          ; 02155DEC
	.word    0x00040301          ; 02155DF0
	.word    0x04AA0697          ; 02155DF4
	.word    0x000003E8          ; 02155DF8
	.word    0x0000002C          ; 02155DFC
	.word    0x00020301          ; 02155E00
	.word    0x04AB0698          ; 02155E04
	.word    0x00000064          ; 02155E08
	.word    0x0000002D          ; 02155E0C
	.word    0x00020301          ; 02155E10
	.word    0x04AC0699          ; 02155E14
	.word    0x00000078          ; 02155E18
	.word    0x0000002E          ; 02155E1C
	.word    0x00020301          ; 02155E20
	.word    0x04AD069A          ; 02155E24
	.word    0x000000C8          ; 02155E28
	.word    0x0000002F          ; 02155E2C
	.word    0x00030301          ; 02155E30
	.word    0x04AE069B          ; 02155E34
	.word    0x000000F0          ; 02155E38
	.word    0x00000030          ; 02155E3C
	.word    0x00030301          ; 02155E40
	.word    0x04AF069C          ; 02155E44
	.word    0x00000118          ; 02155E48
	.word    0x00000031          ; 02155E4C
	.word    0x00030301          ; 02155E50
	.word    0x04B0069D          ; 02155E54
	.word    0x00000190          ; 02155E58
	.word    0x00000032          ; 02155E5C
	.word    0x00040301          ; 02155E60
	.word    0x04B1069E          ; 02155E64
	.word    0x00000208          ; 02155E68
	.word    0x00000033          ; 02155E6C
	.word    0x00040301          ; 02155E70
	.word    0x04B2069F          ; 02155E74
	.word    0x00000258          ; 02155E78
	.word    0x00000034          ; 02155E7C
	.word    0x00040301          ; 02155E80
	.word    0x04B306A0          ; 02155E84
	.word    0x000002BC          ; 02155E88
	.word    0x00000035          ; 02155E8C
	.word    0x00050301          ; 02155E90
	.word    0x04B406A1          ; 02155E94
	.word    0x000005DC          ; 02155E98
	.word    0x00000036          ; 02155E9C
	.word    0x00050301          ; 02155EA0
	.word    0x04B506A2          ; 02155EA4
	.word    0x000006A4          ; 02155EA8
	.word    0x00000037          ; 02155EAC
	.word    0x00050301          ; 02155EB0
	.word    0x04B606A3          ; 02155EB4
	.word    0x000009C4          ; 02155EB8
	.word    0x00000038          ; 02155EBC
	.word    0x00060301          ; 02155EC0
	.word    0x04B706A4          ; 02155EC4
	.word    0x00000BB8          ; 02155EC8
	.word    0x00000039          ; 02155ECC
	.word    0x00060301          ; 02155ED0
	.word    0x04B806A5          ; 02155ED4
	.word    0x00000D48          ; 02155ED8
	.word    0x0000003A          ; 02155EDC
	.word    0x00060301          ; 02155EE0
	.word    0x04B906A6          ; 02155EE4
	.word    0x00001388          ; 02155EE8
	.word    0x0000003B          ; 02155EEC
	.word    0x00060301          ; 02155EF0
	.word    0x04BA06A7          ; 02155EF4
	.word    0x00013880          ; 02155EF8
	.word    0x0000003C          ; 02155EFC
	.word    0x00040301          ; 02155F00
	.word    0x04BB06A8          ; 02155F04
	.word    0x000003E8          ; 02155F08
	.word    0x0000003D          ; 02155F0C
	.word    0x00050301          ; 02155F10
	.word    0x04BC06A9          ; 02155F14
	.word    0x00015F90          ; 02155F18
	.word    0x0000003E          ; 02155F1C
	.word    0x00020301          ; 02155F20
	.word    0x04BD06AA          ; 02155F24
	.word    0x00000064          ; 02155F28
	.word    0x0000003F          ; 02155F2C
	.word    0x00020301          ; 02155F30
	.word    0x04BE06AB          ; 02155F34
	.word    0x00000078          ; 02155F38
	.word    0x00000040          ; 02155F3C
	.word    0x00020301          ; 02155F40
	.word    0x04BF06AC          ; 02155F44
	.word    0x000000C8          ; 02155F48
	.word    0x00000041          ; 02155F4C
	.word    0x00030301          ; 02155F50
	.word    0x04C006AD          ; 02155F54
	.word    0x000000F0          ; 02155F58
	.word    0x00000042          ; 02155F5C
	.word    0x00030301          ; 02155F60
	.word    0x04C106AE          ; 02155F64
	.word    0x00000118          ; 02155F68
	.word    0x00000043          ; 02155F6C
	.word    0x00030301          ; 02155F70
	.word    0x04C206AF          ; 02155F74
	.word    0x00000190          ; 02155F78
	.word    0x00000044          ; 02155F7C
	.word    0x00040301          ; 02155F80
	.word    0x04C306B0          ; 02155F84
	.word    0x00000208          ; 02155F88
	.word    0x00000045          ; 02155F8C
	.word    0x00040301          ; 02155F90
	.word    0x04C406B1          ; 02155F94
	.word    0x00000258          ; 02155F98
	.word    0x00000046          ; 02155F9C
	.word    0x00040301          ; 02155FA0
	.word    0x04C506B2          ; 02155FA4
	.word    0x000002BC          ; 02155FA8
	.word    0x00000047          ; 02155FAC
	.word    0x00050301          ; 02155FB0
	.word    0x04C606B3          ; 02155FB4
	.word    0x000005DC          ; 02155FB8
	.word    0x00000048          ; 02155FBC
	.word    0x00050301          ; 02155FC0
	.word    0x04C706B4          ; 02155FC4
	.word    0x000006A4          ; 02155FC8
	.word    0x00000049          ; 02155FCC
	.word    0x00050301          ; 02155FD0
	.word    0x04C806B5          ; 02155FD4
	.word    0x000009C4          ; 02155FD8
	.word    0x0000004A          ; 02155FDC
	.word    0x00060301          ; 02155FE0
	.word    0x04C906B6          ; 02155FE4
	.word    0x00000BB8          ; 02155FE8
	.word    0x0000004B          ; 02155FEC
	.word    0x00060301          ; 02155FF0
	.word    0x04CA06B7          ; 02155FF4
	.word    0x00000D48          ; 02155FF8
	.word    0x0000004C          ; 02155FFC
	.word    0x00060301          ; 02156000
	.word    0x04CB06B8          ; 02156004
	.word    0x00001388          ; 02156008
	.word    0x0000004D          ; 0215600C
	.word    0x00060301          ; 02156010
	.word    0x04CC06B9          ; 02156014
	.word    0x00013880          ; 02156018
	.word    0x0000004E          ; 0215601C
	.word    0x00030301          ; 02156020
	.word    0x04CD06BA          ; 02156024
	.word    0x00000FA0          ; 02156028
	.word    0x0000004F          ; 0215602C
	.word    0x00020301          ; 02156030
	.word    0x04CE06BB          ; 02156034
	.word    0x00000064          ; 02156038
	.word    0x00000050          ; 0215603C
	.word    0x00020301          ; 02156040
	.word    0x04CF06BC          ; 02156044
	.word    0x00000078          ; 02156048
	.word    0x00000051          ; 0215604C
	.word    0x00020301          ; 02156050
	.word    0x04D006BD          ; 02156054
	.word    0x000000C8          ; 02156058
	.word    0x00000052          ; 0215605C
	.word    0x00030301          ; 02156060
	.word    0x04D106BE          ; 02156064
	.word    0x000000F0          ; 02156068
	.word    0x00000053          ; 0215606C
	.word    0x00030301          ; 02156070
	.word    0x04D206BF          ; 02156074
	.word    0x00000118          ; 02156078
	.word    0x00000054          ; 0215607C
	.word    0x00030301          ; 02156080
	.word    0x04D306C0          ; 02156084
	.word    0x00000190          ; 02156088
	.word    0x00000055          ; 0215608C
	.word    0x00040301          ; 02156090
	.word    0x04D406C1          ; 02156094
	.word    0x00000208          ; 02156098
	.word    0x00000056          ; 0215609C
	.word    0x00040301          ; 021560A0
	.word    0x04D506C2          ; 021560A4
	.word    0x00000258          ; 021560A8
	.word    0x00000057          ; 021560AC
	.word    0x00040301          ; 021560B0
	.word    0x04D606C3          ; 021560B4
	.word    0x000002BC          ; 021560B8
	.word    0x00000058          ; 021560BC
	.word    0x00050301          ; 021560C0
	.word    0x04D706C4          ; 021560C4
	.word    0x000005DC          ; 021560C8
	.word    0x00000059          ; 021560CC
	.word    0x00050301          ; 021560D0
	.word    0x04D806C5          ; 021560D4
	.word    0x000006A4          ; 021560D8
	.word    0x0000005A          ; 021560DC
	.word    0x00050301          ; 021560E0
	.word    0x04D906C6          ; 021560E4
	.word    0x000009C4          ; 021560E8
	.word    0x0000005B          ; 021560EC
	.word    0x00060301          ; 021560F0
	.word    0x04DA06C7          ; 021560F4
	.word    0x00000BB8          ; 021560F8
	.word    0x0000005C          ; 021560FC
	.word    0x00060301          ; 02156100
	.word    0x04DB06C8          ; 02156104
	.word    0x00000D48          ; 02156108
	.word    0x0000005D          ; 0215610C
	.word    0x00060301          ; 02156110
	.word    0x04DC06C9          ; 02156114
	.word    0x00001388          ; 02156118
	.word    0x0000005E          ; 0215611C
	.word    0x00060301          ; 02156120
	.word    0x04DD06CA          ; 02156124
	.word    0x00013880          ; 02156128
	.word    0x0000005F          ; 0215612C
	.word    0x00060301          ; 02156130
	.word    0x04DE06CB          ; 02156134
	.word    0x000003E8          ; 02156138
	.word    0x00000060          ; 0215613C
	.word    0x00020301          ; 02156140
	.word    0x04DF06CC          ; 02156144
	.word    0x00000064          ; 02156148
	.word    0x00000061          ; 0215614C
	.word    0x00020301          ; 02156150
	.word    0x04E006CD          ; 02156154
	.word    0x00000078          ; 02156158
	.word    0x00000062          ; 0215615C
	.word    0x00020301          ; 02156160
	.word    0x04E106CE          ; 02156164
	.word    0x000000C8          ; 02156168
	.word    0x00000063          ; 0215616C
	.word    0x00030301          ; 02156170
	.word    0x04E206CF          ; 02156174
	.word    0x000000F0          ; 02156178
	.word    0x00000064          ; 0215617C
	.word    0x00030301          ; 02156180
	.word    0x04E306D0          ; 02156184
	.word    0x00000118          ; 02156188
	.word    0x00000065          ; 0215618C
	.word    0x00030301          ; 02156190
	.word    0x04E406D1          ; 02156194
	.word    0x00000190          ; 02156198
	.word    0x00000066          ; 0215619C
	.word    0x00040301          ; 021561A0
	.word    0x04E506D2          ; 021561A4
	.word    0x00000208          ; 021561A8
	.word    0x00000067          ; 021561AC
	.word    0x00040301          ; 021561B0
	.word    0x04E606D3          ; 021561B4
	.word    0x00000258          ; 021561B8
	.word    0x00000068          ; 021561BC
	.word    0x00040301          ; 021561C0
	.word    0x04E706D4          ; 021561C4
	.word    0x000002BC          ; 021561C8
	.word    0x00000069          ; 021561CC
	.word    0x00050301          ; 021561D0
	.word    0x04E806D5          ; 021561D4
	.word    0x000005DC          ; 021561D8
	.word    0x0000006A          ; 021561DC
	.word    0x00050301          ; 021561E0
	.word    0x04E906D6          ; 021561E4
	.word    0x000006A4          ; 021561E8
	.word    0x0000006B          ; 021561EC
	.word    0x00050301          ; 021561F0
	.word    0x04EA06D7          ; 021561F4
	.word    0x000009C4          ; 021561F8
	.word    0x0000006C          ; 021561FC
	.word    0x00060301          ; 02156200
	.word    0x04EB06D8          ; 02156204
	.word    0x00000BB8          ; 02156208
	.word    0x0000006D          ; 0215620C
	.word    0x00060301          ; 02156210
	.word    0x04EC06D9          ; 02156214
	.word    0x00000D48          ; 02156218
	.word    0x0000006E          ; 0215621C
	.word    0x00060301          ; 02156220
	.word    0x04ED06DA          ; 02156224
	.word    0x00001388          ; 02156228
	.word    0x0000006F          ; 0215622C
	.word    0x00060301          ; 02156230
	.word    0x04EE06DB          ; 02156234
	.word    0x00013880          ; 02156238
	.word    0x00000070          ; 0215623C
	.word    0x00030301          ; 02156240
	.word    0x04EF06DC          ; 02156244
	.word    0x00000320          ; 02156248
	.word    0x00000071          ; 0215624C
	.word    0x00040301          ; 02156250
	.word    0x04F006DD          ; 02156254
	.word    0x000003E8          ; 02156258
	.word    0x00000072          ; 0215625C
	.word    0x00020301          ; 02156260
	.word    0x04F106DE          ; 02156264
	.word    0x00000064          ; 02156268
	.word    0x00000073          ; 0215626C
	.word    0x00020301          ; 02156270
	.word    0x04F206DF          ; 02156274
	.word    0x00000078          ; 02156278
	.word    0x00000074          ; 0215627C
	.word    0x00020301          ; 02156280
	.word    0x04F306E0          ; 02156284
	.word    0x000000C8          ; 02156288
	.word    0x00000075          ; 0215628C
	.word    0x00030301          ; 02156290
	.word    0x04F406E1          ; 02156294
	.word    0x000000F0          ; 02156298
	.word    0x00000076          ; 0215629C
	.word    0x00030301          ; 021562A0
	.word    0x04F506E2          ; 021562A4
	.word    0x00000118          ; 021562A8
	.word    0x00000077          ; 021562AC
	.word    0x00030301          ; 021562B0
	.word    0x04F606E3          ; 021562B4
	.word    0x00000190          ; 021562B8
	.word    0x00000078          ; 021562BC
	.word    0x00040301          ; 021562C0
	.word    0x04F706E4          ; 021562C4
	.word    0x00000208          ; 021562C8
	.word    0x00000079          ; 021562CC
	.word    0x00040301          ; 021562D0
	.word    0x04F806E5          ; 021562D4
	.word    0x00000258          ; 021562D8
	.word    0x0000007A          ; 021562DC
	.word    0x00040301          ; 021562E0
	.word    0x04F906E6          ; 021562E4
	.word    0x000002BC          ; 021562E8
	.word    0x0000007B          ; 021562EC
	.word    0x00050301          ; 021562F0
	.word    0x04FA06E7          ; 021562F4
	.word    0x000005DC          ; 021562F8
	.word    0x0000007C          ; 021562FC
	.word    0x00050301          ; 02156300
	.word    0x04FB06E8          ; 02156304
	.word    0x000006A4          ; 02156308
	.word    0x0000007D          ; 0215630C
	.word    0x00050301          ; 02156310
	.word    0x04FC06E9          ; 02156314
	.word    0x000009C4          ; 02156318
	.word    0x0000007E          ; 0215631C
	.word    0x00060301          ; 02156320
	.word    0x04FD06EA          ; 02156324
	.word    0x00000BB8          ; 02156328
	.word    0x0000007F          ; 0215632C
	.word    0x00060301          ; 02156330
	.word    0x04FE06EB          ; 02156334
	.word    0x00000D48          ; 02156338
	.word    0x00000080          ; 0215633C
	.word    0x00060301          ; 02156340
	.word    0x04FF06EC          ; 02156344
	.word    0x00001388          ; 02156348
	.word    0x00000081          ; 0215634C
	.word    0x00060301          ; 02156350
	; HW: Palette RAM
	.word    0x050006ED          ; 02156354
	.word    0x00013880          ; 02156358
	.word    0x00000082          ; 0215635C
	.word    0x00040301          ; 02156360
	.word    0x050106EE          ; 02156364
	.word    0x000003E8          ; 02156368
	.word    0x00000083          ; 0215636C
	.word    0x00000302          ; 02156370
	.word    0x050206EF          ; 02156374
	.word    0x000001F4          ; 02156378
	.word    0x00000000          ; 0215637C
	.word    0x00010302          ; 02156380
	.word    0x050306F0          ; 02156384
	.word    0x000003E8          ; 02156388
	.word    0x00000001          ; 0215638C
	.word    0x00020302          ; 02156390
	.word    0x050406F1          ; 02156394
	.word    0x000007D0          ; 02156398
	.word    0x00000002          ; 0215639C
	.word    0x00040302          ; 021563A0
	.word    0x050506F2          ; 021563A4
	.word    0x00001388          ; 021563A8
	.word    0x00000003          ; 021563AC
	.word    0x00060302          ; 021563B0
	.word    0x050606F3          ; 021563B4
	.word    0x0001D4C0          ; 021563B8
	.word    0x00000004          ; 021563BC
	.word    0x00060302          ; 021563C0
	.word    0x050706F4          ; 021563C4
	.word    0x00001770          ; 021563C8
	.word    0x00000005          ; 021563CC
	.word    0x00050302          ; 021563D0
	.word    0x050806F5          ; 021563D4
	.word    0x00002710          ; 021563D8
	.word    0x00000006          ; 021563DC
	.word    0x00020302          ; 021563E0
	.word    0x050906F6          ; 021563E4
	.word    0x00000064          ; 021563E8
	.word    0x00000007          ; 021563EC
	.word    0x00020302          ; 021563F0
	.word    0x050A06F7          ; 021563F4
	.word    0x000000C8          ; 021563F8
	.word    0x00000008          ; 021563FC
	.word    0x00030302          ; 02156400
	.word    0x050B06F8          ; 02156404
	.word    0x000000F0          ; 02156408
	.word    0x00000009          ; 0215640C
	.word    0x00030302          ; 02156410
	.word    0x050C06F9          ; 02156414
	.word    0x00000190          ; 02156418
	.word    0x0000000A          ; 0215641C
	.word    0x00040302          ; 02156420
	.word    0x050D06FA          ; 02156424
	.word    0x00000208          ; 02156428
	.word    0x0000000B          ; 0215642C
	.word    0x00040302          ; 02156430
	.word    0x050E06FB          ; 02156434
	.word    0x000002BC          ; 02156438
	.word    0x0000000C          ; 0215643C
	.word    0x00050302          ; 02156440
	.word    0x050F06FC          ; 02156444
	.word    0x000005DC          ; 02156448
	.word    0x0000000D          ; 0215644C
	.word    0x00050302          ; 02156450
	.word    0x051006FD          ; 02156454
	.word    0x000009C4          ; 02156458
	.word    0x0000000E          ; 0215645C
	.word    0x00060302          ; 02156460
	.word    0x051106FE          ; 02156464
	.word    0x00000BB8          ; 02156468
	.word    0x0000000F          ; 0215646C
	.word    0x00060302          ; 02156470
	.word    0x051206FF          ; 02156474
	.word    0x00001388          ; 02156478
	.word    0x00000010          ; 0215647C
	.word    0x00020302          ; 02156480
	.word    0x05130700          ; 02156484
	.word    0x00000064          ; 02156488
	.word    0x00000011          ; 0215648C
	.word    0x00020302          ; 02156490
	.word    0x05140701          ; 02156494
	.word    0x000000C8          ; 02156498
	.word    0x00000012          ; 0215649C
	.word    0x00030302          ; 021564A0
	.word    0x05150702          ; 021564A4
	.word    0x000000F0          ; 021564A8
	.word    0x00000013          ; 021564AC
	.word    0x00030302          ; 021564B0
	.word    0x05160703          ; 021564B4
	.word    0x00000190          ; 021564B8
	.word    0x00000014          ; 021564BC
	.word    0x00040302          ; 021564C0
	.word    0x05170704          ; 021564C4
	.word    0x00000208          ; 021564C8
	.word    0x00000015          ; 021564CC
	.word    0x00040302          ; 021564D0
	.word    0x05180705          ; 021564D4
	.word    0x000002BC          ; 021564D8
	.word    0x00000016          ; 021564DC
	.word    0x00050302          ; 021564E0
	.word    0x05190706          ; 021564E4
	.word    0x000005DC          ; 021564E8
	.word    0x00000017          ; 021564EC
	.word    0x00050302          ; 021564F0
	.word    0x051A0707          ; 021564F4
	.word    0x000009C4          ; 021564F8
	.word    0x00000018          ; 021564FC
	.word    0x00060302          ; 02156500
	.word    0x051B0708          ; 02156504
	.word    0x00000BB8          ; 02156508
	.word    0x00000019          ; 0215650C
	.word    0x00060302          ; 02156510
	.word    0x051C0709          ; 02156514
	.word    0x00001388          ; 02156518
	.word    0x0000001A          ; 0215651C
	.word    0x00020302          ; 02156520
	.word    0x051D070A          ; 02156524
	.word    0x00000064          ; 02156528
	.word    0x0000001B          ; 0215652C
	.word    0x00020302          ; 02156530
	.word    0x051E070B          ; 02156534
	.word    0x000000C8          ; 02156538
	.word    0x0000001C          ; 0215653C
	.word    0x00030302          ; 02156540
	.word    0x051F070C          ; 02156544
	.word    0x000000F0          ; 02156548
	.word    0x0000001D          ; 0215654C
	.word    0x00030302          ; 02156550
	.word    0x0520070D          ; 02156554
	.word    0x00000190          ; 02156558
	.word    0x0000001E          ; 0215655C
	.word    0x00040302          ; 02156560
	.word    0x0521070E          ; 02156564
	.word    0x00000208          ; 02156568
	.word    0x0000001F          ; 0215656C
	.word    0x00040302          ; 02156570
	.word    0x0522070F          ; 02156574
	.word    0x000002BC          ; 02156578
	.word    0x00000020          ; 0215657C
	.word    0x00050302          ; 02156580
	.word    0x05230710          ; 02156584
	.word    0x000005DC          ; 02156588
	.word    0x00000021          ; 0215658C
	.word    0x00050302          ; 02156590
	.word    0x05240711          ; 02156594
	.word    0x000009C4          ; 02156598
	.word    0x00000022          ; 0215659C
	.word    0x00060302          ; 021565A0
	.word    0x05250712          ; 021565A4
	.word    0x00000BB8          ; 021565A8
	.word    0x00000023          ; 021565AC
	.word    0x00060302          ; 021565B0
	.word    0x05260713          ; 021565B4
	.word    0x00001388          ; 021565B8
	.word    0x00000024          ; 021565BC
	.word    0x00000302          ; 021565C0
	.word    0x05270714          ; 021565C4
	.word    0x000001F4          ; 021565C8
	.word    0x00000025          ; 021565CC
	.word    0x00010302          ; 021565D0
	.word    0x05280715          ; 021565D4
	.word    0x000003E8          ; 021565D8
	.word    0x00000026          ; 021565DC
	.word    0x00020302          ; 021565E0
	.word    0x05290716          ; 021565E4
	.word    0x000007D0          ; 021565E8
	.word    0x00000027          ; 021565EC
	.word    0x00040302          ; 021565F0
	.word    0x052A0717          ; 021565F4
	.word    0x00001388          ; 021565F8
	.word    0x00000028          ; 021565FC
	.word    0x00050302          ; 02156600
	.word    0x052B0718          ; 02156604
	.word    0x00002710          ; 02156608
	.word    0x00000029          ; 0215660C
	.word    0x00020302          ; 02156610
	.word    0x052C0719          ; 02156614
	.word    0x00000078          ; 02156618
	.word    0x0000002A          ; 0215661C
	.word    0x00030302          ; 02156620
	.word    0x052D071A          ; 02156624
	.word    0x00000118          ; 02156628
	.word    0x0000002B          ; 0215662C
	.word    0x00040302          ; 02156630
	.word    0x052E071B          ; 02156634
	.word    0x00000258          ; 02156638
	.word    0x0000002C          ; 0215663C
	.word    0x00050302          ; 02156640
	.word    0x052F071C          ; 02156644
	.word    0x000006A4          ; 02156648
	.word    0x0000002D          ; 0215664C
	.word    0x00060302          ; 02156650
	.word    0x0530071D          ; 02156654
	.word    0x00000D48          ; 02156658
	.word    0x0000002E          ; 0215665C
	.word    0x00020302          ; 02156660
	.word    0x0531071E          ; 02156664
	.word    0x00000078          ; 02156668
	.word    0x0000002F          ; 0215666C
	.word    0x00030302          ; 02156670
	.word    0x0532071F          ; 02156674
	.word    0x00000118          ; 02156678
	.word    0x00000030          ; 0215667C
	.word    0x00040302          ; 02156680
	.word    0x05330720          ; 02156684
	.word    0x00000258          ; 02156688
	.word    0x00000031          ; 0215668C
	.word    0x00050302          ; 02156690
	.word    0x05340721          ; 02156694
	.word    0x000006A4          ; 02156698
	.word    0x00000032          ; 0215669C
	.word    0x00060302          ; 021566A0
	.word    0x05350722          ; 021566A4
	.word    0x00000D48          ; 021566A8
	.word    0x00000033          ; 021566AC
	.word    0x00020302          ; 021566B0
	.word    0x05360723          ; 021566B4
	.word    0x00000078          ; 021566B8
	.word    0x00000034          ; 021566BC
	.word    0x00030302          ; 021566C0
	.word    0x05370724          ; 021566C4
	.word    0x00000118          ; 021566C8
	.word    0x00000035          ; 021566CC
	.word    0x00040302          ; 021566D0
	.word    0x05380725          ; 021566D4
	.word    0x00000258          ; 021566D8
	.word    0x00000036          ; 021566DC
	.word    0x00050302          ; 021566E0
	.word    0x05390726          ; 021566E4
	.word    0x000006A4          ; 021566E8
	.word    0x00000037          ; 021566EC
	.word    0x00060302          ; 021566F0
	.word    0x053A0727          ; 021566F4
	.word    0x00000D48          ; 021566F8
	.word    0x00000038          ; 021566FC
	.word    0x00040302          ; 02156700
	.word    0x053B0728          ; 02156704
	.word    0x00002710          ; 02156708
	.word    0x00000039          ; 0215670C
	.word    0x00040302          ; 02156710
	.word    0x053C0729          ; 02156714
	.word    0x00002710          ; 02156718
	.word    0x0000003A          ; 0215671C
	.word    0x00040302          ; 02156720
	.word    0x053D072A          ; 02156724
	.word    0x00002710          ; 02156728
	.word    0x0000003B          ; 0215672C
	.word    0x00030302          ; 02156730
	.word    0x053E072B          ; 02156734
	.word    0x00001388          ; 02156738
	.word    0x0000003C          ; 0215673C
	.word    0x00050302          ; 02156740
	.word    0x053F072C          ; 02156744
	.word    0x00013880          ; 02156748
	.word    0x0000003D          ; 0215674C
	.word    0x00020302          ; 02156750
	.word    0x0540072D          ; 02156754
	.word    0x000000C8          ; 02156758
	.word    0x0000003E          ; 0215675C
	.word    0x00030302          ; 02156760
	.word    0x0541072E          ; 02156764
	.word    0x00000320          ; 02156768
	.word    0x0000003F          ; 0215676C
	.word    0x00040302          ; 02156770
	.word    0x0542072F          ; 02156774
	.word    0x000003E8          ; 02156778
	.word    0x00000040          ; 0215677C
	.word    0x00050302          ; 02156780
	.word    0x05430730          ; 02156784
	.word    0x000007D0          ; 02156788
	.word    0x00000041          ; 0215678C
	.word    0x00050302          ; 02156790
	.word    0x05440731          ; 02156794
	.word    0x00002710          ; 02156798
	.word    0x00000042          ; 0215679C
	.word    0x00050302          ; 021567A0
	.word    0x05450732          ; 021567A4
	.word    0x00002710          ; 021567A8
	.word    0x00000043          ; 021567AC
	.word    0x00050302          ; 021567B0
	.word    0x05460733          ; 021567B4
	.word    0x00002710          ; 021567B8
	.word    0x00000044          ; 021567BC
	.word    0x00050302          ; 021567C0
	.word    0x05470734          ; 021567C4
	.word    0x00002710          ; 021567C8
	.word    0x00000045          ; 021567CC
	.word    0x00000303          ; 021567D0
	.word    0x05480735          ; 021567D4
	.word    0x000007D0          ; 021567D8
	.word    0x00000000          ; 021567DC
	.word    0x00020303          ; 021567E0
	.word    0x05490736          ; 021567E4
	.word    0x00002710          ; 021567E8
	.word    0x00000001          ; 021567EC
	.word    0x00050303          ; 021567F0
	.word    0x054A0737          ; 021567F4
	.word    0x0000C350          ; 021567F8
	.word    0x00000002          ; 021567FC
	.word    0x00000303          ; 02156800
	.word    0x054B0738          ; 02156804
	.word    0x000007D0          ; 02156808
	.word    0x00000003          ; 0215680C
	.word    0x00020303          ; 02156810
	.word    0x054C0739          ; 02156814
	.word    0x00002710          ; 02156818
	.word    0x00000004          ; 0215681C
	.word    0x00050303          ; 02156820
	.word    0x054D073A          ; 02156824
	.word    0x0000C350          ; 02156828
	.word    0x00000005          ; 0215682C
	.word    0x00000303          ; 02156830
	.word    0x054E073B          ; 02156834
	.word    0x000007D0          ; 02156838
	.word    0x00000006          ; 0215683C
	.word    0x00020303          ; 02156840
	.word    0x054F073C          ; 02156844
	.word    0x00002710          ; 02156848
	.word    0x00000007          ; 0215684C
	.word    0x00050303          ; 02156850
	.word    0x0550073D          ; 02156854
	.word    0x0000C350          ; 02156858
	.word    0x00000008          ; 0215685C
	.word    0x00000303          ; 02156860
	.word    0x0551073E          ; 02156864
	.word    0x000007D0          ; 02156868
	.word    0x00000009          ; 0215686C
	.word    0x00020303          ; 02156870
	.word    0x0552073F          ; 02156874
	.word    0x00002710          ; 02156878
	.word    0x0000000A          ; 0215687C
	.word    0x00050303          ; 02156880
	.word    0x05530740          ; 02156884
	.word    0x0000C350          ; 02156888
	.word    0x0000000B          ; 0215688C
	.word    0x00000303          ; 02156890
	.word    0x05540741          ; 02156894
	.word    0x000007D0          ; 02156898
	.word    0x0000000C          ; 0215689C
	.word    0x00020303          ; 021568A0
	.word    0x05550742          ; 021568A4
	.word    0x00002710          ; 021568A8
	.word    0x0000000D          ; 021568AC
	.word    0x00050303          ; 021568B0
	.word    0x05560743          ; 021568B4
	.word    0x0000C350          ; 021568B8
	.word    0x0000000E          ; 021568BC
	.word    0x00000303          ; 021568C0
	.word    0x05570744          ; 021568C4
	.word    0x000007D0          ; 021568C8
	.word    0x0000000F          ; 021568CC
	.word    0x00020303          ; 021568D0
	.word    0x05580745          ; 021568D4
	.word    0x00002710          ; 021568D8
	.word    0x00000010          ; 021568DC
	.word    0x00050303          ; 021568E0
	.word    0x05590746          ; 021568E4
	.word    0x0000C350          ; 021568E8
	.word    0x00000011          ; 021568EC
	.word    0x00000303          ; 021568F0
	.word    0x055A0747          ; 021568F4
	.word    0x000007D0          ; 021568F8
	.word    0x00000012          ; 021568FC
	.word    0x00020303          ; 02156900
	.word    0x055B0748          ; 02156904
	.word    0x00002710          ; 02156908
	.word    0x00000013          ; 0215690C
	.word    0x00050303          ; 02156910
	.word    0x055C0749          ; 02156914
	.word    0x0000C350          ; 02156918
	.word    0x00000014          ; 0215691C
	.word    0x00000303          ; 02156920
	.word    0x055D074A          ; 02156924
	.word    0x000007D0          ; 02156928
	.word    0x00000015          ; 0215692C
	.word    0x00020303          ; 02156930
	.word    0x055E074B          ; 02156934
	.word    0x00002710          ; 02156938
	.word    0x00000016          ; 0215693C
	.word    0x00050303          ; 02156940
	.word    0x055F074C          ; 02156944
	.word    0x0000C350          ; 02156948
	.word    0x00000017          ; 0215694C
	.word    0x00000303          ; 02156950
	.word    0x0560074D          ; 02156954
	.word    0x000007D0          ; 02156958
	.word    0x00000018          ; 0215695C
	.word    0x00020303          ; 02156960
	.word    0x0561074E          ; 02156964
	.word    0x00002710          ; 02156968
	.word    0x00000019          ; 0215696C
	.word    0x00050303          ; 02156970
	.word    0x0562074F          ; 02156974
	.word    0x0000C350          ; 02156978
	.word    0x0000001A          ; 0215697C
	.word    0x00000303          ; 02156980
	.word    0x05630750          ; 02156984
	.word    0x000007D0          ; 02156988
	.word    0x0000001B          ; 0215698C
	.word    0x00020303          ; 02156990
	.word    0x05640751          ; 02156994
	.word    0x00002710          ; 02156998
	.word    0x0000001C          ; 0215699C
	.word    0x00050303          ; 021569A0
	.word    0x05650752          ; 021569A4
	.word    0x0000C350          ; 021569A8
	.word    0x0000001D          ; 021569AC
	.word    0x00000303          ; 021569B0
	.word    0x05660753          ; 021569B4
	.word    0x000007D0          ; 021569B8
	.word    0x0000001E          ; 021569BC
	.word    0x00020303          ; 021569C0
	.word    0x05670754          ; 021569C4
	.word    0x00002710          ; 021569C8
	.word    0x0000001F          ; 021569CC
	.word    0x00050303          ; 021569D0
	.word    0x05680755          ; 021569D4
	.word    0x0000C350          ; 021569D8
	.word    0x00000020          ; 021569DC
	.word    0x00000303          ; 021569E0
	.word    0x05690756          ; 021569E4
	.word    0x000007D0          ; 021569E8
	.word    0x00000021          ; 021569EC
	.word    0x00020303          ; 021569F0
	.word    0x056A0757          ; 021569F4
	.word    0x00002710          ; 021569F8
	.word    0x00000022          ; 021569FC
	.word    0x00050303          ; 02156A00
	.word    0x056B0758          ; 02156A04
	.word    0x0000C350          ; 02156A08
	.word    0x00000023          ; 02156A0C
	.word    0x00000303          ; 02156A10
	.word    0x056C0759          ; 02156A14
	.word    0x000007D0          ; 02156A18
	.word    0x00000024          ; 02156A1C
	.word    0x00020303          ; 02156A20
	.word    0x056D075A          ; 02156A24
	.word    0x00002710          ; 02156A28
	.word    0x00000025          ; 02156A2C
	.word    0x00050303          ; 02156A30
	.word    0x056E075B          ; 02156A34
	.word    0x0000C350          ; 02156A38
	.word    0x00000026          ; 02156A3C
	.word    0x00000303          ; 02156A40
	.word    0x056F075C          ; 02156A44
	.word    0x000007D0          ; 02156A48
	.word    0x00000027          ; 02156A4C
	.word    0x00020303          ; 02156A50
	.word    0x0570075D          ; 02156A54
	.word    0x00002710          ; 02156A58
	.word    0x00000028          ; 02156A5C
	.word    0x00050303          ; 02156A60
	.word    0x0571075E          ; 02156A64
	.word    0x0000C350          ; 02156A68
	.word    0x00000029          ; 02156A6C
	.word    0x00000303          ; 02156A70
	.word    0x0572075F          ; 02156A74
	.word    0x000007D0          ; 02156A78
	.word    0x0000002A          ; 02156A7C
	.word    0x00020303          ; 02156A80
	.word    0x05730760          ; 02156A84
	.word    0x00002710          ; 02156A88
	.word    0x0000002B          ; 02156A8C
	.word    0x00050303          ; 02156A90
	.word    0x05740761          ; 02156A94
	.word    0x0000C350          ; 02156A98
	.word    0x0000002C          ; 02156A9C
	.word    0x00010303          ; 02156AA0
	.word    0x05750762          ; 02156AA4
	.word    0x00002710          ; 02156AA8
	.word    0x0000002D          ; 02156AAC
	.word    0x00030303          ; 02156AB0
	.word    0x05760763          ; 02156AB4
	.word    0x0000C350          ; 02156AB8
	.word    0x0000002E          ; 02156ABC
	.word    0x00050303          ; 02156AC0
	.word    0x05770764          ; 02156AC4
	.word    0x000186A0          ; 02156AC8
	.word    0x0000002F          ; 02156ACC
	.word    0x00060303          ; 02156AD0
	.word    0x05780765          ; 02156AD4
	.word    0x0006DDD0          ; 02156AD8
	.word    0x00000030          ; 02156ADC
	.word    0x00060303          ; 02156AE0
	.word    0x05790766          ; 02156AE4
	.word    0x000DBBA0          ; 02156AE8
	.word    0x00000031          ; 02156AEC
	.word    0x00010303          ; 02156AF0
	.word    0x057A0767          ; 02156AF4
	.word    0x00002710          ; 02156AF8
	.word    0x00000032          ; 02156AFC
	.word    0x00030303          ; 02156B00
	.word    0x057B0768          ; 02156B04
	.word    0x0000C350          ; 02156B08
	.word    0x00000033          ; 02156B0C
	.word    0x00050303          ; 02156B10
	.word    0x057C0769          ; 02156B14
	.word    0x000186A0          ; 02156B18
	.word    0x00000034          ; 02156B1C
	.word    0x00060303          ; 02156B20
	.word    0x057D076A          ; 02156B24
	.word    0x0006DDD0          ; 02156B28
	.word    0x00000035          ; 02156B2C
	.word    0x00060303          ; 02156B30
	.word    0x057E076B          ; 02156B34
	.word    0x000DBBA0          ; 02156B38
	.word    0x00000036          ; 02156B3C
	.word    0x00000303          ; 02156B40
	.word    0x057F076C          ; 02156B44
	.word    0x00000000          ; 02156B48
	.word    0x00000037          ; 02156B4C
	.word    0x00000303          ; 02156B50
	.word    0x0580076D          ; 02156B54
	.word    0x00000000          ; 02156B58
	.word    0x00000038          ; 02156B5C
	.word    0x00000303          ; 02156B60
	.word    0x0581076E          ; 02156B64
	.word    0x00000000          ; 02156B68
	.word    0x00000039          ; 02156B6C
	.word    0x00000303          ; 02156B70
	.word    0x0582076F          ; 02156B74
	.word    0x00000000          ; 02156B78
	.word    0x0000003A          ; 02156B7C
	.word    0x00000303          ; 02156B80
	.word    0x05830770          ; 02156B84
	.word    0x00000000          ; 02156B88
	.word    0x0000003B          ; 02156B8C
	.word    0x00010304          ; 02156B90
	.word    0x05840771          ; 02156B94
	.word    0x00000000          ; 02156B98
	.word    0x00000000          ; 02156B9C
	.word    0x00010304          ; 02156BA0
	.word    0x05850772          ; 02156BA4
	.word    0x00000000          ; 02156BA8
	.word    0x00000001          ; 02156BAC
	.word    0x00010304          ; 02156BB0
	.word    0x05860773          ; 02156BB4
	.word    0x00000000          ; 02156BB8
	.word    0x00000002          ; 02156BBC
	.word    0x00010304          ; 02156BC0
	.word    0x05870774          ; 02156BC4
	.word    0x00000000          ; 02156BC8
	.word    0x00000003          ; 02156BCC
	.word    0x00020304          ; 02156BD0
	.word    0x05880775          ; 02156BD4
	.word    0x00000000          ; 02156BD8
	.word    0x00000004          ; 02156BDC
	.word    0x00020304          ; 02156BE0
	.word    0x05890776          ; 02156BE4
	.word    0x00000000          ; 02156BE8
	.word    0x00000005          ; 02156BEC
	.word    0x00010304          ; 02156BF0
	.word    0x058A0777          ; 02156BF4
	.word    0x00000000          ; 02156BF8
	.word    0x00000006          ; 02156BFC
	.word    0x00010304          ; 02156C00
	.word    0x058B0778          ; 02156C04
	.word    0x00000000          ; 02156C08
	.word    0x00000007          ; 02156C0C
	.word    0x00010304          ; 02156C10
	.word    0x058C0779          ; 02156C14
	.word    0x00000000          ; 02156C18
	.word    0x00000008          ; 02156C1C
	.word    0x00020304          ; 02156C20
	.word    0x058D077A          ; 02156C24
	.word    0x00000000          ; 02156C28
	.word    0x00000009          ; 02156C2C
	.word    0x00020304          ; 02156C30
	.word    0x058E077B          ; 02156C34
	.word    0x00000000          ; 02156C38
	.word    0x0000000A          ; 02156C3C
	.word    0x00010304          ; 02156C40
	.word    0x058F077C          ; 02156C44
	.word    0x00000000          ; 02156C48
	.word    0x0000000B          ; 02156C4C
	.word    0x00010304          ; 02156C50
	.word    0x0590077D          ; 02156C54
	.word    0x00000000          ; 02156C58
	.word    0x0000000C          ; 02156C5C
	.word    0x00010304          ; 02156C60
	.word    0x0591077E          ; 02156C64
	.word    0x00000000          ; 02156C68
	.word    0x0000000D          ; 02156C6C
	.word    0x00010304          ; 02156C70
	.word    0x0592077F          ; 02156C74
	.word    0x00000000          ; 02156C78
	.word    0x0000000E          ; 02156C7C
	.word    0x00020304          ; 02156C80
	.word    0x05930780          ; 02156C84
	.word    0x00000000          ; 02156C88
	.word    0x0000000F          ; 02156C8C
	.word    0x00010304          ; 02156C90
	.word    0x05940781          ; 02156C94
	.word    0x00000000          ; 02156C98
	.word    0x00000010          ; 02156C9C
	.word    0x00010304          ; 02156CA0
	.word    0x05950782          ; 02156CA4
	.word    0x00000000          ; 02156CA8
	.word    0x00000011          ; 02156CAC
	.word    0x00030304          ; 02156CB0
	.word    0x05960783          ; 02156CB4
	.word    0x00000000          ; 02156CB8
	.word    0x00000012          ; 02156CBC
	.word    0x00020304          ; 02156CC0
	.word    0x05970784          ; 02156CC4
	.word    0x00000000          ; 02156CC8
	.word    0x00000013          ; 02156CCC
	.word    0x00020304          ; 02156CD0
	.word    0x05980785          ; 02156CD4
	.word    0x00000000          ; 02156CD8
	.word    0x00000014          ; 02156CDC
	.word    0x00010304          ; 02156CE0
	.word    0x05990786          ; 02156CE4
	.word    0x00000000          ; 02156CE8
	.word    0x00000015          ; 02156CEC
	.word    0x00020304          ; 02156CF0
	.word    0x059A0787          ; 02156CF4
	.word    0x00000000          ; 02156CF8
	.word    0x00000016          ; 02156CFC
	.word    0x00020304          ; 02156D00
	.word    0x059B0788          ; 02156D04
	.word    0x00000000          ; 02156D08
	.word    0x00000017          ; 02156D0C
	.word    0x00030304          ; 02156D10
	.word    0x059C0789          ; 02156D14
	.word    0x00000000          ; 02156D18
	.word    0x00000018          ; 02156D1C
	.word    0x00020304          ; 02156D20
	.word    0x059D078A          ; 02156D24
	.word    0x00000000          ; 02156D28
	.word    0x00000019          ; 02156D2C
	.word    0x00020304          ; 02156D30
	.word    0x059E078B          ; 02156D34
	.word    0x00000000          ; 02156D38
	.word    0x0000001A          ; 02156D3C
	.word    0x00020304          ; 02156D40
	.word    0x059F078C          ; 02156D44
	.word    0x00000000          ; 02156D48
	.word    0x0000001B          ; 02156D4C
	.word    0x00020304          ; 02156D50
	.word    0x05A0078D          ; 02156D54
	.word    0x00000000          ; 02156D58
	.word    0x0000001C          ; 02156D5C
	.word    0x00020304          ; 02156D60
	.word    0x05A1078E          ; 02156D64
	.word    0x00000000          ; 02156D68
	.word    0x0000001D          ; 02156D6C
	.word    0x00010304          ; 02156D70
	.word    0x05A2078F          ; 02156D74
	.word    0x00000000          ; 02156D78
	.word    0x0000001E          ; 02156D7C
	.word    0x00020304          ; 02156D80
	.word    0x05A30790          ; 02156D84
	.word    0x00000000          ; 02156D88
	.word    0x0000001F          ; 02156D8C
	.word    0x00010304          ; 02156D90
	.word    0x05A40791          ; 02156D94
	.word    0x00000000          ; 02156D98
	.word    0x00000020          ; 02156D9C
	.word    0x00020304          ; 02156DA0
	.word    0x05A50792          ; 02156DA4
	.word    0x00000000          ; 02156DA8
	.word    0x00000021          ; 02156DAC
	.word    0x00010304          ; 02156DB0
	.word    0x05A60793          ; 02156DB4
	.word    0x00000000          ; 02156DB8
	.word    0x00000022          ; 02156DBC
	.word    0x00010304          ; 02156DC0
	.word    0x05A70794          ; 02156DC4
	.word    0x00000000          ; 02156DC8
	.word    0x00000023          ; 02156DCC
	.word    0x00010304          ; 02156DD0
	.word    0x05A80795          ; 02156DD4
	.word    0x00000000          ; 02156DD8
	.word    0x00000024          ; 02156DDC
	.word    0x00010304          ; 02156DE0
	.word    0x05A90796          ; 02156DE4
	.word    0x00000000          ; 02156DE8
	.word    0x00000025          ; 02156DEC
	.word    0x00030304          ; 02156DF0
	.word    0x05AA0797          ; 02156DF4
	.word    0x00000000          ; 02156DF8
	.word    0x00000026          ; 02156DFC
	.word    0x00020304          ; 02156E00
	.word    0x05AB0798          ; 02156E04
	.word    0x00000000          ; 02156E08
	.word    0x00000027          ; 02156E0C
	.word    0x00020304          ; 02156E10
	.word    0x05AC0799          ; 02156E14
	.word    0x00000000          ; 02156E18
	.word    0x00000028          ; 02156E1C
	.word    0x00030304          ; 02156E20
	.word    0x05AD079A          ; 02156E24
	.word    0x00000000          ; 02156E28
	.word    0x00000029          ; 02156E2C
	.word    0x00020304          ; 02156E30
	.word    0x05AE079B          ; 02156E34
	.word    0x00000000          ; 02156E38
	.word    0x0000002A          ; 02156E3C
	.word    0x00020304          ; 02156E40
	.word    0x05AF079C          ; 02156E44
	.word    0x00000000          ; 02156E48
	.word    0x0000002B          ; 02156E4C
	.word    0x00030304          ; 02156E50
	.word    0x05B0079D          ; 02156E54
	.word    0x00000000          ; 02156E58
	.word    0x0000002C          ; 02156E5C
	.word    0x00020304          ; 02156E60
	.word    0x05B1079E          ; 02156E64
	.word    0x00000000          ; 02156E68
	.word    0x0000002D          ; 02156E6C
	.word    0x00020304          ; 02156E70
	.word    0x05B2079F          ; 02156E74
	.word    0x00000000          ; 02156E78
	.word    0x0000002E          ; 02156E7C
	.word    0x00020304          ; 02156E80
	.word    0x05B307A0          ; 02156E84
	.word    0x00000000          ; 02156E88
	.word    0x0000002F          ; 02156E8C
	.word    0x00020304          ; 02156E90
	.word    0x05B407A1          ; 02156E94
	.word    0x00000000          ; 02156E98
	.word    0x00000030          ; 02156E9C
	.word    0x00020304          ; 02156EA0
	.word    0x05B507A2          ; 02156EA4
	.word    0x00000000          ; 02156EA8
	.word    0x00000031          ; 02156EAC
	.word    0x00020304          ; 02156EB0
	.word    0x05B607A3          ; 02156EB4
	.word    0x00000000          ; 02156EB8
	.word    0x00000032          ; 02156EBC
	.word    0x00030304          ; 02156EC0
	.word    0x05B707A4          ; 02156EC4
	.word    0x00000000          ; 02156EC8
	.word    0x00000033          ; 02156ECC
	.word    0x00020304          ; 02156ED0
	.word    0x05B807A5          ; 02156ED4
	.word    0x00000000          ; 02156ED8
	.word    0x00000034          ; 02156EDC
	.word    0x00030304          ; 02156EE0
	.word    0x05B907A6          ; 02156EE4
	.word    0x00000000          ; 02156EE8
	.word    0x00000035          ; 02156EEC
	.word    0x00030304          ; 02156EF0
	.word    0x05BA07A7          ; 02156EF4
	.word    0x00000000          ; 02156EF8
	.word    0x00000036          ; 02156EFC
	.word    0x00020304          ; 02156F00
	.word    0x05BB07A8          ; 02156F04
	.word    0x00000000          ; 02156F08
	.word    0x00000037          ; 02156F0C
	.word    0x00020304          ; 02156F10
	.word    0x05BC07A9          ; 02156F14
	.word    0x00000000          ; 02156F18
	.word    0x00000038          ; 02156F1C
	.word    0x00020304          ; 02156F20
	.word    0x05BD07AA          ; 02156F24
	.word    0x00000000          ; 02156F28
	.word    0x00000039          ; 02156F2C
	.word    0x00020304          ; 02156F30
	.word    0x05BE07AB          ; 02156F34
	.word    0x00000000          ; 02156F38
	.word    0x0000003A          ; 02156F3C
	.word    0x00020304          ; 02156F40
	.word    0x05BF07AC          ; 02156F44
	.word    0x00000000          ; 02156F48
	.word    0x0000003B          ; 02156F4C
	.word    0x00030304          ; 02156F50
	.word    0x05C007AD          ; 02156F54
	.word    0x00000000          ; 02156F58
	.word    0x0000003C          ; 02156F5C
	.word    0x00020304          ; 02156F60
	.word    0x05C107AE          ; 02156F64
	.word    0x00000000          ; 02156F68
	.word    0x0000003D          ; 02156F6C
	.word    0x00030304          ; 02156F70
	.word    0x05C207AF          ; 02156F74
	.word    0x00000000          ; 02156F78
	.word    0x0000003E          ; 02156F7C
	.word    0x00020304          ; 02156F80
	.word    0x05C307B0          ; 02156F84
	.word    0x00000000          ; 02156F88
	.word    0x0000003F          ; 02156F8C
	.word    0x00020304          ; 02156F90
	.word    0x05C407B1          ; 02156F94
	.word    0x00000000          ; 02156F98
	.word    0x00000040          ; 02156F9C
	.word    0x00030304          ; 02156FA0
	.word    0x05C507B2          ; 02156FA4
	.word    0x00000000          ; 02156FA8
	.word    0x00000041          ; 02156FAC
	.word    0x00030304          ; 02156FB0
	.word    0x05C607B3          ; 02156FB4
	.word    0x00000000          ; 02156FB8
	.word    0x00000042          ; 02156FBC
	.word    0x00020304          ; 02156FC0
	.word    0x05C707B4          ; 02156FC4
	.word    0x00000000          ; 02156FC8
	.word    0x00000043          ; 02156FCC
	.word    0x00020304          ; 02156FD0
	.word    0x05C807B5          ; 02156FD4
	.word    0x00000000          ; 02156FD8
	.word    0x00000044          ; 02156FDC
	.word    0x00030304          ; 02156FE0
	.word    0x05C907B6          ; 02156FE4
	.word    0x00000000          ; 02156FE8
	.word    0x00000045          ; 02156FEC
	.word    0x00030304          ; 02156FF0
	.word    0x05CA07B7          ; 02156FF4
	.word    0x00000000          ; 02156FF8
	.word    0x00000046          ; 02156FFC
	.word    0x00030304          ; 02157000
	.word    0x05CB07B8          ; 02157004
	.word    0x00000000          ; 02157008
	.word    0x00000047          ; 0215700C
	.word    0x00020304          ; 02157010
	.word    0x05CC07B9          ; 02157014
	.word    0x00000000          ; 02157018
	.word    0x00000048          ; 0215701C
	.word    0x00020304          ; 02157020
	.word    0x05CD07BA          ; 02157024
	.word    0x00000000          ; 02157028
	.word    0x00000049          ; 0215702C
	.word    0x00020304          ; 02157030
	.word    0x05CE07BB          ; 02157034
	.word    0x00000000          ; 02157038
	.word    0x0000004A          ; 0215703C
	.word    0x00030304          ; 02157040
	.word    0x05CF07BC          ; 02157044
	.word    0x00000000          ; 02157048
	.word    0x0000004B          ; 0215704C
	.word    0x00030304          ; 02157050
	.word    0x05D007BD          ; 02157054
	.word    0x00000000          ; 02157058
	.word    0x0000004C          ; 0215705C
	.word    0x00030304          ; 02157060
	.word    0x05D107BE          ; 02157064
	.word    0x00000000          ; 02157068
	.word    0x0000004D          ; 0215706C
	.word    0x00030304          ; 02157070
	.word    0x05D207BF          ; 02157074
	.word    0x00000000          ; 02157078
	.word    0x0000004E          ; 0215707C
	.word    0x00030304          ; 02157080
	.word    0x05D307C0          ; 02157084
	.word    0x00000000          ; 02157088
	.word    0x0000004F          ; 0215708C
	.word    0x00010304          ; 02157090
	.word    0x05D407C1          ; 02157094
	.word    0x00000000          ; 02157098
	.word    0x00000050          ; 0215709C
	.word    0x00030304          ; 021570A0
	.word    0x05D507C2          ; 021570A4
	.word    0x00000000          ; 021570A8
	.word    0x00000051          ; 021570AC
	.word    0x00030304          ; 021570B0
	.word    0x05D607C3          ; 021570B4
	.word    0x00000000          ; 021570B8
	.word    0x00000052          ; 021570BC
	.word    0x00020304          ; 021570C0
	.word    0x05D707C4          ; 021570C4
	.word    0x00000000          ; 021570C8
	.word    0x00000053          ; 021570CC
	.word    0x00030304          ; 021570D0
	.word    0x05D807C5          ; 021570D4
	.word    0x00000000          ; 021570D8
	.word    0x00000054          ; 021570DC
	.word    0x00020304          ; 021570E0
	.word    0x05D907C6          ; 021570E4
	.word    0x00000000          ; 021570E8
	.word    0x00000055          ; 021570EC
	.word    0x00020304          ; 021570F0
	.word    0x05DA07C7          ; 021570F4
	.word    0x00000000          ; 021570F8
	.word    0x00000056          ; 021570FC
	.word    0x00020304          ; 02157100
	.word    0x05DB07C8          ; 02157104
	.word    0x00000000          ; 02157108
	.word    0x00000057          ; 0215710C
	.word    0x00030304          ; 02157110
	.word    0x05DC07C9          ; 02157114
	.word    0x00000000          ; 02157118
	.word    0x00000058          ; 0215711C
	.word    0x00030304          ; 02157120
	.word    0x05DD07CA          ; 02157124
	.word    0x00000000          ; 02157128
	.word    0x00000059          ; 0215712C
	.word    0x00030304          ; 02157130
	.word    0x05DE07CB          ; 02157134
	.word    0x00000000          ; 02157138
	.word    0x0000005A          ; 0215713C
	.word    0x00020304          ; 02157140
	.word    0x05DF07CC          ; 02157144
	.word    0x00000000          ; 02157148
	.word    0x0000005B          ; 0215714C
	.word    0x00020304          ; 02157150
	.word    0x05E007CD          ; 02157154
	.word    0x00000000          ; 02157158
	.word    0x0000005C          ; 0215715C
	.word    0x00030304          ; 02157160
	.word    0x05E107CE          ; 02157164
	.word    0x00000000          ; 02157168
	.word    0x0000005D          ; 0215716C
	.word    0x00040304          ; 02157170
	.word    0x05E207CF          ; 02157174
	.word    0x00000000          ; 02157178
	.word    0x0000005E          ; 0215717C
	.word    0x00040304          ; 02157180
	.word    0x05E307D0          ; 02157184
	.word    0x00000000          ; 02157188
	.word    0x0000005F          ; 0215718C
	.word    0x00030304          ; 02157190
	.word    0x05E407D1          ; 02157194
	.word    0x00000000          ; 02157198
	.word    0x00000060          ; 0215719C
	.word    0x00040304          ; 021571A0
	.word    0x05E507D2          ; 021571A4
	.word    0x00000000          ; 021571A8
	.word    0x00000061          ; 021571AC
	.word    0x00040304          ; 021571B0
	.word    0x05E607D3          ; 021571B4
	.word    0x00000000          ; 021571B8
	.word    0x00000062          ; 021571BC
	.word    0x00040304          ; 021571C0
	.word    0x05E707D4          ; 021571C4
	.word    0x00000000          ; 021571C8
	.word    0x00000063          ; 021571CC
	.word    0x00040304          ; 021571D0
	.word    0x05E807D5          ; 021571D4
	.word    0x00000000          ; 021571D8
	.word    0x00000064          ; 021571DC
	.word    0x00050304          ; 021571E0
	.word    0x05E907D6          ; 021571E4
	.word    0x00000000          ; 021571E8
	.word    0x00000065          ; 021571EC
	.word    0x00050304          ; 021571F0
	.word    0x05EA07D7          ; 021571F4
	.word    0x00000000          ; 021571F8
	.word    0x00000066          ; 021571FC
	.word    0x00040304          ; 02157200
	.word    0x05EB07D8          ; 02157204
	.word    0x00000000          ; 02157208
	.word    0x00000067          ; 0215720C
	.word    0x00040304          ; 02157210
	.word    0x05EC07D9          ; 02157214
	.word    0x00000000          ; 02157218
	.word    0x00000068          ; 0215721C
	.word    0x00050304          ; 02157220
	.word    0x05ED07DA          ; 02157224
	.word    0x00000000          ; 02157228
	.word    0x00000069          ; 0215722C
	.word    0x00050304          ; 02157230
	.word    0x05EE07DB          ; 02157234
	.word    0x00000000          ; 02157238
	.word    0x0000006A          ; 0215723C
	.word    0x00040304          ; 02157240
	.word    0x05EF07DC          ; 02157244
	.word    0x00000000          ; 02157248
	.word    0x0000006B          ; 0215724C
	.word    0x00050304          ; 02157250
	.word    0x05F007DD          ; 02157254
	.word    0x00000000          ; 02157258
	.word    0x0000006C          ; 0215725C
	.word    0x00040304          ; 02157260
	.word    0x05F107DE          ; 02157264
	.word    0x00000000          ; 02157268
	.word    0x0000006D          ; 0215726C
	.word    0x00040304          ; 02157270
	.word    0x05F207DF          ; 02157274
	.word    0x00000000          ; 02157278
	.word    0x0000006E          ; 0215727C
	.word    0x00040304          ; 02157280
	.word    0x05F307E0          ; 02157284
	.word    0x00000000          ; 02157288
	.word    0x0000006F          ; 0215728C
	.word    0x00040304          ; 02157290
	.word    0x05F407E1          ; 02157294
	.word    0x00000000          ; 02157298
	.word    0x00000070          ; 0215729C
	.word    0x00030304          ; 021572A0
	.word    0x05F507E2          ; 021572A4
	.word    0x00000000          ; 021572A8
	.word    0x00000071          ; 021572AC
	.word    0x00050304          ; 021572B0
	.word    0x05F607E3          ; 021572B4
	.word    0x00000000          ; 021572B8
	.word    0x00000072          ; 021572BC
	.word    0x00050304          ; 021572C0
	.word    0x05F707E4          ; 021572C4
	.word    0x00000000          ; 021572C8
	.word    0x00000073          ; 021572CC
	.word    0x00050304          ; 021572D0
	.word    0x05F807E5          ; 021572D4
	.word    0x00000000          ; 021572D8
	.word    0x00000074          ; 021572DC
	.word    0x00050304          ; 021572E0
	.word    0x05F907E6          ; 021572E4
	.word    0x00000000          ; 021572E8
	.word    0x00000075          ; 021572EC
	.word    0x00040304          ; 021572F0
	.word    0x05FA07E7          ; 021572F4
	.word    0x00000000          ; 021572F8
	.word    0x00000076          ; 021572FC
	.word    0x00040304          ; 02157300
	.word    0x05FB07E8          ; 02157304
	.word    0x00000000          ; 02157308
	.word    0x00000077          ; 0215730C
	.word    0x00050304          ; 02157310
	.word    0x05FC07E9          ; 02157314
	.word    0x00000000          ; 02157318
	.word    0x00000078          ; 0215731C
	.word    0x00050304          ; 02157320
	.word    0x05FD07EA          ; 02157324
	.word    0x00000000          ; 02157328
	.word    0x00000079          ; 0215732C
	.word    0x00050304          ; 02157330
	.word    0x05FE07EB          ; 02157334
	.word    0x00000000          ; 02157338
	.word    0x0000007A          ; 0215733C
	.word    0x00040304          ; 02157340
	.word    0x05FF07EC          ; 02157344
	.word    0x00000000          ; 02157348
	.word    0x0000007B          ; 0215734C
	.word    0x00040304          ; 02157350
	; HW: VRAM
	.word    0x060007ED          ; 02157354
	.word    0x00000000          ; 02157358
	.word    0x0000007C          ; 0215735C
	.word    0x00040304          ; 02157360
	; HW: VRAM
	.word    0x060107EE          ; 02157364
	.word    0x00000000          ; 02157368
	.word    0x0000007D          ; 0215736C
	.word    0x00040304          ; 02157370
	; HW: VRAM
	.word    0x060207EF          ; 02157374
	.word    0x00000000          ; 02157378
	.word    0x0000007E          ; 0215737C
	.word    0x00050304          ; 02157380
	; HW: VRAM
	.word    0x060307F0          ; 02157384
	.word    0x00000000          ; 02157388
	.word    0x0000007F          ; 0215738C
	.word    0x00050304          ; 02157390
	; HW: VRAM
	.word    0x060407F1          ; 02157394
	.word    0x00000000          ; 02157398
	.word    0x00000080          ; 0215739C
	.word    0x00040304          ; 021573A0
	; HW: VRAM
	.word    0x060507F2          ; 021573A4
	.word    0x00000000          ; 021573A8
	.word    0x00000081          ; 021573AC
	.word    0x00050304          ; 021573B0
	; HW: VRAM
	.word    0x060607F3          ; 021573B4
	.word    0x00000000          ; 021573B8
	.word    0x00000082          ; 021573BC
	.word    0x00040304          ; 021573C0
	; HW: VRAM
	.word    0x060707F4          ; 021573C4
	.word    0x00000000          ; 021573C8
	.word    0x00000083          ; 021573CC
	.word    0x00040304          ; 021573D0
	; HW: VRAM
	.word    0x060807F5          ; 021573D4
	.word    0x00000000          ; 021573D8
	.word    0x00000084          ; 021573DC
	.word    0x00040304          ; 021573E0
	; HW: VRAM
	.word    0x060907F6          ; 021573E4
	.word    0x00000000          ; 021573E8
	.word    0x00000085          ; 021573EC
	.word    0x00040304          ; 021573F0
	; HW: VRAM
	.word    0x060A07F7          ; 021573F4
	.word    0x00000000          ; 021573F8
	.word    0x00000086          ; 021573FC
	.word    0x00040304          ; 02157400
	; HW: VRAM
	.word    0x060B07F8          ; 02157404
	.word    0x00000000          ; 02157408
	.word    0x00000087          ; 0215740C
	.word    0x00040304          ; 02157410
	; HW: VRAM
	.word    0x060C07F9          ; 02157414
	.word    0x00000000          ; 02157418
	.word    0x00000088          ; 0215741C
	.word    0x00040304          ; 02157420
	; HW: VRAM
	.word    0x060D07FA          ; 02157424
	.word    0x00000000          ; 02157428
	.word    0x00000089          ; 0215742C
	.word    0x00050304          ; 02157430
	; HW: VRAM
	.word    0x060E07FB          ; 02157434
	.word    0x00000000          ; 02157438
	.word    0x0000008A          ; 0215743C
	.word    0x00040304          ; 02157440
	; HW: VRAM
	.word    0x060F07FC          ; 02157444
	.word    0x00000000          ; 02157448
	.word    0x0000008B          ; 0215744C
	.word    0x00050304          ; 02157450
	; HW: VRAM
	.word    0x061007FD          ; 02157454
	.word    0x00000000          ; 02157458
	.word    0x0000008C          ; 0215745C
	.word    0x00050304          ; 02157460
	; HW: VRAM
	.word    0x061107FE          ; 02157464
	.word    0x00000000          ; 02157468
	.word    0x0000008D          ; 0215746C
	.word    0x00040304          ; 02157470
	; HW: VRAM
	.word    0x061207FF          ; 02157474
	.word    0x00000000          ; 02157478
	.word    0x0000008E          ; 0215747C
	.word    0x00050304          ; 02157480
	; HW: VRAM
	.word    0x06130800          ; 02157484
	.word    0x00000000          ; 02157488
	.word    0x0000008F          ; 0215748C
	.word    0x00040304          ; 02157490
	; HW: VRAM
	.word    0x06140801          ; 02157494
	.word    0x00000000          ; 02157498
	.word    0x00000090          ; 0215749C
	.word    0x00040304          ; 021574A0
	; HW: VRAM
	.word    0x06150802          ; 021574A4
	.word    0x00000000          ; 021574A8
	.word    0x00000091          ; 021574AC
	.word    0x00040304          ; 021574B0
	; HW: VRAM
	.word    0x06160803          ; 021574B4
	.word    0x00000000          ; 021574B8
	.word    0x00000092          ; 021574BC
	.word    0x00040304          ; 021574C0
	; HW: VRAM
	.word    0x06170804          ; 021574C4
	.word    0x00000000          ; 021574C8
	.word    0x00000093          ; 021574CC
	.word    0x00050304          ; 021574D0
	; HW: VRAM
	.word    0x06180805          ; 021574D4
	.word    0x00000000          ; 021574D8
	.word    0x00000094          ; 021574DC
	.word    0x00040304          ; 021574E0
	; HW: VRAM
	.word    0x06190806          ; 021574E4
	.word    0x00000000          ; 021574E8
	.word    0x00000095          ; 021574EC
	.word    0x00050304          ; 021574F0
	; HW: VRAM
	.word    0x061A0807          ; 021574F4
	.word    0x00000000          ; 021574F8
	.word    0x00000096          ; 021574FC
	.word    0x00050304          ; 02157500
	; HW: VRAM
	.word    0x061B0808          ; 02157504
	.word    0x00000000          ; 02157508
	.word    0x00000097          ; 0215750C
	.word    0x00050304          ; 02157510
	; HW: VRAM
	.word    0x061C0809          ; 02157514
	.word    0x00000000          ; 02157518
	.word    0x00000098          ; 0215751C
	.word    0x00050304          ; 02157520
	; HW: VRAM
	.word    0x061D080A          ; 02157524
	.word    0x00000000          ; 02157528
	.word    0x00000099          ; 0215752C
	.word    0x00040304          ; 02157530
	; HW: VRAM
	.word    0x061E080B          ; 02157534
	.word    0x00000000          ; 02157538
	.word    0x0000009A          ; 0215753C
	.word    0x00050304          ; 02157540
	; HW: VRAM
	.word    0x061F080C          ; 02157544
	.word    0x00000000          ; 02157548
	.word    0x0000009B          ; 0215754C
	.word    0x00040304          ; 02157550
	; HW: VRAM
	.word    0x0620080D          ; 02157554
	.word    0x00000000          ; 02157558
	.word    0x0000009C          ; 0215755C
	.word    0x00050304          ; 02157560
	; HW: VRAM
	.word    0x0621080E          ; 02157564
	.word    0x00000000          ; 02157568
	.word    0x0000009D          ; 0215756C
	.word    0x00050304          ; 02157570
	; HW: VRAM
	.word    0x0622080F          ; 02157574
	.word    0x00000000          ; 02157578
	.word    0x0000009E          ; 0215757C
	.word    0x00050304          ; 02157580
	; HW: VRAM
	.word    0x06230810          ; 02157584
	.word    0x00000000          ; 02157588
	.word    0x0000009F          ; 0215758C
	.word    0x00050304          ; 02157590
	; HW: VRAM
	.word    0x06240811          ; 02157594
	.word    0x00000000          ; 02157598
	.word    0x000000A0          ; 0215759C
	.word    0x00040304          ; 021575A0
	; HW: VRAM
	.word    0x06250812          ; 021575A4
	.word    0x00000000          ; 021575A8
	.word    0x000000A1          ; 021575AC
	.word    0x00050304          ; 021575B0
	; HW: VRAM
	.word    0x06260813          ; 021575B4
	.word    0x00000000          ; 021575B8
	.word    0x000000A2          ; 021575BC
	.word    0x00040304          ; 021575C0
	; HW: VRAM
	.word    0x06270814          ; 021575C4
	.word    0x00000000          ; 021575C8
	.word    0x000000A3          ; 021575CC
	.word    0x00040304          ; 021575D0
	; HW: VRAM
	.word    0x06280815          ; 021575D4
	.word    0x00000000          ; 021575D8
	.word    0x000000A4          ; 021575DC
	.word    0x00050304          ; 021575E0
	; HW: VRAM
	.word    0x06290816          ; 021575E4
	.word    0x00000000          ; 021575E8
	.word    0x000000A5          ; 021575EC
	.word    0x00030304          ; 021575F0
	; HW: VRAM
	.word    0x062A0817          ; 021575F4
	.word    0x00000000          ; 021575F8
	.word    0x000000A6          ; 021575FC
	.word    0x00040304          ; 02157600
	; HW: VRAM
	.word    0x062B0818          ; 02157604
	.word    0x00000000          ; 02157608
	.word    0x000000A7          ; 0215760C
	.word    0x00050304          ; 02157610
	; HW: VRAM
	.word    0x062C0819          ; 02157614
	.word    0x00000000          ; 02157618
	.word    0x000000A8          ; 0215761C
	.word    0x00060304          ; 02157620
	; HW: VRAM
	.word    0x062D081A          ; 02157624
	.word    0x00000000          ; 02157628
	.word    0x000000A9          ; 0215762C
	.word    0x00060304          ; 02157630
	; HW: VRAM
	.word    0x062E081B          ; 02157634
	.word    0x00000000          ; 02157638
	.word    0x000000AA          ; 0215763C
	.word    0x00060304          ; 02157640
	; HW: VRAM
	.word    0x062F081C          ; 02157644
	.word    0x00000000          ; 02157648
	.word    0x000000AB          ; 0215764C
	.word    0x00050304          ; 02157650
	; HW: VRAM
	.word    0x0630081D          ; 02157654
	.word    0x00000000          ; 02157658
	.word    0x000000AC          ; 0215765C
	.word    0x00050304          ; 02157660
	; HW: VRAM
	.word    0x0631081E          ; 02157664
	.word    0x00000000          ; 02157668
	.word    0x000000AD          ; 0215766C
	.word    0x00060304          ; 02157670
	; HW: VRAM
	.word    0x0632081F          ; 02157674
	.word    0x00000000          ; 02157678
	.word    0x000000AE          ; 0215767C
	.word    0x00050304          ; 02157680
	; HW: VRAM
	.word    0x06330820          ; 02157684
	.word    0x00000000          ; 02157688
	.word    0x000000AF          ; 0215768C
	.word    0x00050304          ; 02157690
	; HW: VRAM
	.word    0x06340821          ; 02157694
	.word    0x00000000          ; 02157698
	.word    0x000000B0          ; 0215769C
	.word    0x00050304          ; 021576A0
	; HW: VRAM
	.word    0x06350822          ; 021576A4
	.word    0x00000000          ; 021576A8
	.word    0x000000B1          ; 021576AC
	.word    0x00060304          ; 021576B0
	; HW: VRAM
	.word    0x06360823          ; 021576B4
	.word    0x00000000          ; 021576B8
	.word    0x000000B2          ; 021576BC
	.word    0x00050304          ; 021576C0
	; HW: VRAM
	.word    0x06370824          ; 021576C4
	.word    0x00000000          ; 021576C8
	.word    0x000000B3          ; 021576CC
	.word    0x00050304          ; 021576D0
	; HW: VRAM
	.word    0x06380825          ; 021576D4
	.word    0x00000000          ; 021576D8
	.word    0x000000B4          ; 021576DC
	.word    0x00050304          ; 021576E0
	; HW: VRAM
	.word    0x06390826          ; 021576E4
	.word    0x00000000          ; 021576E8
	.word    0x000000B5          ; 021576EC
	.word    0x00050304          ; 021576F0
	; HW: VRAM
	.word    0x063A0827          ; 021576F4
	.word    0x00000000          ; 021576F8
	.word    0x000000B6          ; 021576FC
	.word    0x00050304          ; 02157700
	; HW: VRAM
	.word    0x063B0828          ; 02157704
	.word    0x00000000          ; 02157708
	.word    0x000000B7          ; 0215770C
	.word    0x00050304          ; 02157710
	; HW: VRAM
	.word    0x063C0829          ; 02157714
	.word    0x00000000          ; 02157718
	.word    0x000000B8          ; 0215771C
	.word    0x00050304          ; 02157720
	; HW: VRAM
	.word    0x063D082A          ; 02157724
	.word    0x00000000          ; 02157728
	.word    0x000000B9          ; 0215772C
	.word    0x00050304          ; 02157730
	; HW: VRAM
	.word    0x063E082B          ; 02157734
	.word    0x00000000          ; 02157738
	.word    0x000000BA          ; 0215773C
	.word    0x00050304          ; 02157740
	; HW: VRAM
	.word    0x063F082C          ; 02157744
	.word    0x00000000          ; 02157748
	.word    0x000000BB          ; 0215774C
	.word    0x00060304          ; 02157750
	; HW: VRAM
	.word    0x0640082D          ; 02157754
	.word    0x00000000          ; 02157758
	.word    0x000000BC          ; 0215775C
	.word    0x00050304          ; 02157760
	; HW: VRAM
	.word    0x0641082E          ; 02157764
	.word    0x00000000          ; 02157768
	.word    0x000000BD          ; 0215776C
	.word    0x00050304          ; 02157770
	; HW: VRAM
	.word    0x0642082F          ; 02157774
	.word    0x00000000          ; 02157778
	.word    0x000000BE          ; 0215777C
	.word    0x00060304          ; 02157780
	; HW: VRAM
	.word    0x06430830          ; 02157784
	.word    0x00000000          ; 02157788
	.word    0x000000BF          ; 0215778C
	.word    0x00050304          ; 02157790
	; HW: VRAM
	.word    0x06440831          ; 02157794
	.word    0x00000000          ; 02157798
	.word    0x000000C0          ; 0215779C
	.word    0x00050304          ; 021577A0
	; HW: VRAM
	.word    0x06450832          ; 021577A4
	.word    0x00000000          ; 021577A8
	.word    0x000000C1          ; 021577AC
	.word    0x00050304          ; 021577B0
	; HW: VRAM
	.word    0x06460833          ; 021577B4
	.word    0x00000000          ; 021577B8
	.word    0x000000C2          ; 021577BC
	.word    0x00050304          ; 021577C0
	; HW: VRAM
	.word    0x06470834          ; 021577C4
	.word    0x00000000          ; 021577C8
	.word    0x000000C3          ; 021577CC
	.word    0x00050304          ; 021577D0
	; HW: VRAM
	.word    0x06480835          ; 021577D4
	.word    0x00000000          ; 021577D8
	.word    0x000000C4          ; 021577DC
	.word    0x00050304          ; 021577E0
	; HW: VRAM
	.word    0x06490836          ; 021577E4
	.word    0x00000000          ; 021577E8
	.word    0x000000C5          ; 021577EC
	.word    0x00050304          ; 021577F0
	; HW: VRAM
	.word    0x064A0837          ; 021577F4
	.word    0x00000000          ; 021577F8
	.word    0x000000C6          ; 021577FC
	.word    0x00050304          ; 02157800
	; HW: VRAM
	.word    0x064B0838          ; 02157804
	.word    0x00000000          ; 02157808
	.word    0x000000C7          ; 0215780C
	.word    0x00050304          ; 02157810
	; HW: VRAM
	.word    0x064C0839          ; 02157814
	.word    0x00000000          ; 02157818
	.word    0x000000C8          ; 0215781C
	.word    0x00000304          ; 02157820
	; HW: VRAM
	.word    0x064D083A          ; 02157824
	.word    0x00000000          ; 02157828
	.word    0x000000C9          ; 0215782C
	.word    0x00000304          ; 02157830
	; HW: VRAM
	.word    0x064E083B          ; 02157834
	.word    0x00000000          ; 02157838
	.word    0x000000CA          ; 0215783C
	.word    0x00000304          ; 02157840
	; HW: VRAM
	.word    0x064F083C          ; 02157844
	.word    0x00000000          ; 02157848
	.word    0x000000CB          ; 0215784C
	.word    0x00000304          ; 02157850
	; HW: VRAM
	.word    0x0650083D          ; 02157854
	.word    0x00000000          ; 02157858
	.word    0x000000CC          ; 0215785C
	.word    0x00000304          ; 02157860
	; HW: VRAM
	.word    0x0651083E          ; 02157864
	.word    0x00000000          ; 02157868
	.word    0x000000CD          ; 0215786C
	.word    0x00000304          ; 02157870
	; HW: VRAM
	.word    0x0652083F          ; 02157874
	.word    0x00000000          ; 02157878
	.word    0x000000CE          ; 0215787C
	.word    0x00000304          ; 02157880
	; HW: VRAM
	.word    0x06530840          ; 02157884
	.word    0x00000000          ; 02157888
	.word    0x000000CF          ; 0215788C
	.word    0x00000304          ; 02157890
	; HW: VRAM
	.word    0x06540841          ; 02157894
	.word    0x00000000          ; 02157898
	.word    0x000000D0          ; 0215789C
	.word    0x00000304          ; 021578A0
	; HW: VRAM
	.word    0x06550842          ; 021578A4
	.word    0x00000000          ; 021578A8
	.word    0x000000D1          ; 021578AC
	.word    0x00000304          ; 021578B0
	; HW: VRAM
	.word    0x06560843          ; 021578B4
	.word    0x00000000          ; 021578B8
	.word    0x000000D2          ; 021578BC
	.word    0x00000304          ; 021578C0
	; HW: VRAM
	.word    0x06570844          ; 021578C4
	.word    0x00000000          ; 021578C8
	.word    0x000000D3          ; 021578CC
	.word    0x00000304          ; 021578D0
	; HW: VRAM
	.word    0x06580845          ; 021578D4
	.word    0x00000000          ; 021578D8
	.word    0x000000D4          ; 021578DC
	.word    0x00000304          ; 021578E0
	; HW: VRAM
	.word    0x06590846          ; 021578E4
	.word    0x00000000          ; 021578E8
	.word    0x000000D5          ; 021578EC
	.word    0x00000304          ; 021578F0
	; HW: VRAM
	.word    0x065A0847          ; 021578F4
	.word    0x00000000          ; 021578F8
	.word    0x000000D6          ; 021578FC
	.word    0x00000304          ; 02157900
	; HW: VRAM
	.word    0x065B0848          ; 02157904
	.word    0x00000000          ; 02157908
	.word    0x000000D7          ; 0215790C
	.word    0x00000304          ; 02157910
	; HW: VRAM
	.word    0x065C0849          ; 02157914
	.word    0x00000000          ; 02157918
	.word    0x000000D8          ; 0215791C
	.word    0x00000304          ; 02157920
	; HW: VRAM
	.word    0x065D084A          ; 02157924
	.word    0x00000000          ; 02157928
	.word    0x000000D9          ; 0215792C
	.word    0x00000304          ; 02157930
	; HW: VRAM
	.word    0x065E084B          ; 02157934
	.word    0x00000000          ; 02157938
	.word    0x000000DA          ; 0215793C
	.word    0x00000304          ; 02157940
	; HW: VRAM
	.word    0x065F084C          ; 02157944
	.word    0x00000000          ; 02157948
	.word    0x000000DB          ; 0215794C
	.word    0x00000304          ; 02157950
	; HW: VRAM
	.word    0x0660084D          ; 02157954
	.word    0x00000000          ; 02157958
	.word    0x000000DC          ; 0215795C
	.word    0x00000304          ; 02157960
	; HW: VRAM
	.word    0x0661084E          ; 02157964
	.word    0x00000000          ; 02157968
	.word    0x000000DD          ; 0215796C
	.word    0x00000304          ; 02157970
	; HW: VRAM
	.word    0x0662084F          ; 02157974
	.word    0x00000000          ; 02157978
	.word    0x000000DE          ; 0215797C
	.word    0x00000304          ; 02157980
	; HW: VRAM
	.word    0x06630850          ; 02157984
	.word    0x00000000          ; 02157988
	.word    0x000000DF          ; 0215798C
	.word    0x00000304          ; 02157990
	; HW: VRAM
	.word    0x06640851          ; 02157994
	.word    0x00000000          ; 02157998
	.word    0x000000E0          ; 0215799C
	.word    0x00000304          ; 021579A0
	; HW: VRAM
	.word    0x06650852          ; 021579A4
	.word    0x00000000          ; 021579A8
	.word    0x000000E1          ; 021579AC
	.word    0x00000304          ; 021579B0
	; HW: VRAM
	.word    0x06660853          ; 021579B4
	.word    0x00000000          ; 021579B8
	.word    0x000000E2          ; 021579BC
	.word    0x00000304          ; 021579C0
	; HW: VRAM
	.word    0x06670854          ; 021579C4
	.word    0x00000000          ; 021579C8
	.word    0x000000E3          ; 021579CC
	.word    0x00000304          ; 021579D0
	; HW: VRAM
	.word    0x06680855          ; 021579D4
	.word    0x00000000          ; 021579D8
	.word    0x000000E4          ; 021579DC
	.word    0x00000304          ; 021579E0
	; HW: VRAM
	.word    0x06690856          ; 021579E4
	.word    0x00000000          ; 021579E8
	.word    0x000000E5          ; 021579EC
	.word    0x00000304          ; 021579F0
	; HW: VRAM
	.word    0x066A0857          ; 021579F4
	.word    0x00000000          ; 021579F8
	.word    0x000000E6          ; 021579FC
	.word    0x00000304          ; 02157A00
	; HW: VRAM
	.word    0x066B0858          ; 02157A04
	.word    0x00000000          ; 02157A08
	.word    0x000000E7          ; 02157A0C
	.word    0x00000304          ; 02157A10
	; HW: VRAM
	.word    0x066C0859          ; 02157A14
	.word    0x00000000          ; 02157A18
	.word    0x000000E8          ; 02157A1C
	.word    0x00000304          ; 02157A20
	; HW: VRAM
	.word    0x066D085A          ; 02157A24
	.word    0x00000000          ; 02157A28
	.word    0x000000E9          ; 02157A2C
	.word    0x00000304          ; 02157A30
	; HW: VRAM
	.word    0x066E085B          ; 02157A34
	.word    0x00000000          ; 02157A38
	.word    0x000000EA          ; 02157A3C
	.word    0x00000304          ; 02157A40
	; HW: VRAM
	.word    0x066F085C          ; 02157A44
	.word    0x00000000          ; 02157A48
	.word    0x000000EB          ; 02157A4C
	.word    0x00000304          ; 02157A50
	; HW: VRAM
	.word    0x0670085D          ; 02157A54
	.word    0x00000000          ; 02157A58
	.word    0x000000EC          ; 02157A5C
	.word    0x00000304          ; 02157A60
	; HW: VRAM
	.word    0x0671085E          ; 02157A64
	.word    0x00000000          ; 02157A68
	.word    0x000000ED          ; 02157A6C
	.word    0x00000304          ; 02157A70
	; HW: VRAM
	.word    0x0672085F          ; 02157A74
	.word    0x00000000          ; 02157A78
	.word    0x000000EE          ; 02157A7C
	.word    0x00000304          ; 02157A80
	; HW: VRAM
	.word    0x06730860          ; 02157A84
	.word    0x00000000          ; 02157A88
	.word    0x000000EF          ; 02157A8C
	.word    0x00000304          ; 02157A90
	; HW: VRAM
	.word    0x06740861          ; 02157A94
	.word    0x00000000          ; 02157A98
	.word    0x000000F0          ; 02157A9C
	.word    0x00000304          ; 02157AA0
	; HW: VRAM
	.word    0x06750862          ; 02157AA4
	.word    0x00000000          ; 02157AA8
	.word    0x000000F1          ; 02157AAC
	.word    0x00000304          ; 02157AB0
	; HW: VRAM
	.word    0x06760863          ; 02157AB4
	.word    0x00000000          ; 02157AB8
	.word    0x000000F2          ; 02157ABC
	.word    0x00000304          ; 02157AC0
	; HW: VRAM
	.word    0x06770864          ; 02157AC4
	.word    0x00000000          ; 02157AC8
	.word    0x000000F3          ; 02157ACC
	.word    0x00000304          ; 02157AD0
	; HW: VRAM
	.word    0x06780865          ; 02157AD4
	.word    0x00000000          ; 02157AD8
	.word    0x000000F4          ; 02157ADC
	.word    0x00000304          ; 02157AE0
	; HW: VRAM
	.word    0x06790866          ; 02157AE4
	.word    0x00000000          ; 02157AE8
	.word    0x000000F5          ; 02157AEC
	.word    0x00000304          ; 02157AF0
	; HW: VRAM
	.word    0x067A0867          ; 02157AF4
	.word    0x00000000          ; 02157AF8
	.word    0x000000F6          ; 02157AFC
	.word    0x00000304          ; 02157B00
	; HW: VRAM
	.word    0x067B0868          ; 02157B04
	.word    0x00000000          ; 02157B08
	.word    0x000000F7          ; 02157B0C
	.word    0x00000304          ; 02157B10
	; HW: VRAM
	.word    0x067C0869          ; 02157B14
	.word    0x00000000          ; 02157B18
	.word    0x000000F8          ; 02157B1C
	.word    0x00000304          ; 02157B20
	; HW: VRAM
	.word    0x067D086A          ; 02157B24
	.word    0x00000000          ; 02157B28
	.word    0x000000F9          ; 02157B2C
	.word    0x00000304          ; 02157B30
	; HW: VRAM
	.word    0x067E086B          ; 02157B34
	.word    0x00000000          ; 02157B38
	.word    0x000000FA          ; 02157B3C
	.word    0x00000304          ; 02157B40
	; HW: VRAM
	.word    0x067F086C          ; 02157B44
	.word    0x00000000          ; 02157B48
	.word    0x000000FB          ; 02157B4C
	.word    0x00000304          ; 02157B50
	; HW: VRAM
	.word    0x0680086D          ; 02157B54
	.word    0x00000000          ; 02157B58
	.word    0x000000FC          ; 02157B5C
	.word    0x00010305          ; 02157B60
	; HW: VRAM
	.word    0x0681086E          ; 02157B64
	.word    0x0000001E          ; 02157B68
	.word    0x00000000          ; 02157B6C
	.word    0x00010305          ; 02157B70
	; HW: VRAM
	.word    0x0682086F          ; 02157B74
	.word    0x0000001E          ; 02157B78
	.word    0x00000001          ; 02157B7C
	.word    0x00010305          ; 02157B80
	; HW: VRAM
	.word    0x06830870          ; 02157B84
	.word    0x0000001E          ; 02157B88
	.word    0x00000002          ; 02157B8C
	.word    0x00010305          ; 02157B90
	; HW: VRAM
	.word    0x06840871          ; 02157B94
	.word    0x0000001E          ; 02157B98
	.word    0x00000003          ; 02157B9C
	.word    0x00020305          ; 02157BA0
	; HW: VRAM
	.word    0x06850872          ; 02157BA4
	.word    0x00000028          ; 02157BA8
	.word    0x00000004          ; 02157BAC
	.word    0x00020305          ; 02157BB0
	; HW: VRAM
	.word    0x06860873          ; 02157BB4
	.word    0x00000028          ; 02157BB8
	.word    0x00000005          ; 02157BBC
	.word    0x00010305          ; 02157BC0
	; HW: VRAM
	.word    0x06870874          ; 02157BC4
	.word    0x0000001E          ; 02157BC8
	.word    0x00000006          ; 02157BCC
	.word    0x00010305          ; 02157BD0
	; HW: VRAM
	.word    0x06880875          ; 02157BD4
	.word    0x0000001E          ; 02157BD8
	.word    0x00000007          ; 02157BDC
	.word    0x00010305          ; 02157BE0
	; HW: VRAM
	.word    0x06890876          ; 02157BE4
	.word    0x0000001E          ; 02157BE8
	.word    0x00000008          ; 02157BEC
	.word    0x00020305          ; 02157BF0
	; HW: VRAM
	.word    0x068A0877          ; 02157BF4
	.word    0x00000028          ; 02157BF8
	.word    0x00000009          ; 02157BFC
	.word    0x00020305          ; 02157C00
	; HW: VRAM
	.word    0x068B0878          ; 02157C04
	.word    0x00000028          ; 02157C08
	.word    0x0000000A          ; 02157C0C
	.word    0x00010305          ; 02157C10
	; HW: VRAM
	.word    0x068C0879          ; 02157C14
	.word    0x0000001E          ; 02157C18
	.word    0x0000000B          ; 02157C1C
	.word    0x00010305          ; 02157C20
	; HW: VRAM
	.word    0x068D087A          ; 02157C24
	.word    0x0000001E          ; 02157C28
	.word    0x0000000C          ; 02157C2C
	.word    0x00010305          ; 02157C30
	; HW: VRAM
	.word    0x068E087B          ; 02157C34
	.word    0x0000001E          ; 02157C38
	.word    0x0000000D          ; 02157C3C
	.word    0x00010305          ; 02157C40
	; HW: VRAM
	.word    0x068F087C          ; 02157C44
	.word    0x0000001E          ; 02157C48
	.word    0x0000000E          ; 02157C4C
	.word    0x00020305          ; 02157C50
	; HW: VRAM
	.word    0x0690087D          ; 02157C54
	.word    0x00000028          ; 02157C58
	.word    0x0000000F          ; 02157C5C
	.word    0x00010305          ; 02157C60
	; HW: VRAM
	.word    0x0691087E          ; 02157C64
	.word    0x0000001E          ; 02157C68
	.word    0x00000010          ; 02157C6C
	.word    0x00010305          ; 02157C70
	; HW: VRAM
	.word    0x0692087F          ; 02157C74
	.word    0x0000001E          ; 02157C78
	.word    0x00000011          ; 02157C7C
	.word    0x00030305          ; 02157C80
	; HW: VRAM
	.word    0x06930880          ; 02157C84
	.word    0x00000050          ; 02157C88
	.word    0x00000012          ; 02157C8C
	.word    0x00020305          ; 02157C90
	; HW: VRAM
	.word    0x06940881          ; 02157C94
	.word    0x00000028          ; 02157C98
	.word    0x00000013          ; 02157C9C
	.word    0x00020305          ; 02157CA0
	; HW: VRAM
	.word    0x06950882          ; 02157CA4
	.word    0x00000028          ; 02157CA8
	.word    0x00000014          ; 02157CAC
	.word    0x00010305          ; 02157CB0
	; HW: VRAM
	.word    0x06960883          ; 02157CB4
	.word    0x0000001E          ; 02157CB8
	.word    0x00000015          ; 02157CBC
	.word    0x00020305          ; 02157CC0
	; HW: VRAM
	.word    0x06970884          ; 02157CC4
	.word    0x00000028          ; 02157CC8
	.word    0x00000016          ; 02157CCC
	.word    0x00020305          ; 02157CD0
	; HW: VRAM
	.word    0x06980885          ; 02157CD4
	.word    0x00000028          ; 02157CD8
	.word    0x00000017          ; 02157CDC
	.word    0x00030305          ; 02157CE0
	; HW: VRAM
	.word    0x06990886          ; 02157CE4
	.word    0x00000050          ; 02157CE8
	.word    0x00000018          ; 02157CEC
	.word    0x00020305          ; 02157CF0
	; HW: VRAM
	.word    0x069A0887          ; 02157CF4
	.word    0x00000028          ; 02157CF8
	.word    0x00000019          ; 02157CFC
	.word    0x00020305          ; 02157D00
	; HW: VRAM
	.word    0x069B0888          ; 02157D04
	.word    0x00000028          ; 02157D08
	.word    0x0000001A          ; 02157D0C
	.word    0x00020305          ; 02157D10
	; HW: VRAM
	.word    0x069C0889          ; 02157D14
	.word    0x00000028          ; 02157D18
	.word    0x0000001B          ; 02157D1C
	.word    0x00020305          ; 02157D20
	; HW: VRAM
	.word    0x069D088A          ; 02157D24
	.word    0x00000028          ; 02157D28
	.word    0x0000001C          ; 02157D2C
	.word    0x00020305          ; 02157D30
	; HW: VRAM
	.word    0x069E088B          ; 02157D34
	.word    0x00000028          ; 02157D38
	.word    0x0000001D          ; 02157D3C
	.word    0x00010305          ; 02157D40
	; HW: VRAM
	.word    0x069F088C          ; 02157D44
	.word    0x0000001E          ; 02157D48
	.word    0x0000001E          ; 02157D4C
	.word    0x00020305          ; 02157D50
	; HW: VRAM
	.word    0x06A0088D          ; 02157D54
	.word    0x00000028          ; 02157D58
	.word    0x0000001F          ; 02157D5C
	.word    0x00010305          ; 02157D60
	; HW: VRAM
	.word    0x06A1088E          ; 02157D64
	.word    0x0000001E          ; 02157D68
	.word    0x00000020          ; 02157D6C
	.word    0x00020305          ; 02157D70
	; HW: VRAM
	.word    0x06A2088F          ; 02157D74
	.word    0x00000028          ; 02157D78
	.word    0x00000021          ; 02157D7C
	.word    0x00010305          ; 02157D80
	; HW: VRAM
	.word    0x06A30890          ; 02157D84
	.word    0x0000001E          ; 02157D88
	.word    0x00000022          ; 02157D8C
	.word    0x00010305          ; 02157D90
	; HW: VRAM
	.word    0x06A40891          ; 02157D94
	.word    0x0000001E          ; 02157D98
	.word    0x00000023          ; 02157D9C
	.word    0x00010305          ; 02157DA0
	; HW: VRAM
	.word    0x06A50892          ; 02157DA4
	.word    0x0000001E          ; 02157DA8
	.word    0x00000024          ; 02157DAC
	.word    0x00010305          ; 02157DB0
	; HW: VRAM
	.word    0x06A60893          ; 02157DB4
	.word    0x0000001E          ; 02157DB8
	.word    0x00000025          ; 02157DBC
	.word    0x00030305          ; 02157DC0
	; HW: VRAM
	.word    0x06A70894          ; 02157DC4
	.word    0x00000050          ; 02157DC8
	.word    0x00000026          ; 02157DCC
	.word    0x00020305          ; 02157DD0
	; HW: VRAM
	.word    0x06A80895          ; 02157DD4
	.word    0x00000028          ; 02157DD8
	.word    0x00000027          ; 02157DDC
	.word    0x00020305          ; 02157DE0
	; HW: VRAM
	.word    0x06A90896          ; 02157DE4
	.word    0x00000028          ; 02157DE8
	.word    0x00000028          ; 02157DEC
	.word    0x00030305          ; 02157DF0
	; HW: VRAM
	.word    0x06AA0897          ; 02157DF4
	.word    0x00000050          ; 02157DF8
	.word    0x00000029          ; 02157DFC
	.word    0x00020305          ; 02157E00
	; HW: VRAM
	.word    0x06AB0898          ; 02157E04
	.word    0x00000028          ; 02157E08
	.word    0x0000002A          ; 02157E0C
	.word    0x00020305          ; 02157E10
	; HW: VRAM
	.word    0x06AC0899          ; 02157E14
	.word    0x00000028          ; 02157E18
	.word    0x0000002B          ; 02157E1C
	.word    0x00030305          ; 02157E20
	; HW: VRAM
	.word    0x06AD089A          ; 02157E24
	.word    0x00000050          ; 02157E28
	.word    0x0000002C          ; 02157E2C
	.word    0x00020305          ; 02157E30
	; HW: VRAM
	.word    0x06AE089B          ; 02157E34
	.word    0x00000028          ; 02157E38
	.word    0x0000002D          ; 02157E3C
	.word    0x00020305          ; 02157E40
	; HW: VRAM
	.word    0x06AF089C          ; 02157E44
	.word    0x00000028          ; 02157E48
	.word    0x0000002E          ; 02157E4C
	.word    0x00020305          ; 02157E50
	; HW: VRAM
	.word    0x06B0089D          ; 02157E54
	.word    0x00000028          ; 02157E58
	.word    0x0000002F          ; 02157E5C
	.word    0x00020305          ; 02157E60
	; HW: VRAM
	.word    0x06B1089E          ; 02157E64
	.word    0x00000028          ; 02157E68
	.word    0x00000030          ; 02157E6C
	.word    0x00020305          ; 02157E70
	; HW: VRAM
	.word    0x06B2089F          ; 02157E74
	.word    0x00000028          ; 02157E78
	.word    0x00000031          ; 02157E7C
	.word    0x00020305          ; 02157E80
	; HW: VRAM
	.word    0x06B308A0          ; 02157E84
	.word    0x00000028          ; 02157E88
	.word    0x00000032          ; 02157E8C
	.word    0x00030305          ; 02157E90
	; HW: VRAM
	.word    0x06B408A1          ; 02157E94
	.word    0x00000050          ; 02157E98
	.word    0x00000033          ; 02157E9C
	.word    0x00020305          ; 02157EA0
	; HW: VRAM
	.word    0x06B508A2          ; 02157EA4
	.word    0x00000028          ; 02157EA8
	.word    0x00000034          ; 02157EAC
	.word    0x00030305          ; 02157EB0
	; HW: VRAM
	.word    0x06B608A3          ; 02157EB4
	.word    0x00000050          ; 02157EB8
	.word    0x00000035          ; 02157EBC
	.word    0x00030305          ; 02157EC0
	; HW: VRAM
	.word    0x06B708A4          ; 02157EC4
	.word    0x00000050          ; 02157EC8
	.word    0x00000036          ; 02157ECC
	.word    0x00020305          ; 02157ED0
	; HW: VRAM
	.word    0x06B808A5          ; 02157ED4
	.word    0x00000028          ; 02157ED8
	.word    0x00000037          ; 02157EDC
	.word    0x00020305          ; 02157EE0
	; HW: VRAM
	.word    0x06B908A6          ; 02157EE4
	.word    0x00000028          ; 02157EE8
	.word    0x00000038          ; 02157EEC
	.word    0x00020305          ; 02157EF0
	; HW: VRAM
	.word    0x06BA08A7          ; 02157EF4
	.word    0x00000028          ; 02157EF8
	.word    0x00000039          ; 02157EFC
	.word    0x00020305          ; 02157F00
	; HW: VRAM
	.word    0x06BB08A8          ; 02157F04
	.word    0x00000028          ; 02157F08
	.word    0x0000003A          ; 02157F0C
	.word    0x00020305          ; 02157F10
	; HW: VRAM
	.word    0x06BC08A9          ; 02157F14
	.word    0x00000028          ; 02157F18
	.word    0x0000003B          ; 02157F1C
	.word    0x00030305          ; 02157F20
	; HW: VRAM
	.word    0x06BD08AA          ; 02157F24
	.word    0x00000050          ; 02157F28
	.word    0x0000003C          ; 02157F2C
	.word    0x00020305          ; 02157F30
	; HW: VRAM
	.word    0x06BE08AB          ; 02157F34
	.word    0x00000028          ; 02157F38
	.word    0x0000003D          ; 02157F3C
	.word    0x00030305          ; 02157F40
	; HW: VRAM
	.word    0x06BF08AC          ; 02157F44
	.word    0x00000050          ; 02157F48
	.word    0x0000003E          ; 02157F4C
	.word    0x00020305          ; 02157F50
	; HW: VRAM
	.word    0x06C008AD          ; 02157F54
	.word    0x00000028          ; 02157F58
	.word    0x0000003F          ; 02157F5C
	.word    0x00020305          ; 02157F60
	; HW: VRAM
	.word    0x06C108AE          ; 02157F64
	.word    0x00000028          ; 02157F68
	.word    0x00000040          ; 02157F6C
	.word    0x00030305          ; 02157F70
	; HW: VRAM
	.word    0x06C208AF          ; 02157F74
	.word    0x00000050          ; 02157F78
	.word    0x00000041          ; 02157F7C
	.word    0x00030305          ; 02157F80
	; HW: VRAM
	.word    0x06C308B0          ; 02157F84
	.word    0x00000050          ; 02157F88
	.word    0x00000042          ; 02157F8C
	.word    0x00020305          ; 02157F90
	; HW: VRAM
	.word    0x06C408B1          ; 02157F94
	.word    0x00000028          ; 02157F98
	.word    0x00000043          ; 02157F9C
	.word    0x00020305          ; 02157FA0
	; HW: VRAM
	.word    0x06C508B2          ; 02157FA4
	.word    0x00000028          ; 02157FA8
	.word    0x00000044          ; 02157FAC
	.word    0x00030305          ; 02157FB0
	; HW: VRAM
	.word    0x06C608B3          ; 02157FB4
	.word    0x00000050          ; 02157FB8
	.word    0x00000045          ; 02157FBC
	.word    0x00030305          ; 02157FC0
	; HW: VRAM
	.word    0x06C708B4          ; 02157FC4
	.word    0x00000050          ; 02157FC8
	.word    0x00000046          ; 02157FCC
	.word    0x00030305          ; 02157FD0
	; HW: VRAM
	.word    0x06C808B5          ; 02157FD4
	.word    0x00000050          ; 02157FD8
	.word    0x00000047          ; 02157FDC
	.word    0x00020305          ; 02157FE0
	; HW: VRAM
	.word    0x06C908B6          ; 02157FE4
	.word    0x00000028          ; 02157FE8
	.word    0x00000048          ; 02157FEC
	.word    0x00020305          ; 02157FF0
	; HW: VRAM
	.word    0x06CA08B7          ; 02157FF4
	.word    0x00000028          ; 02157FF8
	.word    0x00000049          ; 02157FFC
	.word    0x00020305          ; 02158000
	; HW: VRAM
	.word    0x06CB08B8          ; 02158004
	.word    0x00000028          ; 02158008
	.word    0x0000004A          ; 0215800C
	.word    0x00030305          ; 02158010
	; HW: VRAM
	.word    0x06CC08B9          ; 02158014
	.word    0x00000050          ; 02158018
	.word    0x0000004B          ; 0215801C
	.word    0x00030305          ; 02158020
	; HW: VRAM
	.word    0x06CD08BA          ; 02158024
	.word    0x00000050          ; 02158028
	.word    0x0000004C          ; 0215802C
	.word    0x00030305          ; 02158030
	; HW: VRAM
	.word    0x06CE08BB          ; 02158034
	.word    0x00000050          ; 02158038
	.word    0x0000004D          ; 0215803C
	.word    0x00030305          ; 02158040
	; HW: VRAM
	.word    0x06CF08BC          ; 02158044
	.word    0x00000050          ; 02158048
	.word    0x0000004E          ; 0215804C
	.word    0x00030305          ; 02158050
	; HW: VRAM
	.word    0x06D008BD          ; 02158054
	.word    0x00000050          ; 02158058
	.word    0x0000004F          ; 0215805C
	.word    0x00010305          ; 02158060
	; HW: VRAM
	.word    0x06D108BE          ; 02158064
	.word    0x0000001E          ; 02158068
	.word    0x00000050          ; 0215806C
	.word    0x00030305          ; 02158070
	; HW: VRAM
	.word    0x06D208BF          ; 02158074
	.word    0x00000050          ; 02158078
	.word    0x00000051          ; 0215807C
	.word    0x00030305          ; 02158080
	; HW: VRAM
	.word    0x06D308C0          ; 02158084
	.word    0x00000050          ; 02158088
	.word    0x00000052          ; 0215808C
	.word    0x00020305          ; 02158090
	; HW: VRAM
	.word    0x06D408C1          ; 02158094
	.word    0x00000028          ; 02158098
	.word    0x00000053          ; 0215809C
	.word    0x00030305          ; 021580A0
	; HW: VRAM
	.word    0x06D508C2          ; 021580A4
	.word    0x00000050          ; 021580A8
	.word    0x00000054          ; 021580AC
	.word    0x00020305          ; 021580B0
	; HW: VRAM
	.word    0x06D608C3          ; 021580B4
	.word    0x00000028          ; 021580B8
	.word    0x00000055          ; 021580BC
	.word    0x00020305          ; 021580C0
	; HW: VRAM
	.word    0x06D708C4          ; 021580C4
	.word    0x00000028          ; 021580C8
	.word    0x00000056          ; 021580CC
	.word    0x00020305          ; 021580D0
	; HW: VRAM
	.word    0x06D808C5          ; 021580D4
	.word    0x00000028          ; 021580D8
	.word    0x00000057          ; 021580DC
	.word    0x00030305          ; 021580E0
	; HW: VRAM
	.word    0x06D908C6          ; 021580E4
	.word    0x00000050          ; 021580E8
	.word    0x00000058          ; 021580EC
	.word    0x00030305          ; 021580F0
	; HW: VRAM
	.word    0x06DA08C7          ; 021580F4
	.word    0x00000050          ; 021580F8
	.word    0x00000059          ; 021580FC
	.word    0x00030305          ; 02158100
	; HW: VRAM
	.word    0x06DB08C8          ; 02158104
	.word    0x00000050          ; 02158108
	.word    0x0000005A          ; 0215810C
	.word    0x00020305          ; 02158110
	; HW: VRAM
	.word    0x06DC08C9          ; 02158114
	.word    0x00000028          ; 02158118
	.word    0x0000005B          ; 0215811C
	.word    0x00020305          ; 02158120
	; HW: VRAM
	.word    0x06DD08CA          ; 02158124
	.word    0x00000028          ; 02158128
	.word    0x0000005C          ; 0215812C
	.word    0x00030305          ; 02158130
	; HW: VRAM
	.word    0x06DE08CB          ; 02158134
	.word    0x00000050          ; 02158138
	.word    0x0000005D          ; 0215813C
	.word    0x00040305          ; 02158140
	; HW: VRAM
	.word    0x06DF08CC          ; 02158144
	.word    0x000000A0          ; 02158148
	.word    0x0000005E          ; 0215814C
	.word    0x00040305          ; 02158150
	; HW: VRAM
	.word    0x06E008CD          ; 02158154
	.word    0x000000A0          ; 02158158
	.word    0x0000005F          ; 0215815C
	.word    0x00030305          ; 02158160
	; HW: VRAM
	.word    0x06E108CE          ; 02158164
	.word    0x00000050          ; 02158168
	.word    0x00000060          ; 0215816C
	.word    0x00040305          ; 02158170
	; HW: VRAM
	.word    0x06E208CF          ; 02158174
	.word    0x000000A0          ; 02158178
	.word    0x00000061          ; 0215817C
	.word    0x00040305          ; 02158180
	; HW: VRAM
	.word    0x06E308D0          ; 02158184
	.word    0x000000A0          ; 02158188
	.word    0x00000062          ; 0215818C
	.word    0x00040305          ; 02158190
	; HW: VRAM
	.word    0x06E408D1          ; 02158194
	.word    0x000000A0          ; 02158198
	.word    0x00000063          ; 0215819C
	.word    0x00040305          ; 021581A0
	; HW: VRAM
	.word    0x06E508D2          ; 021581A4
	.word    0x000000A0          ; 021581A8
	.word    0x00000064          ; 021581AC
	.word    0x00050305          ; 021581B0
	; HW: VRAM
	.word    0x06E608D3          ; 021581B4
	.word    0x000000C8          ; 021581B8
	.word    0x00000065          ; 021581BC
	.word    0x00050305          ; 021581C0
	; HW: VRAM
	.word    0x06E708D4          ; 021581C4
	.word    0x000000C8          ; 021581C8
	.word    0x00000066          ; 021581CC
	.word    0x00040305          ; 021581D0
	; HW: VRAM
	.word    0x06E808D5          ; 021581D4
	.word    0x000000A0          ; 021581D8
	.word    0x00000067          ; 021581DC
	.word    0x00040305          ; 021581E0
	; HW: VRAM
	.word    0x06E908D6          ; 021581E4
	.word    0x000000A0          ; 021581E8
	.word    0x00000068          ; 021581EC
	.word    0x00050305          ; 021581F0
	; HW: VRAM
	.word    0x06EA08D7          ; 021581F4
	.word    0x000000C8          ; 021581F8
	.word    0x00000069          ; 021581FC
	.word    0x00050305          ; 02158200
	; HW: VRAM
	.word    0x06EB08D8          ; 02158204
	.word    0x000000C8          ; 02158208
	.word    0x0000006A          ; 0215820C
	.word    0x00040305          ; 02158210
	; HW: VRAM
	.word    0x06EC08D9          ; 02158214
	.word    0x000000A0          ; 02158218
	.word    0x0000006B          ; 0215821C
	.word    0x00050305          ; 02158220
	; HW: VRAM
	.word    0x06ED08DA          ; 02158224
	.word    0x000000C8          ; 02158228
	.word    0x0000006C          ; 0215822C
	.word    0x00040305          ; 02158230
	; HW: VRAM
	.word    0x06EE08DB          ; 02158234
	.word    0x000000A0          ; 02158238
	.word    0x0000006D          ; 0215823C
	.word    0x00040305          ; 02158240
	; HW: VRAM
	.word    0x06EF08DC          ; 02158244
	.word    0x000000A0          ; 02158248
	.word    0x0000006E          ; 0215824C
	.word    0x00040305          ; 02158250
	; HW: VRAM
	.word    0x06F008DD          ; 02158254
	.word    0x000000A0          ; 02158258
	.word    0x0000006F          ; 0215825C
	.word    0x00040305          ; 02158260
	; HW: VRAM
	.word    0x06F108DE          ; 02158264
	.word    0x000000A0          ; 02158268
	.word    0x00000070          ; 0215826C
	.word    0x00030305          ; 02158270
	; HW: VRAM
	.word    0x06F208DF          ; 02158274
	.word    0x00000050          ; 02158278
	.word    0x00000071          ; 0215827C
	.word    0x00050305          ; 02158280
	; HW: VRAM
	.word    0x06F308E0          ; 02158284
	.word    0x000000C8          ; 02158288
	.word    0x00000072          ; 0215828C
	.word    0x00050305          ; 02158290
	; HW: VRAM
	.word    0x06F408E1          ; 02158294
	.word    0x000000C8          ; 02158298
	.word    0x00000073          ; 0215829C
	.word    0x00050305          ; 021582A0
	; HW: VRAM
	.word    0x06F508E2          ; 021582A4
	.word    0x000000C8          ; 021582A8
	.word    0x00000074          ; 021582AC
	.word    0x00050305          ; 021582B0
	; HW: VRAM
	.word    0x06F608E3          ; 021582B4
	.word    0x000000C8          ; 021582B8
	.word    0x00000075          ; 021582BC
	.word    0x00040305          ; 021582C0
	; HW: VRAM
	.word    0x06F708E4          ; 021582C4
	.word    0x000000A0          ; 021582C8
	.word    0x00000076          ; 021582CC
	.word    0x00040305          ; 021582D0
	; HW: VRAM
	.word    0x06F808E5          ; 021582D4
	.word    0x000000A0          ; 021582D8
	.word    0x00000077          ; 021582DC
	.word    0x00050305          ; 021582E0
	; HW: VRAM
	.word    0x06F908E6          ; 021582E4
	.word    0x000000C8          ; 021582E8
	.word    0x00000078          ; 021582EC
	.word    0x00050305          ; 021582F0
	; HW: VRAM
	.word    0x06FA08E7          ; 021582F4
	.word    0x000000C8          ; 021582F8
	.word    0x00000079          ; 021582FC
	.word    0x00050305          ; 02158300
	; HW: VRAM
	.word    0x06FB08E8          ; 02158304
	.word    0x000000C8          ; 02158308
	.word    0x0000007A          ; 0215830C
	.word    0x00040305          ; 02158310
	; HW: VRAM
	.word    0x06FC08E9          ; 02158314
	.word    0x000000A0          ; 02158318
	.word    0x0000007B          ; 0215831C
	.word    0x00040305          ; 02158320
	; HW: VRAM
	.word    0x06FD08EA          ; 02158324
	.word    0x000000A0          ; 02158328
	.word    0x0000007C          ; 0215832C
	.word    0x00040305          ; 02158330
	; HW: VRAM
	.word    0x06FE08EB          ; 02158334
	.word    0x000000A0          ; 02158338
	.word    0x0000007D          ; 0215833C
	.word    0x00040305          ; 02158340
	; HW: VRAM
	.word    0x06FF08EC          ; 02158344
	.word    0x000000A0          ; 02158348
	.word    0x0000007E          ; 0215834C
	.word    0x00050305          ; 02158350
	.word    0x070008ED          ; 02158354
	.word    0x000000C8          ; 02158358
	.word    0x0000007F          ; 0215835C
	.word    0x00050305          ; 02158360
	.word    0x070108EE          ; 02158364
	.word    0x000000C8          ; 02158368
	.word    0x00000080          ; 0215836C
	.word    0x00040305          ; 02158370
	.word    0x070208EF          ; 02158374
	.word    0x000000A0          ; 02158378
	.word    0x00000081          ; 0215837C
	.word    0x00050305          ; 02158380
	.word    0x070308F0          ; 02158384
	.word    0x000000C8          ; 02158388
	.word    0x00000082          ; 0215838C
	.word    0x00040305          ; 02158390
	.word    0x070408F1          ; 02158394
	.word    0x000000A0          ; 02158398
	.word    0x00000083          ; 0215839C
	.word    0x00040305          ; 021583A0
	.word    0x070508F2          ; 021583A4
	.word    0x000000A0          ; 021583A8
	.word    0x00000084          ; 021583AC
	.word    0x00040305          ; 021583B0
	.word    0x070608F3          ; 021583B4
	.word    0x000000A0          ; 021583B8
	.word    0x00000085          ; 021583BC
	.word    0x00040305          ; 021583C0
	.word    0x070708F4          ; 021583C4
	.word    0x000000A0          ; 021583C8
	.word    0x00000086          ; 021583CC
	.word    0x00040305          ; 021583D0
	.word    0x070808F5          ; 021583D4
	.word    0x000000A0          ; 021583D8
	.word    0x00000087          ; 021583DC
	.word    0x00040305          ; 021583E0
	.word    0x070908F6          ; 021583E4
	.word    0x000000A0          ; 021583E8
	.word    0x00000088          ; 021583EC
	.word    0x00040305          ; 021583F0
	.word    0x070A08F7          ; 021583F4
	.word    0x000000A0          ; 021583F8
	.word    0x00000089          ; 021583FC
	.word    0x00050305          ; 02158400
	.word    0x070B08F8          ; 02158404
	.word    0x000000C8          ; 02158408
	.word    0x0000008A          ; 0215840C
	.word    0x00040305          ; 02158410
	.word    0x070C08F9          ; 02158414
	.word    0x000000A0          ; 02158418
	.word    0x0000008B          ; 0215841C
	.word    0x00050305          ; 02158420
	.word    0x070D08FA          ; 02158424
	.word    0x000000C8          ; 02158428
	.word    0x0000008C          ; 0215842C
	.word    0x00050305          ; 02158430
	.word    0x070E08FB          ; 02158434
	.word    0x000000C8          ; 02158438
	.word    0x0000008D          ; 0215843C
	.word    0x00040305          ; 02158440
	.word    0x070F08FC          ; 02158444
	.word    0x000000A0          ; 02158448
	.word    0x0000008E          ; 0215844C
	.word    0x00050305          ; 02158450
	.word    0x071008FD          ; 02158454
	.word    0x000000C8          ; 02158458
	.word    0x0000008F          ; 0215845C
	.word    0x00040305          ; 02158460
	.word    0x071108FE          ; 02158464
	.word    0x000000A0          ; 02158468
	.word    0x00000090          ; 0215846C
	.word    0x00040305          ; 02158470
	.word    0x071208FF          ; 02158474
	.word    0x000000A0          ; 02158478
	.word    0x00000091          ; 0215847C
	.word    0x00040305          ; 02158480
	.word    0x07130900          ; 02158484
	.word    0x000000A0          ; 02158488
	.word    0x00000092          ; 0215848C
	.word    0x00040305          ; 02158490
	.word    0x07140901          ; 02158494
	.word    0x000000A0          ; 02158498
	.word    0x00000093          ; 0215849C
	.word    0x00050305          ; 021584A0
	.word    0x07150902          ; 021584A4
	.word    0x000000C8          ; 021584A8
	.word    0x00000094          ; 021584AC
	.word    0x00040305          ; 021584B0
	.word    0x07160903          ; 021584B4
	.word    0x000000A0          ; 021584B8
	.word    0x00000095          ; 021584BC
	.word    0x00050305          ; 021584C0
	.word    0x07170904          ; 021584C4
	.word    0x000000C8          ; 021584C8
	.word    0x00000096          ; 021584CC
	.word    0x00050305          ; 021584D0
	.word    0x07180905          ; 021584D4
	.word    0x000000C8          ; 021584D8
	.word    0x00000097          ; 021584DC
	.word    0x00050305          ; 021584E0
	.word    0x07190906          ; 021584E4
	.word    0x000000C8          ; 021584E8
	.word    0x00000098          ; 021584EC
	.word    0x00050305          ; 021584F0
	.word    0x071A0907          ; 021584F4
	.word    0x000000C8          ; 021584F8
	.word    0x00000099          ; 021584FC
	.word    0x00040305          ; 02158500
	.word    0x071B0908          ; 02158504
	.word    0x000000A0          ; 02158508
	.word    0x0000009A          ; 0215850C
	.word    0x00050305          ; 02158510
	.word    0x071C0909          ; 02158514
	.word    0x000000C8          ; 02158518
	.word    0x0000009B          ; 0215851C
	.word    0x00040305          ; 02158520
	.word    0x071D090A          ; 02158524
	.word    0x000000A0          ; 02158528
	.word    0x0000009C          ; 0215852C
	.word    0x00050305          ; 02158530
	.word    0x071E090B          ; 02158534
	.word    0x000000C8          ; 02158538
	.word    0x0000009D          ; 0215853C
	.word    0x00050305          ; 02158540
	.word    0x071F090C          ; 02158544
	.word    0x000000C8          ; 02158548
	.word    0x0000009E          ; 0215854C
	.word    0x00050305          ; 02158550
	.word    0x0720090D          ; 02158554
	.word    0x000000C8          ; 02158558
	.word    0x0000009F          ; 0215855C
	.word    0x00050305          ; 02158560
	.word    0x0721090E          ; 02158564
	.word    0x000000C8          ; 02158568
	.word    0x000000A0          ; 0215856C
	.word    0x00040305          ; 02158570
	.word    0x0722090F          ; 02158574
	.word    0x000000A0          ; 02158578
	.word    0x000000A1          ; 0215857C
	.word    0x00050305          ; 02158580
	.word    0x07230910          ; 02158584
	.word    0x000000C8          ; 02158588
	.word    0x000000A2          ; 0215858C
	.word    0x00040305          ; 02158590
	.word    0x07240911          ; 02158594
	.word    0x000000A0          ; 02158598
	.word    0x000000A3          ; 0215859C
	.word    0x00040305          ; 021585A0
	.word    0x07250912          ; 021585A4
	.word    0x000000A0          ; 021585A8
	.word    0x000000A4          ; 021585AC
	.word    0x00050305          ; 021585B0
	.word    0x07260913          ; 021585B4
	.word    0x000000C8          ; 021585B8
	.word    0x000000A5          ; 021585BC
	.word    0x00030305          ; 021585C0
	.word    0x07270914          ; 021585C4
	.word    0x00000050          ; 021585C8
	.word    0x000000A6          ; 021585CC
	.word    0x00040305          ; 021585D0
	.word    0x07280915          ; 021585D4
	.word    0x000000A0          ; 021585D8
	.word    0x000000A7          ; 021585DC
	.word    0x00050305          ; 021585E0
	.word    0x07290916          ; 021585E4
	.word    0x000000C8          ; 021585E8
	.word    0x000000A8          ; 021585EC
	.word    0x00060305          ; 021585F0
	.word    0x072A0917          ; 021585F4
	.word    0x00000190          ; 021585F8
	.word    0x000000A9          ; 021585FC
	.word    0x00060305          ; 02158600
	.word    0x072B0918          ; 02158604
	.word    0x00000190          ; 02158608
	.word    0x000000AA          ; 0215860C
	.word    0x00060305          ; 02158610
	.word    0x072C0919          ; 02158614
	.word    0x00000190          ; 02158618
	.word    0x000000AB          ; 0215861C
	.word    0x00050305          ; 02158620
	.word    0x072D091A          ; 02158624
	.word    0x000000C8          ; 02158628
	.word    0x000000AC          ; 0215862C
	.word    0x00050305          ; 02158630
	.word    0x072E091B          ; 02158634
	.word    0x000000C8          ; 02158638
	.word    0x000000AD          ; 0215863C
	.word    0x00060305          ; 02158640
	.word    0x072F091C          ; 02158644
	.word    0x00000190          ; 02158648
	.word    0x000000AE          ; 0215864C
	.word    0x00050305          ; 02158650
	.word    0x0730091D          ; 02158654
	.word    0x000000C8          ; 02158658
	.word    0x000000AF          ; 0215865C
	.word    0x00050305          ; 02158660
	.word    0x0731091E          ; 02158664
	.word    0x000000C8          ; 02158668
	.word    0x000000B0          ; 0215866C
	.word    0x00050305          ; 02158670
	.word    0x0732091F          ; 02158674
	.word    0x000000C8          ; 02158678
	.word    0x000000B1          ; 0215867C
	.word    0x00060305          ; 02158680
	.word    0x07330920          ; 02158684
	.word    0x00000190          ; 02158688
	.word    0x000000B2          ; 0215868C
	.word    0x00050305          ; 02158690
	.word    0x07340921          ; 02158694
	.word    0x000000C8          ; 02158698
	.word    0x000000B3          ; 0215869C
	.word    0x00050305          ; 021586A0
	.word    0x07350922          ; 021586A4
	.word    0x000000C8          ; 021586A8
	.word    0x000000B4          ; 021586AC
	.word    0x00050305          ; 021586B0
	.word    0x07360923          ; 021586B4
	.word    0x000000C8          ; 021586B8
	.word    0x000000B5          ; 021586BC
	.word    0x00050305          ; 021586C0
	.word    0x07370924          ; 021586C4
	.word    0x000000C8          ; 021586C8
	.word    0x000000B6          ; 021586CC
	.word    0x00050305          ; 021586D0
	.word    0x07380925          ; 021586D4
	.word    0x000000C8          ; 021586D8
	.word    0x000000B7          ; 021586DC
	.word    0x00050305          ; 021586E0
	.word    0x07390926          ; 021586E4
	.word    0x000000C8          ; 021586E8
	.word    0x000000B8          ; 021586EC
	.word    0x00050305          ; 021586F0
	.word    0x073A0927          ; 021586F4
	.word    0x000000C8          ; 021586F8
	.word    0x000000B9          ; 021586FC
	.word    0x00050305          ; 02158700
	.word    0x073B0928          ; 02158704
	.word    0x000000C8          ; 02158708
	.word    0x000000BA          ; 0215870C
	.word    0x00050305          ; 02158710
	.word    0x073C0929          ; 02158714
	.word    0x000000C8          ; 02158718
	.word    0x000000BB          ; 0215871C
	.word    0x00060305          ; 02158720
	.word    0x073D092A          ; 02158724
	.word    0x00000190          ; 02158728
	.word    0x000000BC          ; 0215872C
	.word    0x00050305          ; 02158730
	.word    0x073E092B          ; 02158734
	.word    0x000000C8          ; 02158738
	.word    0x000000BD          ; 0215873C
	.word    0x00050305          ; 02158740
	.word    0x073F092C          ; 02158744
	.word    0x000000C8          ; 02158748
	.word    0x000000BE          ; 0215874C
	.word    0x00060305          ; 02158750
	.word    0x0740092D          ; 02158754
	.word    0x00000190          ; 02158758
	.word    0x000000BF          ; 0215875C
	.word    0x00050305          ; 02158760
	.word    0x0741092E          ; 02158764
	.word    0x000000C8          ; 02158768
	.word    0x000000C0          ; 0215876C
	.word    0x00050305          ; 02158770
	.word    0x0742092F          ; 02158774
	.word    0x000000C8          ; 02158778
	.word    0x000000C1          ; 0215877C
	.word    0x00050305          ; 02158780
	.word    0x07430930          ; 02158784
	.word    0x000000C8          ; 02158788
	.word    0x000000C2          ; 0215878C
	.word    0x00050305          ; 02158790
	.word    0x07440931          ; 02158794
	.word    0x000000C8          ; 02158798
	.word    0x000000C3          ; 0215879C
	.word    0x00050305          ; 021587A0
	.word    0x07450932          ; 021587A4
	.word    0x000000C8          ; 021587A8
	.word    0x000000C4          ; 021587AC
	.word    0x00050305          ; 021587B0
	.word    0x07460933          ; 021587B4
	.word    0x000000C8          ; 021587B8
	.word    0x000000C5          ; 021587BC
	.word    0x00050305          ; 021587C0
	.word    0x07470934          ; 021587C4
	.word    0x000000C8          ; 021587C8
	.word    0x000000C6          ; 021587CC
	.word    0x00050305          ; 021587D0
	.word    0x07480935          ; 021587D4
	.word    0x000000C8          ; 021587D8
	.word    0x000000C7          ; 021587DC
	.word    0x00050305          ; 021587E0
	.word    0x07490936          ; 021587E4
	.word    0x000000C8          ; 021587E8
	.word    0x000000C8          ; 021587EC
	.word    0x00000305          ; 021587F0
	.word    0x074A0937          ; 021587F4
	.word    0x00000014          ; 021587F8
	.word    0x000000C9          ; 021587FC
	.word    0x00000305          ; 02158800
	.word    0x074B0938          ; 02158804
	.word    0x00000014          ; 02158808
	.word    0x000000CA          ; 0215880C
	.word    0x00000305          ; 02158810
	.word    0x074C0939          ; 02158814
	.word    0x00000014          ; 02158818
	.word    0x000000CB          ; 0215881C
	.word    0x00000305          ; 02158820
	.word    0x074D093A          ; 02158824
	.word    0x00000014          ; 02158828
	.word    0x000000CC          ; 0215882C
	.word    0x00000305          ; 02158830
	.word    0x074E093B          ; 02158834
	.word    0x00000014          ; 02158838
	.word    0x000000CD          ; 0215883C
	.word    0x00000305          ; 02158840
	.word    0x074F093C          ; 02158844
	.word    0x00000014          ; 02158848
	.word    0x000000CE          ; 0215884C
	.word    0x00000305          ; 02158850
	.word    0x0750093D          ; 02158854
	.word    0x00000014          ; 02158858
	.word    0x000000CF          ; 0215885C
	.word    0x00000305          ; 02158860
	.word    0x0751093E          ; 02158864
	.word    0x00000014          ; 02158868
	.word    0x000000D0          ; 0215886C
	.word    0x00000305          ; 02158870
	.word    0x0752093F          ; 02158874
	.word    0x00000014          ; 02158878
	.word    0x000000D1          ; 0215887C
	.word    0x00000305          ; 02158880
	.word    0x07530940          ; 02158884
	.word    0x00000014          ; 02158888
	.word    0x000000D2          ; 0215888C
	.word    0x00000305          ; 02158890
	.word    0x07540941          ; 02158894
	.word    0x00000014          ; 02158898
	.word    0x000000D3          ; 0215889C
	.word    0x00000305          ; 021588A0
	.word    0x07550942          ; 021588A4
	.word    0x00000014          ; 021588A8
	.word    0x000000D4          ; 021588AC
	.word    0x00000305          ; 021588B0
	.word    0x07560943          ; 021588B4
	.word    0x00000014          ; 021588B8
	.word    0x000000D5          ; 021588BC
	.word    0x00000305          ; 021588C0
	.word    0x07570944          ; 021588C4
	.word    0x00000014          ; 021588C8
	.word    0x000000D6          ; 021588CC
	.word    0x00000305          ; 021588D0
	.word    0x07580945          ; 021588D4
	.word    0x00000014          ; 021588D8
	.word    0x000000D7          ; 021588DC
	.word    0x00000305          ; 021588E0
	.word    0x07590946          ; 021588E4
	.word    0x00000014          ; 021588E8
	.word    0x000000D8          ; 021588EC
	.word    0x00000305          ; 021588F0
	.word    0x075A0947          ; 021588F4
	.word    0x00000014          ; 021588F8
	.word    0x000000D9          ; 021588FC
	.word    0x00000305          ; 02158900
	.word    0x075B0948          ; 02158904
	.word    0x00000014          ; 02158908
	.word    0x000000DA          ; 0215890C
	.word    0x00000305          ; 02158910
	.word    0x075C0949          ; 02158914
	.word    0x00000014          ; 02158918
	.word    0x000000DB          ; 0215891C
	.word    0x00000305          ; 02158920
	.word    0x075D094A          ; 02158924
	.word    0x00000014          ; 02158928
	.word    0x000000DC          ; 0215892C
	.word    0x00000305          ; 02158930
	.word    0x075E094B          ; 02158934
	.word    0x00000014          ; 02158938
	.word    0x000000DD          ; 0215893C
	.word    0x00000305          ; 02158940
	.word    0x075F094C          ; 02158944
	.word    0x00000014          ; 02158948
	.word    0x000000DE          ; 0215894C
	.word    0x00000305          ; 02158950
	.word    0x0760094D          ; 02158954
	.word    0x00000014          ; 02158958
	.word    0x000000DF          ; 0215895C
	.word    0x00000305          ; 02158960
	.word    0x0761094E          ; 02158964
	.word    0x00000014          ; 02158968
	.word    0x000000E0          ; 0215896C
	.word    0x00000305          ; 02158970
	.word    0x0762094F          ; 02158974
	.word    0x00000014          ; 02158978
	.word    0x000000E1          ; 0215897C
	.word    0x00000305          ; 02158980
	.word    0x07630950          ; 02158984
	.word    0x00000014          ; 02158988
	.word    0x000000E2          ; 0215898C
	.word    0x00000305          ; 02158990
	.word    0x07640951          ; 02158994
	.word    0x00000014          ; 02158998
	.word    0x000000E3          ; 0215899C
	.word    0x00000305          ; 021589A0
	.word    0x07650952          ; 021589A4
	.word    0x00000014          ; 021589A8
	.word    0x000000E4          ; 021589AC
	.word    0x00000305          ; 021589B0
	.word    0x07660953          ; 021589B4
	.word    0x00000014          ; 021589B8
	.word    0x000000E5          ; 021589BC
	.word    0x00000305          ; 021589C0
	.word    0x07670954          ; 021589C4
	.word    0x00000014          ; 021589C8
	.word    0x000000E6          ; 021589CC
	.word    0x00000305          ; 021589D0
	.word    0x07680955          ; 021589D4
	.word    0x00000014          ; 021589D8
	.word    0x000000E7          ; 021589DC
	.word    0x00000305          ; 021589E0
	.word    0x07690956          ; 021589E4
	.word    0x00000014          ; 021589E8
	.word    0x000000E8          ; 021589EC
	.word    0x00000305          ; 021589F0
	.word    0x076A0957          ; 021589F4
	.word    0x00000014          ; 021589F8
	.word    0x000000E9          ; 021589FC
	.word    0x00000305          ; 02158A00
	.word    0x076B0958          ; 02158A04
	.word    0x00000014          ; 02158A08
	.word    0x000000EA          ; 02158A0C
	.word    0x00000305          ; 02158A10
	.word    0x076C0959          ; 02158A14
	.word    0x00000014          ; 02158A18
	.word    0x000000EB          ; 02158A1C
	.word    0x00000305          ; 02158A20
	.word    0x076D095A          ; 02158A24
	.word    0x00000014          ; 02158A28
	.word    0x000000EC          ; 02158A2C
	.word    0x00000305          ; 02158A30
	.word    0x076E095B          ; 02158A34
	.word    0x00000014          ; 02158A38
	.word    0x000000ED          ; 02158A3C
	.word    0x00000305          ; 02158A40
	.word    0x076F095C          ; 02158A44
	.word    0x00000014          ; 02158A48
	.word    0x000000EE          ; 02158A4C
	.word    0x00000305          ; 02158A50
	.word    0x0770095D          ; 02158A54
	.word    0x00000014          ; 02158A58
	.word    0x000000EF          ; 02158A5C
	.word    0x00000305          ; 02158A60
	.word    0x0771095E          ; 02158A64
	.word    0x00000014          ; 02158A68
	.word    0x000000F0          ; 02158A6C
	.word    0x00000305          ; 02158A70
	.word    0x0772095F          ; 02158A74
	.word    0x00000014          ; 02158A78
	.word    0x000000F1          ; 02158A7C
	.word    0x00000305          ; 02158A80
	.word    0x07730960          ; 02158A84
	.word    0x00000014          ; 02158A88
	.word    0x000000F2          ; 02158A8C
	.word    0x00000305          ; 02158A90
	.word    0x07740961          ; 02158A94
	.word    0x00000014          ; 02158A98
	.word    0x000000F3          ; 02158A9C
	.word    0x00000305          ; 02158AA0
	.word    0x07750962          ; 02158AA4
	.word    0x00000014          ; 02158AA8
	.word    0x000000F4          ; 02158AAC
	.word    0x00000305          ; 02158AB0
	.word    0x07760963          ; 02158AB4
	.word    0x00000014          ; 02158AB8
	.word    0x000000F5          ; 02158ABC
	.word    0x00000305          ; 02158AC0
	.word    0x07770964          ; 02158AC4
	.word    0x00000014          ; 02158AC8
	.word    0x000000F6          ; 02158ACC
	.word    0x00000305          ; 02158AD0
	.word    0x07780965          ; 02158AD4
	.word    0x00000014          ; 02158AD8
	.word    0x000000F7          ; 02158ADC
	.word    0x00000305          ; 02158AE0
	.word    0x07790966          ; 02158AE4
	.word    0x00000014          ; 02158AE8
	.word    0x000000F8          ; 02158AEC
	.word    0x00000305          ; 02158AF0
	.word    0x077A0967          ; 02158AF4
	.word    0x00000014          ; 02158AF8
	.word    0x000000F9          ; 02158AFC
	.word    0x00000305          ; 02158B00
	.word    0x077B0968          ; 02158B04
	.word    0x00000014          ; 02158B08
	.word    0x000000FA          ; 02158B0C
	.word    0x00000305          ; 02158B10
	.word    0x077C0969          ; 02158B14
	.word    0x00000014          ; 02158B18
	.word    0x000000FB          ; 02158B1C
	.word    0x00000305          ; 02158B20
	.word    0x077D096A          ; 02158B24
	.word    0x00000014          ; 02158B28
	.word    0x000000FC          ; 02158B2C
	.word    0x00060306          ; 02158B30
	.word    0x077E096B          ; 02158B34
	.word    0x00000000          ; 02158B38
	.word    0x00000000          ; 02158B3C
	.word    0x00060306          ; 02158B40
	.word    0x077F096C          ; 02158B44
	.word    0x00000000          ; 02158B48
	.word    0x00000001          ; 02158B4C
	.word    0x00060306          ; 02158B50
	.word    0x0780096D          ; 02158B54
	.word    0x00000000          ; 02158B58
	.word    0x00000002          ; 02158B5C
	.word    0x00060306          ; 02158B60
	.word    0x0781096E          ; 02158B64
	.word    0x00000000          ; 02158B68
	.word    0x00000003          ; 02158B6C
	.word    0x00060306          ; 02158B70
	.word    0x0782096F          ; 02158B74
	.word    0x00000000          ; 02158B78
	.word    0x00000004          ; 02158B7C
	.word    0x00060306          ; 02158B80
	.word    0x07830970          ; 02158B84
	.word    0x00000000          ; 02158B88
	.word    0x00000005          ; 02158B8C
	.word    0x00060306          ; 02158B90
	.word    0x07840971          ; 02158B94
	.word    0x00000000          ; 02158B98
	.word    0x00000006          ; 02158B9C
	.word    0x00060306          ; 02158BA0
	.word    0x07850972          ; 02158BA4
	.word    0x00000000          ; 02158BA8
	.word    0x00000007          ; 02158BAC
	.word    0x00060306          ; 02158BB0
	.word    0x07860973          ; 02158BB4
	.word    0x00000000          ; 02158BB8
	.word    0x00000008          ; 02158BBC
	.word    0x00060306          ; 02158BC0
	.word    0x07870974          ; 02158BC4
	.word    0x00000000          ; 02158BC8
	.word    0x00000009          ; 02158BCC
	.word    0x00060306          ; 02158BD0
	.word    0x07880975          ; 02158BD4
	.word    0x00000000          ; 02158BD8
	.word    0x0000000A          ; 02158BDC
	.word    0x00060306          ; 02158BE0
	.word    0x07890976          ; 02158BE4
	.word    0x00000000          ; 02158BE8
	.word    0x0000000B          ; 02158BEC
	.word    0x00060306          ; 02158BF0
	.word    0x078A0977          ; 02158BF4
	.word    0x00000000          ; 02158BF8
	.word    0x0000000C          ; 02158BFC
	.word    0x00060306          ; 02158C00
	.word    0x078B0978          ; 02158C04
	.word    0x00000000          ; 02158C08
	.word    0x0000000D          ; 02158C0C
	.word    0x00060306          ; 02158C10
	.word    0x078C0979          ; 02158C14
	.word    0x00000000          ; 02158C18
	.word    0x0000000E          ; 02158C1C
	.word    0x00060306          ; 02158C20
	.word    0x078D097A          ; 02158C24
	.word    0x00000000          ; 02158C28
	.word    0x0000000F          ; 02158C2C
	.word    0x00060306          ; 02158C30
	.word    0x078E097B          ; 02158C34
	.word    0x00000000          ; 02158C38
	.word    0x00000010          ; 02158C3C
	.word    0x00060306          ; 02158C40
	.word    0x078F097C          ; 02158C44
	.word    0x00000000          ; 02158C48
	.word    0x00000011          ; 02158C4C
	.word    0x00060306          ; 02158C50
	.word    0x0790097D          ; 02158C54
	.word    0x00000000          ; 02158C58
	.word    0x00000012          ; 02158C5C
	.word    0x00060306          ; 02158C60
	.word    0x0791097E          ; 02158C64
	.word    0x00000000          ; 02158C68
	.word    0x00000013          ; 02158C6C
	.word    0x00060306          ; 02158C70
	.word    0x0792097F          ; 02158C74
	.word    0x00000000          ; 02158C78
	.word    0x00000014          ; 02158C7C
	.word    0x00060306          ; 02158C80
	.word    0x07930980          ; 02158C84
	.word    0x00000000          ; 02158C88
	.word    0x00000015          ; 02158C8C
	.word    0x00060306          ; 02158C90
	.word    0x07940981          ; 02158C94
	.word    0x00000000          ; 02158C98
	.word    0x00000016          ; 02158C9C
	.word    0x00060306          ; 02158CA0
	.word    0x07950982          ; 02158CA4
	.word    0x00000000          ; 02158CA8
	.word    0x00000017          ; 02158CAC
	.word    0x00060306          ; 02158CB0
	.word    0x07960983          ; 02158CB4
	.word    0x00000000          ; 02158CB8
	.word    0x00000018          ; 02158CBC
	.word    0x00060306          ; 02158CC0
	.word    0x07970984          ; 02158CC4
	.word    0x00000000          ; 02158CC8
	.word    0x00000019          ; 02158CCC
	.word    0x00060306          ; 02158CD0
	.word    0x07980985          ; 02158CD4
	.word    0x00000000          ; 02158CD8
	.word    0x0000001A          ; 02158CDC
	.word    0x00060306          ; 02158CE0
	.word    0x07990986          ; 02158CE4
	.word    0x00000000          ; 02158CE8
	.word    0x0000001B          ; 02158CEC
	.word    0x00060306          ; 02158CF0
	.word    0x079A0987          ; 02158CF4
	.word    0x00000000          ; 02158CF8
	.word    0x0000001C          ; 02158CFC
	.word    0x00060306          ; 02158D00
	.word    0x079B0988          ; 02158D04
	.word    0x00000000          ; 02158D08
	.word    0x0000001D          ; 02158D0C
	.word    0x00060306          ; 02158D10
	.word    0x079C0989          ; 02158D14
	.word    0x00000000          ; 02158D18
	.word    0x0000001E          ; 02158D1C
	.word    0x00060306          ; 02158D20
	.word    0x079D098A          ; 02158D24
	.word    0x00000000          ; 02158D28
	.word    0x0000001F          ; 02158D2C
	.word    0x00060306          ; 02158D30
	.word    0x079E098B          ; 02158D34
	.word    0x00000000          ; 02158D38
	.word    0x00000020          ; 02158D3C
	.word    0x00060306          ; 02158D40
	.word    0x079F098C          ; 02158D44
	.word    0x00000000          ; 02158D48
	.word    0x00000021          ; 02158D4C
	.word    0x00060306          ; 02158D50
	.word    0x07A0098D          ; 02158D54
	.word    0x00000000          ; 02158D58
	.word    0x00000022          ; 02158D5C
	.word    0x00060306          ; 02158D60
	.word    0x07A1098E          ; 02158D64
	.word    0x00000000          ; 02158D68
	.word    0x00000023          ; 02158D6C
	.word    0x00060306          ; 02158D70
	.word    0x07A2098F          ; 02158D74
	.word    0x00000000          ; 02158D78
	.word    0x00000024          ; 02158D7C
	.word    0x00060306          ; 02158D80
	.word    0x07A30990          ; 02158D84
	.word    0x00000000          ; 02158D88
	.word    0x00000025          ; 02158D8C
	.word    0x00060306          ; 02158D90
	.word    0x07A40991          ; 02158D94
	.word    0x00000000          ; 02158D98
	.word    0x00000026          ; 02158D9C
	.word    0x00060306          ; 02158DA0
	.word    0x07A50992          ; 02158DA4
	.word    0x00000000          ; 02158DA8
	.word    0x00000027          ; 02158DAC
	.word    0x00060306          ; 02158DB0
	.word    0x07A60993          ; 02158DB4
	.word    0x00000000          ; 02158DB8
	.word    0x00000028          ; 02158DBC
	.word    0x00060306          ; 02158DC0
	.word    0x07A70994          ; 02158DC4
	.word    0x00000000          ; 02158DC8
	.word    0x00000029          ; 02158DCC
	.word    0x00060306          ; 02158DD0
	.word    0x07A80995          ; 02158DD4
	.word    0x00000000          ; 02158DD8
	.word    0x0000002A          ; 02158DDC
	.word    0x00060306          ; 02158DE0
	.word    0x07A90996          ; 02158DE4
	.word    0x00000000          ; 02158DE8
	.word    0x0000002B          ; 02158DEC
	.word    0x00060306          ; 02158DF0
	.word    0x07AA0997          ; 02158DF4
	.word    0x00000000          ; 02158DF8
	.word    0x0000002C          ; 02158DFC
	.word    0x00060306          ; 02158E00
	.word    0x07AB0998          ; 02158E04
	.word    0x00000000          ; 02158E08
	.word    0x0000002D          ; 02158E0C
	.word    0x00060306          ; 02158E10
	.word    0x07AC0999          ; 02158E14
	.word    0x00000000          ; 02158E18
	.word    0x0000002E          ; 02158E1C
	.word    0x00060306          ; 02158E20
	.word    0x07AD099A          ; 02158E24
	.word    0x00000000          ; 02158E28
	.word    0x0000002F          ; 02158E2C
	.word    0x00060306          ; 02158E30
	.word    0x07AE099B          ; 02158E34
	.word    0x00000000          ; 02158E38
	.word    0x00000030          ; 02158E3C
	.word    0x00060306          ; 02158E40
	.word    0x07AF099C          ; 02158E44
	.word    0x00000000          ; 02158E48
	.word    0x00000031          ; 02158E4C
	.word    0x00060306          ; 02158E50
	.word    0x07B0099D          ; 02158E54
	.word    0x00000000          ; 02158E58
	.word    0x00000032          ; 02158E5C
	.word    0x00060306          ; 02158E60
	.word    0x07B1099E          ; 02158E64
	.word    0x00000000          ; 02158E68
	.word    0x00000033          ; 02158E6C
	.word    0x00060306          ; 02158E70
	.word    0x07B2099F          ; 02158E74
	.word    0x00000000          ; 02158E78
	.word    0x00000034          ; 02158E7C
	.word    0x00060306          ; 02158E80
	.word    0x07B309A0          ; 02158E84
	.word    0x00000000          ; 02158E88
	.word    0x00000035          ; 02158E8C
	.word    0x00060306          ; 02158E90
	.word    0x07B409A1          ; 02158E94
	.word    0x00000000          ; 02158E98
	.word    0x00000036          ; 02158E9C
	.word    0x00060306          ; 02158EA0
	.word    0x07B509A2          ; 02158EA4
	.word    0x00000000          ; 02158EA8
	.word    0x00000037          ; 02158EAC
	.word    0x00060306          ; 02158EB0
	.word    0x07B609A3          ; 02158EB4
	.word    0x00000000          ; 02158EB8
	.word    0x00000038          ; 02158EBC
	.word    0x00060306          ; 02158EC0
	.word    0x07B709A4          ; 02158EC4
	.word    0x00000000          ; 02158EC8
	.word    0x00000039          ; 02158ECC
	.word    0x00060306          ; 02158ED0
	.word    0x07B809A5          ; 02158ED4
	.word    0x00000000          ; 02158ED8
	.word    0x0000003A          ; 02158EDC
	.word    0x00060306          ; 02158EE0
	.word    0x07B909A6          ; 02158EE4
	.word    0x00000000          ; 02158EE8
	.word    0x0000003B          ; 02158EEC
	.word    0x00060306          ; 02158EF0
	.word    0x07BA09A7          ; 02158EF4
	.word    0x00000000          ; 02158EF8
	.word    0x0000003C          ; 02158EFC
	.word    0x00060306          ; 02158F00
	.word    0x07BB09A8          ; 02158F04
	.word    0x00000000          ; 02158F08
	.word    0x0000003D          ; 02158F0C
	.word    0x00060306          ; 02158F10
	.word    0x07BC09A9          ; 02158F14
	.word    0x00000000          ; 02158F18
	.word    0x0000003E          ; 02158F1C
	.word    0x00060306          ; 02158F20
	.word    0x07BD09AA          ; 02158F24
	.word    0x00000000          ; 02158F28
	.word    0x0000003F          ; 02158F2C
	.word    0x00060306          ; 02158F30
	.word    0x07BE09AB          ; 02158F34
	.word    0x00000000          ; 02158F38
	.word    0x00000040          ; 02158F3C
	.word    0x00060306          ; 02158F40
	.word    0x07BF09AC          ; 02158F44
	.word    0x00000000          ; 02158F48
	.word    0x00000041          ; 02158F4C
	.word    0x00060306          ; 02158F50
	.word    0x07C009AD          ; 02158F54
	.word    0x00000000          ; 02158F58
	.word    0x00000042          ; 02158F5C
	.word    0x00060306          ; 02158F60
	.word    0x07C109AE          ; 02158F64
	.word    0x00000000          ; 02158F68
	.word    0x00000043          ; 02158F6C
	.word    0x00060306          ; 02158F70
	.word    0x07C209AF          ; 02158F74
	.word    0x00000000          ; 02158F78
	.word    0x00000044          ; 02158F7C
	.word    0x00060306          ; 02158F80
	.word    0x07C309B0          ; 02158F84
	.word    0x00000000          ; 02158F88
	.word    0x00000045          ; 02158F8C
	.word    0x00060306          ; 02158F90
	.word    0x07C409B1          ; 02158F94
	.word    0x00000000          ; 02158F98
	.word    0x00000046          ; 02158F9C
	.word    0x00060306          ; 02158FA0
	.word    0x07C509B2          ; 02158FA4
	.word    0x00000000          ; 02158FA8
	.word    0x00000047          ; 02158FAC
	.word    0x00060306          ; 02158FB0
	.word    0x07C609B3          ; 02158FB4
	.word    0x00000000          ; 02158FB8
	.word    0x00000048          ; 02158FBC
	.word    0x00060306          ; 02158FC0
	.word    0x07C709B4          ; 02158FC4
	.word    0x00000000          ; 02158FC8
	.word    0x00000049          ; 02158FCC
	.word    0x00060306          ; 02158FD0
	.word    0x07C809B5          ; 02158FD4
	.word    0x00000000          ; 02158FD8
	.word    0x0000004A          ; 02158FDC
	.word    0x00060306          ; 02158FE0
	.word    0x07C909B6          ; 02158FE4
	.word    0x00000000          ; 02158FE8
	.word    0x0000004B          ; 02158FEC
	.word    0x00060306          ; 02158FF0
	.word    0x07CA09B7          ; 02158FF4
	.word    0x00000000          ; 02158FF8
	.word    0x0000004C          ; 02158FFC
	.word    0x00060306          ; 02159000
	.word    0x07CB09B8          ; 02159004
	.word    0x00000000          ; 02159008
	.word    0x0000004D          ; 0215900C
	.word    0x00060306          ; 02159010
	.word    0x07CC09B9          ; 02159014
	.word    0x00000000          ; 02159018
	.word    0x0000004E          ; 0215901C
	.word    0x00060306          ; 02159020
	.word    0x07CD09BA          ; 02159024
	.word    0x00000000          ; 02159028
	.word    0x0000004F          ; 0215902C
	.word    0x00060306          ; 02159030
	.word    0x07CE09BB          ; 02159034
	.word    0x00000000          ; 02159038
	.word    0x00000050          ; 0215903C
	.word    0x00060306          ; 02159040
	.word    0x07CF09BC          ; 02159044
	.word    0x00000000          ; 02159048
	.word    0x00000051          ; 0215904C
	.word    0x00060306          ; 02159050
	.word    0x07D009BD          ; 02159054
	.word    0x00000000          ; 02159058
	.word    0x00000052          ; 0215905C
	.word    0x00060306          ; 02159060
	.word    0x07D109BE          ; 02159064
	.word    0x00000000          ; 02159068
	.word    0x00000053          ; 0215906C
	.word    0x00060306          ; 02159070
	.word    0x07D209BF          ; 02159074
	.word    0x00000000          ; 02159078
	.word    0x00000054          ; 0215907C
	.word    0x00060306          ; 02159080
	.word    0x07D309C0          ; 02159084
	.word    0x00000000          ; 02159088
	.word    0x00000055          ; 0215908C
	.word    0x00060306          ; 02159090
	.word    0x07D409C1          ; 02159094
	.word    0x00000000          ; 02159098
	.word    0x00000056          ; 0215909C
	.word    0x00060306          ; 021590A0
	.word    0x07D509C2          ; 021590A4
	.word    0x00000000          ; 021590A8
	.word    0x00000057          ; 021590AC
	.word    0x00060306          ; 021590B0
	.word    0x07D609C3          ; 021590B4
	.word    0x00000000          ; 021590B8
	.word    0x00000058          ; 021590BC
	.word    0x00060306          ; 021590C0
	.word    0x07D709C4          ; 021590C4
	.word    0x00000000          ; 021590C8
	.word    0x00000059          ; 021590CC
	.word    0x00060306          ; 021590D0
	.word    0x07D809C5          ; 021590D4
	.word    0x00000000          ; 021590D8
	.word    0x0000005A          ; 021590DC
	.word    0x00060306          ; 021590E0
	.word    0x07D909C6          ; 021590E4
	.word    0x00000000          ; 021590E8
	.word    0x0000005B          ; 021590EC
	.word    0x00060306          ; 021590F0
	.word    0x07DA09C7          ; 021590F4
	.word    0x00000000          ; 021590F8
	.word    0x0000005C          ; 021590FC
	.word    0x00060306          ; 02159100
	.word    0x07DB09C8          ; 02159104
	.word    0x00009C40          ; 02159108
	.word    0x0000005D          ; 0215910C
	.word    0x00060306          ; 02159110
	.word    0x07DC09C9          ; 02159114
	.word    0x0006DDD0          ; 02159118
	.word    0x0000005E          ; 0215911C
	.word    0x00060306          ; 02159120
	.word    0x07DD09CA          ; 02159124
	.word    0x00000000          ; 02159128
	.word    0x0000005F          ; 0215912C
	.word    0x00060306          ; 02159130
	.word    0x07DE09CB          ; 02159134
	.word    0x000186A0          ; 02159138
	.word    0x00000060          ; 0215913C
	.word    0x00060306          ; 02159140
	.word    0x07DF09CC          ; 02159144
	.word    0x00000000          ; 02159148
	.word    0x00000061          ; 0215914C
	.word    0x00060306          ; 02159150
	.word    0x07E009CD          ; 02159154
	.word    0x00000000          ; 02159158
	.word    0x00000062          ; 0215915C
	.word    0x00060306          ; 02159160
	.word    0x07E109CE          ; 02159164
	.word    0x000186A0          ; 02159168
	.word    0x00000063          ; 0215916C
	.word    0x00060306          ; 02159170
	.word    0x07E209CF          ; 02159174
	.word    0x00000000          ; 02159178
	.word    0x00000064          ; 0215917C
	.word    0x00060306          ; 02159180
	.word    0x07E309D0          ; 02159184
	.word    0x00000000          ; 02159188
	.word    0x00000065          ; 0215918C
	.word    0x00060306          ; 02159190
	.word    0x07E409D1          ; 02159194
	.word    0x00000000          ; 02159198
	.word    0x00000066          ; 0215919C
	.word    0x00060306          ; 021591A0
	.word    0x07E509D2          ; 021591A4
	.word    0x00000000          ; 021591A8
	.word    0x00000067          ; 021591AC
	.word    0x00060306          ; 021591B0
	.word    0x07E609D3          ; 021591B4
	.word    0x00000000          ; 021591B8
	.word    0x00000068          ; 021591BC
	.word    0x00060306          ; 021591C0
	.word    0x07E709D4          ; 021591C4
	.word    0x00000000          ; 021591C8
	.word    0x00000069          ; 021591CC
	.word    0x00060306          ; 021591D0
	.word    0x07E809D5          ; 021591D4
	.word    0x00000000          ; 021591D8
	.word    0x0000006A          ; 021591DC
	.word    0x00060306          ; 021591E0
	.word    0x07E909D6          ; 021591E4
	.word    0x00000000          ; 021591E8
	.word    0x0000006B          ; 021591EC
	.word    0x00060306          ; 021591F0
	.word    0x07EA09D7          ; 021591F4
	.word    0x00000000          ; 021591F8
	.word    0x0000006C          ; 021591FC
	.word    0x00060306          ; 02159200
	.word    0x07EB09D8          ; 02159204
	.word    0x00000000          ; 02159208
	.word    0x0000006D          ; 0215920C
	.word    0x00060306          ; 02159210
	.word    0x07EC09D9          ; 02159214
	.word    0x00000000          ; 02159218
	.word    0x0000006E          ; 0215921C
	.word    0x00060306          ; 02159220
	.word    0x07ED09DA          ; 02159224
	.word    0x00000000          ; 02159228
	.word    0x0000006F          ; 0215922C
	.word    0x00060306          ; 02159230
	.word    0x07EE09DB          ; 02159234
	.word    0x00000000          ; 02159238
	.word    0x00000070          ; 0215923C
	.word    0x00060306          ; 02159240
	.word    0x07EF09DC          ; 02159244
	.word    0x00000000          ; 02159248
	.word    0x00000071          ; 0215924C
	.word    0x00060306          ; 02159250
	.word    0x07F009DD          ; 02159254
	.word    0x00000000          ; 02159258
	.word    0x00000072          ; 0215925C
	.word    0x00060306          ; 02159260
	.word    0x07F109DE          ; 02159264
	.word    0x00000000          ; 02159268
	.word    0x00000073          ; 0215926C
	.word    0x00060306          ; 02159270
	.word    0x07F209DF          ; 02159274
	.word    0x00000000          ; 02159278
	.word    0x00000074          ; 0215927C
	.word    0x00060306          ; 02159280
	.word    0x07F309E0          ; 02159284
	.word    0x00000000          ; 02159288
	.word    0x00000075          ; 0215928C
	.word    0x00060306          ; 02159290
	.word    0x07F409E1          ; 02159294
	.word    0x00000000          ; 02159298
	.word    0x00000076          ; 0215929C
	.word    0x00060306          ; 021592A0
	.word    0x07F509E2          ; 021592A4
	.word    0x00000000          ; 021592A8
	.word    0x00000077          ; 021592AC
	.word    0x00060306          ; 021592B0
	.word    0x07F609E3          ; 021592B4
	.word    0x00000000          ; 021592B8
	.word    0x00000078          ; 021592BC
	.word    0x00060306          ; 021592C0
	.word    0x07F709E4          ; 021592C4
	.word    0x00000000          ; 021592C8
	.word    0x00000079          ; 021592CC
	.word    0x00060306          ; 021592D0
	.word    0x07F809E5          ; 021592D4
	.word    0x00000000          ; 021592D8
	.word    0x0000007A          ; 021592DC
	.word    0x00060306          ; 021592E0
	.word    0x07F909E6          ; 021592E4
	.word    0x00000000          ; 021592E8
	.word    0x0000007B          ; 021592EC
	.word    0x00060306          ; 021592F0
	.word    0x07FA09E7          ; 021592F4
	.word    0x00000000          ; 021592F8
	.word    0x0000007C          ; 021592FC
	.word    0x00060306          ; 02159300
	.word    0x07FB09E8          ; 02159304
	.word    0x00000000          ; 02159308
	.word    0x0000007D          ; 0215930C
	.word    0x00060306          ; 02159310
	.word    0x07FC09E9          ; 02159314
	.word    0x00000000          ; 02159318
	.word    0x0000007E          ; 0215931C
	.word    0x00060306          ; 02159320
	.word    0x07FD09EA          ; 02159324
	.word    0x00000000          ; 02159328
	.word    0x0000007F          ; 0215932C
	.word    0x00060306          ; 02159330
	.word    0x07FE09EB          ; 02159334
	.word    0x00000000          ; 02159338
	.word    0x00000080          ; 0215933C
	.word    0x00060306          ; 02159340
	.word    0x07FF09EC          ; 02159344
	.word    0x00000000          ; 02159348
	.word    0x00000081          ; 0215934C
	.word    0x00060306          ; 02159350
	.word    0x080009ED          ; 02159354
	.word    0x00000000          ; 02159358
	.word    0x00000082          ; 0215935C
	.word    0x00060306          ; 02159360
	.word    0x080109EE          ; 02159364
	.word    0x00000000          ; 02159368
	.word    0x00000083          ; 0215936C
	.word    0x00060306          ; 02159370
	.word    0x080209EF          ; 02159374
	.word    0x00000000          ; 02159378
	.word    0x00000084          ; 0215937C
	.word    0x00060306          ; 02159380
	.word    0x080309F0          ; 02159384
	.word    0x00000000          ; 02159388
	.word    0x00000085          ; 0215938C
	.word    0x00060306          ; 02159390
	.word    0x080409F1          ; 02159394
	.word    0x00000000          ; 02159398
	.word    0x00000086          ; 0215939C
	.word    0x00060306          ; 021593A0
	.word    0x080509F2          ; 021593A4
	.word    0x00000000          ; 021593A8
	.word    0x00000087          ; 021593AC
	.word    0x00060306          ; 021593B0
	.word    0x080609F3          ; 021593B4
	.word    0x00000000          ; 021593B8
	.word    0x00000088          ; 021593BC
	.word    0x00060306          ; 021593C0
	.word    0x080709F4          ; 021593C4
	.word    0x00000000          ; 021593C8
	.word    0x00000089          ; 021593CC
	.word    0x00060306          ; 021593D0
	.word    0x080809F5          ; 021593D4
	.word    0x00000000          ; 021593D8
	.word    0x0000008A          ; 021593DC
	.word    0x00060306          ; 021593E0
	.word    0x080909F6          ; 021593E4
	.word    0x00000000          ; 021593E8
	.word    0x0000008B          ; 021593EC
	.word    0x00060306          ; 021593F0
	.word    0x080A09F7          ; 021593F4
	.word    0x00000000          ; 021593F8
	.word    0x0000008C          ; 021593FC
	.word    0x00060306          ; 02159400
	.word    0x080B09F8          ; 02159404
	.word    0x00000000          ; 02159408
	.word    0x0000008D          ; 0215940C
	.word    0x00060306          ; 02159410
	.word    0x080C09F9          ; 02159414
	.word    0x00000000          ; 02159418
	.word    0x0000008E          ; 0215941C
	.word    0x00060306          ; 02159420
	.word    0x080D09FA          ; 02159424
	.word    0x00000000          ; 02159428
	.word    0x0000008F          ; 0215942C
	.word    0x00060306          ; 02159430
	.word    0x080E09FB          ; 02159434
	.word    0x00000000          ; 02159438
	.word    0x00000090          ; 0215943C
	.word    0x00060306          ; 02159440
	.word    0x080F09FC          ; 02159444
	.word    0x00000000          ; 02159448
	.word    0x00000091          ; 0215944C
	.word    0x00060306          ; 02159450
	.word    0x081009FD          ; 02159454
	.word    0x00000000          ; 02159458
	.word    0x00000092          ; 0215945C
	.word    0x00060306          ; 02159460
	.word    0x081109FE          ; 02159464
	.word    0x00000000          ; 02159468
	.word    0x00000093          ; 0215946C
	.word    0x00060306          ; 02159470
	.word    0x081209FF          ; 02159474
	.word    0x00000000          ; 02159478
	.word    0x00000094          ; 0215947C
	.word    0x00060306          ; 02159480
	.word    0x08130A00          ; 02159484
	.word    0x00000000          ; 02159488
	.word    0x00000095          ; 0215948C
	.word    0x00060306          ; 02159490
	.word    0x08140A01          ; 02159494
	.word    0x00000000          ; 02159498
	.word    0x00000096          ; 0215949C
	.word    0x00060306          ; 021594A0
	.word    0x08150A02          ; 021594A4
	.word    0x00000000          ; 021594A8
	.word    0x00000097          ; 021594AC
	.word    0x00060306          ; 021594B0
	.word    0x08160A03          ; 021594B4
	.word    0x00000000          ; 021594B8
	.word    0x00000098          ; 021594BC
	.word    0x00060306          ; 021594C0
	.word    0x08170A04          ; 021594C4
	.word    0x00000000          ; 021594C8
	.word    0x00000099          ; 021594CC
	.word    0x00060306          ; 021594D0
	.word    0x08180A05          ; 021594D4
	.word    0x00000000          ; 021594D8
	.word    0x0000009A          ; 021594DC
	.word    0x00060306          ; 021594E0
	.word    0x08190A06          ; 021594E4
	.word    0x00000000          ; 021594E8
	.word    0x0000009B          ; 021594EC
	.word    0x00060306          ; 021594F0
	.word    0x081A0A07          ; 021594F4
	.word    0x00000000          ; 021594F8
	.word    0x0000009C          ; 021594FC
	.word    0x00060306          ; 02159500
	.word    0x081B0A08          ; 02159504
	.word    0x00000000          ; 02159508
	.word    0x0000009D          ; 0215950C
	.word    0x00060306          ; 02159510
	.word    0x081C0A09          ; 02159514
	.word    0x00000000          ; 02159518
	.word    0x0000009E          ; 0215951C
	.word    0x00060306          ; 02159520
	.word    0x081D0A0A          ; 02159524
	.word    0x00000000          ; 02159528
	.word    0x0000009F          ; 0215952C
	.word    0x00060306          ; 02159530
	.word    0x081E0A0B          ; 02159534
	.word    0x00000000          ; 02159538
	.word    0x000000A0          ; 0215953C
	.word    0x022366EC          ; 02159540
	.word    0x0215957C          ; 02159544
	.word    0x02159568          ; 02159548
	.word    0x02159554          ; 0215954C
	.word    0x02159590          ; 02159550
	.word    0x77826482          ; 02159554
	.word    0x6C826082          ; 02159558
	.word    0x4F825182          ; 0215955C
	.word    0x56824F82          ; 02159560
	.word    0x00000000          ; 02159564
	.word    0x71826282          ; 02159568
	.word    0x6C826D82          ; 0215956C
	.word    0x4F825182          ; 02159570
	.word    0x54824F82          ; 02159574
	.word    0x00000000          ; 02159578
	.word    0x65827482          ; 0215957C
	.word    0x63827582          ; 02159580
	.word    0x4F825182          ; 02159584
	.word    0x51824F82          ; 02159588
	.word    0x00000000          ; 0215958C
	.word    0x64826082          ; 02159590
	.word    0x63826682          ; 02159594
	.word    0x4F825182          ; 02159598
	.word    0x4F825082          ; 0215959C
	.word    0x00000000          ; 021595A0
	.word    0x00005048          ; 021595A4
	.word    0x00000000          ; 021595A8
	.word    0x0000504D          ; 021595AC
	.word    0x00000000          ; 021595B0
	.word    0x61747441          ; 021595B4
	.word    0x00006B63          ; 021595B8
	.word    0x00000000          ; 021595BC
	.word    0x00000000          ; 021595C0
	.word    0x65666544          ; 021595C4
	.word    0x0065736E          ; 021595C8
	.word    0x00000000          ; 021595CC
	.word    0x00000000          ; 021595D0
	.word    0x65657053          ; 021595D4
	.word    0x00000064          ; 021595D8
	.word    0x00000000          ; 021595DC
	.word    0x65697246          ; 021595E0
	.word    0x6873646E          ; 021595E4
	.word    0x00007069          ; 021595E8
	.word    0x2077654E          ; 021595EC
	.word    0x6C696B53          ; 021595F0
	.word    0x656C206C          ; 021595F4
	.word    0x656E7261          ; 021595F8
	.word    0x00002164          ; 021595FC
	.word    0x00000000          ; 02159600
	.word    0x00000000          ; 02159604
	.word    0x00643225          ; 02159608
	.word    0x00002328          ; 0215960C
	.word    0x00012329          ; 02159610
	.word    0x0002232A          ; 02159614
	.word    0x0003232B          ; 02159618
	.word    0x00040000          ; 0215961C
	.word    0x00050001          ; 02159620
	.word    0x000603E8          ; 02159624
	.word    0x000703E9          ; 02159628
	.word    0x000803EA          ; 0215962C
	.word    0x000903EE          ; 02159630
	.word    0x000A03EF          ; 02159634
	.word    0x000B03F0          ; 02159638
	.word    0x000C03F4          ; 0215963C
	.word    0x000D03F5          ; 02159640
	.word    0x000E0410          ; 02159644
	.word    0x000F0411          ; 02159648
	.word    0x00100412          ; 0215964C
	.word    0x00110413          ; 02159650
	.word    0x00120414          ; 02159654
	.word    0x00130415          ; 02159658
	.word    0x0014044C          ; 0215965C
	.word    0x0015044D          ; 02159660
	.word    0x0016044E          ; 02159664
	.word    0x0017044F          ; 02159668
	.word    0x001804B0          ; 0215966C
	.word    0x001904B1          ; 02159670
	.word    0x001A04B2          ; 02159674
	.word    0x001B07D0          ; 02159678
	.word    0x001C07D1          ; 0215967C
	.word    0x001D07D2          ; 02159680
	.word    0x001E07D3          ; 02159684
	.word    0x001F07E4          ; 02159688
	.word    0x002007E5          ; 0215968C
	.word    0x002107E6          ; 02159690
	.word    0x002207E7          ; 02159694
	.word    0x002307E8          ; 02159698
	.word    0x002407F8          ; 0215969C
	.word    0x002507F9          ; 021596A0
	.word    0x002607FA          ; 021596A4
	.word    0x002707FB          ; 021596A8
	.word    0x002807FC          ; 021596AC
	.word    0x0029080C          ; 021596B0
	.word    0x002A080D          ; 021596B4
	.word    0x002B080E          ; 021596B8
	.word    0x002C080F          ; 021596BC
	.word    0x002D0810          ; 021596C0
	.word    0x002E0820          ; 021596C4
	.word    0x002F0821          ; 021596C8
	.word    0x00300822          ; 021596CC
	.word    0x00310823          ; 021596D0
	.word    0x00320824          ; 021596D4
	.word    0x00330825          ; 021596D8
	.word    0x00340848          ; 021596DC
	.word    0x00350849          ; 021596E0
	.word    0x0036084A          ; 021596E4
	.word    0x0037084B          ; 021596E8
	.word    0x0038084C          ; 021596EC
	.word    0x0039084D          ; 021596F0
	.word    0x003A085C          ; 021596F4
	.word    0x003B085D          ; 021596F8
	.word    0x003C0866          ; 021596FC
	.word    0x003D0867          ; 02159700
	.word    0x003E0868          ; 02159704
	.word    0x003F0869          ; 02159708
	.word    0x0040086A          ; 0215970C
	.word    0x00410870          ; 02159710
	.word    0x00420871          ; 02159714
	.word    0x00430872          ; 02159718
	.word    0x00440873          ; 0215971C
	.word    0x00450874          ; 02159720
	.word    0x00460875          ; 02159724
	.word    0x00470884          ; 02159728
	.word    0x00480885          ; 0215972C
	.word    0x00490886          ; 02159730
	.word    0x004A0887          ; 02159734
	.word    0x004B0888          ; 02159738
	.word    0x004C0889          ; 0215973C
	.word    0x004D088A          ; 02159740
	.word    0x004E088B          ; 02159744
	.word    0x004F0898          ; 02159748
	.word    0x00500899          ; 0215974C
	.word    0x0051089A          ; 02159750
	.word    0x0052089B          ; 02159754
	.word    0x0053089C          ; 02159758
	.word    0x0054089D          ; 0215975C
	.word    0x0055089E          ; 02159760
	.word    0x005608AC          ; 02159764
	.word    0x005708AD          ; 02159768
	.word    0x005808AE          ; 0215976C
	.word    0x005908AF          ; 02159770
	.word    0x005A08B0          ; 02159774
	.word    0x005B08B1          ; 02159778
	.word    0x005C08B2          ; 0215977C
	.word    0x005D08C0          ; 02159780
	.word    0x005E08C1          ; 02159784
	.word    0x005F08C2          ; 02159788
	.word    0x006008C3          ; 0215978C
	.word    0x006108C4          ; 02159790
	.word    0x006208C5          ; 02159794
	.word    0x006308C6          ; 02159798
	.word    0x006408C7          ; 0215979C
	.word    0x006508C8          ; 021597A0
	.word    0x006608CA          ; 021597A4
	.word    0x006708CB          ; 021597A8
	.word    0x006808CC          ; 021597AC
	.word    0x006908CD          ; 021597B0
	.word    0x006A08E8          ; 021597B4
	.word    0x006B08E9          ; 021597B8
	.word    0x006C08EA          ; 021597BC
	.word    0x006D08EB          ; 021597C0
	.word    0x006E08EC          ; 021597C4
	.word    0x006F08ED          ; 021597C8
	.word    0x00700910          ; 021597CC
	.word    0x00710911          ; 021597D0
	.word    0x00720912          ; 021597D4
	.word    0x00730913          ; 021597D8
	.word    0x00740914          ; 021597DC
	.word    0x00750915          ; 021597E0
	.word    0x00760924          ; 021597E4
	.word    0x00770925          ; 021597E8
	.word    0x00780926          ; 021597EC
	.word    0x00790927          ; 021597F0
	.word    0x007A0928          ; 021597F4
	.word    0x007B0929          ; 021597F8
	.word    0x007C092A          ; 021597FC
	.word    0x007D092B          ; 02159800
	.word    0x007E092C          ; 02159804
	.word    0x007F092D          ; 02159808
	.word    0x0080092E          ; 0215980C
	.word    0x0081092F          ; 02159810
	.word    0x00820930          ; 02159814
	.word    0x00830931          ; 02159818
	.word    0x00840932          ; 0215981C
	.word    0x00850933          ; 02159820
	.word    0x00860934          ; 02159824
	.word    0x00870935          ; 02159828
	.word    0x00880936          ; 0215982C
	.word    0x00890938          ; 02159830
	.word    0x008A0939          ; 02159834
	.word    0x008B093A          ; 02159838
	.word    0x008C093B          ; 0215983C
	.word    0x008D093C          ; 02159840
	.word    0x008E093D          ; 02159844
	.word    0x008F093E          ; 02159848
	.word    0x0090093F          ; 0215984C
	.word    0x00910940          ; 02159850
	.word    0x00920941          ; 02159854
	.word    0x00930942          ; 02159858
	.word    0x00940943          ; 0215985C
	.word    0x00950944          ; 02159860
	.word    0x00960945          ; 02159864
	.word    0x00970946          ; 02159868
	.word    0x00980947          ; 0215986C
	.word    0x00990948          ; 02159870
	.word    0x009A0949          ; 02159874
	.word    0x009B094C          ; 02159878
	.word    0x009C094D          ; 0215987C
	.word    0x009D094E          ; 02159880
	.word    0x009E094F          ; 02159884
	.word    0x009F0950          ; 02159888
	.word    0x00A00951          ; 0215988C
	.word    0x00A10952          ; 02159890
	.word    0x00A20953          ; 02159894
	.word    0x00A30954          ; 02159898
	.word    0x00A40955          ; 0215989C
	.word    0x00A50956          ; 021598A0
	.word    0x00A60957          ; 021598A4
	.word    0x00A70958          ; 021598A8
	.word    0x00A80959          ; 021598AC
	.word    0x00A9095A          ; 021598B0
	.word    0x00AA095B          ; 021598B4
	.word    0x00AB095C          ; 021598B8
	.word    0x00AC095D          ; 021598BC
	.word    0x00AD095E          ; 021598C0
	.word    0x00AE0960          ; 021598C4
	.word    0x00AF0961          ; 021598C8
	.word    0x00B00962          ; 021598CC
	.word    0x00B10963          ; 021598D0
	.word    0x00B20964          ; 021598D4
	.word    0x00B30965          ; 021598D8
	.word    0x00B40966          ; 021598DC
	.word    0x00B50967          ; 021598E0
	.word    0x00B60968          ; 021598E4
	.word    0x00B70969          ; 021598E8
	.word    0x00B8096A          ; 021598EC
	.word    0x00B9096B          ; 021598F0
	.word    0x00BA096C          ; 021598F4
	.word    0x00BB096D          ; 021598F8
	.word    0x00BC096E          ; 021598FC
	.word    0x00BD096F          ; 02159900
	.word    0x00BE0970          ; 02159904
	.word    0x00BF0971          ; 02159908
	.word    0x00C00974          ; 0215990C
	.word    0x00C10975          ; 02159910
	.word    0x00C20976          ; 02159914
	.word    0x00C30977          ; 02159918
	.word    0x00C40978          ; 0215991C
	.word    0x00C5097A          ; 02159920
	.word    0x00C6097B          ; 02159924
	.word    0x00C7097C          ; 02159928
	.word    0x00C8097D          ; 0215992C
	.word    0x00C90988          ; 02159930
	.word    0x00CA0989          ; 02159934
	.word    0x00CB098A          ; 02159938
	.word    0x00CC098B          ; 0215993C
	.word    0x00CD098C          ; 02159940
	.word    0x00CE098D          ; 02159944
	.word    0x00CF098E          ; 02159948
	.word    0x00D0099C          ; 0215994C
	.word    0x00D1099D          ; 02159950
	.word    0x00D2099E          ; 02159954
	.word    0x00D3099F          ; 02159958
	.word    0x00D409A0          ; 0215995C
	.word    0x00D509A1          ; 02159960
	.word    0x00D609A2          ; 02159964
	.word    0x00D709A3          ; 02159968
	.word    0x00D809B0          ; 0215996C
	.word    0x00D909B1          ; 02159970
	.word    0x00DA09B2          ; 02159974
	.word    0x00DB09B3          ; 02159978
	.word    0x00DC09B4          ; 0215997C
	.word    0x00DD09C4          ; 02159980
	.word    0x00DE09C5          ; 02159984
	.word    0x00DF09C6          ; 02159988
	.word    0x00E009C7          ; 0215998C
	.word    0x00E109C8          ; 02159990
	.word    0x00E209D8          ; 02159994
	.word    0x00E309D9          ; 02159998
	.word    0x00E409DA          ; 0215999C
	.word    0x00E509DB          ; 021599A0
	.word    0x00E609DC          ; 021599A4
	.word    0x00E709DD          ; 021599A8
	.word    0x00E809DE          ; 021599AC
	.word    0x00E909DF          ; 021599B0
	.word    0x00EA09E0          ; 021599B4
	.word    0x00EB0A00          ; 021599B8
	.word    0x00EC0A01          ; 021599BC
	.word    0x00ED0A02          ; 021599C0
	.word    0x00EE0A03          ; 021599C4
	.word    0x00EF0A04          ; 021599C8
	.word    0x00F00A05          ; 021599CC
	.word    0x00F10A14          ; 021599D0
	.word    0x00F20A15          ; 021599D4
	.word    0x00F30A16          ; 021599D8
	.word    0x00F40A17          ; 021599DC
	.word    0x00F50A18          ; 021599E0
	.word    0x00F60A19          ; 021599E4
	.word    0x00F70A28          ; 021599E8
	.word    0x00F80A29          ; 021599EC
	.word    0x00F90A2A          ; 021599F0
	.word    0x00FA0A2B          ; 021599F4
	.word    0x00FB1388          ; 021599F8
	.word    0x00FC1389          ; 021599FC
	.word    0x00FD138A          ; 02159A00
	.word    0x00FE138B          ; 02159A04
	.word    0x00FF138C          ; 02159A08
	.word    0x0100138D          ; 02159A0C
	.word    0x01011F41          ; 02159A10
	.word    0x01021F42          ; 02159A14
	.word    0x01031F43          ; 02159A18
	.word    0x01041F44          ; 02159A1C
	.word    0x01051F45          ; 02159A20
	.word    0x01061F46          ; 02159A24
	.word    0x01071F62          ; 02159A28
	.word    0x01081F63          ; 02159A2C
	.word    0x01091F64          ; 02159A30
	.word    0x010A1F65          ; 02159A34
	.word    0x010B1F66          ; 02159A38
	.word    0x010C1F67          ; 02159A3C
	.word    0x010D1F6B          ; 02159A40
	.word    0x010E1F6C          ; 02159A44
	.word    0x010F1F6D          ; 02159A48
	.word    0x01101F6E          ; 02159A4C
	.word    0x01111F6F          ; 02159A50
	.word    0x01121F70          ; 02159A54
	.word    0x01131F71          ; 02159A58
	.word    0x01141F72          ; 02159A5C
	.word    0x01151F73          ; 02159A60
	.word    0x01161F74          ; 02159A64
	.word    0x01171F75          ; 02159A68
	.word    0x01181F76          ; 02159A6C
	.word    0x01191F77          ; 02159A70
	.word    0x011A1F78          ; 02159A74
	.word    0x011B1F79          ; 02159A78
	.word    0x011C1F7A          ; 02159A7C
	.word    0x011D1F7B          ; 02159A80
	.word    0x011E1F7C          ; 02159A84
	.word    0x011F1F7D          ; 02159A88
	.word    0x01201F7E          ; 02159A8C
	.word    0x01211F7F          ; 02159A90
	.word    0x01221F80          ; 02159A94
	.word    0x01231F81          ; 02159A98
	.word    0x01241F82          ; 02159A9C
	.word    0x01251F83          ; 02159AA0
	.word    0x01261F84          ; 02159AA4
	.word    0x01271F85          ; 02159AA8
	.word    0x01281F86          ; 02159AAC
	.word    0x01291F87          ; 02159AB0
	.word    0x012A1F88          ; 02159AB4
	.word    0x012B1F8D          ; 02159AB8
	.word    0x012C1F94          ; 02159ABC
	.word    0x012D1F95          ; 02159AC0
	.word    0x012E2008          ; 02159AC4
	.word    0x012F2009          ; 02159AC8
	.word    0x0130200A          ; 02159ACC
	.word    0x0131200B          ; 02159AD0
	.word    0x0132200C          ; 02159AD4
	.word    0x01330C26          ; 02159AD8
	.word    0x01340C30          ; 02159ADC
	.word    0x01350C3A          ; 02159AE0
	.word    0x01360C44          ; 02159AE4
	.word    0x01370C4E          ; 02159AE8
	.word    0x01380C58          ; 02159AEC
	.word    0x01390C62          ; 02159AF0
	.word    0x013A0C6C          ; 02159AF4
	.word    0x013B0C76          ; 02159AF8
	.word    0x013C0C8B          ; 02159AFC
	.word    0x013D0C95          ; 02159B00
	.word    0x013E0C9F          ; 02159B04
	.word    0x013F0CA9          ; 02159B08
	.word    0x01400CB3          ; 02159B0C
	.word    0x01410CBD          ; 02159B10
	.word    0x01420CC7          ; 02159B14
	.word    0x01430CD1          ; 02159B18
	.word    0x01440CDB          ; 02159B1C
	.word    0x01450CF0          ; 02159B20
	.word    0x01460CFA          ; 02159B24
	.word    0x01470D04          ; 02159B28
	.word    0x01480D0E          ; 02159B2C
	.word    0x01490D18          ; 02159B30
	.word    0x014A0D40          ; 02159B34
	.word    0x014B0D2C          ; 02159B38
	.word    0x014C0D36          ; 02159B3C
	.word    0x014D0D22          ; 02159B40
	.word    0x014E0DB9          ; 02159B44
	.word    0x014F0DC3          ; 02159B48
	.word    0x01500DCD          ; 02159B4C
	.word    0x01510DD7          ; 02159B50
	.word    0x01520DE1          ; 02159B54
	.word    0x01530DEB          ; 02159B58
	.word    0x01540DF5          ; 02159B5C
	.word    0x01550DFF          ; 02159B60
	.word    0x01560E09          ; 02159B64
	.word    0x01570FA0          ; 02159B68
	.word    0x01580FA1          ; 02159B6C
	.word    0x01591824          ; 02159B70
	.word    0x015A1825          ; 02159B74
	.word    0x015B1826          ; 02159B78
	.word    0x015C1827          ; 02159B7C
	.word    0x015D1828          ; 02159B80
	.word    0x015E1964          ; 02159B84
	.word    0xFFFFFFFF          ; 02159B88
	.word    0x4154532F          ; 02159B8C
	.word    0x445F4547          ; 02159B90
	.word    0x2E415441          ; 02159B94
	.word    0x004B4150          ; 02159B98
	.word    0x4154532F          ; 02159B9C
	.word    0x445F4547          ; 02159BA0
	.word    0x2E415441          ; 02159BA4
	.word    0x004B4150          ; 02159BA8
	.word    0x4154532F          ; 02159BAC
	.word    0x445F4547          ; 02159BB0
	.word    0x2E415441          ; 02159BB4
	.word    0x004B4150          ; 02159BB8
	.word    0x00000080          ; 02159BBC
	.word    0x00000062          ; 02159BC0
	.word    0xFFFFFFFF          ; 02159BC4
	.word    0xFFFFFFFF          ; 02159BC8
	.word    0xFFFFFFFF          ; 02159BCC
	.word    0xFFFFFFFF          ; 02159BD0
	.word    0xFFFFFFFF          ; 02159BD4
	.word    0xFFFFFFFF          ; 02159BD8
	.word    0x00000080          ; 02159BDC
	.word    0x00000032          ; 02159BE0
	.word    0x00000080          ; 02159BE4
	.word    0x00000062          ; 02159BE8
	.word    0xFFFFFFFF          ; 02159BEC
	.word    0xFFFFFFFF          ; 02159BF0
	.word    0xFFFFFFFF          ; 02159BF4
	.word    0xFFFFFFFF          ; 02159BF8
	.word    0x00000080          ; 02159BFC
	.word    0x00000032          ; 02159C00
	.word    0x00000040          ; 02159C04
	.word    0x00000062          ; 02159C08
	.word    0x000000C0          ; 02159C0C
	.word    0x00000062          ; 02159C10
	.word    0xFFFFFFFF          ; 02159C14
	.word    0xFFFFFFFF          ; 02159C18
	.word    0x00000080          ; 02159C1C
	.word    0x00000032          ; 02159C20
	.word    0x00000040          ; 02159C24
	.word    0x00000062          ; 02159C28
	.word    0x000000C0          ; 02159C2C
	.word    0x00000062          ; 02159C30
	.word    0x00000080          ; 02159C34
	.word    0x00000092          ; 02159C38
	.word    0x00643425          ; 02159C3C
	.word    0x00643325          ; 02159C40
	; func pointer -> Sub_020B4F84
	.word    0x020B4F84          ; 02159C44
	; func pointer -> Sub_020B5320
	.word    0x020B5320          ; 02159C48
	; func pointer -> Sub_020B5344
	.word    0x020B5344          ; 02159C4C
	.word    0x02159EBC          ; 02159C50
	.word    0x0215A1CC          ; 02159C54
	.word    0x0215A1B0          ; 02159C58
	.word    0x0215A194          ; 02159C5C
	.word    0x0215A178          ; 02159C60
	.word    0x02159E14          ; 02159C64
	.word    0x02159F10          ; 02159C68
	.word    0x02159F48          ; 02159C6C
	.word    0x02159FB8          ; 02159C70
	.word    0x0215A00C          ; 02159C74
	.word    0x0215A1E8          ; 02159C78
	.word    0x02159D18          ; 02159C7C
	.word    0x02159D34          ; 02159C80
	.word    0x02159D6C          ; 02159C84
	.word    0x02159DA4          ; 02159C88
	.word    0x0215A0D0          ; 02159C8C
	.word    0x0215A274          ; 02159C90
	.word    0x0215A258          ; 02159C94
	.word    0x0215A23C          ; 02159C98
	.word    0x0215A220          ; 02159C9C
	.word    0x02159DDC          ; 02159CA0
	.word    0x0215A07C          ; 02159CA4
	.word    0x02159DF8          ; 02159CA8
	.word    0x0215A044          ; 02159CAC
	.word    0x0215A028          ; 02159CB0
	.word    0x0215A098          ; 02159CB4
	.word    0x0215A0B4          ; 02159CB8
	.word    0x0215A15C          ; 02159CBC
	.word    0x02159EF4          ; 02159CC0
	.word    0x02159ED8          ; 02159CC4
	.word    0x0215A140          ; 02159CC8
	.word    0x0215A124          ; 02159CCC
	.word    0x0215A108          ; 02159CD0
	.word    0x0215A0EC          ; 02159CD4
	.word    0x02159E30          ; 02159CD8
	.word    0x02159EA0          ; 02159CDC
	.word    0x02159E84          ; 02159CE0
	.word    0x02159E68          ; 02159CE4
	.word    0x02159E4C          ; 02159CE8
	.word    0x02159D88          ; 02159CEC
	.word    0x02159F2C          ; 02159CF0
	.word    0x02159F80          ; 02159CF4
	.word    0x02159F9C          ; 02159CF8
	.word    0x02159FD4          ; 02159CFC
	.word    0x02159FF0          ; 02159D00
	.word    0x02159F64          ; 02159D04
	.word    0x0215A060          ; 02159D08
	.word    0x0215A204          ; 02159D0C
	.word    0x02159D50          ; 02159D10
	.word    0x02159DC0          ; 02159D14
	.word    0x97819781          ; 02159D18
	.word    0x9781A182          ; 02159D1C
	.word    0x97819781          ; 02159D20
	.word    0x97819781          ; 02159D24
	.word    0x97819781          ; 02159D28
	.word    0x97819781          ; 02159D2C
	.word    0x00009781          ; 02159D30
	.word    0x97819781          ; 02159D34
	.word    0x9781A382          ; 02159D38
	.word    0xC1829781          ; 02159D3C
	.word    0x97819781          ; 02159D40
	.word    0xE3829781          ; 02159D44
	.word    0x97819781          ; 02159D48
	.word    0x00009781          ; 02159D4C
	.word    0x97819781          ; 02159D50
	.word    0x97814683          ; 02159D54
	.word    0x97819781          ; 02159D58
	.word    0x97819781          ; 02159D5C
	.word    0x97819781          ; 02159D60
	.word    0x97819781          ; 02159D64
	.word    0x00009781          ; 02159D68
	.word    0x97819781          ; 02159D6C
	.word    0x9781A582          ; 02159D70
	.word    0x97819781          ; 02159D74
	.word    0x97819781          ; 02159D78
	.word    0x97819781          ; 02159D7C
	.word    0x97819781          ; 02159D80
	.word    0x00009781          ; 02159D84
	.word    0x97819781          ; 02159D88
	.word    0x97819781          ; 02159D8C
	.word    0x97819781          ; 02159D90
	.word    0xDB829781          ; 02159D94
	.word    0x97819781          ; 02159D98
	.word    0x97819781          ; 02159D9C
	.word    0x00009781          ; 02159DA0
	.word    0x97819781          ; 02159DA4
	.word    0x9781A782          ; 02159DA8
	.word    0x97819781          ; 02159DAC
	.word    0x97819781          ; 02159DB0
	.word    0xE5829781          ; 02159DB4
	.word    0x97819781          ; 02159DB8
	.word    0x00009781          ; 02159DBC
	.word    0x97819781          ; 02159DC0
	.word    0x97814883          ; 02159DC4
	.word    0x97819781          ; 02159DC8
	.word    0x97819781          ; 02159DCC
	.word    0x87839781          ; 02159DD0
	.word    0x97819781          ; 02159DD4
	.word    0x00009781          ; 02159DD8
	.word    0x97819781          ; 02159DDC
	.word    0x51825082          ; 02159DE0
	.word    0x53825282          ; 02159DE4
	.word    0x55825482          ; 02159DE8
	.word    0x57825682          ; 02159DEC
	.word    0x4F825882          ; 02159DF0
	.word    0x00009781          ; 02159DF4
	.word    0x97819781          ; 02159DF8
	.word    0x8C828B82          ; 02159DFC
	.word    0x8E828D82          ; 02159E00
	.word    0x90828F82          ; 02159E04
	.word    0x92829182          ; 02159E08
	.word    0x94829382          ; 02159E0C
	.word    0x00009781          ; 02159E10
	.word    0x97819781          ; 02159E14
	.word    0x97819781          ; 02159E18
	.word    0x97819781          ; 02159E1C
	.word    0x70839781          ; 02159E20
	.word    0x97819781          ; 02159E24
	.word    0x97819781          ; 02159E28
	.word    0x00009781          ; 02159E2C
	.word    0x97819781          ; 02159E30
	.word    0x48814981          ; 02159E34
	.word    0x41816081          ; 02159E38
	.word    0x45814281          ; 02159E3C
	.word    0xF481A581          ; 02159E40
	.word    0x5B819A81          ; 02159E44
	.word    0x00004081          ; 02159E48
	.word    0x97819781          ; 02159E4C
	.word    0x97819781          ; 02159E50
	.word    0x97819781          ; 02159E54
	.word    0xD8829781          ; 02159E58
	.word    0x97819781          ; 02159E5C
	.word    0x97819781          ; 02159E60
	.word    0x00009781          ; 02159E64
	.word    0x97819781          ; 02159E68
	.word    0x97819781          ; 02159E6C
	.word    0x97819781          ; 02159E70
	.word    0xD5829781          ; 02159E74
	.word    0x97819781          ; 02159E78
	.word    0x97819781          ; 02159E7C
	.word    0x00009781          ; 02159E80
	.word    0x97819781          ; 02159E84
	.word    0x97819781          ; 02159E88
	.word    0x97819781          ; 02159E8C
	.word    0xD2829781          ; 02159E90
	.word    0x97819781          ; 02159E94
	.word    0x97819781          ; 02159E98
	.word    0x00009781          ; 02159E9C
	.word    0x97819781          ; 02159EA0
	.word    0x97819781          ; 02159EA4
	.word    0x97819781          ; 02159EA8
	.word    0xCF829781          ; 02159EAC
	.word    0x97819781          ; 02159EB0
	.word    0x97819781          ; 02159EB4
	.word    0x00009781          ; 02159EB8
	.word    0x97819781          ; 02159EBC
	.word    0x4A834183          ; 02159EC0
	.word    0x5E835483          ; 02159EC4
	.word    0x6E836983          ; 02159EC8
	.word    0x84837D83          ; 02159ECC
	.word    0x8F838983          ; 02159ED0
	.word    0x00009781          ; 02159ED4
	.word    0x97819781          ; 02159ED8
	.word    0x53839781          ; 02159EDC
	.word    0x68835D83          ; 02159EE0
	.word    0x7B839781          ; 02159EE4
	.word    0x97819781          ; 02159EE8
	.word    0x97819781          ; 02159EEC
	.word    0x00009781          ; 02159EF0
	.word    0x97819781          ; 02159EF4
	.word    0x51839781          ; 02159EF8
	.word    0x66835B83          ; 02159EFC
	.word    0x78839781          ; 02159F00
	.word    0x97819781          ; 02159F04
	.word    0x97819781          ; 02159F08
	.word    0x00009781          ; 02159F0C
	.word    0x97819781          ; 02159F10
	.word    0x97819781          ; 02159F14
	.word    0x97819781          ; 02159F18
	.word    0x73839781          ; 02159F1C
	.word    0x97819781          ; 02159F20
	.word    0x97819781          ; 02159F24
	.word    0x00009781          ; 02159F28
	.word    0x97819781          ; 02159F2C
	.word    0xAA829781          ; 02159F30
	.word    0xBE82B482          ; 02159F34
	.word    0xCE829781          ; 02159F38
	.word    0x97819781          ; 02159F3C
	.word    0x97819781          ; 02159F40
	.word    0x00009781          ; 02159F44
	.word    0x97819781          ; 02159F48
	.word    0x97819781          ; 02159F4C
	.word    0x97819781          ; 02159F50
	.word    0x76839781          ; 02159F54
	.word    0x97819781          ; 02159F58
	.word    0x97819781          ; 02159F5C
	.word    0x00009781          ; 02159F60
	.word    0x97819781          ; 02159F64
	.word    0x97814083          ; 02159F68
	.word    0x97819781          ; 02159F6C
	.word    0x97819781          ; 02159F70
	.word    0x83839781          ; 02159F74
	.word    0x8E839781          ; 02159F78
	.word    0x00009781          ; 02159F7C
	.word    0x97819781          ; 02159F80
	.word    0xAC829781          ; 02159F84
	.word    0xC082B682          ; 02159F88
	.word    0xD1829781          ; 02159F8C
	.word    0x97819781          ; 02159F90
	.word    0x97819781          ; 02159F94
	.word    0x00009781          ; 02159F98
	.word    0x97819781          ; 02159F9C
	.word    0xAE829781          ; 02159FA0
	.word    0xC382B882          ; 02159FA4
	.word    0xD4829781          ; 02159FA8
	.word    0x97819781          ; 02159FAC
	.word    0x97819781          ; 02159FB0
	.word    0x00009781          ; 02159FB4
	.word    0x97819781          ; 02159FB8
	.word    0x97819781          ; 02159FBC
	.word    0x97819781          ; 02159FC0
	.word    0x79839781          ; 02159FC4
	.word    0x97819781          ; 02159FC8
	.word    0x97819781          ; 02159FCC
	.word    0x00009781          ; 02159FD0
	.word    0x97819781          ; 02159FD4
	.word    0xB0829781          ; 02159FD8
	.word    0xC582BA82          ; 02159FDC
	.word    0xD7829781          ; 02159FE0
	.word    0x97819781          ; 02159FE4
	.word    0x97819781          ; 02159FE8
	.word    0x00009781          ; 02159FEC
	.word    0x97819781          ; 02159FF0
	.word    0xB2829781          ; 02159FF4
	.word    0xC782BC82          ; 02159FF8
	.word    0xDA829781          ; 02159FFC
	.word    0x97819781          ; 0215A000
	.word    0x97819781          ; 0215A004
	.word    0x00009781          ; 0215A008
	.word    0x97819781          ; 0215A00C
	.word    0x97819781          ; 0215A010
	.word    0x97819781          ; 0215A014
	.word    0x7C839781          ; 0215A018
	.word    0x97819781          ; 0215A01C
	.word    0x97819781          ; 0215A020
	.word    0x00009781          ; 0215A024
	.word    0x97819781          ; 0215A028
	.word    0x48814981          ; 0215A02C
	.word    0x41816081          ; 0215A030
	.word    0x45814281          ; 0215A034
	.word    0xF481A581          ; 0215A038
	.word    0x5B819A81          ; 0215A03C
	.word    0x00004081          ; 0215A040
	.word    0x97819781          ; 0215A044
	.word    0x96829582          ; 0215A048
	.word    0x98829782          ; 0215A04C
	.word    0x9A829982          ; 0215A050
	.word    0x97819781          ; 0215A054
	.word    0x97819781          ; 0215A058
	.word    0x00009781          ; 0215A05C
	.word    0x97819781          ; 0215A060
	.word    0x97814283          ; 0215A064
	.word    0x97819781          ; 0215A068
	.word    0x97819781          ; 0215A06C
	.word    0x97819781          ; 0215A070
	.word    0x97819781          ; 0215A074
	.word    0x00009781          ; 0215A078
	.word    0x97819781          ; 0215A07C
	.word    0x82828182          ; 0215A080
	.word    0x84828382          ; 0215A084
	.word    0x86828582          ; 0215A088
	.word    0x88828782          ; 0215A08C
	.word    0x8A828982          ; 0215A090
	.word    0x00009781          ; 0215A094
	.word    0x97819781          ; 0215A098
	.word    0x4B839781          ; 0215A09C
	.word    0x5F835583          ; 0215A0A0
	.word    0x6F839781          ; 0215A0A4
	.word    0x97819781          ; 0215A0A8
	.word    0x97819781          ; 0215A0AC
	.word    0x00009781          ; 0215A0B0
	.word    0x97819781          ; 0215A0B4
	.word    0x4D839781          ; 0215A0B8
	.word    0x61835783          ; 0215A0BC
	.word    0x72839781          ; 0215A0C0
	.word    0x97819781          ; 0215A0C4
	.word    0x97819781          ; 0215A0C8
	.word    0x00009781          ; 0215A0CC
	.word    0x97819781          ; 0215A0D0
	.word    0xA982A082          ; 0215A0D4
	.word    0xBD82B382          ; 0215A0D8
	.word    0xCD82C882          ; 0215A0DC
	.word    0xE282DC82          ; 0215A0E0
	.word    0xED82E782          ; 0215A0E4
	.word    0x00009781          ; 0215A0E8
	.word    0x97819781          ; 0215A0EC
	.word    0x75827482          ; 0215A0F0
	.word    0x77827682          ; 0215A0F4
	.word    0x79827882          ; 0215A0F8
	.word    0x97819781          ; 0215A0FC
	.word    0x97819781          ; 0215A100
	.word    0x00009781          ; 0215A104
	.word    0x97819781          ; 0215A108
	.word    0x6B826A82          ; 0215A10C
	.word    0x6D826C82          ; 0215A110
	.word    0x6F826E82          ; 0215A114
	.word    0x71827082          ; 0215A118
	.word    0x73827282          ; 0215A11C
	.word    0x00009781          ; 0215A120
	.word    0x97819781          ; 0215A124
	.word    0x61826082          ; 0215A128
	.word    0x63826282          ; 0215A12C
	.word    0x65826482          ; 0215A130
	.word    0x67826682          ; 0215A134
	.word    0x69826882          ; 0215A138
	.word    0x00009781          ; 0215A13C
	.word    0x97819781          ; 0215A140
	.word    0x51825082          ; 0215A144
	.word    0x53825282          ; 0215A148
	.word    0x55825482          ; 0215A14C
	.word    0x57825682          ; 0215A150
	.word    0x4F825882          ; 0215A154
	.word    0x00009781          ; 0215A158
	.word    0x97819781          ; 0215A15C
	.word    0x4F839483          ; 0215A160
	.word    0x64835983          ; 0215A164
	.word    0x75839781          ; 0215A168
	.word    0x97819781          ; 0215A16C
	.word    0x97819781          ; 0215A170
	.word    0x00009781          ; 0215A174
	.word    0x97819781          ; 0215A178
	.word    0x52834983          ; 0215A17C
	.word    0x67835C83          ; 0215A180
	.word    0x7A836D83          ; 0215A184
	.hword   0x8283              ; 0215A188
.loc_0215A18A:
	ldrh     r3, [r0, #4]             ; 0215A18A 8388


Sub_0215A18C::
; Leaf function (calls nothing)
; thumb at 0x0215A18C, 0xF0 bytes
; called from 1 known site(s)
	.thumb
	ldrh     r3, [r0, #0x2c]          ; 0215A18C 838d
	ldrh     r1, [r0, r6]             ; 0215A18E 815b
	lsls     r1, r0                   ; 0215A190 8140
	movs     r0, r0                   ; 0215A192 0000
	str      r7, [sp, #0x204]         ; 0215A194 8197
	str      r7, [sp, #0x204]         ; 0215A196 8197
	.word    0x50834783          ; 0215A198
	.word    0x65835A83          ; 0215A19C
	.word    0x77836C83          ; 0215A1A0
	.word    0x97818183          ; 0215A1A4
	.word    0x97818C83          ; 0215A1A8
	.word    0x00009781          ; 0215A1AC
	.word    0x97819781          ; 0215A1B0
	.word    0x4E834583          ; 0215A1B4
	.word    0x63835883          ; 0215A1B8
	.word    0x74836B83          ; 0215A1BC
	.word    0x86838083          ; 0215A1C0
	.word    0x93838B83          ; 0215A1C4
	.word    0x00009781          ; 0215A1C8
	.word    0x97819781          ; 0215A1CC
	.word    0x4C834383          ; 0215A1D0
	.word    0x60835683          ; 0215A1D4
	.word    0x71836A83          ; 0215A1D8
	.word    0x97817E83          ; 0215A1DC
	.word    0x92838A83          ; 0215A1E0
	.word    0x00009781          ; 0215A1E4
	.word    0x97819781          ; 0215A1E8
	.word    0x97819F82          ; 0215A1EC
	.word    0x97819781          ; 0215A1F0
	.word    0x97819781          ; 0215A1F4
	.word    0xE1829781          ; 0215A1F8
	.word    0xEC829781          ; 0215A1FC
	.word    0x00009781          ; 0215A200
	.word    0x97819781          ; 0215A204
	.word    0x97814483          ; 0215A208
	.word    0x62839781          ; 0215A20C
	.word    0x97819781          ; 0215A210
	.word    0x85839781          ; 0215A214
	.word    0x97819781          ; 0215A218
	.word    0x00009781          ; 0215A21C
	.word    0x97819781          ; 0215A220
	.word    0xB182A882          ; 0215A224
	.word    0xC682BB82          ; 0215A228
	.word    0xD982CC82          ; 0215A22C
	.word    0xE682E082          ; 0215A230
	.word    0x5B81EB82          ; 0215A234
	.word    0x00004081          ; 0215A238
	.word    0x97819781          ; 0215A23C
	.word    0xAF82A682          ; 0215A240
	.word    0xC482B982          ; 0215A244
	.word    0xD682CB82          ; 0215A248
	.word    0x9781DF82          ; 0215A24C
	.word    0x9781EA82          ; 0215A250
	.word    0x00009781          ; 0215A254
	.word    0x97819781          ; 0215A258
	.word    0xAD82A482          ; 0215A25C
	.word    0xC282B782          ; 0215A260
	.word    0xD382CA82          ; 0215A264
	.word    0xE482DE82          ; 0215A268
	.word    0xF182E982          ; 0215A26C
	.word    0x00009781          ; 0215A270
	.word    0x97819781          ; 0215A274
	.word    0xAB82A282          ; 0215A278


Sub_0215A27C::
; General logic (not yet identified)
; thumb at 0x0215A27C, 0x208 bytes
; calls: Sub_0215A18C
; called from 0 known site(s)
	.thumb
	push     {r1, r7, lr}             ; 0215A27C 82b5
	ittt     hi                       ; 0215A27E 82bf
	ldm      r1, {r1, r7}             ; 0215A280 82c9
	beq      .loc_0215A18A            ; 0215A282 82d0
	ble      Sub_0215A18C             ; 0215A284 82dd
	str      r7, [sp, #0x204]         ; 0215A286 8197
	.word    0xF082E882          ; 0215A288
	.word    0x00009781          ; 0215A28C
	.word    0x02159C8C          ; 0215A290
	.word    0x02159C50          ; 0215A294
	.word    0x02159CC8          ; 0215A298
	.word    0x02159CA0          ; 0215A29C
	.word    0x02159CF0          ; 0215A2A0
	.word    0x02159CB4          ; 0215A2A4
	.word    0x02159CC8          ; 0215A2A8
	.word    0x02159CA0          ; 0215A2AC
	.word    0x02159CDC          ; 0215A2B0
	.word    0x02159C64          ; 0215A2B4
	.word    0x02159CC8          ; 0215A2B8
	.word    0x02159CA0          ; 0215A2BC
	.word    0x02159C78          ; 0215A2C0
	.word    0x02159D04          ; 0215A2C4
	.word    0x02159CC8          ; 0215A2C8
	.word    0x02159CA0          ; 0215A2CC
	; func pointer -> Sub_020B7154
	.word    0x020B7154          ; 0215A2D0
	.word    0x020B7358          ; 0215A2D4
	; func pointer -> Sub_020B7364
	.word    0x020B7364          ; 0215A2D8
	.word    0x00005182          ; 0215A2DC
	.word    0x00005382          ; 0215A2E0
	.word    0x00004F82          ; 0215A2E4
	.word    0x00005082          ; 0215A2E8
	.word    0x00005282          ; 0215A2EC
	.word    0x00009882          ; 0215A2F0
	.word    0x00004881          ; 0215A2F4
	.word    0x00004481          ; 0215A2F8
	.word    0x00004681          ; 0215A2FC
	.word    0x00005E81          ; 0215A300
	.word    0x00009381          ; 0215A304
	.word    0x00007C81          ; 0215A308
	.word    0x00007B81          ; 0215A30C
	.word    0x00005882          ; 0215A310
	.word    0x00005782          ; 0215A314
	.word    0x00005682          ; 0215A318
	.word    0x00005582          ; 0215A31C
	.word    0x00005482          ; 0215A320
	.word    0x0215A2E4          ; 0215A324
	.word    0x0215A2E8          ; 0215A328
	.word    0x0215A2DC          ; 0215A32C
	.word    0x0215A2EC          ; 0215A330
	.word    0x0215A2E0          ; 0215A334
	.word    0x0215A320          ; 0215A338
	.word    0x0215A31C          ; 0215A33C
	.word    0x0215A318          ; 0215A340
	.word    0x0215A314          ; 0215A344
	.word    0x0215A310          ; 0215A348
	.word    0x0215A30C          ; 0215A34C
	.word    0x0215A308          ; 0215A350
	.word    0x0215A304          ; 0215A354
	.word    0x0215A300          ; 0215A358
	.word    0x0215A2FC          ; 0215A35C
	.word    0x0215A2F8          ; 0215A360
	.word    0x0215A2F4          ; 0215A364
	.word    0x0215A2F0          ; 0215A368
	.word    0x77826482          ; 0215A36C
	.word    0x00006F82          ; 0215A370
	.word    0x00643425          ; 0215A374
	.word    0x2F643425          ; 0215A378
	.word    0x00643425          ; 0215A37C
	; func pointer -> Sub_020B9394
	.word    0x020B9394          ; 0215A380
	; func pointer -> Sub_020B950C
	.word    0x020B950C          ; 0215A384
	.word    0x020B9528          ; 0215A388
	; func pointer -> Sub_020C12B0
	.word    0x020C12B0          ; 0215A38C
	; func pointer -> Sub_020C2474
	.word    0x020C2474          ; 0215A390
	; func pointer -> Sub_020C12B0
	.word    0x020C12B0          ; 0215A394
	; func pointer -> Sub_020C2474
	.word    0x020C2474          ; 0215A398
	; func pointer -> Sub_020C12B0
	.word    0x020C12B0          ; 0215A39C
	; func pointer -> Sub_020BC554
	.word    0x020BC554          ; 0215A3A0
	; func pointer -> Sub_020BFA10
	.word    0x020BFA10          ; 0215A3A4
	; func pointer -> Sub_020C04F8
	.word    0x020C04F8          ; 0215A3A8
	; func pointer -> Sub_020BD15C
	.word    0x020BD15C          ; 0215A3AC
	; func pointer -> Sub_020BDACC
	.word    0x020BDACC          ; 0215A3B0
	; func pointer -> Sub_020BD15C
	.word    0x020BD15C          ; 0215A3B4
	; func pointer -> Sub_020BDACC
	.word    0x020BDACC          ; 0215A3B8
	; func pointer -> Sub_020BBE9C
	.word    0x020BBE9C          ; 0215A3BC
	; func pointer -> Sub_020BC554
	.word    0x020BC554          ; 0215A3C0
	; func pointer -> Sub_020C8DC8
	.word    0x020C8DC8          ; 0215A3C4
	; func pointer -> Sub_020C96F4
	.word    0x020C96F4          ; 0215A3C8
	; func pointer -> Sub_020C8DC8
	.word    0x020C8DC8          ; 0215A3CC
	; func pointer -> Sub_020C96F4
	.word    0x020C96F4          ; 0215A3D0
	; func pointer -> Sub_020BEB50
	.word    0x020BEB50          ; 0215A3D4
	; func pointer -> Sub_020BF18C
	.word    0x020BF18C          ; 0215A3D8
	; func pointer -> Sub_020C5788
	.word    0x020C5788          ; 0215A3DC
	; func pointer -> Sub_020C5E30
	.word    0x020C5E30          ; 0215A3E0
	; func pointer -> Sub_020D31E8
	.word    0x020D31E8          ; 0215A3E4
	; func pointer -> Sub_020D3264
	.word    0x020D3264          ; 0215A3E8
	; func pointer -> Sub_020D3824
	.word    0x020D3824          ; 0215A3EC
	; func pointer -> Sub_020D3E3C
	.word    0x020D3E3C          ; 0215A3F0
	; func pointer -> Sub_020D4728
	.word    0x020D4728          ; 0215A3F4
	; func pointer -> Sub_020D4E08
	.word    0x020D4E08          ; 0215A3F8
	; func pointer -> Sub_020D4728
	.word    0x020D4728          ; 0215A3FC
	; func pointer -> Sub_020D4E08
	.word    0x020D4E08          ; 0215A400
	; func pointer -> Sub_020D01B0
	.word    0x020D01B0          ; 0215A404
	; func pointer -> Sub_020D0980
	.word    0x020D0980          ; 0215A408
	; func pointer -> Sub_020D1990
	.word    0x020D1990          ; 0215A40C
	; func pointer -> Sub_020D25A8
	.word    0x020D25A8          ; 0215A410
	; func pointer -> Sub_020D1990
	.word    0x020D1990          ; 0215A414
	; func pointer -> Sub_020D25A8
	.word    0x020D25A8          ; 0215A418
	; func pointer -> Sub_020D1014
	.word    0x020D1014          ; 0215A41C
	; func pointer -> Sub_020D1420
	.word    0x020D1420          ; 0215A420
	; func pointer -> Sub_020CF874
	.word    0x020CF874          ; 0215A424
	; func pointer -> Sub_020CFCAC
	.word    0x020CFCAC          ; 0215A428
	; func pointer -> Sub_020CF874
	.word    0x020CF874          ; 0215A42C
	; func pointer -> Sub_020D54F8
	.word    0x020D54F8          ; 0215A430
	; func pointer -> Sub_020D74DC
	.word    0x020D74DC          ; 0215A434
	; func pointer -> Sub_020D86F0
	.word    0x020D86F0          ; 0215A438
	; func pointer -> Sub_020DBA70
	.word    0x020DBA70          ; 0215A43C
	; func pointer -> Sub_020DBE10
	.word    0x020DBE10          ; 0215A440
	; func pointer -> Sub_020DBA70
	.word    0x020DBA70          ; 0215A444
	; func pointer -> Sub_020DAD98
	.word    0x020DAD98          ; 0215A448
	; func pointer -> Sub_020D64E0
	.word    0x020D64E0          ; 0215A44C
	; func pointer -> Sub_020D6CA0
	.word    0x020D6CA0          ; 0215A450
	; func pointer -> Sub_020D64E0
	.word    0x020D64E0          ; 0215A454
	; func pointer -> Sub_020DB248
	.word    0x020DB248          ; 0215A458
	; func pointer -> Sub_020D9E7C
	.word    0x020D9E7C          ; 0215A45C
	; func pointer -> Sub_020DA2A0
	.word    0x020DA2A0          ; 0215A460
	; func pointer -> Sub_020D92B8
	.word    0x020D92B8          ; 0215A464
	; func pointer -> Sub_020D9898
	.word    0x020D9898          ; 0215A468
	; func pointer -> Sub_020BD15C
	.word    0x020BD15C          ; 0215A46C
	; func pointer -> Sub_020E1028
	.word    0x020E1028          ; 0215A470
	; func pointer -> Sub_020E4850
	.word    0x020E4850          ; 0215A474
	; func pointer -> Sub_020E531C
	.word    0x020E531C          ; 0215A478
	; func pointer -> Sub_020D3824
	.word    0x020D3824          ; 0215A47C
	; func pointer -> Sub_020C2474
	.word    0x020C2474          ; 0215A480


Sub_0215A484::
; Leaf function (calls nothing)
; thumb at 0x0215A484, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A484 4cb5
	lsls     r3, r1, #8               ; 0215A486 0b02
	adds     r0, #0x48                ; 0215A488 4830
	lsls     r5, r1, #8               ; 0215A48A 0d02


Sub_0215A48C::
; Leaf function (calls nothing)
; thumb at 0x0215A48C, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A48C 4cb5
	lsls     r3, r1, #8               ; 0215A48E 0b02
	adds     r1, #4                   ; 0215A490 0431
	lsls     r5, r1, #8               ; 0215A492 0d02


Sub_0215A494::
; Leaf function (calls nothing)
; thumb at 0x0215A494, 0xA4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A494 4cb5
	lsls     r3, r1, #8               ; 0215A496 0b02
	adds     r1, #4                   ; 0215A498 0431
	lsls     r5, r1, #8               ; 0215A49A 0d02
	adds     r0, r2, r6               ; 0215A49C 9019
	lsls     r5, r1, #8               ; 0215A49E 0d02
	strh     r4, [r3, r4]             ; 0215A4A0 1c53
	lsls     r6, r1, #8               ; 0215A4A2 0e02
	asrs     r0, r6, #0xa             ; 0215A4A4 b012
	lsls     r4, r1, #8               ; 0215A4A6 0c02
	movs     r4, #0x74                ; 0215A4A8 7424
	lsls     r4, r1, #8               ; 0215A4AA 0c02
	; func pointer -> Sub_020BFA10
	.word    0x020BFA10          ; 0215A4AC
	; func pointer -> Sub_020C04F8
	.word    0x020C04F8          ; 0215A4B0
	; func pointer -> Sub_020C12B0
	.word    0x020C12B0          ; 0215A4B4
	; func pointer -> Sub_020FE1FC
	.word    0x020FE1FC          ; 0215A4B8
	; func pointer -> Sub_020BFA10
	.word    0x020BFA10          ; 0215A4BC
	; func pointer -> Sub_020C04F8
	.word    0x020C04F8          ; 0215A4C0
	; func pointer -> Sub_020C12B0
	.word    0x020C12B0          ; 0215A4C4
	; func pointer -> Sub_020FF2D4
	.word    0x020FF2D4          ; 0215A4C8
	; func pointer -> Sub_020BFA10
	.word    0x020BFA10          ; 0215A4CC
	; func pointer -> Sub_020C04F8
	.word    0x020C04F8          ; 0215A4D0
	; func pointer -> Sub_020C12B0
	.word    0x020C12B0          ; 0215A4D4
	; func pointer -> Sub_020FF2D4
	.word    0x020FF2D4          ; 0215A4D8
	; func pointer -> Sub_020BFA10
	.word    0x020BFA10          ; 0215A4DC
	; func pointer -> Sub_020C04F8
	.word    0x020C04F8          ; 0215A4E0
	; func pointer -> Sub_02100000
	.word    0x02100000          ; 0215A4E4
	; func pointer -> Sub_02100768
	.word    0x02100768          ; 0215A4E8
	; func pointer -> Sub_020C12B0
	.word    0x020C12B0          ; 0215A4EC
	; func pointer -> Sub_020FE1FC
	.word    0x020FE1FC          ; 0215A4F0
	; func pointer -> Sub_020BFA10
	.word    0x020BFA10          ; 0215A4F4
	; func pointer -> Sub_020C04F8
	.word    0x020C04F8          ; 0215A4F8
	; func pointer -> Sub_020C12B0
	.word    0x020C12B0          ; 0215A4FC
	; func pointer -> Sub_020FF2D4
	.word    0x020FF2D4          ; 0215A500
	; func pointer -> Sub_020BFA10
	.word    0x020BFA10          ; 0215A504
	; func pointer -> Sub_020C04F8
	.word    0x020C04F8          ; 0215A508
	; func pointer -> Sub_0210382C
	.word    0x0210382C          ; 0215A50C
	; func pointer -> Sub_02103964
	.word    0x02103964          ; 0215A510
	; func pointer -> Sub_0210382C
	.word    0x0210382C          ; 0215A514
	; func pointer -> Sub_02103964
	.word    0x02103964          ; 0215A518
	; func pointer -> Sub_0210382C
	.word    0x0210382C          ; 0215A51C
	; func pointer -> Sub_02103964
	.word    0x02103964          ; 0215A520
	; func pointer -> Sub_020D64E0
	.word    0x020D64E0          ; 0215A524
	; func pointer -> Sub_020D6CA0
	.word    0x020D6CA0          ; 0215A528
	; func pointer -> Sub_020D64E0
	.word    0x020D64E0          ; 0215A52C
	; func pointer -> Sub_020DB248
	.word    0x020DB248          ; 0215A530
	; func pointer -> Sub_02104428
	.word    0x02104428          ; 0215A534


Sub_0215A538::
; Leaf function (calls nothing)
; thumb at 0x0215A538, 0x18 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A538 4cb5
	lsls     r3, r1, #8               ; 0215A53A 0b02
	asrs     r0, r6, #0xa             ; 0215A53C b012
	lsls     r4, r1, #8               ; 0215A53E 0c02
	b        .loc_0215A93C            ; 0215A540 fce1
	.hword   0x020F              ; 0215A542
	; func pointer -> Sub_020BFA10
	.word    0x020BFA10          ; 0215A544
	; func pointer -> Sub_020C04F8
	.word    0x020C04F8          ; 0215A548
	.word    0x020C18B0          ; 0215A54C


Sub_0215A550::
; General logic (not yet identified)
; thumb at 0x0215A550, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A550 4cb5
	lsls     r3, r1, #8               ; 0215A552 0b02


Sub_0215A554::
; General logic (not yet identified)
; thumb at 0x0215A554, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A554 4cb5
	lsls     r3, r1, #8               ; 0215A556 0b02


Sub_0215A558::
; General logic (not yet identified)
; thumb at 0x0215A558, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A558 4cb5
	lsls     r3, r1, #8               ; 0215A55A 0b02


Sub_0215A55C::
; General logic (not yet identified)
; thumb at 0x0215A55C, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A55C 4cb5
	lsls     r3, r1, #8               ; 0215A55E 0b02


Sub_0215A560::
; General logic (not yet identified)
; thumb at 0x0215A560, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A560 4cb5
	lsls     r3, r1, #8               ; 0215A562 0b02


Sub_0215A564::
; General logic (not yet identified)
; thumb at 0x0215A564, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A564 4cb5
	lsls     r3, r1, #8               ; 0215A566 0b02


Sub_0215A568::
; Leaf function (calls nothing)
; thumb at 0x0215A568, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A568 4cb5
	lsls     r3, r1, #8               ; 0215A56A 0b02
	bmi      Sub_0215A5C0             ; 0215A56C 28d4
	lsls     r3, r1, #8               ; 0215A56E 0b02


Sub_0215A570::
; Leaf function (calls nothing)
; thumb at 0x0215A570, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A570 4cb5
	lsls     r3, r1, #8               ; 0215A572 0b02
	bmi      Sub_0215A5C8             ; 0215A574 28d4
	lsls     r3, r1, #8               ; 0215A576 0b02


Sub_0215A578::
; Leaf function (calls nothing)
; thumb at 0x0215A578, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A578 4cb5
	lsls     r3, r1, #8               ; 0215A57A 0b02
	stm      r0!, {r2, r4, r6, r7}    ; 0215A57C d4c0
	lsls     r3, r1, #8               ; 0215A57E 0b02


Sub_0215A580::
; Leaf function (calls nothing)
; thumb at 0x0215A580, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A580 4cb5
	lsls     r3, r1, #8               ; 0215A582 0b02
	str      r1, [sp, #0x70]          ; 0215A584 1c91
	lsls     r4, r1, #8               ; 0215A586 0c02


Sub_0215A588::
; Leaf function (calls nothing)
; thumb at 0x0215A588, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A588 4cb5
	lsls     r3, r1, #8               ; 0215A58A 0b02
	str      r1, [sp, #0x70]          ; 0215A58C 1c91
	lsls     r4, r1, #8               ; 0215A58E 0c02


Sub_0215A590::
; General logic (not yet identified)
; thumb at 0x0215A590, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A590 4cb5
	lsls     r3, r1, #8               ; 0215A592 0b02
	cdp      p2, #1, c0, c4, c11, #0  ; 0215A594 14ee0b02


Sub_0215A598::
; General logic (not yet identified)
; thumb at 0x0215A598, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A598 4cb5
	lsls     r3, r1, #8               ; 0215A59A 0b02


Sub_0215A59C::
; General logic (not yet identified)
; thumb at 0x0215A59C, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A59C 4cb5
	lsls     r3, r1, #8               ; 0215A59E 0b02


Sub_0215A5A0::
; General logic (not yet identified)
; thumb at 0x0215A5A0, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5A0 4cb5
	lsls     r3, r1, #8               ; 0215A5A2 0b02


Sub_0215A5A4::
; General logic (not yet identified)
; thumb at 0x0215A5A4, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5A4 4cb5
	lsls     r3, r1, #8               ; 0215A5A6 0b02


Sub_0215A5A8::
; Leaf function (calls nothing)
; thumb at 0x0215A5A8, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5A8 4cb5
	lsls     r3, r1, #8               ; 0215A5AA 0b02
	subs     r2, #0x68                ; 0215A5AC 683a
	lsls     r5, r1, #8               ; 0215A5AE 0d02


Sub_0215A5B0::
; Leaf function (calls nothing)
; thumb at 0x0215A5B0, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5B0 4cb5
	lsls     r3, r1, #8               ; 0215A5B2 0b02
	; func pointer
	ldr      r1, [pc, #0x3f0]         ; 0215A5B4 fc49
	lsls     r5, r1, #8               ; 0215A5B6 0d02


Sub_0215A5B8::
; Leaf function (calls nothing)
; thumb at 0x0215A5B8, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5B8 4cb5
	lsls     r3, r1, #8               ; 0215A5BA 0b02
	; func pointer
	ldr      r1, [pc, #0x3f0]         ; 0215A5BC fc49
	lsls     r5, r1, #8               ; 0215A5BE 0d02


Sub_0215A5C0::
; Leaf function (calls nothing)
; thumb at 0x0215A5C0, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5C0 4cb5
	lsls     r3, r1, #8               ; 0215A5C2 0b02
	lsls     r4, r1, #0x11            ; 0215A5C4 4c04
	lsls     r5, r1, #8               ; 0215A5C6 0d02


Sub_0215A5C8::
; Leaf function (calls nothing)
; thumb at 0x0215A5C8, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5C8 4cb5
	lsls     r3, r1, #8               ; 0215A5CA 0b02
	movs     r5, #0x78                ; 0215A5CC 7825
	lsls     r5, r1, #8               ; 0215A5CE 0d02


Sub_0215A5D0::
; Leaf function (calls nothing)
; thumb at 0x0215A5D0, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5D0 4cb5
	lsls     r3, r1, #8               ; 0215A5D2 0b02
	movs     r5, #0x78                ; 0215A5D4 7825
	lsls     r5, r1, #8               ; 0215A5D6 0d02


Sub_0215A5D8::
; Leaf function (calls nothing)
; thumb at 0x0215A5D8, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5D8 4cb5
	lsls     r3, r1, #8               ; 0215A5DA 0b02
	asrs     r4, r7, #8               ; 0215A5DC 3c12
	lsls     r5, r1, #8               ; 0215A5DE 0d02


Sub_0215A5E0::
; General logic (not yet identified)
; thumb at 0x0215A5E0, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5E0 4cb5
	lsls     r3, r1, #8               ; 0215A5E2 0b02


Sub_0215A5E4::
; General logic (not yet identified)
; thumb at 0x0215A5E4, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5E4 4cb5
	lsls     r3, r1, #8               ; 0215A5E6 0b02


Sub_0215A5E8::
; General logic (not yet identified)
; thumb at 0x0215A5E8, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5E8 4cb5
	lsls     r3, r1, #8               ; 0215A5EA 0b02


Sub_0215A5EC::
; General logic (not yet identified)
; thumb at 0x0215A5EC, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5EC 4cb5
	lsls     r3, r1, #8               ; 0215A5EE 0b02


Sub_0215A5F0::
; Leaf function (calls nothing)
; thumb at 0x0215A5F0, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5F0 4cb5
	lsls     r3, r1, #8               ; 0215A5F2 0b02
	strb     r0, [r1, #0x1d]          ; 0215A5F4 4877
	lsls     r5, r1, #8               ; 0215A5F6 0d02


Sub_0215A5F8::
; General logic (not yet identified)
; thumb at 0x0215A5F8, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5F8 4cb5
	lsls     r3, r1, #8               ; 0215A5FA 0b02


Sub_0215A5FC::
; General logic (not yet identified)
; thumb at 0x0215A5FC, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A5FC 4cb5
	lsls     r3, r1, #8               ; 0215A5FE 0b02


Sub_0215A600::
; General logic (not yet identified)
; thumb at 0x0215A600, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A600 4cb5
	lsls     r3, r1, #8               ; 0215A602 0b02


Sub_0215A604::
; General logic (not yet identified)
; thumb at 0x0215A604, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A604 4cb5
	lsls     r3, r1, #8               ; 0215A606 0b02


Sub_0215A608::
; Leaf function (calls nothing)
; thumb at 0x0215A608, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A608 4cb5
	lsls     r3, r1, #8               ; 0215A60A 0b02
	str      r0, [r5, #0x74]          ; 0215A60C 6867
	lsls     r5, r1, #8               ; 0215A60E 0d02


Sub_0215A610::
; Leaf function (calls nothing)
; thumb at 0x0215A610, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A610 4cb5
	lsls     r3, r1, #8               ; 0215A612 0b02
	str      r0, [r5, #0x74]          ; 0215A614 6867
	lsls     r5, r1, #8               ; 0215A616 0d02


Sub_0215A618::
; Leaf function (calls nothing)
; thumb at 0x0215A618, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A618 4cb5
	lsls     r3, r1, #8               ; 0215A61A 0b02
	ldr      r7, [sp, #0x3e0]         ; 0215A61C f89f
	lsls     r5, r1, #8               ; 0215A61E 0d02


Sub_0215A620::
; Leaf function (calls nothing)
; thumb at 0x0215A620, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A620 4cb5
	lsls     r3, r1, #8               ; 0215A622 0b02
	str      r5, [sp, #0x90]          ; 0215A624 2495
	lsls     r5, r1, #8               ; 0215A626 0d02


Sub_0215A628::
; Leaf function (calls nothing)
; thumb at 0x0215A628, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A628 4cb5
	lsls     r3, r1, #8               ; 0215A62A 0b02
	bmi      Sub_0215A680             ; 0215A62C 28d4
	lsls     r3, r1, #8               ; 0215A62E 0b02


Sub_0215A630::
; Leaf function (calls nothing)
; thumb at 0x0215A630, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A630 4cb5
	lsls     r3, r1, #8               ; 0215A632 0b02
	; func pointer
	ldr      r1, [pc, #0x190]         ; 0215A634 6449
	lsls     r6, r1, #8               ; 0215A636 0e02


Sub_0215A638::
; Leaf function (calls nothing)
; thumb at 0x0215A638, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A638 4cb5
	lsls     r3, r1, #8               ; 0215A63A 0b02
	subs     r2, #0x68                ; 0215A63C 683a
	lsls     r5, r1, #8               ; 0215A63E 0d02


Sub_0215A640::
; General logic (not yet identified)
; thumb at 0x0215A640, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A640 4cb5
	lsls     r3, r1, #8               ; 0215A642 0b02


Sub_0215A644::
; General logic (not yet identified)
; thumb at 0x0215A644, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A644 4cb5
	lsls     r3, r1, #8               ; 0215A646 0b02


Sub_0215A648::
; General logic (not yet identified)
; thumb at 0x0215A648, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A648 4cb5
	lsls     r3, r1, #8               ; 0215A64A 0b02


Sub_0215A64C::
; General logic (not yet identified)
; thumb at 0x0215A64C, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A64C 4cb5
	lsls     r3, r1, #8               ; 0215A64E 0b02


Sub_0215A650::
; General logic (not yet identified)
; thumb at 0x0215A650, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A650 4cb5
	lsls     r3, r1, #8               ; 0215A652 0b02


Sub_0215A654::
; General logic (not yet identified)
; thumb at 0x0215A654, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A654 4cb5
	lsls     r3, r1, #8               ; 0215A656 0b02


Sub_0215A658::
; Leaf function (calls nothing)
; thumb at 0x0215A658, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A658 4cb5
	lsls     r3, r1, #8               ; 0215A65A 0b02
	movs     r5, #0x78                ; 0215A65C 7825
	lsls     r5, r1, #8               ; 0215A65E 0d02


Sub_0215A660::
; Leaf function (calls nothing)
; thumb at 0x0215A660, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A660 4cb5
	lsls     r3, r1, #8               ; 0215A662 0b02
	adds     r0, r6, r2               ; 0215A664 b018
	lsls     r4, r1, #8               ; 0215A666 0c02


Sub_0215A668::
; General logic (not yet identified)
; thumb at 0x0215A668, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A668 4cb5
	lsls     r3, r1, #8               ; 0215A66A 0b02


Sub_0215A66C::
; General logic (not yet identified)
; thumb at 0x0215A66C, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A66C 4cb5
	lsls     r3, r1, #8               ; 0215A66E 0b02


Sub_0215A670::
; Leaf function (calls nothing)
; thumb at 0x0215A670, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A670 4cb5
	lsls     r3, r1, #8               ; 0215A672 0b02
	adds     r0, r6, r2               ; 0215A674 b018
	lsls     r4, r1, #8               ; 0215A676 0c02


Sub_0215A678::
; Leaf function (calls nothing)
; thumb at 0x0215A678, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A678 4cb5
	lsls     r3, r1, #8               ; 0215A67A 0b02
	lsls     r0, r6, #0x12            ; 0215A67C b004
	lsls     r4, r1, #8               ; 0215A67E 0c02


Sub_0215A680::
; Leaf function (calls nothing)
; thumb at 0x0215A680, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A680 4cb5
	lsls     r3, r1, #8               ; 0215A682 0b02
	adds     r0, r6, r2               ; 0215A684 b018
	lsls     r4, r1, #8               ; 0215A686 0c02


Sub_0215A688::
; Leaf function (calls nothing)
; thumb at 0x0215A688, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A688 4cb5
	lsls     r3, r1, #8               ; 0215A68A 0b02
	lsls     r0, r6, #0x12            ; 0215A68C b004
	lsls     r4, r1, #8               ; 0215A68E 0c02


Sub_0215A690::
; Leaf function (calls nothing)
; thumb at 0x0215A690, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A690 4cb5
	lsls     r3, r1, #8               ; 0215A692 0b02
	adds     r0, r6, r2               ; 0215A694 b018
	lsls     r4, r1, #8               ; 0215A696 0c02


Sub_0215A698::
; Leaf function (calls nothing)
; thumb at 0x0215A698, 0x8 bytes
; called from 1 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A698 4cb5
	lsls     r3, r1, #8               ; 0215A69A 0b02
	lsls     r0, r6, #0x12            ; 0215A69C b004
	lsls     r4, r1, #8               ; 0215A69E 0c02


Sub_0215A6A0::
; General logic (not yet identified)
; thumb at 0x0215A6A0, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6A0 4cb5
	lsls     r3, r1, #8               ; 0215A6A2 0b02


Sub_0215A6A4::
; General logic (not yet identified)
; thumb at 0x0215A6A4, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6A4 4cb5
	lsls     r3, r1, #8               ; 0215A6A6 0b02


Sub_0215A6A8::
; Leaf function (calls nothing)
; thumb at 0x0215A6A8, 0x8 bytes
; called from 1 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6A8 4cb5
	lsls     r3, r1, #8               ; 0215A6AA 0b02
	adds     r0, r6, r2               ; 0215A6AC b018
	lsls     r4, r1, #8               ; 0215A6AE 0c02


Sub_0215A6B0::
; General logic (not yet identified)
; thumb at 0x0215A6B0, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6B0 4cb5
	lsls     r3, r1, #8               ; 0215A6B2 0b02


Sub_0215A6B4::
; General logic (not yet identified)
; thumb at 0x0215A6B4, 0x4 bytes
; called from 1 known site(s)
	.thumb
	lsls     r0, r6, #0x12            ; 0215A6B4 b004
	lsls     r4, r1, #8               ; 0215A6B6 0c02


Sub_0215A6B8::
; Leaf function (calls nothing)
; thumb at 0x0215A6B8, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6B8 4cb5
	lsls     r3, r1, #8               ; 0215A6BA 0b02
	adds     r0, r6, r2               ; 0215A6BC b018
	lsls     r4, r1, #8               ; 0215A6BE 0c02


Sub_0215A6C0::
; General logic (not yet identified)
; thumb at 0x0215A6C0, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6C0 4cb5
	lsls     r3, r1, #8               ; 0215A6C2 0b02


Sub_0215A6C4::
; General logic (not yet identified)
; thumb at 0x0215A6C4, 0x4 bytes
; called from 1 known site(s)
	.thumb
	lsls     r0, r6, #0x12            ; 0215A6C4 b004
	lsls     r4, r1, #8               ; 0215A6C6 0c02


Sub_0215A6C8::
; General logic (not yet identified)
; thumb at 0x0215A6C8, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6C8 4cb5
	lsls     r3, r1, #8               ; 0215A6CA 0b02


Sub_0215A6CC::
; General logic (not yet identified)
; thumb at 0x0215A6CC, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6CC 4cb5
	lsls     r3, r1, #8               ; 0215A6CE 0b02


Sub_0215A6D0::
; General logic (not yet identified)
; thumb at 0x0215A6D0, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6D0 4cb5
	lsls     r3, r1, #8               ; 0215A6D2 0b02


Sub_0215A6D4::
; General logic (not yet identified)
; thumb at 0x0215A6D4, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6D4 4cb5
	lsls     r3, r1, #8               ; 0215A6D6 0b02


Sub_0215A6D8::
; General logic (not yet identified)
; thumb at 0x0215A6D8, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6D8 4cb5
	lsls     r3, r1, #8               ; 0215A6DA 0b02


Sub_0215A6DC::
; General logic (not yet identified)
; thumb at 0x0215A6DC, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6DC 4cb5
	lsls     r3, r1, #8               ; 0215A6DE 0b02


Sub_0215A6E0::
; Leaf function (calls nothing)
; thumb at 0x0215A6E0, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6E0 4cb5
	lsls     r3, r1, #8               ; 0215A6E2 0b02
	str      r0, [r5, #0x74]          ; 0215A6E4 6867
	lsls     r5, r1, #8               ; 0215A6E6 0d02


Sub_0215A6E8::
; Leaf function (calls nothing)
; thumb at 0x0215A6E8, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6E8 4cb5
	lsls     r3, r1, #8               ; 0215A6EA 0b02
	str      r0, [r5, #0x74]          ; 0215A6EC 6867
	lsls     r5, r1, #8               ; 0215A6EE 0d02


Sub_0215A6F0::
; Leaf function (calls nothing)
; thumb at 0x0215A6F0, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6F0 4cb5
	lsls     r3, r1, #8               ; 0215A6F2 0b02
	; func pointer
	ldr      r1, [pc, #0x2a0]         ; 0215A6F4 a849
	lsls     r0, r2, #8               ; 0215A6F6 1002


Sub_0215A6F8::
; Leaf function (calls nothing)
; thumb at 0x0215A6F8, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A6F8 4cb5
	lsls     r3, r1, #8               ; 0215A6FA 0b02
	adds     r0, r6, r2               ; 0215A6FC b018
	lsls     r4, r1, #8               ; 0215A6FE 0c02


Sub_0215A700::
; Leaf function (calls nothing)
; thumb at 0x0215A700, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A700 4cb5
	lsls     r3, r1, #8               ; 0215A702 0b02
	lsls     r0, r6, #0x12            ; 0215A704 b004
	lsls     r4, r1, #8               ; 0215A706 0c02


Sub_0215A708::
; General logic (not yet identified)
; thumb at 0x0215A708, 0x1F4 bytes
; calls: Sub_0215A698, Sub_0215A6B4, Sub_0215A6A8, Sub_0215A6C4
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A708 4cb5
	lsls     r3, r1, #8               ; 0215A70A 0b02
	asrs     r4, r3, #0x1f            ; 0215A70C dc17
	lsls     r4, r1, #8               ; 0215A70E 0c02
	asrs     r0, r5, #0x1f            ; 0215A710 e817
	lsls     r4, r1, #8               ; 0215A712 0c02
	cmp      r1, #0xa4                ; 0215A714 a429
	lsls     r4, r1, #8               ; 0215A716 0c02
	cmp      r2, #0                   ; 0215A718 002a
	lsls     r4, r1, #8               ; 0215A71A 0c02
	asrs     r4, r3, #0x1f            ; 0215A71C dc17
	lsls     r4, r1, #8               ; 0215A71E 0c02
	asrs     r0, r5, #0x1f            ; 0215A720 e817
	lsls     r4, r1, #8               ; 0215A722 0c02
	cmp      r1, #0xa4                ; 0215A724 a429
	lsls     r4, r1, #8               ; 0215A726 0c02
	cmp      r2, #0                   ; 0215A728 002a
	lsls     r4, r1, #8               ; 0215A72A 0c02
	asrs     r4, r3, #0x1f            ; 0215A72C dc17
	lsls     r4, r1, #8               ; 0215A72E 0c02
	asrs     r0, r5, #0x1f            ; 0215A730 e817
	lsls     r4, r1, #8               ; 0215A732 0c02
	ldm      r1!, {r4, r5}            ; 0215A734 30c9
	lsls     r3, r1, #8               ; 0215A736 0b02
	ldm      r1!, {r2, r4, r6}        ; 0215A738 54c9
	lsls     r3, r1, #8               ; 0215A73A 0b02
	cdp2     p2, #4, c0, c4, c11, #0  ; 0215A73C 44fe0b02
	cdp2     p2, #5, c0, c0, c11, #0  ; 0215A740 50fe0b02
	lsrs     r4, r6, #3               ; 0215A744 f408
	lsls     r4, r1, #8               ; 0215A746 0c02
	lsrs     r4, r0, #4               ; 0215A748 0409
	lsls     r4, r1, #8               ; 0215A74A 0c02
	blo      Sub_0215A698             ; 0215A74C a4d3
	lsls     r3, r1, #8               ; 0215A74E 0b02
	blo      Sub_0215A6B4             ; 0215A750 b0d3
	lsls     r3, r1, #8               ; 0215A752 0b02
	udf      #0x68                    ; 0215A754 68de
	lsls     r3, r1, #8               ; 0215A756 0b02
	udf      #0x8c                    ; 0215A758 8cde
	lsls     r3, r1, #8               ; 0215A75A 0b02
	blo      Sub_0215A6A8             ; 0215A75C a4d3
	lsls     r3, r1, #8               ; 0215A75E 0b02
	blo      Sub_0215A6C4             ; 0215A760 b0d3
	lsls     r3, r1, #8               ; 0215A762 0b02
	udf      #0x68                    ; 0215A764 68de
	lsls     r3, r1, #8               ; 0215A766 0b02
	udf      #0x8c                    ; 0215A768 8cde
	lsls     r3, r1, #8               ; 0215A76A 0b02
	stm      r0!, {r4, r6}            ; 0215A76C 50c0
	lsls     r3, r1, #8               ; 0215A76E 0b02
	stm      r0!, {r2, r3, r4, r6}    ; 0215A770 5cc0
	lsls     r3, r1, #8               ; 0215A772 0b02
	ldm      r1!, {r4, r5}            ; 0215A774 30c9
	lsls     r3, r1, #8               ; 0215A776 0b02
	ldm      r1!, {r2, r4, r6}        ; 0215A778 54c9
	lsls     r3, r1, #8               ; 0215A77A 0b02
	str      r0, [sp, #0x260]         ; 0215A77C 9890
	lsls     r4, r1, #8               ; 0215A77E 0c02
	str      r0, [sp, #0x290]         ; 0215A780 a490
	lsls     r4, r1, #8               ; 0215A782 0c02
	ldr      r2, [sp, #0x30]          ; 0215A784 0c9a
	lsls     r4, r1, #8               ; 0215A786 0c02
	ldr      r2, [sp, #0x130]         ; 0215A788 4c9a
	lsls     r4, r1, #8               ; 0215A78A 0c02
	str      r0, [sp, #0x260]         ; 0215A78C 9890
	lsls     r4, r1, #8               ; 0215A78E 0c02
	str      r0, [sp, #0x290]         ; 0215A790 a490
	lsls     r4, r1, #8               ; 0215A792 0c02
	ldr      r2, [sp, #0x30]          ; 0215A794 0c9a
	lsls     r4, r1, #8               ; 0215A796 0c02
	ldr      r2, [sp, #0x130]         ; 0215A798 4c9a
	lsls     r4, r1, #8               ; 0215A79A 0c02
	ldc      p2, c0, [r0, #0x2c]      ; 0215A79C 90ed0b02
	ldc      p2, c0, [ip, #0x2c]      ; 0215A7A0 9ced0b02
	; func pointer -> Sub_020BF4CC
	.word    0x020BF4CC          ; 0215A7A4
	; func pointer -> Sub_020BF4DC
	.word    0x020BF4DC          ; 0215A7A8
	.word    0x020C5994          ; 0215A7AC
	; func pointer -> Sub_020C59A0
	.word    0x020C59A0          ; 0215A7B0
	; func pointer -> Sub_020C6058
	.word    0x020C6058          ; 0215A7B4
	; func pointer -> Sub_020C6068
	.word    0x020C6068          ; 0215A7B8
	.word    0x020D3238          ; 0215A7BC
	; func pointer -> Sub_020D323C
	.word    0x020D323C          ; 0215A7C0
	; func pointer -> Sub_020D3488
	.word    0x020D3488          ; 0215A7C4
	; func pointer -> Sub_020D3498
	.word    0x020D3498          ; 0215A7C8
	.word    0x020D39E4          ; 0215A7CC
	; func pointer -> Sub_020D39F0
	.word    0x020D39F0          ; 0215A7D0
	; func pointer -> Sub_020D40A8
	.word    0x020D40A8          ; 0215A7D4
	; func pointer -> Sub_020D40D4
	.word    0x020D40D4          ; 0215A7D8
	.word    0x020D4980          ; 0215A7DC
	; func pointer -> Sub_020D4984
	.word    0x020D4984          ; 0215A7E0
	; func pointer -> Sub_020D50F4
	.word    0x020D50F4          ; 0215A7E4
	; func pointer -> Sub_020D5110
	.word    0x020D5110          ; 0215A7E8
	.word    0x020D4980          ; 0215A7EC
	; func pointer -> Sub_020D4984
	.word    0x020D4984          ; 0215A7F0
	; func pointer -> Sub_020D50F4
	.word    0x020D50F4          ; 0215A7F4
	; func pointer -> Sub_020D5110
	.word    0x020D5110          ; 0215A7F8
	.word    0x020D03BC          ; 0215A7FC
	; func pointer -> Sub_020D03C8
	.word    0x020D03C8          ; 0215A800
	; func pointer -> Sub_020D0C20
	.word    0x020D0C20          ; 0215A804
	; func pointer -> Sub_020D0C3C
	.word    0x020D0C3C          ; 0215A808
	.word    0x020D1D14          ; 0215A80C
	; func pointer -> Sub_020D1D20
	.word    0x020D1D20          ; 0215A810
	; func pointer -> Sub_020D2920
	.word    0x020D2920          ; 0215A814
	; func pointer -> Sub_020D2974
	.word    0x020D2974          ; 0215A818
	.word    0x020D1D14          ; 0215A81C
	; func pointer -> Sub_020D1D20
	.word    0x020D1D20          ; 0215A820
	; func pointer -> Sub_020D2920
	.word    0x020D2920          ; 0215A824
	; func pointer -> Sub_020D2974
	.word    0x020D2974          ; 0215A828
	.word    0x020D11B8          ; 0215A82C
	; func pointer -> Sub_020D11C4
	.word    0x020D11C4          ; 0215A830
	; func pointer -> Sub_020D161C
	.word    0x020D161C          ; 0215A834
	; func pointer -> Sub_020D1638
	.word    0x020D1638          ; 0215A838
	.word    0x020CF9E4          ; 0215A83C
	; func pointer -> Sub_020CF9F0
	.word    0x020CF9F0          ; 0215A840
	; func pointer -> Sub_020CFF18
	.word    0x020CFF18          ; 0215A844
	; func pointer -> Sub_020CFF28
	.word    0x020CFF28          ; 0215A848
	.word    0x020CF9E4          ; 0215A84C
	; func pointer -> Sub_020CF9F0
	.word    0x020CF9F0          ; 0215A850
	; func pointer -> Sub_020D5664
	.word    0x020D5664          ; 0215A854
	; func pointer -> Sub_020D5674
	.word    0x020D5674          ; 0215A858
	.word    0x020D7688          ; 0215A85C
	; func pointer -> Sub_020D768C
	.word    0x020D768C          ; 0215A860
	; func pointer -> Sub_020D88FC
	.word    0x020D88FC          ; 0215A864
	; func pointer -> Sub_020D890C
	.word    0x020D890C          ; 0215A868
	.word    0x020DBC34          ; 0215A86C
	; func pointer -> Sub_020DBC38
	.word    0x020DBC38          ; 0215A870
	; func pointer -> Sub_020DC064
	.word    0x020DC064          ; 0215A874
	; func pointer -> Sub_020DC074
	.word    0x020DC074          ; 0215A878
	.word    0x020DBC34          ; 0215A87C
	; func pointer -> Sub_020DBC38
	.word    0x020DBC38          ; 0215A880
	; func pointer -> Sub_020DAF48
	.word    0x020DAF48          ; 0215A884
	; func pointer -> Sub_020DAF58
	.word    0x020DAF58          ; 0215A888
	.word    0x020D66EC          ; 0215A88C
	; func pointer -> Sub_020D66F0
	.word    0x020D66F0          ; 0215A890
	; func pointer -> Sub_020D6ED4
	.word    0x020D6ED4          ; 0215A894
	; func pointer -> Sub_020D6EE4
	.word    0x020D6EE4          ; 0215A898
	.word    0x020D66EC          ; 0215A89C
	; func pointer -> Sub_020D66F0
	.word    0x020D66F0          ; 0215A8A0
	; func pointer -> Sub_020DB344
	.word    0x020DB344          ; 0215A8A4
	; func pointer -> Sub_020DB354
	.word    0x020DB354          ; 0215A8A8
	.word    0x020D9FA8          ; 0215A8AC
	; func pointer -> Sub_020D9FAC
	.word    0x020D9FAC          ; 0215A8B0
	; func pointer -> Sub_020DA5BC
	.word    0x020DA5BC          ; 0215A8B4
	; func pointer -> Sub_020DA5E8
	.word    0x020DA5E8          ; 0215A8B8
	.word    0x020D94A4          ; 0215A8BC
	; func pointer -> Sub_020D94A8
	.word    0x020D94A8          ; 0215A8C0
	; func pointer -> Sub_020D9960
	.word    0x020D9960          ; 0215A8C4
	; func pointer -> Sub_020D998C
	.word    0x020D998C          ; 0215A8C8
	.word    0x020BD3A4          ; 0215A8CC
	; func pointer -> Sub_020BD3B0
	.word    0x020BD3B0          ; 0215A8D0
	; func pointer -> Sub_020E10BC
	.word    0x020E10BC          ; 0215A8D4
	; func pointer -> Sub_020E10CC
	.word    0x020E10CC          ; 0215A8D8
	.word    0x020E4914          ; 0215A8DC
	; func pointer -> Sub_020E4918
	.word    0x020E4918          ; 0215A8E0
	; func pointer -> Sub_020E56B4
	.word    0x020E56B4          ; 0215A8E4
	; func pointer -> Sub_020E56E8
	.word    0x020E56E8          ; 0215A8E8
	.word    0x020D39E4          ; 0215A8EC
	; func pointer -> Sub_020D39F0
	.word    0x020D39F0          ; 0215A8F0
	; func pointer -> Sub_020C29A4
	.word    0x020C29A4          ; 0215A8F4
	; func pointer -> Sub_020C2A00
	.word    0x020C2A00          ; 0215A8F8


Sub_0215A8FC::
; General logic (not yet identified)
; thumb at 0x0215A8FC, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A8FC 4cb5
	lsls     r3, r1, #8               ; 0215A8FE 0b02


Sub_0215A900::
; Leaf function (calls nothing)
; thumb at 0x0215A900, 0xC bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A900 4cb5
	lsls     r3, r1, #8               ; 0215A902 0b02
	adds     r0, #0x98                ; 0215A904 9830
	lsls     r5, r1, #8               ; 0215A906 0d02
	adds     r0, #0xbc                ; 0215A908 bc30
	lsls     r5, r1, #8               ; 0215A90A 0d02


Sub_0215A90C::
; General logic (not yet identified)
; thumb at 0x0215A90C, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A90C 4cb5
	lsls     r3, r1, #8               ; 0215A90E 0b02


Sub_0215A910::
; Leaf function (calls nothing)
; thumb at 0x0215A910, 0xC bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A910 4cb5
	lsls     r3, r1, #8               ; 0215A912 0b02
	adds     r1, #0x68                ; 0215A914 6831
	lsls     r5, r1, #8               ; 0215A916 0d02
	adds     r1, #0xa0                ; 0215A918 a031
	lsls     r5, r1, #8               ; 0215A91A 0d02


Sub_0215A91C::
; General logic (not yet identified)
; thumb at 0x0215A91C, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A91C 4cb5
	lsls     r3, r1, #8               ; 0215A91E 0b02


Sub_0215A920::
; Leaf function (calls nothing)
; thumb at 0x0215A920, 0x144 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215A920 4cb5
	lsls     r3, r1, #8               ; 0215A922 0b02
	adds     r1, #0x68                ; 0215A924 6831
	lsls     r5, r1, #8               ; 0215A926 0d02
	adds     r1, #0xa0                ; 0215A928 a031
	lsls     r5, r1, #8               ; 0215A92A 0d02
	adds     r4, r2, #4               ; 0215A92C 141d
	lsls     r5, r1, #8               ; 0215A92E 0d02
	adds     r0, r4, #4               ; 0215A930 201d
	lsls     r5, r1, #8               ; 0215A932 0d02
	ldrsb    r4, [r6, r2]             ; 0215A934 b456
	lsls     r6, r1, #8               ; 0215A936 0e02
	ldrsb    r0, [r5, r3]             ; 0215A938 e856
	lsls     r6, r1, #8               ; 0215A93A 0e02
.loc_0215A93C:
	asrs     r4, r3, #0x1f            ; 0215A93C dc17
	lsls     r4, r1, #8               ; 0215A93E 0c02
	asrs     r0, r5, #0x1f            ; 0215A940 e817
	lsls     r4, r1, #8               ; 0215A942 0c02
	cmp      r1, #0xa4                ; 0215A944 a429
	lsls     r4, r1, #8               ; 0215A946 0c02
	cmp      r2, #0                   ; 0215A948 002a
	lsls     r4, r1, #8               ; 0215A94A 0c02
	cdp2     p2, #4, c0, c4, c11, #0  ; 0215A94C 44fe0b02
	cdp2     p2, #5, c0, c0, c11, #0  ; 0215A950 50fe0b02
	lsrs     r4, r6, #3               ; 0215A954 f408
	lsls     r4, r1, #8               ; 0215A956 0c02
	lsrs     r4, r0, #4               ; 0215A958 0409
	lsls     r4, r1, #8               ; 0215A95A 0c02
	asrs     r4, r3, #0x1f            ; 0215A95C dc17
	lsls     r4, r1, #8               ; 0215A95E 0c02
	asrs     r0, r5, #0x1f            ; 0215A960 e817
	lsls     r4, r1, #8               ; 0215A962 0c02
	b        .loc_0215B0B0            ; 0215A964 a4e3
	.hword   0x020F              ; 0215A966
	; func pointer -> Sub_020FE3F8
	.word    0x020FE3F8          ; 0215A968
	.word    0x020BFE44          ; 0215A96C
	; func pointer -> Sub_020BFE50
	.word    0x020BFE50          ; 0215A970
	; func pointer -> Sub_020C08F4
	.word    0x020C08F4          ; 0215A974
	; func pointer -> Sub_020C0904
	.word    0x020C0904          ; 0215A978
	.word    0x020C17DC          ; 0215A97C
	; func pointer -> Sub_020C17E8
	.word    0x020C17E8          ; 0215A980
	; func pointer -> Sub_020FF5F4
	.word    0x020FF5F4          ; 0215A984
	; func pointer -> Sub_020FF604
	.word    0x020FF604          ; 0215A988
	.word    0x020BFE44          ; 0215A98C
	; func pointer -> Sub_020BFE50
	.word    0x020BFE50          ; 0215A990
	; func pointer -> Sub_020C08F4
	.word    0x020C08F4          ; 0215A994
	; func pointer -> Sub_020C0904
	.word    0x020C0904          ; 0215A998
	.word    0x020C17DC          ; 0215A99C
	; func pointer -> Sub_020C17E8
	.word    0x020C17E8          ; 0215A9A0
	; func pointer -> Sub_020FF5F4
	.word    0x020FF5F4          ; 0215A9A4
	; func pointer -> Sub_020FF604
	.word    0x020FF604          ; 0215A9A8
	.word    0x020BFE44          ; 0215A9AC
	; func pointer -> Sub_020BFE50
	.word    0x020BFE50          ; 0215A9B0
	; func pointer -> Sub_020C08F4
	.word    0x020C08F4          ; 0215A9B4
	; func pointer -> Sub_020C0904
	.word    0x020C0904          ; 0215A9B8
	.word    0x0210022C          ; 0215A9BC
	; func pointer -> Sub_02100230
	.word    0x02100230          ; 0215A9C0
	; func pointer -> Sub_021007B8
	.word    0x021007B8          ; 0215A9C4
	; func pointer -> Sub_021007C8
	.word    0x021007C8          ; 0215A9C8
	.word    0x020C17DC          ; 0215A9CC
	; func pointer -> Sub_020C17E8
	.word    0x020C17E8          ; 0215A9D0
	; func pointer -> Sub_020FE3A4
	.word    0x020FE3A4          ; 0215A9D4
	; func pointer -> Sub_020FE3F8
	.word    0x020FE3F8          ; 0215A9D8
	.word    0x020BFE44          ; 0215A9DC
	; func pointer -> Sub_020BFE50
	.word    0x020BFE50          ; 0215A9E0
	; func pointer -> Sub_020C08F4
	.word    0x020C08F4          ; 0215A9E4
	; func pointer -> Sub_020C0904
	.word    0x020C0904          ; 0215A9E8
	.word    0x020C17DC          ; 0215A9EC
	; func pointer -> Sub_020C17E8
	.word    0x020C17E8          ; 0215A9F0
	; func pointer -> Sub_020FF5F4
	.word    0x020FF5F4          ; 0215A9F4
	; func pointer -> Sub_020FF604
	.word    0x020FF604          ; 0215A9F8
	.word    0x020BFE44          ; 0215A9FC
	; func pointer -> Sub_020BFE50
	.word    0x020BFE50          ; 0215AA00
	; func pointer -> Sub_020C08F4
	.word    0x020C08F4          ; 0215AA04
	; func pointer -> Sub_020C0904
	.word    0x020C0904          ; 0215AA08
	.word    0x02103938          ; 0215AA0C
	; func pointer -> Sub_0210393C
	.word    0x0210393C          ; 0215AA10
	; func pointer -> Sub_02103C8C
	.word    0x02103C8C          ; 0215AA14
	; func pointer -> Sub_02103C9C
	.word    0x02103C9C          ; 0215AA18
	.word    0x02103938          ; 0215AA1C
	; func pointer -> Sub_0210393C
	.word    0x0210393C          ; 0215AA20
	; func pointer -> Sub_02103C8C
	.word    0x02103C8C          ; 0215AA24
	; func pointer -> Sub_02103C9C
	.word    0x02103C9C          ; 0215AA28
	.word    0x02103938          ; 0215AA2C
	; func pointer -> Sub_0210393C
	.word    0x0210393C          ; 0215AA30
	; func pointer -> Sub_02103C8C
	.word    0x02103C8C          ; 0215AA34
	; func pointer -> Sub_02103C9C
	.word    0x02103C9C          ; 0215AA38
	.word    0x020D66EC          ; 0215AA3C
	; func pointer -> Sub_020D66F0
	.word    0x020D66F0          ; 0215AA40
	; func pointer -> Sub_020D6ED4
	.word    0x020D6ED4          ; 0215AA44
	; func pointer -> Sub_020D6EE4
	.word    0x020D6EE4          ; 0215AA48
	.word    0x020D66EC          ; 0215AA4C
	; func pointer -> Sub_020D66F0
	.word    0x020D66F0          ; 0215AA50
	; func pointer -> Sub_020DB344
	.word    0x020DB344          ; 0215AA54
	; func pointer -> Sub_020DB354
	.word    0x020DB354          ; 0215AA58
	.word    0x02104810          ; 0215AA5C
	; func pointer -> Sub_0210481C
	.word    0x0210481C          ; 0215AA60


Sub_0215AA64::
; General logic (not yet identified)
; thumb at 0x0215AA64, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215AA64 4cb5
	lsls     r3, r1, #8               ; 0215AA66 0b02


Sub_0215AA68::
; Leaf function (calls nothing)
; thumb at 0x0215AA68, 0x858 bytes
; called from 0 known site(s)
	.thumb
	push     {r2, r3, r6, lr}         ; 0215AA68 4cb5
	lsls     r3, r1, #8               ; 0215AA6A 0b02
	asrs     r4, r3, #0x1f            ; 0215AA6C dc17
	lsls     r4, r1, #8               ; 0215AA6E 0c02
	asrs     r0, r5, #0x1f            ; 0215AA70 e817
	lsls     r4, r1, #8               ; 0215AA72 0c02
	b        .loc_0215B1C0            ; 0215AA74 a4e3
	.hword   0x020F              ; 0215AA76
	; func pointer -> Sub_020FE3F8
	.word    0x020FE3F8          ; 0215AA78
	.word    0x020BFE44          ; 0215AA7C
	; func pointer -> Sub_020BFE50
	.word    0x020BFE50          ; 0215AA80
	; func pointer -> Sub_020C08F4
	.word    0x020C08F4          ; 0215AA84
	; func pointer -> Sub_020C0904
	.word    0x020C0904          ; 0215AA88
	.word    0x00000000          ; 0215AA8C
	.word    0x00000000          ; 0215AA90
	.word    0x00000000          ; 0215AA94
	.word    0x00000000          ; 0215AA98
	.word    0x00000000          ; 0215AA9C
	.word    0x00000000          ; 0215AAA0
	.word    0x00000000          ; 0215AAA4
	.word    0x00000000          ; 0215AAA8
	.word    0x00000000          ; 0215AAAC
	.word    0x00643225          ; 0215AAB0
	.word    0x00643225          ; 0215AAB4
	.word    0x454C5442          ; 0215AAB8
	.word    0x422E4646          ; 0215AABC
	.word    0x00004E49          ; 0215AAC0
	.word    0x454C5442          ; 0215AAC4
	.word    0x4B504646          ; 0215AAC8
	.word    0x4B41502E          ; 0215AACC
	.word    0x00000000          ; 0215AAD0
	.word    0x00643225          ; 0215AAD4
	.word    0x00643225          ; 0215AAD8
	.word    0x206C6C41          ; 0215AADC
	.word    0x69676944          ; 0215AAE0
	.word    0x006E6F6D          ; 0215AAE4
	.word    0x00000000          ; 0215AAE8
	.word    0x00000000          ; 0215AAEC
	.word    0x00004881          ; 0215AAF0
	.word    0x89834783          ; 0215AAF4
	.word    0x82005B81          ; 0215AAF8
	.word    0x82C682DD          ; 0215AAFC
	.word    0x82EB82A4          ; 0215AB00
	.word    0x000000AD          ; 0215AB04
	.word    0x02142034          ; 0215AB08
	.word    0x01700004          ; 0215AB0C
	.word    0x0037004D          ; 0215AB10
	.word    0x0075004D          ; 0215AB14
	.word    0x010700B1          ; 0215AB18
	.word    0x0000FFFF          ; 0215AB1C
	.word    0x02141E9C          ; 0215AB20
	.word    0x01710005          ; 0215AB24
	.word    0x00380052          ; 0215AB28
	.word    0x007C0052          ; 0215AB2C
	.word    0x010800BF          ; 0215AB30
	.word    0x0000FFFF          ; 0215AB34
	.word    0x0214210C          ; 0215AB38
	.word    0x01720006          ; 0215AB3C
	.word    0x00490068          ; 0215AB40
	.word    0x00950068          ; 0215AB44
	.word    0x012D00B3          ; 0215AB48
	.word    0x0000FFFF          ; 0215AB4C
	.word    0x0214162C          ; 0215AB50
	.word    0x01730007          ; 0215AB54
	.word    0x0047006B          ; 0215AB58
	.word    0x0098006B          ; 0215AB5C
	.word    0x013600DC          ; 0215AB60
	.word    0x00000166          ; 0215AB64
	.word    0x02141920          ; 0215AB68
	.word    0x01740008          ; 0215AB6C
	.word    0x003C0059          ; 0215AB70
	.word    0x00770059          ; 0215AB74
	.word    0x010A00C0          ; 0215AB78
	.word    0x0000015D          ; 0215AB7C
	.word    0x021411F4          ; 0215AB80
	.word    0x01750009          ; 0215AB84
	.word    0x003A0053          ; 0215AB88
	.word    0x007D0053          ; 0215AB8C
	.word    0x010D00C7          ; 0215AB90
	.word    0x0000FFFF          ; 0215AB94
	.word    0x02140F54          ; 0215AB98
	.word    0x0176000A          ; 0215AB9C
	.word    0x00460056          ; 0215ABA0
	.word    0x007B0056          ; 0215ABA4
	.word    0x00FE00C5          ; 0215ABA8
	.word    0x0000FFFF          ; 0215ABAC
	.word    0x021412A8          ; 0215ABB0
	.word    0x0177000B          ; 0215ABB4
	.word    0x00440060          ; 0215ABB8
	.word    0x008B0060          ; 0215ABBC
	.word    0x011300CE          ; 0215ABC0
	.word    0x0000FFFF          ; 0215ABC4
	.word    0x02140D2C          ; 0215ABC8
	.word    0x0178000C          ; 0215ABCC
	.word    0xFFFF00F6          ; 0215ABD0
	.word    0xFFFFFFFF          ; 0215ABD4
	.word    0x012100F6          ; 0215ABD8
	.word    0x0000FFFF          ; 0215ABDC
	.word    0x02140D68          ; 0215ABE0
	.word    0x0179000D          ; 0215ABE4
	.word    0xFFFF00E2          ; 0215ABE8
	.word    0xFFFFFFFF          ; 0215ABEC
	.word    0x010300E2          ; 0215ABF0
	.word    0x0000FFFF          ; 0215ABF4
	.word    0x02140E04          ; 0215ABF8
	.word    0x017A000E          ; 0215ABFC
	.word    0xFFFF00D5          ; 0215AC00
	.word    0xFFFFFFFF          ; 0215AC04
	.word    0x013200D5          ; 0215AC08
	.word    0x0000015F          ; 0215AC0C
	.word    0x02140C6C          ; 0215AC10
	.word    0x017B000F          ; 0215AC14
	.word    0xFFFF015E          ; 0215AC18
	.word    0xFFFFFFFF          ; 0215AC1C
	.word    0xFFFFFFFF          ; 0215AC20
	.word    0x0000015E          ; 0215AC24
	.word    0x02140CCC          ; 0215AC28
	.word    0x017C0010          ; 0215AC2C
	.word    0xFFFF016A          ; 0215AC30
	.word    0xFFFFFFFF          ; 0215AC34
	.word    0xFFFFFFFF          ; 0215AC38
	.word    0x0000016A          ; 0215AC3C
	.word    0x02140C9C          ; 0215AC40
	.word    0x017D0011          ; 0215AC44
	.word    0xFFFF0158          ; 0215AC48
	.word    0xFFFFFFFF          ; 0215AC4C
	.word    0xFFFFFFFF          ; 0215AC50
	.word    0x00000158          ; 0215AC54
	.word    0x02140CFC          ; 0215AC58
	.word    0x017E0012          ; 0215AC5C
	.word    0xFFFF0161          ; 0215AC60
	.word    0xFFFFFFFF          ; 0215AC64
	.word    0xFFFFFFFF          ; 0215AC68
	.word    0x00000161          ; 0215AC6C
	.word    0x02140FFC          ; 0215AC70
	.word    0x017F0013          ; 0215AC74
	.word    0x0040004E          ; 0215AC78
	.word    0x00AA004E          ; 0215AC7C
	.word    0x015100E8          ; 0215AC80
	.word    0x0000FFFF          ; 0215AC84
	.word    0x021410A4          ; 0215AC88
	.word    0x01800014          ; 0215AC8C
	.word    0x0046005D          ; 0215AC90
	.word    0x0088005D          ; 0215AC94
	.word    0x015400C9          ; 0215AC98
	.word    0x0000FFFF          ; 0215AC9C
	.word    0x02141DD0          ; 0215ACA0
	.word    0x01810015          ; 0215ACA4
	.word    0x0043004F          ; 0215ACA8
	.word    0x008C004F          ; 0215ACAC
	.word    0x011200CD          ; 0215ACB0
	.word    0x0000015B          ; 0215ACB4
	.word    0x021417A0          ; 0215ACB8
	.word    0x01820016          ; 0215ACBC
	.word    0x003E0063          ; 0215ACC0
	.word    0x00840063          ; 0215ACC4
	.word    0x012400CC          ; 0215ACC8
	.word    0x00000168          ; 0215ACCC
	.word    0x02141860          ; 0215ACD0
	.word    0x01830017          ; 0215ACD4
	.word    0x00410050          ; 0215ACD8
	.word    0x00910050          ; 0215ACDC
	.word    0x012300D4          ; 0215ACE0
	.word    0x0000FFFF          ; 0215ACE4
	.word    0x02141F68          ; 0215ACE8
	.word    0x01840018          ; 0215ACEC
	.word    0x00450064          ; 0215ACF0
	.word    0x008E0064          ; 0215ACF4
	.word    0x011500D1          ; 0215ACF8
	.word    0x0000015C          ; 0215ACFC
	.word    0x0214114C          ; 0215AD00
	.word    0x01850019          ; 0215AD04
	.word    0x00400051          ; 0215AD08
	.word    0x00790051          ; 0215AD0C
	.word    0x012900BC          ; 0215AD10
	.word    0x0000FFFF          ; 0215AD14
	.word    0x021416E0          ; 0215AD18
	.word    0x0186001A          ; 0215AD1C
	.word    0x00390067          ; 0215AD20
	.word    0x00A00067          ; 0215AD24
	.word    0x011600BD          ; 0215AD28
	.word    0x0000FFFF          ; 0215AD2C
	.word    0x02140EB8          ; 0215AD30
	.word    0x0187001B          ; 0215AD34
	.word    0x003D005B          ; 0215AD38
	.word    0x0086005B          ; 0215AD3C
	.word    0x010E00B5          ; 0215AD40
	.word    0x0000FFFF          ; 0215AD44
	.word    0x02141B6C          ; 0215AD48
	.word    0x0188001C          ; 0215AD4C
	.word    0x003D005A          ; 0215AD50
	.word    0x00A7005A          ; 0215AD54
	.word    0x011A00D9          ; 0215AD58
	.word    0x0000FFFF          ; 0215AD5C
	.word    0x02140DB0          ; 0215AD60
	.word    0x0189001D          ; 0215AD64
	.word    0xFFFF00C8          ; 0215AD68
	.word    0xFFFFFFFF          ; 0215AD6C
	.word    0x010B00C8          ; 0215AD70
	.word    0x0000015A          ; 0215AD74
	.word    0x02141410          ; 0215AD78
	.word    0x018B001F          ; 0215AD7C
	.word    0x004A0072          ; 0215AD80
	.word    0x00AC0072          ; 0215AD84
	.word    0x013B00EF          ; 0215AD88
	.word    0x0000FFFF          ; 0215AD8C
	.word    0x02141578          ; 0215AD90
	.word    0x018C0020          ; 0215AD94
	.word    0x004B0073          ; 0215AD98
	.word    0x00AD0073          ; 0215AD9C
	.word    0x013C00F0          ; 0215ADA0
	.word    0x0000FFFF          ; 0215ADA4
	.word    0x021419E0          ; 0215ADA8
	.word    0x018D0021          ; 0215ADAC
	.word    0x00360074          ; 0215ADB0
	.word    0x00AF0074          ; 0215ADB4
	.word    0x013900FD          ; 0215ADB8
	.word    0x0000FFFF          ; 0215ADBC
	.word    0x02141AA0          ; 0215ADC0
	.word    0x018E0022          ; 0215ADC4
	.word    0x003F005C          ; 0215ADC8
	.word    0x0083005C          ; 0215ADCC
	.word    0x011B00BA          ; 0215ADD0
	.word    0x0000FFFF          ; 0215ADD4
	.word    0x02141C38          ; 0215ADD8
	.word    0x018F0023          ; 0215ADDC
	.word    0x003A0054          ; 0215ADE0
	.word    0x00890054          ; 0215ADE4
	.word    0x010400C2          ; 0215ADE8
	.word    0x0000016D          ; 0215ADEC
	.word    0x02141D04          ; 0215ADF0
	.word    0x01900024          ; 0215ADF4
	.word    0x00390058          ; 0215ADF8
	.word    0x00960058          ; 0215ADFC
	.word    0x012C00D8          ; 0215AE00
	.word    0x0000FFFF          ; 0215AE04
	.word    0x021414C4          ; 0215AE08
	.word    0x01910025          ; 0215AE0C
	.word    0x003B0055          ; 0215AE10
	.word    0x00850055          ; 0215AE14
	.word    0xFFFF00C4          ; 0215AE18
	.word    0x0000FFFF          ; 0215AE1C
	.word    0x0214135C          ; 0215AE20
	.word    0x01920026          ; 0215AE24
	.word    0x0048006A          ; 0215AE28
	.word    0x009A006A          ; 0215AE2C
	.word    0x010600DE          ; 0215AE30
	.word    0x00000169          ; 0215AE34
	.word    0x02140E58          ; 0215AE38
	.word    0x01930027          ; 0215AE3C
	.word    0xFFFF00D6          ; 0215AE40
	.word    0xFFFFFFFF          ; 0215AE44
	.word    0x012A00D6          ; 0215AE48
	.word    0x00000163          ; 0215AE4C
	.word    0x00000000          ; 0215AE50
	.word    0x00000000          ; 0215AE54
	.word    0x00000000          ; 0215AE58
	.word    0x00000000          ; 0215AE5C
	.word    0x51425553          ; 0215AE60
	.word    0x54534555          ; 0215AE64
	.word    0x4B41502E          ; 0215AE68
	.word    0x00000000          ; 0215AE6C
	.word    0x00000000          ; 0215AE70
	.word    0x8D828382          ; 0215AE74
	.word    0x00000000          ; 0215AE78
	.word    0x00000000          ; 0215AE7C
	.word    0x00000000          ; 0215AE80
	.word    0x00000000          ; 0215AE84
	.word    0x00000000          ; 0215AE88
	.word    0x00000000          ; 0215AE8C
	.word    0x00000000          ; 0215AE90
	.word    0x00000000          ; 0215AE94
	.word    0x00000000          ; 0215AE98
	.word    0x00643225          ; 0215AE9C
	.word    0x00004081          ; 0215AEA0
	.word    0x00004081          ; 0215AEA4
	.word    0x48814881          ; 0215AEA8
	.word    0x48814881          ; 0215AEAC
	.word    0x48814881          ; 0215AEB0
	.word    0x48814881          ; 0215AEB4
	.word    0x00000000          ; 0215AEB8
	.word    0x00004081          ; 0215AEBC
	.word    0x00004081          ; 0215AEC0
	.word    0x4450422F          ; 0215AEC4
	.word    0x2E415441          ; 0215AEC8
	.word    0x004E4942          ; 0215AECC
	.word    0x4C50422F          ; 0215AED0
	.word    0x52455941          ; 0215AED4
	.word    0x4E49422E          ; 0215AED8
	.word    0x00000000          ; 0215AEDC
	.word    0x5B815B81          ; 0215AEE0
	.word    0x5B815B81          ; 0215AEE4
	.word    0x5B815B81          ; 0215AEE8
	.word    0x5B815B81          ; 0215AEEC
	.word    0x00000000          ; 0215AEF0
	.word    0x00004081          ; 0215AEF4
	.word    0x00004081          ; 0215AEF8
	.word    0x00004081          ; 0215AEFC
	.word    0x00004081          ; 0215AF00
	.word    0x00004081          ; 0215AF04
	.word    0x00004081          ; 0215AF08
	.word    0x00643225          ; 0215AF0C
	.word    0x64827325          ; 0215AF10
	.word    0x6F827782          ; 0215AF14
	.word    0x00000000          ; 0215AF18
	.word    0x00090000          ; 0215AF1C
	.word    0x00010004          ; 0215AF20
	.word    0x00040018          ; 0215AF24
	.word    0x00000000          ; 0215AF28
	.word    0x00000001          ; 0215AF2C
	.word    0x00000BB6          ; 0215AF30
	.word    0x00000050          ; 0215AF34
	.word    0x00000050          ; 0215AF38
	.word    0x00000050          ; 0215AF3C
	.word    0x00000050          ; 0215AF40
	.word    0x00000BB9          ; 0215AF44
	.word    0x00000BB7          ; 0215AF48
	.word    0x00000014          ; 0215AF4C
	.word    0x00000000          ; 0215AF50
	.word    0x00000000          ; 0215AF54
	.word    0x00000000          ; 0215AF58
	.word    0x00060020          ; 0215AF5C
	.word    0x00000000          ; 0215AF60
	.word    0x00060020          ; 0215AF64
	.word    0x0215AF1C          ; 0215AF68
	.word    0x0001FFFF          ; 0215AF6C
	.word    0x00000000          ; 0215AF70
	.word    0x00006425          ; 0215AF74
	.word    0xA282BE82          ; 0215AF78
	.word    0x74836425          ; 0215AF7C
	.word    0x43834083          ; 0215AF80
	.word    0x00008B83          ; 0215AF84
	.word    0x69676944          ; 0215AF88
	.word    0x766E6F43          ; 0215AF8C
	.word    0x4E747265          ; 0215AF90
	.word    0x53656D61          ; 0215AF94
	.word    0x3D706574          ; 0215AF98
	.word    0x00006425          ; 0215AF9C
	.word    0x69676944          ; 0215AFA0
	.word    0x766E6F43          ; 0215AFA4
	.word    0x4D747265          ; 0215AFA8
	.word    0x6569766F          ; 0215AFAC
	.word    0x70657453          ; 0215AFB0
	.word    0x0064253D          ; 0215AFB4
	; func pointer -> Sub_020EC8C4
	.word    0x020EC8C4          ; 0215AFB8
	; func pointer -> Sub_020EC8D8
	.word    0x020EC8D8          ; 0215AFBC
	; func pointer -> Sub_020EC9A4
	.word    0x020EC9A4          ; 0215AFC0
	; func pointer -> Sub_020ECA10
	.word    0x020ECA10          ; 0215AFC4
	; func pointer -> Sub_020ECA84
	.word    0x020ECA84          ; 0215AFC8
	; func pointer -> Thunk_020ECAF0
	.word    0x020ECAF0          ; 0215AFCC
	; func pointer -> Sub_020ECB5C
	.word    0x020ECB5C          ; 0215AFD0
	; func pointer -> Sub_020ECBC8
	.word    0x020ECBC8          ; 0215AFD4
	; func pointer -> Sub_020ECC34
	.word    0x020ECC34          ; 0215AFD8
	.word    0x00000033          ; 0215AFDC
	.word    0x00200025          ; 0215AFE0
	.word    0x00010006          ; 0215AFE4
	.word    0x001E0001          ; 0215AFE8
	.word    0x0E010004          ; 0215AFEC
	.word    0x00000033          ; 0215AFF0
	.word    0x0020002B          ; 0215AFF4
	.word    0x00010004          ; 0215AFF8
	.word    0x001E0001          ; 0215AFFC
	.word    0x0E010002          ; 0215B000
	.word    0x00000033          ; 0215B004
	.word    0x0020002F          ; 0215B008
	.word    0x00020006          ; 0215B00C
	.word    0x001C0001          ; 0215B010
	.word    0x0D010004          ; 0215B014
	.word    0x00000033          ; 0215B018
	.word    0x0007003C          ; 0215B01C
	.word    0x00010002          ; 0215B020
	.word    0x00050000          ; 0215B024
	.word    0x0E010002          ; 0215B028
	.word    0x00643325          ; 0215B02C
	.word    0x0064252B          ; 0215B030
	.word    0x00643325          ; 0215B034
	.word    0x0064252B          ; 0215B038
	.word    0x00643325          ; 0215B03C
	.word    0x0064252B          ; 0215B040
	.word    0x2F643325          ; 0215B044
	.word    0x00643325          ; 0215B048
	.word    0x2F2D2D2D          ; 0215B04C
	.word    0x002D2D2D          ; 0215B050
	.word    0x00643325          ; 0215B054
	.word    0x00643325          ; 0215B058
	.word    0x002D2D2D          ; 0215B05C
	.word    0x61706552          ; 0215B060
	.word    0x74537269          ; 0215B064
	.word    0x253D7065          ; 0215B068
	.word    0x00000064          ; 0215B06C
	.word    0x00080BA8          ; 0215B070
	.word    0x000000A8          ; 0215B074
	.word    0x00000200          ; 0215B078
	.word    0x00000000          ; 0215B07C
	.word    0x01000029          ; 0215B080
	.word    0x000000A8          ; 0215B084
	.word    0x00000200          ; 0215B088
	.word    0x00000000          ; 0215B08C
	.word    0x51825082          ; 0215B090
	.word    0x00000000          ; 0215B094
	.word    0x64333025          ; 0215B098
	.word    0x00000000          ; 0215B09C
	.word    0x00643325          ; 0215B0A0
	.word    0x2F643225          ; 0215B0A4
	.word    0x00643225          ; 0215B0A8
	.word    0x6C6F7645          ; 0215B0AC
.loc_0215B0B0:
	str      r6, [r6, #0x54]          ; 0215B0B0 7665
	movs     r5, #0x3d                ; 0215B0B2 3d25
	lsls     r4, r4, #1               ; 0215B0B4 6400
	movs     r0, r0                   ; 0215B0B6 0000
	adds     r3, #0x25                ; 0215B0B8 2533
	lsls     r4, r4, #1               ; 0215B0BA 6400
	adds     r3, #0x25                ; 0215B0BC 2533
	lsls     r4, r4, #1               ; 0215B0BE 6400
	adds     r3, #0x25                ; 0215B0C0 2533
	lsls     r4, r4, #1               ; 0215B0C2 6400
	adds     r3, #0x25                ; 0215B0C4 2533
	lsls     r4, r4, #1               ; 0215B0C6 6400
	adds     r3, #0x25                ; 0215B0C8 2533
	lsls     r4, r4, #1               ; 0215B0CA 6400
	adds     r3, #0x25                ; 0215B0CC 2533
	cmp      r7, #0x64                ; 0215B0CE 642f
	adds     r3, #0x25                ; 0215B0D0 2533
	lsls     r4, r4, #1               ; 0215B0D2 6400
	adds     r3, #0x25                ; 0215B0D4 2533
	lsls     r4, r4, #1               ; 0215B0D6 6400
	adds     r3, #0x25                ; 0215B0D8 2533
	lsls     r4, r4, #1               ; 0215B0DA 6400
	adds     r3, #0x25                ; 0215B0DC 2533
	lsls     r4, r4, #1               ; 0215B0DE 6400
	adds     r3, #0x25                ; 0215B0E0 2533
	lsls     r4, r4, #1               ; 0215B0E2 6400
	adds     r3, #0x25                ; 0215B0E4 2533
	lsls     r4, r4, #1               ; 0215B0E6 6400
	adds     r3, #0x25                ; 0215B0E8 2533
	lsls     r4, r4, #1               ; 0215B0EA 6400
	adds     r3, #0x25                ; 0215B0EC 2533
	lsls     r4, r4, #1               ; 0215B0EE 6400
	adds     r3, #0x25                ; 0215B0F0 2533
	lsls     r4, r4, #1               ; 0215B0F2 6400
	movs     r7, r5                   ; 0215B0F4 2f00
	movs     r0, r0                   ; 0215B0F6 0000
	adds     r3, #0x25                ; 0215B0F8 2533
	lsls     r4, r4, #1               ; 0215B0FA 6400
	str      r5, [r4, #0x40]          ; 0215B0FC 2564
	movs     r0, r0                   ; 0215B0FE 0000
	adds     r4, #0x25                ; 0215B100 2534
	cmp      r7, #0x64                ; 0215B102 642f
	adds     r4, #0x25                ; 0215B104 2534
	lsls     r4, r4, #1               ; 0215B106 6400
	adds     r4, #0x25                ; 0215B108 2534
	cmp      r7, #0x64                ; 0215B10A 642f
	adds     r4, #0x25                ; 0215B10C 2534
	lsls     r4, r4, #1               ; 0215B10E 6400
	str      r5, [r4, #0x40]          ; 0215B110 2564
	movs     r0, r0                   ; 0215B112 0000
	adds     r4, #0x25                ; 0215B114 2534
	cmp      r7, #0x64                ; 0215B116 642f
	adds     r4, #0x25                ; 0215B118 2534
	lsls     r4, r4, #1               ; 0215B11A 6400
	adds     r4, #0x25                ; 0215B11C 2534
	cmp      r7, #0x64                ; 0215B11E 642f
	adds     r4, #0x25                ; 0215B120 2534
	lsls     r4, r4, #1               ; 0215B122 6400
	strb     r1, [r0, r1]             ; 0215B124 4154
	lsls     r3, r1, #1               ; 0215B126 4b00
	movs     r0, r0                   ; 0215B128 0000
	movs     r0, r0                   ; 0215B12A 0000
	movs     r0, r0                   ; 0215B12C 0000
	movs     r0, r0                   ; 0215B12E 0000
	movs     r0, r0                   ; 0215B130 0000
	movs     r0, r0                   ; 0215B132 0000
	cmp      r4, r8                   ; 0215B134 4445
	lsls     r6, r0, #1               ; 0215B136 4600
	movs     r0, r0                   ; 0215B138 0000
	movs     r0, r0                   ; 0215B13A 0000
	movs     r0, r0                   ; 0215B13C 0000
	movs     r0, r0                   ; 0215B13E 0000
	movs     r0, r0                   ; 0215B140 0000
	movs     r0, r0                   ; 0215B142 0000
	str      r3, [r2, r1]             ; 0215B144 5350
	lsls     r4, r0, #1               ; 0215B146 4400
	movs     r0, r0                   ; 0215B148 0000
	movs     r0, r0                   ; 0215B14A 0000
	movs     r0, r0                   ; 0215B14C 0000
	movs     r0, r0                   ; 0215B14E 0000
	rsbs     r1, r0, #0               ; 0215B150 4142
	lsls     r1, r1, #1               ; 0215B152 4900
	movs     r0, r0                   ; 0215B154 0000
	movs     r0, r0                   ; 0215B156 0000
	movs     r0, r0                   ; 0215B158 0000
	movs     r0, r0                   ; 0215B15A 0000
	adcs     r5, r1                   ; 0215B15C 4d41
	movs     r0, #0x58                ; 0215B15E 5820
	ldrsb    r4, [r1, r1]             ; 0215B160 4c56
	lsls     r4, r1, #1               ; 0215B162 4c00
	movs     r0, r0                   ; 0215B164 0000
	movs     r0, r0                   ; 0215B166 0000
	ldrh     r0, [r0, #0x18]          ; 0215B168 008b
	movs     r0, r0                   ; 0215B16A 0000
	strb     r5, [r4, #0xc]           ; 0215B16C 2573
	ldrsh    r1, [r0, r2]             ; 0215B16E 815e
	strb     r5, [r4, #0xc]           ; 0215B170 2573
	movs     r0, r0                   ; 0215B172 0000
	strb     r1, [r0, r1]             ; 0215B174 4154
	lsls     r3, r1, #1               ; 0215B176 4b00
	movs     r0, r0                   ; 0215B178 0000
	movs     r0, r0                   ; 0215B17A 0000
	movs     r0, r0                   ; 0215B17C 0000
	movs     r0, r0                   ; 0215B17E 0000
	movs     r0, r0                   ; 0215B180 0000
	movs     r0, r0                   ; 0215B182 0000
	cmp      r4, r8                   ; 0215B184 4445
	lsls     r6, r0, #1               ; 0215B186 4600
	movs     r0, r0                   ; 0215B188 0000
	movs     r0, r0                   ; 0215B18A 0000
	movs     r0, r0                   ; 0215B18C 0000
	movs     r0, r0                   ; 0215B18E 0000
	movs     r0, r0                   ; 0215B190 0000
	movs     r0, r0                   ; 0215B192 0000
	str      r3, [r2, r1]             ; 0215B194 5350
	lsls     r4, r0, #1               ; 0215B196 4400
	movs     r0, r0                   ; 0215B198 0000
	movs     r0, r0                   ; 0215B19A 0000
	movs     r0, r0                   ; 0215B19C 0000
	movs     r0, r0                   ; 0215B19E 0000
	ldr      r6, [pc, #0x118]         ; 0215B1A0 464e
	lsls     r4, r0, #1               ; 0215B1A2 4400
	movs     r0, r0                   ; 0215B1A4 0000
	movs     r0, r0                   ; 0215B1A6 0000
	movs     r0, r0                   ; 0215B1A8 0000
	movs     r0, r0                   ; 0215B1AA 0000
	ldrb     r4, [r2, #5]             ; 0215B1AC 5479
	str      r0, [r6, #0x54]          ; 0215B1AE 7065
	movs     r0, r0                   ; 0215B1B0 0000
	movs     r0, r0                   ; 0215B1B2 0000
	strb     r5, [r4, #0xc]           ; 0215B1B4 2573
	movs     r0, r0                   ; 0215B1B6 0000
	strb     r5, [r4, #0xc]           ; 0215B1B8 2573
	movs     r0, r0                   ; 0215B1BA 0000
	subs     r1, #0x39                ; 0215B1BC 3939
	movs     r0, r0                   ; 0215B1BE 0000
.loc_0215B1C0:
	subs     r1, #0x39                ; 0215B1C0 3939
	subs     r1, #0x39                ; 0215B1C2 3939
	subs     r1, #0x2f                ; 0215B1C4 2f39
	subs     r1, #0x39                ; 0215B1C6 3939
	movs     r1, r7                   ; 0215B1C8 3900
	movs     r0, r0                   ; 0215B1CA 0000
	subs     r1, #0x39                ; 0215B1CC 3939
	subs     r1, #0x39                ; 0215B1CE 3939
	subs     r1, #0x2f                ; 0215B1D0 2f39
	subs     r1, #0x39                ; 0215B1D2 3939
	movs     r1, r7                   ; 0215B1D4 3900
	movs     r0, r0                   ; 0215B1D6 0000
	adds     r2, #0x25                ; 0215B1D8 2532
	lsls     r4, r4, #1               ; 0215B1DA 6400
	adds     r4, #0x25                ; 0215B1DC 2534
	cmp      r7, #0x64                ; 0215B1DE 642f
	adds     r4, #0x25                ; 0215B1E0 2534
	lsls     r4, r4, #1               ; 0215B1E2 6400
	adds     r4, #0x25                ; 0215B1E4 2534
	cmp      r7, #0x64                ; 0215B1E6 642f
	adds     r4, #0x25                ; 0215B1E8 2534
	lsls     r4, r4, #1               ; 0215B1EA 6400
	movs     r0, r0                   ; 0215B1EC 0000
	movs     r0, r0                   ; 0215B1EE 0000
	movs     r0, r0                   ; 0215B1F0 0000
	movs     r0, r0                   ; 0215B1F2 0000
	movs     r0, r0                   ; 0215B1F4 0000
	movs     r0, r0                   ; 0215B1F6 0000
	adds     r2, #0x25                ; 0215B1F8 2532
	lsls     r4, r4, #1               ; 0215B1FA 6400
	movs     r1, r0                   ; 0215B1FC 0100
	movs     r0, r0                   ; 0215B1FE 0000
	movs     r3, r0                   ; 0215B200 0300
	.hword   0xFFFF              ; 0215B202
	.word    0x00020000          ; 0215B204
	.word    0x00010001          ; 0215B208
	.word    0xFFFF0003          ; 0215B20C
	.word    0x00020001          ; 0215B210
	.word    0x0BA80014          ; 0215B214
	.word    0x00A80008          ; 0215B218
	.word    0x02000000          ; 0215B21C
	.word    0x00000000          ; 0215B220
	.word    0x00250000          ; 0215B224
	.word    0x00A80100          ; 0215B228
	.word    0x02000001          ; 0215B22C
	.word    0x00000000          ; 0215B230
	.word    0x00000000          ; 0215B234
	.word    0x00080BA8          ; 0215B238
	.word    0x000000A8          ; 0215B23C
	.word    0x00000100          ; 0215B240
	.word    0x00080000          ; 0215B244
	.word    0x009000C0          ; 0215B248
	.word    0x000100C0          ; 0215B24C
	.word    0x00010101          ; 0215B250
	.word    0x00080000          ; 0215B254
	.word    0x009000C0          ; 0215B258
	.word    0x000100C0          ; 0215B25C
	.word    0x00030101          ; 0215B260
	.word    0x00080000          ; 0215B264
	.word    0x008000C1          ; 0215B268
	.word    0x00020060          ; 0215B26C
	.word    0x00010000          ; 0215B270
	.word    0x00080000          ; 0215B274
	.word    0x00000001          ; 0215B278
	.word    0x00010004          ; 0215B27C
	.word    0x00000090          ; 0215B280
	.word    0x00040000          ; 0215B284
	.word    0x00900002          ; 0215B288
	.word    0x00000000          ; 0215B28C
	.word    0x00010002          ; 0215B290
	.word    0x00040001          ; 0215B294
	.word    0x00E80001          ; 0215B298
	.word    0x00000000          ; 0215B29C
	.word    0x00020004          ; 0215B2A0
	.word    0x000000E8          ; 0215B2A4
	.word    0x00020000          ; 0215B2A8
	.word    0x00020001          ; 0215B2AC
	.word    0x00010004          ; 0215B2B0
	.word    0xFFFF0090          ; 0215B2B4
	.word    0x00040000          ; 0215B2B8
	.word    0x00900002          ; 0215B2BC

