; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x244, 0x244, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x950, 0    ;= "H-hello, ^P. Do you mind listening to my request? I... I've decided to enter the Stone Contest...! But I'm no good at making a decision with my decorations... I'm thinking of using a DigiStone from Magnet Mine...! Could you please go get one for me, ^P?"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L0240
L00A0:
    if_quest_171           L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x951, 0    ;= "I heard that the DigiStones from Magnet Mine look really cool! If I could get my hands on it, I'll win the contest, no doubt!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L0240
L011C:
    if_quest_171           L0240, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x952, 0    ;= "Welcome back, ^P! Whoa, it's a DigiStone! It really does look super cool...! Thank you so much! I'll win the contest for sure, now! Oh yeah! I'd better give you your reward. Thank you so much, really!"
    textbox_close_92
    give_item_121          0x31D, -1    ;= "DigiStone"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_frame_79     v0, 0, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x954, 0    ;= "I just need to put this here, and then do this, and... Yeah! I think it's going well... W-wow... This is making me really nervous..."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0240:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
