; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x250, 0x250, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xA5A, 0    ;= "Hey, ^P, I had a brilliant idea! Tadaaah! Let's make snow cones over at Access Glacier! Isn't it just genius?! Help me out, ^P! Go get some Ice Flakes and Giant Ice right away! They're over at Access Glacier! Hurry!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L024C
L00A0:
    if_quest_171           L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xA5B, 0    ;= "What's up? Once you bring the items, you can try a cone, too! The Ice Flakes and Giant Ice are at Access Glacier! Find those two items and bring them here, please!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L024C
L011C:
    if_quest_171           L024C, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xA5C, 0    ;= "I knew you could do it, great job ^P! Just gotta shave the Giant Ice with the Ice Flakes... And with this tool, I'll make a Snow Cone! I'll let you know when its done! Okay, here's your reward, go ahead and take it!"
    textbox_close_92
    give_item_121          0x339, -1    ;= "Ice Shavings"
    give_item_121          0x33A, -1    ;= "Giant Iceberg"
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
    digimon_say_159        0, v0, 0xA5F, 0    ;= "First I gotta practice! Let's start by crushing this Giant Ice!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L024C:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
