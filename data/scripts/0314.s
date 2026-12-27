; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x244, 0x244, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x969, 0    ;= "Yo, ^P! Thanks for coming! This is kind of random, but I really looove sap! But I love the Shocking Sap that Lalamon makes most of all! I wanna eat some electrifying Shocking Sap right now! So please, ^P! Go to Chip Forest and get some Shocking Sap from Lalamon!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L0240
L00A0:
    if_quest_171           L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x96A, 0    ;= "Shocking Sap has this simply electrifying taste to it! It's incredibly delicious! Go to Chip Forest and get some Shocking Sap from Lalamon!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L0240
L011C:
    if_quest_171           L0240, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x96B, 0    ;= "There's an incredibly delicious scent coming from you, ^P! Wow! Its some Shocking Sap! You did it! I've got chills! Thank you, ^P! Here's my thanks!"
    textbox_close_92
    give_item_121          0x31F, -1    ;= "Striking Sap"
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
    digimon_say_159        0, v0, 0x96D, 0    ;= "Whoa... E-electrifying...!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0240:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
