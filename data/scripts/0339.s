; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3A4, 0x3A4, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xAE5, 0    ;= "You're late, ^P! I've been waiting forever! My shoulders have been aching something fierce! But I heard that there are some good hot springs in Chrome Mine. Would you go confirm that rumor for me?"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L03A0
L00A0:
    if_quest_171           L0270, 1
    if_flag_47             L013C, 0x797, 1    ;= "quest 44 started: A great discovery! The Chrome Hot Springs!"
    if_flag_47             L013C, 0x798, 0    ;= "quest 44 step 2 done: A great discovery! The Chrome Hot Springs!"
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xAE6, 0    ;= "Hurry, please! I really want to check out the hot springs everyone's talking about! What kind of hot spring is it, I wonder?! Geez, hurry up and find out for me, will you?!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    goto_10                L03A0
L013C:
    if_flag_47             L01D4, 0x798, 1    ;= "quest 44 step 2 done: A great discovery! The Chrome Hot Springs!"
    if_flag_47             L01D4, 0x799, 0    ;= "quest 44 step 3 done: A great discovery! The Chrome Hot Springs!"
    flag_set_45            0x799    ;= "quest 44 step 3 done: A great discovery! The Chrome Hot Springs!"
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xAE7, 0    ;= "Oh, welcome back! So you found the hot spring... And you... brought it back... right...? What do you mean you didn't bring the hot spring back?? I don't believe you! Could you hurry up and bring back some Hot Spring Water, As well as some Bath Salts, please?!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    goto_10                L03A0
L01D4:
    if_flag_47             L0268, 0x799, 1    ;= "quest 44 step 3 done: A great discovery! The Chrome Hot Springs!"
    if_flags_any_49        L0268, 2, 0x79A, 0, 0x79B, 0    ;= "quest 44 step 4 done: A great discovery! The Chrome Hot Springs!" | "quest 44 step 5 done: A great discovery! The Chrome Hot Springs!"
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xAE8, 0    ;= "Make sure you bring back the Hot Spring Water and Bath Salts from the hot spring in Chrome Mine, got it?!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0268:
    jump_5                 L03A0
L0270:
    if_quest_171           L03A0, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xAE9, 0    ;= "Welcome back, ^P! So you brought back what I asked this time, right! Ehehehe, thank you! This should fix my shoulder! Here, take this for your troubles! Thanks again!"
    textbox_close_92
    give_item_121          0x346, -1    ;= "Hot Spring Water"
    give_item_121          0x347, -1    ;= "Bath Salt"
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
    digimon_say_159        0, v0, 0xAEC, 0    ;= "You really are a reliable Tamer! If you ever want to go to the hot springs, let me know!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L03A0:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
