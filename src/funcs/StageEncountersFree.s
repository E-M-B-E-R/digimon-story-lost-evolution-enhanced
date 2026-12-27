@module arm9
@replace StageEncountersFree 0x020B3578 0x44 arm ; unedited BA9DC51C
	push {r4, lr}
	ldr r0, Pool_020B35B4
	ldr r4, [r0, #0xc]
	cmp r4, #0
	popeq {r4, pc}
	beq .loc_020B3594
	bl AllocCountDec
.loc_020B3594:
	ldr r0, Pool_020B35B8
	mov r1, r4
	ldr r0, [r0]
	bl HeapFree
	ldr r0, [pc, #8]
	mov r1, #0
	str r1, [r0, #0xc]
	pop {r4, pc}
Pool_020B35B4:
	.word 0x0223A7D0
Pool_020B35B8:
	.word 0x02173614
