@module arm9
@replace StageEncountersLoad 0x020B33B4 0x6C arm ; unedited CD24447D
	push {r4, r5, r6, lr}
	ldr r1, Pool_020B3410
	mov r6, r0
	ldr r0, [r1]
	ldr r1, Pool_020B3414
	mov r2, #4
	bl HeapAlloc
	movs r5, r0
	beq .loc_020B33DC
	bl AllocCountInc
.loc_020B33DC:
	ldr r4, Pool_020B3418
	ldr r0, Pool_020B341C
	ldr r3, Pool_020B3414
	mov r2, r5
	str r5, [r4, #0xc]
	add r1, r6, #2
	bl FsReadFileRange
	ldr r1, [r4, #0xc]
	ldr r0, [r1, #0xc]
	add r0, r0, r1
	str r0, [r1, #0xc]
	ldr r0, [r4, #0xc]
	pop {r4, r5, r6, pc}
Pool_020B3410:
	.word 0x02173614
Pool_020B3414:
	.word 0x00004240
Pool_020B3418:
	.word 0x0223A7D0
Pool_020B341C:
	.word 0x02159B9C
