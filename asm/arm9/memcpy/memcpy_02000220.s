; memcpy/memcpy_02000220.s  0x02000220-0x02000224  (memcpy)
; Memory copy/fill helpers. Categories are heuristic.

	.text


BiosCpuset_02000220::
; Thin wrapper around BIOS call CpuSet
; BIOS calls: CpuSet
; thumb at 0x02000220, 0x4 bytes, class: memcpy
; called from 1 known site(s)
	.thumb
	; BIOS CpuSet
	svc      #0xb                     ; 02000220 0bdf
	bx       lr                       ; 02000222 7047

