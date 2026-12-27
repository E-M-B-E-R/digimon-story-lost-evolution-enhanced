; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x25C, 0x25C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xA66, 0    ;= "U-ummm... ^P... Could you listen to my request...? I was in a state of despair earlier, and while at Wizard Temple... I accidently threw away three different rings... But now I really need to get them back... Please! Can you help me find those rings!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L0258
L00A0:
    if_quest_171           L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xA67, 0    ;= "I brought ruby, onyx and diamond rings to Wizard Temple... And then I just... tossed them away... just like that..."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L0258
L011C:
    if_quest_171           L0258, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xA68, 0    ;= "Oh, ^P... W-welcome back... You've collected all three of the rings I lost...! With these, I can make a brand new ring! Thanks, ^P...! This is a token of my gratitude!"
    textbox_close_92
    give_item_121          0x33B, -1    ;= "Ruby Ring"
    give_item_121          0x33C, -1    ;= "Onyx Ring"
    give_item_121          0x33D, -1    ;= "Diamond Ring"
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
    digimon_say_159        0, v0, 0xA6C, 0    ;= "N-next time I won't throw my stuff away in such a huff..."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0258:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
