@module arm9
@replace StageMapFindIndex 0x020B35BC 0x40 arm ; unedited E3D3EC94
	push {r3, lr}
	ldr r1, Pool_020B35F8
	mvn ip, #0
	ldr lr, [r1, #0x10]
	mov r3, #0
	rsb r1, ip, #0x108
.loc_020B35D4:
	ldr r2, [lr, r3, lsl #6]
	cmp r0, r2
	moveq ip, r3
	beq .loc_020B35F0
	add r3, r3, #1
	cmp r3, r1
	blt .loc_020B35D4
.loc_020B35F0:
	mov r0, ip
	pop {r3, pc}
Pool_020B35F8:
	.word 0x0223A7D0
