; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x250, 0x250, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x9EF, 0    ;= "^P Sorry, but I have a request for you. My hobby is making hats, but... I was thinking I'd like to set up my own shop, soon... But I don't have enough materials to make more hats, So could you please find a Crest Feather and Silk Cloth? They should be in Limit Valley."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L024C
L00A0:
    if_quest_171           L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x9F0, 0    ;= "Hobbies vary from person to person... You can find a Crest Feather and Silk Cloth in Limit Valley."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L024C
L011C:
    if_quest_171           L024C, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x9F1, 0    ;= "Thank you for finding a Crest Feather and Silk Cloth. With these, I can make some nice hats. You can try one on later! It's be great if you could come take a look when I'm done! Here are some rewards, please take them."
    textbox_close_92
    give_item_121          0x32E, -1    ;= "Crest Feather"
    give_item_121          0x32F, -1    ;= "Silk Cloth"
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
    digimon_say_159        0, v0, 0x9F4, 0    ;= "I'll make a hat that suits you well!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L024C:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
