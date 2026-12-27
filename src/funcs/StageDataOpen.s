@module arm9
@replace StageDataOpen 0x020B32F8 0x40 arm ; unedited F07E145B
	push {r4, lr}
	ldr r4, Pool_020B3330
	ldr r0, [r4, #0x10]
	cmp r0, #0
	bne .loc_020B331C
	ldr r0, Pool_020B3334
	mov r1, #0
	bl FsLoadFile
	str r0, [r4, #0x10]
.loc_020B331C:
	ldr r0, Pool_020B3330
	ldr r1, [r0, #0x14]
	add r1, r1, #1
	str r1, [r0, #0x14]
	pop {r4, pc}
Pool_020B3330:
	.word 0x0223A7D0
Pool_020B3334:
	.word 0x02159B8C
