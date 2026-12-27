@module arm9
@replace DropRowGet 0x020B3838 0x2C arm ; unedited 6A7DFEB4
	ldr r1, Pool_020B3860
	ldr r2, [r1, #4]
	cmp r2, #0
	moveq r0, #0
	bxeq lr
	cmp r0, #0xf7
	movhs r0, #0
	movlo r1, #0x30
	mlalo r0, r1, r0, r2
	bx lr
Pool_020B3860:
	.word 0x0223A7D0
