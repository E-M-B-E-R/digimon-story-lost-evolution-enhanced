@module arm9
@replace StageEncounterPick 0x020B3450 0x128 arm ; unedited 0A4F8D47
	push {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	ldr r0, Pool_020B3574
	ldr r1, [sl, #8]
	ldr r0, [r0]
	lsl r1, r1, #2
	mov r2, #4
	mvn fp, #0
	bl HeapAlloc
	movs r8, r0
	beq .loc_020B3480
	bl AllocCountInc
.loc_020B3480:
	ldr r0, Pool_020B3574
	ldr r1, [sl, #8]
	ldr r0, [r0]
	lsl r1, r1, #2
	mov r2, #4
	bl HeapAlloc
	movs sb, r0
	beq .loc_020B34A4
	bl AllocCountInc
.loc_020B34A4:
	ldr r0, [sl, #8]
	mov r6, #0
	mov r7, r6
	mov r5, r6
	cmp r0, #0
	ble .loc_020B34F8
.loc_020B34BC:
	mov r0, sl
	mov r1, r5
	bl StageEncounterGet
	mov r4, r0
	bl StageEncounterIsEligible
	cmp r0, #0
	ldrne r0, [r4, #0x14]
	strne r5, [r8, r7, lsl #2]
	addne r6, r6, r0
	strne r6, [sb, r7, lsl #2]
	ldr r0, [sl, #8]
	add r5, r5, #1
	addne r7, r7, #1
	cmp r5, r0
	blt .loc_020B34BC
.loc_020B34F8:
	cmp r7, #0
	beq .loc_020B3534
	lsl r0, r6, #0x10
	lsr r0, r0, #0x10
	bl RandRange
	cmp r7, #0
	mov r2, #0
	ble .loc_020B3534
.loc_020B3518:
	ldr r1, [sb, r2, lsl #2]
	cmp r0, r1
	ldrlt fp, [r8, r2, lsl #2]
	blt .loc_020B3534
	add r2, r2, #1
	cmp r2, r7
	blt .loc_020B3518
.loc_020B3534:
	cmp r8, #0
	beq .loc_020B3540
	bl AllocCountDec
.loc_020B3540:
	ldr r0, Pool_020B3574
	mov r1, r8
	ldr r0, [r0]
	bl HeapFree
	cmp sb, #0
	beq .loc_020B355C
	bl AllocCountDec
.loc_020B355C:
	ldr r0, Pool_020B3574
	mov r1, sb
	ldr r0, [r0]
	bl HeapFree
	mov r0, fp
	pop {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
Pool_020B3574:
	.word 0x02173614
