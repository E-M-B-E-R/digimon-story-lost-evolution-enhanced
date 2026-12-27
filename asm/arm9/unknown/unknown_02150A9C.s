; unknown/unknown_02150A9C.s  0x02150A9C-0x02150AAC  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


Sub_02150A9C::
; Leaf function (calls nothing)
; thumb at 0x02150A9C, 0x10 bytes
; called from 0 known site(s)
	.thumb
	push     {r1, r3, r6, lr}         ; 02150A9C 4ab5
	lsls     r5, r5, #0x19            ; 02150A9E 6d06
	str      r0, [r0, #0x38]          ; 02150AA0 8063
	stm      r4!, {r0, r3, r4, r5}    ; 02150AA2 39c4
	ldrsh    r2, [r4, r2]             ; 02150AA4 a25e
	lsls     r0, r7, #0xc             ; 02150AA6 3803
	movs     r1, r0                   ; 02150AA8 0100
	bx       r0                       ; 02150AAA 0147

