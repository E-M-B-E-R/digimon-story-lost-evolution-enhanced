; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x290, 0x290, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    if_quest_171           L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xABE, 0    ;= "^P... We've got trouble... It seems Dracmon's been stealing Items and Bits... It looks like he's being instructed by someone behind the scenes... Could you go check on him over at Graphics Board Central?"
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    quest_accept_174
    jump_5                 L028C
L00A0:
    if_quest_171           L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xABF, 0    ;= "This isn't good... I'm worried about Dracmon... Someone saw him over on Graphics Board Central, Please go and see what's going on, ^P."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    jump_5                 L028C
L011C:
    if_quest_171           L028C, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    digimon_say_159        0, v0, 0xAC0, 0    ;= "Welcome back, ^P! Dracmon was here earlier, and he dropped off a Blug Plate! He wants the Plate inserted into the Tree once it's repaired. He could have asked you himself, be he's just not that direct, is he? Here's a reward from the both of us. Thank you very much, ^P."
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x2AE, 1    ;= "GranDracmon"
    say_93                 0, 0, 0xAC1    ;= "Obtained a Bug Plate! GranDracmon"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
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
    digimon_say_159        0, v0, 0xAC2, 0    ;= "It seems Dracmon is happy that you care about him, ^P. Please continue to support him."
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L028C:
    exit_0
.data
.areas  ; id, then the x, y of 4 corners, clockwise
