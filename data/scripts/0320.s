; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x244, 0x244, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x9E0, 0    ;= "Grrrr! ^P! I'm so angry right now! Matadormon stole my Caterpillar Track! Thanks to that, now I can't move! Please help me get my Caterpillar Track back! Matadormon is at Pixel Desert!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L0240
L00A0:
    if_quest_171           L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x9E1, 0    ;= "Feet! If only I had feet! Grrr...! I can't move...! I can't do my training! Please go to Pixel Desert!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L0240
L011C:
    if_quest_171           L0240, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x9E2, 0    ;= "Grrr! It's my Caterpillar Track! Thanks, ^P! With this, now I can finally get to my training! Yahoo! Here, take this reward!"
    textbox_close_92
    give_item_121          0x32D, -1    ;= "Caterpiller Track"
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
    digimon_say_159        0, v0, 0x9E4, 0    ;= "Grrr! It's easy to move again, just like before!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0240:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
