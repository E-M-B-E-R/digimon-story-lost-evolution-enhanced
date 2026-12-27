; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x244, 0x244, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xA7E, 0    ;= "^P... Please listen to my request... There's a Digimon that I really look up to... I want to borrow the shotgun that they carry with them... Their name is Beelzemon, they live in Angler Tunnel. Living there must be... So cool... ^P, I'm counting on you."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L0240
L00A0:
    if_quest_171           L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xA7F, 0    ;= "The shotgun that Beelzemon at Angler Tunnel carries... That's what I long for... I'm counting on you, ^P."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L0240
L011C:
    if_quest_171           L0240, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xA80, 0    ;= "This is Beelzemon's... It's so awesome! I'll be sure to return this later...! I'll become a Digimon suited to carry this shotgun! ^P, Here's my promised reward."
    textbox_close_92
    give_item_121          0x33E, -1    ;= "Spare Gun"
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
    digimon_say_159        0, v0, 0xA82, 0    ;= "The Digimon suited for this shotgun... Is Beelzemon, for sure."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0240:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
