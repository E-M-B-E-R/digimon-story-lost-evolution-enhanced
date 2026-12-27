; cache_mpu/cache_mpu_022659E0.s  0x022659E0-0x022659F0  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


CacheMpu_022659E0::
; General logic (not yet identified)
; arm at 0x022659E0, 0x10 bytes, class: cache_mpu
; calls: Ov4DecryptCodeBlocks
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 022659E0 00402de9
	add      r0, pc, #4               ; 022659E4 04008fe2
	bl       Ov4DecryptCodeBlocks     ; 022659E8 3dfdffeb
	ldm      sp!, {pc}                ; 022659EC 0080bde8

