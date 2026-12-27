; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x2E8, 0x2E8, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L0150, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x936, 0    ;= "I just had a brilliant idea! I was just thinking of how to get your name more out there! That's when I thought of making cards! You'll become super popular in no time, handing these out! Could you try handing out these two cards at Packet Coast?"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x31B, 1    ;= "Business Card A"
    say_93                 0, 0, 0x937    ;= "Obtained a key item! Popularity Card A"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x31C, 1    ;= "Business Card B"
    say_93                 0, 0, 0x938    ;= "Obtained a key item! Popularity Card B"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L02E4
L0150:
    if_quest_171           L01CC, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x939, 0    ;= "As for who... Tanemon and Kokuwamon should be at Packet Coast! Try giving out these two cards to them!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L02E4
L01CC:
    if_quest_171           L02E4, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x93A, 0    ;= "Great work, have you managed to give both cards away...? That's wonderful! Now everyone will acknowledge you as a Tamer, I'm sure! Here's your reward! Use it wisely!"
    textbox_close_92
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
    digimon_say_159        0, v0, 0x93B, 0    ;= "Everyone's been waiting for a Tamer to arrive... I wish you luck from here on, ^P."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L02E4:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
