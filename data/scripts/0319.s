; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x250, 0x250, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x9D8, 0    ;= "^P... I have a problem... Umm... I lost my tails... Umm... I dropped two of them... I think I dropped them when I went to Register Jungle... Could you please go find them?"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L024C
L00A0:
    if_quest_171           L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x9D9, 0    ;= "Even I get a little careless, sometimes... Please find my two tails in Register Jungle."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L024C
L011C:
    if_quest_171           L024C, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x9DA, 0    ;= "Oh, ^P! I found my tails! Looks like they were just hidden behind my other tails. I thought it was weird that I could have just lost my tails like that! ...Huh? You also found some tails, ^P...? Um... Then I guess I'll offer you my thanks, anyway... Anyway, thank you very much. This is for the trouble."
    textbox_close_92
    give_item_121          0x32B, -1    ;= "Kyubi Tail A"
    give_item_121          0x32C, -1    ;= "Kyubi Tail B"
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
    digimon_say_159        0, v0, 0x9DD, 0    ;= "I wonder whose tails these are..."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L024C:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
