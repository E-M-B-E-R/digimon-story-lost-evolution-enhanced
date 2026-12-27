@module arm9
@replace DropTableClose 0x020B37E0 0x58 arm ; unedited 01E4B627
	push {r4, lr}
	ldr r0, Pool_020B3830
	ldr r4, [r0, #4]
	cmp r4, #0
	ldrne r1, [r0, #0x18]
	subne r1, r1, #1
	strne r1, [r0, #0x18]
	cmpne r1, #1
	popge {r4, pc}
	cmp r4, #0
	beq .loc_020B3810
	bl AllocCountDec
.loc_020B3810:
	ldr r0, Pool_020B3834
	mov r1, r4
	ldr r0, [r0]
	bl HeapFree
	ldr r0, [pc, #8]
	mov r1, #0
	str r1, [r0, #4]
	pop {r4, pc}
Pool_020B3830:
	.word 0x0223A7D0
Pool_020B3834:
	.word 0x02173614
