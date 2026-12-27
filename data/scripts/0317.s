; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x340, 0x340, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L01A8, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x9C0, 0    ;= "^P! I have a request for you! I have a new medicine I'd like to test out. But everyone runs away at the mere sight of me... So could I ask you to help test the medicine in my stead? I'll give you three samples to distribute in Register Jungle. I'm counting on you."
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x327, 1    ;= "Special Medicine A"
    say_93                 0, 0, 0x9C1    ;= "Obtained a Key Item! Suspicious Medicine A"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x328, 1    ;= "Special Medicine B"
    say_93                 0, 0, 0x9C2    ;= "Obtained a Key Item! Suspicious Medicine B"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x329, 1    ;= "Special Medicine C"
    say_93                 0, 0, 0x9C3    ;= "Obtained a Key Item! Suspicious Medicine C"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L033C
L01A8:
    if_quest_171           L0224, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x9C4, 0    ;= "It's delicious! It's healthy! You'll be invigorated with one sip! That's all you've gotta say. You've got absolutely nothing to worry about."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L033C
L0224:
    if_quest_171           L033C, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0x9C5, 0    ;= "I see you distributed all three samples, thank you! Hm? What kind of medicine is it...? .........That's a secret! Don't worry about it! Really! It's totally fiiine! Here's your reward!"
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
    digimon_say_159        0, v0, 0x9C6, 0    ;= "Don't worry about it! It's totally fine!"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L033C:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
