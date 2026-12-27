@module arm9
@replace StageEncounterIsEligible 0x020B36E4 0xBC arm ; unedited 784CA658
	push {r3, r4, r5, r6, r7, lr}
	mov r6, #0
	mov r4, r0
	mov r7, r6
	mvn r5, #0
.loc_020B36F8:
	add r0, r4, r7, lsl #2
	ldr r0, [r0, #4]
	cmp r0, r5
	addeq r6, r6, #1
	beq .loc_020B3734
	cmp r0, #0
	ble .loc_020B3724
	bl EventFlagTest
	cmp r0, #0
	addne r6, r6, #1
	b .loc_020B3734
.loc_020B3724:
	rsb r0, r0, #0
	bl EventFlagTest
	cmp r0, #0
	addeq r6, r6, #1
.loc_020B3734:
	add r7, r7, #1
	cmp r7, #2
	blt .loc_020B36F8
	mov r7, #0
	mvn r5, #0
.loc_020B3748:
	add r0, r4, r7, lsl #2
	ldr r0, [r0, #0xc]
	cmp r0, r5
	addeq r6, r6, #1
	beq .loc_020B3784
	cmp r0, #0
	ble .loc_020B3774
	bl EventFlagTest
	cmp r0, #0
	addne r6, r6, #1
	b .loc_020B3784
.loc_020B3774:
	rsb r0, r0, #0
	bl EventFlagTest
	cmp r0, #0
	addeq r6, r6, #1
.loc_020B3784:
	add r7, r7, #1
	cmp r7, #2
	blt .loc_020B3748
	mov r0, #1
	cmp r6, #4
	movne r0, #0
	pop {r3, r4, r5, r6, r7, pc}
