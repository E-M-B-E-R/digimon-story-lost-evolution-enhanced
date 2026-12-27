@module arm9
@replace RandRange 0x020791F4 0x38 arm ; unedited 6F3B781C
	push {r3, lr}
	ldr r2, Pool_02079228
	movs r1, r0
	ldr r0, [r2]
	moveq r1, #1
	rsb r0, r0, r0, lsl #3
	add r3, r0, #5
	lsr r0, r3, #0x10
	str r3, [r2]
	bl DivmodU32
	lsl r0, r1, #0x10
	lsr r0, r0, #0x10
	pop {r3, pc}
Pool_02079228:
	.word 0x02151A90
