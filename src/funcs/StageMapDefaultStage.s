@module arm9
@replace StageMapDefaultStage 0x020B3420 0x30 arm ; unedited D9868FCE
	push {r4, lr}
	mov r4, r0
	bl StageDataOpen
	mov r0, r4
	bl StageMapRecordGet
	ldr r1, [r0, #0x20]
	tst r1, #0x10
	ldrne r4, [r0, #0xc]
	mvneq r4, #0
	bl StageDataClose
	mov r0, r4
	pop {r4, pc}
