; HP and MP bars drain 8x faster: 8% of the change per frame instead of 1%.
; Three functions of the battle overlay update the bars, each with its own copy of the number (a 32-bit float).
@module overlay9_0002
@org 0x022427CC arm                 ; battle_hp_mp_bar_retarget
    .word 0x3da3d70a                ; 0.08, was 0x3c23d70a (0.01)
@org 0x02247E6C arm                 ; battle_hp_mp_bar_retarget_b
    .word 0x3da3d70a
@org 0x0223BE0C arm                 ; battle_draw_hp_text_a
    .word 0x3da3d70a
