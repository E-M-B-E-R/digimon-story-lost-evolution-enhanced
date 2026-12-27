@module arm9
@replace DropRowRoll 0x020B3864 0x50 arm ; unedited 3BFD7AE6
	push {r3, r4, r5, lr}
	mvn r5, #0
	bl DropRowGet
	movs r4, r0
	beq .loc_020B38AC
	mov r0, #0x3e8
	bl RandRange
	mov r3, #0
	mov r2, r3
.loc_020B3888:
	ldr r1, [r4, r2, lsl #3]
	add r3, r3, r1
	cmp r0, r3
	addlt r0, r4, r2, lsl #3
	ldrlt r5, [r0, #4]
	blt .loc_020B38AC
	add r2, r2, #1
	cmp r2, #6
	blt .loc_020B3888
.loc_020B38AC:
	mov r0, r5
	pop {r3, r4, r5, pc}
