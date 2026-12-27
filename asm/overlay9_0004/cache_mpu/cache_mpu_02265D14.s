; cache_mpu/cache_mpu_02265D14.s  0x02265D14-0x02265EA0  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


Thunk_02265D14::
; Thunk/veneer: forwards control to another routine
; thumb at 0x02265D14, 0xF4 bytes, class: cache_mpu
; called from 0 known site(s)
	.thumb
	push     {r0, r1, r5, r6, r7, lr} ; 02265D14 e3b5
	b        .loc_022657DA            ; 02265D16 60e5
	.word    0xE2CB5BC4          ; 02265D18
	.word    0xE7C9B789          ; 02265D1C
	.word    0xE5C56F13          ; 02265D20
	.word    0xE51BDE27          ; 02265D24
	.word    0xE5B6BC48          ; 02265D28
	.word    0xE223389D          ; 02265D2C
	.word    0xE187313E          ; 02265D30
	.word    0x3B059DA7          ; 02265D34
	.word    0xE354C4BB          ; 02265D38
	.word    0xE2045577          ; 02265D3C
	.word    0xE81D6115          ; 02265D40
	.word    0xFFFFFABE          ; 02265D44
	.word    0x197827AD          ; 02265D48
	.word    0xE295D1E1          ; 02265D4C
	.word    0xE270AC87          ; 02265D50
	.word    0xE129890E          ; 02265D54
	.word    0xE113D21D          ; 02265D58
	.word    0xE3A76429          ; 02265D5C
	.word    0xE10EF880          ; 02265D60
	.word    0xE15DE105          ; 02265D64
	.word    0xE13B620A          ; 02265D68
	.word    0xE176D42F          ; 02265D6C
	.word    0xE1EDB856          ; 02265D70
	.word    0xEA000471          ; 02265D74
	.word    0xE19B50AD          ; 02265D78
	.word    0xE1B6B15D          ; 02265D7C
	.word    0xE16D72B5          ; 02265D80
	.word    0xE19AF56D          ; 02265D84
	.word    0xEA0004B4          ; 02265D88
	.word    0xE251AACD          ; 02265D8C
	.word    0xE13F85C8          ; 02265D90
	.word    0x038F0B92          ; 02265D94
	.word    0x135E1727          ; 02265D98
	.word    0xE2FC2E4E          ; 02265D9C
	.word    0xE21583DF          ; 02265DA0
	.word    0xE8031983          ; 02265DA4
	.word    0x197827AD          ; 02265DA8
	.word    0xE295D1E1          ; 02265DAC
	.word    0xE270AC87          ; 02265DB0
	.word    0xE129890E          ; 02265DB4
	.word    0xE113D21D          ; 02265DB8
	.word    0xE3A76429          ; 02265DBC
	.word    0xE10EF880          ; 02265DC0
	.word    0xE15DE105          ; 02265DC4
	.word    0xE13B620A          ; 02265DC8
	.word    0xE176D42F          ; 02265DCC
	.word    0xE1EDB856          ; 02265DD0
	.word    0xEA000459          ; 02265DD4
	.word    0xE19B50AD          ; 02265DD8
	.word    0xE1B6B15D          ; 02265DDC
	.word    0xE16D72B5          ; 02265DE0
	.word    0xE19AF56D          ; 02265DE4
	.word    0xEA0004D9          ; 02265DE8
	.word    0xE251AACD          ; 02265DEC
	.word    0xE13F85C8          ; 02265DF0
	.word    0x038F0B92          ; 02265DF4
	.word    0x135E1727          ; 02265DF8
	.word    0xE2FC2E4E          ; 02265DFC
	.word    0xE21583DF          ; 02265E00
	.word    0xE8031983          ; 02265E04


CacheMpu_02265E08::
; General logic (not yet identified)
; arm at 0x02265E08, 0x98 bytes, class: cache_mpu
; calls: Ov4DecryptCodeBlocks
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 02265E08 00402de9
	add      r0, pc, #4               ; 02265E0C 04008fe2
	bl       Ov4DecryptCodeBlocks     ; 02265E10 33fcffeb
	ldm      sp!, {pc}                ; 02265E14 0080bde8
	.word    0x02266F38          ; 02265E18
	.word    0x02267424          ; 02265E1C
	.word    0x0226701C          ; 02265E20
	.word    0x022673D0          ; 02265E24
	.word    0x02267058          ; 02265E28
	.word    0x02267494          ; 02265E2C
	.word    0x0226714C          ; 02265E30
	.word    0x02267498          ; 02265E34
	.word    0x02267248          ; 02265E38
	.word    0x02267400          ; 02265E3C
	.word    0x022672A8          ; 02265E40
	.word    0x02267400          ; 02265E44
	.word    0x02266FC4          ; 02265E48
	.word    0x022673F8          ; 02265E4C
	.word    0x00000000          ; 02265E50
	.word    0x00000000          ; 02265E54
	.word    0xEBB6DF66          ; 02265E58
	.word    0xE42F6211          ; 02265E5C
	.word    0xEF56B5AA          ; 02265E60
	.word    0xE5B903FD          ; 02265E64
	.word    0xE7D29154          ; 02265E68
	.word    0xE859697C          ; 02265E6C
	.word    0xFF40F6FF          ; 02265E70
	.word    0x0000CEFF          ; 02265E74
	; func pointer -> CacheMpu_022647AC
	.word    0x022647AC          ; 02265E78
	; func pointer -> CacheMpu_02264E48
	.word    0x02264E48          ; 02265E7C
	; func pointer -> CacheMpu_022650E0
	.word    0x022650E0          ; 02265E80
	; func pointer -> CacheMpu_022659E0
	.word    0x022659E0          ; 02265E84
	; func pointer -> CacheMpu_02265E08
	.word    0x02265E08          ; 02265E88
	.word    0x00000000          ; 02265E8C
	.word    0x00000000          ; 02265E90
	.word    0x00000000          ; 02265E94
	.word    0x00000000          ; 02265E98
	.word    0x00000000          ; 02265E9C

