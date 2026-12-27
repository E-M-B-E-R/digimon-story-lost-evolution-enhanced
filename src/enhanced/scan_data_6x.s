; Every scan gives 6x the scan data.
; battle_scan_gain (0x02252800) returns the percentage of one scan. Its caller shows that value and adds it to the dex, so both
; agree. The errors -1 and -2 leave the function elsewhere. The dex stops at 255.
@module overlay9_0002
@org 0x0225290C arm
    bl ScanGain6x                   ; was: mov r0, r5 (lr is already saved here)

@module arm9
@free ScanGain6x arm
    add r0, r5, r5, lsl #1
    lsl r0, r0, #1
    bx lr
