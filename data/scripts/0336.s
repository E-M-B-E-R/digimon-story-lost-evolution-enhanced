; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x25C, 0x25C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xACB, 0    ;= "Wait, ^P! I can't stand this any longer! There's a guy who raids the ruins at Class Desert! The ruins' relics are also being stolen one after the other! Isn't it terrible? I can't allow this to continue! ^P! Get the treasures from Class Desert! First, find the Jewel Shard and the Gold Shard! If you follow the clues, it should lead you to the culprit!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L0258
L00A0:
    if_quest_171           L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xACC, 0    ;= "First, find the Jewel Shard and the Gold Shard! If you follow the clues, it should lead you to the culprit! They should be in Class Desert! Please don't forget!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L0258
L011C:
    if_quest_171           L0258, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xACD, 0    ;= "Welcome back, ^P! I've been waiting! And you've managed to bring the treasure back in one piece! ...I bet you were tempted to take these treasures for yourself... ...Just kidding! You, of all people, would never do something like that! Right...? Alright, here's your reward! Thanks, ^P!"
    textbox_close_92
    give_item_121          0x342, -1    ;= "Gem Fragment"
    give_item_121          0x343, -1    ;= "Golden Shard"
    give_item_121          0x344, -1    ;= "Golden Mask"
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
    digimon_say_159        0, v0, 0xAD1, 0    ;= "With this, I can finally relax! I knew you could do it, ^P! I'll be counting on you from now on!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0258:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
