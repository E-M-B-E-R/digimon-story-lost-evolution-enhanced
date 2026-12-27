; Fixed waits in battle are halved. Digimon idle animations are not touched.
@module overlay9_0002

; Two waits around a screen effect: 25 frames, was 50
@org 0x0223C8C4 arm
    cmp r0, #0x19
@org 0x0223C97C arm
    cmp r0, #0x19

; Counters of the result screen: 3 frames, was 6
@org 0x022417DC arm
    cmp r1, #3
@org 0x02241824 arm
    cmp r1, #3
@org 0x02241B18 arm
    cmp r1, #3
@org 0x02241B60 arm
    cmp r1, #3
