@module arm9
@replace StageDataClose 0x020B3338 0x58 arm ; unedited 757F8AF0
	push {r4, lr}
	ldr r0, Pool_020B3388
	ldr r4, [r0, #0x10]
	cmp r4, #0
	ldrne r1, [r0, #0x14]
	subne r1, r1, #1
	strne r1, [r0, #0x14]
	cmpne r1, #1
	popge {r4, pc}
	cmp r4, #0
	beq .loc_020B3368
	bl AllocCountDec
.loc_020B3368:
	ldr r0, Pool_020B338C
	mov r1, r4
	ldr r0, [r0]
	bl HeapFree
	ldr r0, [pc, #8]
	mov r1, #0
	str r1, [r0, #0x10]
	pop {r4, pc}
Pool_020B3388:
	.word 0x0223A7D0
Pool_020B338C:
	.word 0x02173614
