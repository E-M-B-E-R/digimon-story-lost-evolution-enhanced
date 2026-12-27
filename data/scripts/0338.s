; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x238, 0x238, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xAD9, 0    ;= "^P! Hear me out! Last night while I was staring at the stars... I saw something bright zoom right through the sky! Could it have possibly been... A DigiShip? Maybe another Tamer has come! It looks like it landed somewhere on Proxy Island... You should really go and check it out!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L0234
L00A0:
    if_quest_171           L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xADA, 0    ;= "It looks like some sort of DigiShip came from the sky, And it landed somewhere on Proxy Island! You should really go and check it out!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L0234
L011C:
    if_quest_171           L0234, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xADB, 0    ;= "Welcome back, ^P! Huh? It wasn't a DigiShip? That's a shame... So it was a false alarm thanks to Justimon, huh... In any case, thanks for your efforts. Here, take this."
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
    digimon_say_159        0, v0, 0xADC, 0    ;= "In any case... He collided with a shooting star...? Just what kind of training was that guy doing...?"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0234:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
