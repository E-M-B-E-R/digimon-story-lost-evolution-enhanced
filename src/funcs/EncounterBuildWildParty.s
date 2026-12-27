@module arm9
@replace EncounterBuildWildParty 0x020A0410 0x11C arm ; unedited B81C5CDE
	push {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x14
	mov sb, r0
	mov r4, r1
	bl StageDataOpen
	bl DropTableOpen
	ldrsh r0, [sb, #0x28]
	bl StageEncountersLoad
	mov r6, r0
	mov r0, r4
	bl StageMapRecordGet
	mov r4, r0
	mov r0, #0x64
	bl RandRange
	ldr r1, [r4, #0x3c]
	mov r8, #1
	cmp r0, r1
	ldrge r8, [r4, #0x38]
	mov r1, #0
	add r0, sp, #0
.loc_020A0460:
	str r1, [r0, r1, lsl #2]
	add r1, r1, #1
	cmp r1, #5
	blt .loc_020A0460
	mov r7, #0
	add r4, sp, #0
	mov r5, #5
.loc_020A047C:
	mov r0, r5
	bl RandRange
	cmp r0, r7
	beq .loc_020A04B4
	ldr r2, [r4, r0, lsl #2]
	ldr r1, [r4, r7, lsl #2]
	sub r2, r2, r1
	str r2, [r4, r7, lsl #2]
	ldr r1, [r4, r0, lsl #2]
	sub r1, r1, r2
	str r1, [r4, r0, lsl #2]
	ldr r0, [r4, r7, lsl #2]
	add r0, r0, r1
	str r0, [r4, r7, lsl #2]
.loc_020A04B4:
	add r7, r7, #1
	cmp r7, #5
	blt .loc_020A047C
	cmp r8, #0
	mov r4, #0
	ble .loc_020A0518
	add r5, sp, #0
.loc_020A04D0:
	mov r0, r6
	bl StageEncounterPick
	mov r1, r0
	mov r0, r6
	bl StageEncounterGet
	ldr r2, [r0]
	add r1, sb, r4, lsl #1
	strh r2, [r1, #0xc]
	ldr r0, [r0, #0x18]
	bl DropRowRoll
	add r3, sb, r4, lsl #1
	ldr r2, [r5, r4, lsl #2]
	add r1, sb, r4
	strh r0, [r3, #0x2a]
	add r4, r4, #1
	strb r2, [r1, #0x1c]
	cmp r4, r8
	blt .loc_020A04D0
.loc_020A0518:
	bl StageEncountersFree
	bl DropTableClose
	bl StageDataClose
	add sp, sp, #0x14
	pop {r4, r5, r6, r7, r8, sb, pc}
