; Defeated enemies give 8x the EXP.
; battle_calc_reward (0x02240214) adds up the EXP or Bits of a battle. The result screen and the payout both call it. This is
; the end of its EXP branch, after all bonuses; r4 = total.
@module overlay9_0002
@org 0x022402B4 arm
    b BattleExp8x                   ; was: b 0x022402F0

@module arm9
@free BattleExp8x arm
    lsl r4, r4, #3
    b 0x022402f0
