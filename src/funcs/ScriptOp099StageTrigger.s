@module arm9
@replace ScriptOp099StageTrigger 0x020A0D2C 0x100 arm ; unedited DF3C77A9
	push {r4, r5, r6, r7, r8, lr}
	bl ScriptGetContext
	mov r6, r0
	bl ScriptReadArg
	lsl r0, r0, #0x10
	asr r5, r0, #0x10
	bl ScriptReadArg
	mov r4, r0
	mov r0, #5
	bl OverlayLoad
	bl #0x2264100
	cmp r0, #0
	moveq r4, #0
	cmn r5, #1
	strhne r5, [r6, #0xc4]
	bne .loc_020A0D78
	ldrsh r0, [r6, #0xb0]
	bl StageMapDefaultStage
	strh r0, [r6, #0xc4]
.loc_020A0D78:
	ldrsh r0, [r6, #0xc4]
	cmn r0, #1
	popeq {r4, r5, r6, r7, r8, pc}
	mov r7, #0
	bl StageDataOpen
	ldrsh r0, [r6, #0xb0]
	bl StageMapRecordGet
	mov r5, r0
	ldrsh r0, [r6, #0xc4]
	bl StageEncountersLoad
	ldr r1, [r5, #0x20]
	mov r6, r0
	tst r1, #1
	movne r8, #2
	ldr r0, [r5, #0x30]
	moveq r8, #1
	cmn r0, #1
	addeq r7, r7, #1
	beq .loc_020A0DD8
	bl EventFlagTest
	ldr r1, [r5, #0x20]
	and r1, r1, #2
	teq r1, r0
	addeq r7, r7, #1
.loc_020A0DD8:
	ldr r0, [r5, #0x34]
	cmn r0, #1
	addeq r7, r7, #1
	beq .loc_020A0DFC
	bl EventFlagTest
	ldr r1, [r5, #0x20]
	and r1, r1, #4
	teq r1, r0
	addeq r7, r7, #1
.loc_020A0DFC:
	cmp r7, r8
	blt .loc_020A0E20
	mov r5, #0
	mov r0, r5
	bl ScriptSub_020ABD14
	mov r0, r5
	mov r1, r4
	ldm r6, {r2, r3}
	bl ScriptEncounterZoneSet
.loc_020A0E20:
	bl StageEncountersFree
	bl StageDataClose
	pop {r4, r5, r6, r7, r8, pc}
