@module arm9
@replace DropTableOpen 0x020B37A0 0x40 arm ; unedited B2B9E25F
	push {r4, lr}
	ldr r4, Pool_020B37D8
	ldr r0, [r4, #4]
	cmp r0, #0
	bne .loc_020B37C4
	ldr r0, Pool_020B37DC
	mov r1, #1
	bl FsLoadFile
	str r0, [r4, #4]
.loc_020B37C4:
	ldr r0, Pool_020B37D8
	ldr r1, [r0, #0x18]
	add r1, r1, #1
	str r1, [r0, #0x18]
	pop {r4, pc}
Pool_020B37D8:
	.word 0x0223A7D0
Pool_020B37DC:
	.word 0x02159BAC
