@module arm9
@replace StageMapRecordGet 0x020B3390 0x24 arm ; unedited 09D68E00
	push {r3, lr}
	bl StageMapFindIndex
	cmn r0, #1
	ldrne r1, Pool_020B33B0
	moveq r0, #0
	ldrne r1, [r1, #0x10]
	addne r0, r1, r0, lsl #6
	pop {r3, pc}
Pool_020B33B0:
	.word 0x0223A7D0
