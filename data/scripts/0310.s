; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x238, 0x238, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x949, 0    ;= "Greetings, ^P. I remember finding a positively beautiful DigiFlower earlier... But I've completely forgotten where it was. I'm pretty sure it was somewhere around Login Mountain. Could I trouble you to help me look for it?"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L0234
L00A0:
    if_quest_171           L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x94A, 0    ;= "It was a very large pink and yellow flower! I remember seeing it somewhere around Login Mountain... Could I trouble you to help me look for it?"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L0234
L011C:
    if_quest_171           L0234, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x94B, 0    ;= "I see... So it was a Sunflowmon... And it was so beautiful, too... I'm sorry to have troubled you with this, ^P. But I'm delighted that you did your best to help look for it! It's not much, but please take this as a reward."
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
    digimon_say_159        0, v0, 0x94C, 0    ;= "Still, the fact it was a Sunflowmon sure is a surprise. I was hoping to make it into a pressed flower... But I guess that's impossible now, sigh..."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0234:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
