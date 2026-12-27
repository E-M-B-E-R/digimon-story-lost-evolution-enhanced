; cache_mpu/cache_mpu_022647AC.s  0x022647AC-0x022647BC  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


CacheMpu_022647AC::
; General logic (not yet identified)
; arm at 0x022647AC, 0x10 bytes, class: cache_mpu
; calls: Ov4DecryptCodeBlocks
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 022647AC 00402de9
	add      r0, pc, #4               ; 022647B0 04008fe2
	bl       Ov4DecryptCodeBlocks     ; 022647B4 ca0100eb
	ldm      sp!, {pc}                ; 022647B8 0080bde8

