@module arm9
@replace ScriptOp096EncounterStart 0x020A0360 0xB0 arm ; unedited 10B0B731
	push {r3, r4, r5, lr}
	bl ScriptGetContext
	mov r4, r0
	ldr r0, [r4, #0xa4]
	mvn r5, #0
	cmp r0, r5
	beq .loc_020A0384
	bl ObjDestroy
	str r5, [r4, #0xa4]
.loc_020A0384:
	ldr r0, Pool_020A03FC
	ldr r0, [r0, #0xc]
	ldrsh r1, [r0, #0xc]
	cmn r1, #1
	bne .loc_020A03A0
	ldrsh r1, [r4, #0xb0]
	bl EncounterBuildWildParty
.loc_020A03A0:
	ldrh r1, [r4, #0x18]
	ldr r0, Pool_020A0400
	add r1, r1, #1
	lsl r1, r1, #0x10
	lsr r1, r1, #0x10
	bl TaskCreate
	ldr r3, Pool_020A0404
	mov r1, #0
	ldr r2, Pool_020A0408
	str r3, [r0, #0x10]
	str r2, [r0, #0x1c]
	str r1, [r0, #0x20]
	sub r1, r1, #1
	str r1, [r0, #0x24]
	str r4, [r0, #0x50]
	ldr r3, [r0, #0x14]
	ldr r2, Pool_020A03FC
	ldr r0, Pool_020A040C
	mov r1, #1
	str r3, [r2, #0x18]
	bl ScriptWaitFor
	bl ScriptClearRunFlag
	pop {r3, r4, r5, pc}
Pool_020A03FC:
	.word 0x022328F0
Pool_020A0400:
	.word EncounterTransitionTask
Pool_020A0404:
	.word Sub_020A09A4
Pool_020A0408:
	.word 0x4241544C
Pool_020A040C:
	.word Sub_020A09E8
