@module overlay9_0002
@replace BattleCalcReward 0x02240214 0xF0 arm ; unedited 34FB04F3
	push {r4, lr}
	mov r4, #0
	ldr r3, Pool_022402F8
	mov r2, r4
.loc_02240224:
	ldrsh r1, [r3, #0x28]
	cmp r1, #0
	blt .loc_02240250
	ldrsb r1, [r3, #0x6e]
	cmp r1, #0x10
	bge .loc_02240250
	cmp r0, #0
	ldreq r1, [r3, #0x20]
	addeq r4, r4, r1
	ldrne r1, [r3, #0x24]
	addne r4, r4, r1
.loc_02240250:
	add r1, r2, #1
	lsl r1, r1, #0x10
	asr r2, r1, #0x10
	cmp r2, #5
	add r3, r3, #0x114
	blt .loc_02240224
	cmp r0, #0
	bne .loc_022402B8
	mov r0, #0x17
	bl BattleSub_022523A0
	cmp r0, #0
	mulne r1, r4, r0
	ldrne r0, Pool_022402FC
	umullne r0, r2, r1, r0
	addne r4, r4, r2, lsr #5
	mov r0, #0x17
	bl BattleSub_02252418
	cmp r0, #0
	mulne r1, r4, r0
	ldrne r0, Pool_022402FC
	umullne r0, r2, r1, r0
	ldr r0, Pool_02240300
	addne r4, r4, r2, lsr #5
	ldr r0, [r0]
	add r4, r4, r0
	b .loc_022402F0
.loc_022402B8:
	mov r0, #0x16
	bl BattleSub_022523A0
	cmp r0, #0
	mulne r1, r4, r0
	ldrne r0, Pool_022402FC
	umullne r0, r2, r1, r0
	addne r4, r4, r2, lsr #5
	mov r0, #0x16
	bl BattleSub_02252418
	cmp r0, #0
	mulne r1, r4, r0
	ldrne r0, Pool_022402FC
	umullne r0, r2, r1, r0
	addne r4, r4, r2, lsr #5
.loc_022402F0:
	mov r0, r4
	pop {r4, pc}
Pool_022402F8:
	.word 0x022601F4
Pool_022402FC:
	.word 0x51EB851F
Pool_02240300:
	.word 0x0225FB18
