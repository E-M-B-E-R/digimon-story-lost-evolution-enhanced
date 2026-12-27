; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5710, 0x577E, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x19, 0, 0
    music_play_41          0x14    ;= "bm200: prairie and coast"
    menu_script_69         L2668
    stage_trigger_99       -1, L2840
    call_6                 L0274
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L280C
    goto_10                L25A0
L008C:
    if_flag_47             L00F0, 0x44E, 1    ;= "story part 1"
    if_flag_47             L00F0, 0x490, 0
    actor_spawn_53         0x66, 0, 0xA, 0x1A1, 7, 1, 7, 2, 0, 0, 0
    actor_set_frame_79     0xA, 0x28, -1, 0
L00F0:
    if_flag_47             L0130, 0x5EC, 1    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    actor_spawn_53         0x190, L1824, 0x12, 0x1B5, 3, 1, 7, 2, 0, 0, 0
L0130:
    if_flag_47             L0170, 0x684, 1    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    actor_spawn_53         0x191, L1B68, 0x13, 0x1D7, 5, 1, 7, 2, 0, 0, 0
L0170:
    if_flag_47             L01B0, 0x6F1, 1    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    actor_spawn_53         0x192, L1E20, 0x14, 0x1E8, 5, 1, 7, 2, 0, 0, 0
L01B0:
    if_flag_47             L01F0, 0x737, 1    ;= "quest 34 finished: The Shotgun that Beelzemon longs for!"
    actor_spawn_53         0x195, L204C, 0x17, 0x1F4, 7, 1, 7, 2, 0, 0, 0
L01F0:
    if_flag_47             L0230, 0x768, 1    ;= "quest 39 finished: The final battle! Dracmon!"
    actor_spawn_53         0x193, L2278, 0x15, 0x1BB, 5, 1, 7, 2, 0, 0, 0
L0230:
    if_flag_47             L0270, 0x785, 1    ;= "quest 42 finished: Sun and Moon's special training!"
    actor_spawn_53         0x194, L238C, 0x16, 0x214, 5, 1, 7, 2, 0, 0, 0
L0270:
    ret_7
L0274:
    area_trigger_52        0, L2574, 1, 0
    area_trigger_52        1, L24A0, 1, 0
    area_trigger_52        4, L02C8, 1, 0
    area_trigger_52        6, L0EE8, 1, 0
    ret_7
L02C8:
    if_flag_47             L02F4, 0x490, 0
    if_flag_47             L02F4, 0x44E, 1    ;= "story part 1"
    set_handler_55         L02F8
    run_handler_56
L02F4:
    exit_0
L02F8:
    flag_set_45            0x490
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_set_pose_114     8, 1, 3, 0
    actor_spawn_53         0x64, 0, 9, 0x196, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 5, 0
    wait_frames_11         0xA
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    camera_look_at_74      0xA, 0, 0, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x196, 0xA2    ;= "Gabumon?! Hey, Gabumon?! What's wrong?!"
    textbox_close_92
    actor_set_pose_114     9, 3, 3, 0
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x196, 0xA3    ;= "Come on, wake up! This is no place to be zoning out, it's dangerous here!"
    textbox_close_92
    actor_set_pose_114     9, 3, 3, 0
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x196, 0xA4    ;= "GABUMON!!!"
    textbox_close_92
    actor_set_pose_114     9, 3, 3, 0
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xA, 0x29, -1, 0
    actor_wait_anim_80     0xA, 0
    wait_frames_11         0xF
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x1A1, 0xA5    ;= "...Huh? Oh, if it isn't Agumon. It's been a while since I last saw you. I thought you'd gone off to look for a Tamer."
    textbox_close_92
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x196, 0xA6    ;= "I went to the Real World to find one. Just what on earth are you doing out here?"
    textbox_close_92
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x1A1, 0xA7    ;= "I could be asking you the same thing... I was out here looking for Bug Plates. But I was suddenly electrocuted from behind by something. I can't believe it! They took all of my Bug Plates! Could it have been the work of those Bandits again...?!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, 7, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x196, 0xA8    ;= "...Huh? If you were only just attacked, then it couldn't have been them. After all, we were with them only a moment ago."
    textbox_close_92
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x1A1, 0xA9    ;= "It must have been one of their allies or something! There's no one else who'd have a reason to steal Bug Plates!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, 7, 0
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x196, 0xAA    ;= "Oh, that reminds me! I should introduce you two! This human here is from the real world. They're my new Tamer. Their name is ^P!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A1, 0xAB    ;= "Oh, congratulations! You finally found yourself a Tamer!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x196, 0xAC    ;= "Yeah! And ^P is one amazing Tamer! Even though we'd only just met, they destroyed those Bandits!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A1, 0xAD    ;= "That's no simple feat, you really must have skill! We haven't had any Tamers visit here in a very long time. I'm sure everyone will be excited to welcome you here!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x196, 0xAE    ;= "Hey, Gabumon. We're currently on our way to the DigiBase. Why don't you come back with us? The more the merrier, right?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_emote_81         0xA, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A1, 0xAF    ;= "That's true... Alright! I'll join you!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x196, 0xB0    ;= "Great! Since you're going to join our team... Why don't we have ^P give you a nickname? After all, ^P can be a Tamer for both of us... right?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    flag_set_45            0xCB    ;= "next Digimon gets growth type 3"
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 1    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    digimon_rename_144     0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A1, 0xB2    ;= "I see, so my nickname will be ^0! I like it! Thank you, ^P!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_set_pose_114     0xA, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x196, 0xB3    ;= "Now let's head to the DigiBase!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x64, 0x1000, 0
    actor_place_77         0xA, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_at_75      9, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_at_75      0xA, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0x28
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    player_place_54        4, 0x64, 0
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    goto_10                L25A0
L0EDC:
    set_handler_55         0
    ret_7
L0EE8:
    if_flag_47             L0F24, 0x490, 0
    if_flag_47             L0F24, 0x491, 0
    if_flag_47             L0F24, 0x44E, 1    ;= "story part 1"
    set_handler_55         L0F64
    run_handler_56
L0F24:
    if_flag_47             L0F60, 0x490, 0
    if_flag_47             L0F60, 0x491, 1
    if_flag_47             L0F60, 0x44E, 1    ;= "story part 1"
    set_handler_55         L1454
    run_handler_56
L0F60:
    exit_0
L0F64:
    flag_set_45            0x491
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x68, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_spawn_53         0x68, 0, 9, 0x196, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xA
    actor_place_77         9, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    camera_look_at_74      9, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x196, 0xB4    ;= "...Gabumon?!"
    textbox_close_92
    actor_set_pose_114     9, 3, 1, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x196, 0xB5    ;= "Hey, are you ok?!"
    textbox_close_92
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_set_pose_114     9, 3, 7, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x196, 0xB6    ;= "Gabumon... Gabumon's not reacting at all, even though we know each other... We have to get over there and find out what's going on!"
    textbox_close_92
    actor_set_pose_114     9, 3, 7, 0
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     9, 0
    camera_follow_71       8, 0
    actor_place_at_75      9, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 1, -1, 0
    field_screen_153       0, 0
    player_place_54        4, 0x6B, 0
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    goto_10                L25A0
L1448:
    set_handler_55         0
    ret_7
L1454:
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x68, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_spawn_53         0x68, 0, 9, 0x196, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xA
    actor_place_77         9, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_frame_79     9, 0x18, -1, 0
    camera_look_at_74      9, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x196, 0xB7    ;= "Now's not the time to head straight to the DigiBase! We can't just leave Gabumon alone like this!"
    textbox_close_92
    actor_set_pose_114     9, 3, 7, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     9, 0
    camera_follow_71       8, 0
    actor_place_at_75      9, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    player_place_54        4, 0x6B, 0
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    goto_10                L25A0
L1818:
    set_handler_55         0
    ret_7
L1824:
    if_flag_47             L1840, 0xB78, 0
    set_handler_55         L1920
    run_handler_56
L1840:
    if_flag_47             L186C, 0x44F, 1    ;= "story part 2"
    if_flag_47             L186C, 0xB78, 1
    set_handler_55         L1988
    run_handler_56
L186C:
    if_flag_47             L1898, 0x450, 1    ;= "story part 3"
    if_flag_47             L1898, 0xB78, 1
    set_handler_55         L19E8
    run_handler_56
L1898:
    if_flag_47             L18C4, 0x451, 1    ;= "story part 4"
    if_flag_47             L18C4, 0xB78, 1
    set_handler_55         L1A48
    run_handler_56
L18C4:
    if_flag_47             L18F0, 0x452, 1    ;= "story part 5"
    if_flag_47             L18F0, 0xB78, 1
    set_handler_55         L1AA8
    run_handler_56
L18F0:
    if_flag_47             L191C, 0x453, 1    ;= "story finished"
    if_flag_47             L191C, 0xB78, 1
    set_handler_55         L1B08
    run_handler_56
L191C:
    exit_0
L1920:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B5, 0xBEE    ;= "^P! Thank you for delivering Agumon's boxed lunch! I'm going to take a page from your book and help others more. Thanks again, ^P!"
    textbox_close_92
    flag_set_45            0xB78
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1988:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B5, 0xBEF    ;= "Are you used to the DigiBase yet? Because I'm sure not!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L19E8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B5, 0xC04    ;= "The DigiShip sure is convenient, I want to ride next time!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A48:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B5, 0xC79    ;= "Hey, ^P! I've got some good info for you! You can find Chimeramonβ's plate through Expeditions! However, only level 30+ Champion level Digimon can find it!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1AA8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B5, 0xE79    ;= "I wonder if ^P will take me with them when they return? I'm good at hiding, so the humans won't find me at all!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B08:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B5, 0xEEF    ;= "Isn't it about time I become able to fly in the sky?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B68:
    if_flag_47             L1B84, 0xB7C, 0
    set_handler_55         L1C38
    run_handler_56
L1B84:
    if_flag_47             L1BB0, 0x450, 1    ;= "story part 3"
    if_flag_47             L1BB0, 0xB7C, 1
    set_handler_55         L1CA0
    run_handler_56
L1BB0:
    if_flag_47             L1BDC, 0x451, 1    ;= "story part 4"
    if_flag_47             L1BDC, 0xB7C, 1
    set_handler_55         L1D00
    run_handler_56
L1BDC:
    if_flag_47             L1C08, 0x452, 1    ;= "story part 5"
    if_flag_47             L1C08, 0xB7C, 1
    set_handler_55         L1D60
    run_handler_56
L1C08:
    if_flag_47             L1C34, 0x453, 1    ;= "story finished"
    if_flag_47             L1C34, 0xB7C, 1
    set_handler_55         L1DC0
    run_handler_56
L1C34:
    exit_0
L1C38:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1D7, 0xC05    ;= "^P! Great to see you again! You really are strong, gathering all those Courage Pieces like that! I've become a fan of yours, ^P! I'll be supporting you from now on!"
    textbox_close_92
    flag_set_45            0xB7C
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1CA0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1D7, 0xC06    ;= "Digimon in the Farm Island will also give you quests, you know!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D00:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1D7, 0xC7A    ;= "Oh, I hear you're collecting Bug Plates, ^P? You can get LucemonＦＭβ's Plate from an Expedition! But you need a level 38+ Ultimate Digimon to find it!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D60:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1D7, 0xE7A    ;= "I think compatibility is important... F-for battle, of course...!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1DC0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1D7, 0xEF0    ;= "Battles sure are fun! But don't get careless!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1E20:
    if_flag_47             L1E3C, 0xB81, 0
    set_handler_55         L1EC4
    run_handler_56
L1E3C:
    if_flag_47             L1E68, 0x451, 1    ;= "story part 4"
    if_flag_47             L1E68, 0xB81, 1
    set_handler_55         L1F2C
    run_handler_56
L1E68:
    if_flag_47             L1E94, 0x452, 1    ;= "story part 5"
    if_flag_47             L1E94, 0xB81, 1
    set_handler_55         L1F8C
    run_handler_56
L1E94:
    if_flag_47             L1EC0, 0x453, 1    ;= "story finished"
    if_flag_47             L1EC0, 0xB81, 1
    set_handler_55         L1FEC
    run_handler_56
L1EC0:
    exit_0
L1EC4:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E8, 0xC7B    ;= "Hello, ^P, zansu! Thank you so much for getting our scroll back, zansu! We really appreciate it, zansu! With this, we can continue our cooking training, Zansu!"
    textbox_close_92
    flag_set_45            0xB81
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F2C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E8, 0xC7C    ;= "Are there any Digimon here on Motherboard Continent... That we could use as ingredients for our cooking...? ...Just kidding, zansu!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F8C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E8, 0xE7B    ;= "Is there a kitchen inside the DigiShip, zansu? That's a shame... I'd love to be a flying chef, zansu."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1FEC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E8, 0xEF1    ;= "It's finally done, zansu! ...Or so I thought, but not yet!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L204C:
    if_flag_47             L2068, 0xB82, 0
    set_handler_55         L20F0
    run_handler_56
L2068:
    if_flag_47             L2094, 0x451, 1    ;= "story part 4"
    if_flag_47             L2094, 0xB82, 1
    set_handler_55         L2158
    run_handler_56
L2094:
    if_flag_47             L20C0, 0x452, 1    ;= "story part 5"
    if_flag_47             L20C0, 0xB82, 1
    set_handler_55         L21B8
    run_handler_56
L20C0:
    if_flag_47             L20EC, 0x453, 1    ;= "story finished"
    if_flag_47             L20EC, 0xB82, 1
    set_handler_55         L2218
    run_handler_56
L20EC:
    exit_0
L20F0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x1F4, 0xC7D    ;= "You still haven't returned the shotgun I lent you... I'll just wait here until I can get it back from you. ...It's not like I don't trust you or anything, though, okay?"
    textbox_close_92
    flag_set_45            0xB82
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2158:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x1F4, 0xC7E    ;= "The shop in the DigiBase is so convenient... I use it often!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L21B8:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x1F4, 0xE7C    ;= "What kind of Weapons have you equipped your Digimon with? ...You still have a long way to go."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2218:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x1F4, 0xEF6    ;= "I'd like to return this shotgun soon, but..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2278:
    if_flag_47             L2294, 0xB8C, 0
    set_handler_55         L22C4
    run_handler_56
L2294:
    if_flag_47             L22C0, 0x453, 1    ;= "story finished"
    if_flag_47             L22C0, 0xB8C, 1
    set_handler_55         L232C
    run_handler_56
L22C0:
    exit_0
L22C4:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1BB, 0xEF2    ;= "What? What do you want? Is it really strange for me to be here? It's because I'm so happy! I really am! Heheh, why don't you give it a try?"
    textbox_close_92
    flag_set_45            0xB8C
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L232C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1BB, 0xEF3    ;= "GranDracmon is over at Wizard's Temple. But I'm gonna Digivolve using my own strength!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L238C:
    if_flag_47             L23A8, 0xB8D, 0
    set_handler_55         L23D8
    run_handler_56
L23A8:
    if_flag_47             L23D4, 0x453, 1    ;= "story finished"
    if_flag_47             L23D4, 0xB8D, 1
    set_handler_55         L2440
    run_handler_56
L23D4:
    exit_0
L23D8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x214, 0xEF4    ;= "Hey, ^P! Great work! I've also been training ever since then! There's still a lot to do! Let's both work hard!"
    textbox_close_92
    flag_set_45            0xB8D
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2440:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x214, 0xEF5    ;= "My name, Corona, is all about light, you know?"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L24A0:
    if_flag_47             L24B8, 0x44E, 1    ;= "story part 1"
    set_handler_55         L2534
L24B8:
    if_flag_47             L24D0, 0x44F, 1    ;= "story part 2"
    set_handler_55         L2554
L24D0:
    if_flag_47             L24E8, 0x450, 1    ;= "story part 3"
    set_handler_55         L2554
L24E8:
    if_flag_47             L2500, 0x451, 1    ;= "story part 4"
    set_handler_55         L2554
L2500:
    if_flag_47             L2518, 0x452, 1    ;= "story part 5"
    set_handler_55         L2554
L2518:
    if_flag_47             L2530, 0x453, 1    ;= "story finished"
    set_handler_55         L2534
L2530:
    exit_0
L2534:
    call_6                 L27F0
    map_unload_51          0
    warp_70                0x14, 1, 0    ;= "Digibase Front, map 1100"
L2554:
    call_6                 L27F0
    map_unload_51          0
    warp_70                0x17, 1, 0    ;= "Digibase Front, map 1103"
L2574:
    set_handler_55         L2580
    exit_0
L2580:
    call_6                 L27F0
    map_unload_51          0
    warp_70                0x16, 0, 0    ;= "Heritage Cape, map 1102"
L25A0:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L25B8:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L2658, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L2638, 0, 0
    digireport_175         1
    jump_5                 L2640
L2638:
    digireport_175         0
L2640:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L2658:
    wait_frames_11         0
    jump_1                 L25B8
L2668:
    set_handler_55         L2674
    exit_0
L2674:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L26B8, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L26C8
L26B8:
    control_on_57
    set_handler_55         0
    ret_7
L26C8:
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    spawn_slot_22          0, L56BC
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L27F0
    if_flag_47             L27C8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L27C8:
    if_flag_47             L27F0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L27F0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L280C:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2840:
    set_handler_55         L284C
    exit_0
L284C:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L2DDC, 0x65, 1    ;= "battle lost"
    image_show_68          1, 0, 0x10, 0
    party_actors_remove_126
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x18, 0, 0
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    actor_set_frame_79     0, 0x35, -1, 0
    actor_shadow_134       0, 0, 0
    screen_fade_86         0, 1, 0x10
    fade_on_player_109
    wait_frames_11         0x1E
    sound_play_43          0x8A    ;= "se370"
    sound_wait_44          0x8A    ;= "se370"
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x16, 0, 1
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x14, 0, 2
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x12, 0, 3
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x10, 0, 4
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0xE, 0, 5
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0xC, 0, 6
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0xA, 0, 7
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 8, 0, 8
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 6, 0, 9
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 4, 0, 0xA
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 2, 0, 0xB
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    image_show_68          0, 0, -1, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    image_show_68          1, 0, -1, 0
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L2D14, 0x577, 1
    if_flag_47             L2D14, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L2D14:
    if_flag_47             L2DB4, 0x453, 0    ;= "story finished"
    if_flag_47             L2D4C, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L2D4C:
    if_flag_47             L2D74, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2D74:
    if_flag_47             L2D9C, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L2D9C:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L2DB4:
    if_flag_47             L2DDC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2DDC:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L2E00:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L2EEC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2EEC:
    if_var_21              L2F28, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2F28:
    if_var_21              L3020, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4044
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L3B4C
L3020:
    set_handler_55         0
    ret_7
L302C:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L3118, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3118:
    if_var_21              L32E8, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    obj_create_59          0, 0x9D9, 0, 0x1F2, 0x28, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F    ;= "se343"
    obj_move_63            0x170, 0x6A, 0x2000
    obj_set_anim_60        1, 1
    obj_wait_move_65
    obj_set_anim_60        0, 0
    sound_play_43          0x277F    ;= "stop se343"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L4084
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L32B8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3290, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3290:
    if_flag_47             L32B8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L32B8:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3B4C
L32E8:
    set_handler_55         0
    ret_7
L32F4:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L33E0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L33E0:
    if_var_21              L35B0, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    obj_create_59          0, 0x9D9, 0, 0x140, 0x10, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F    ;= "se343"
    obj_move_63            0x92, 0x6A, 0x2000
    obj_set_anim_60        1, 1
    obj_wait_move_65
    obj_set_anim_60        0, 0
    sound_play_43          0x277F    ;= "stop se343"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L40C4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3580, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3558, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3558:
    if_flag_47             L3580, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3580:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3B4C
L35B0:
    set_handler_55         0
    ret_7
L35BC:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L36A8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L36A8:
    if_var_21              L3878, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    obj_create_59          0, 0x9D9, 0, 0x1E6, 0x18, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F    ;= "se343"
    obj_move_63            0x150, 0x6A, 0x2000
    obj_set_anim_60        1, 1
    obj_wait_move_65
    obj_set_anim_60        0, 0
    sound_play_43          0x277F    ;= "stop se343"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L4104
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3848, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3820, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3820:
    if_flag_47             L3848, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3848:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3B4C
L3878:
    set_handler_55         0
    ret_7
L3884:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L3970, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3970:
    if_var_21              L3B40, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    obj_create_59          0, 0x9D9, 0, 0x1C0, 0x30, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F    ;= "se343"
    obj_move_63            0x150, 0x6A, 0x2000
    obj_set_anim_60        1, 1
    obj_wait_move_65
    obj_set_anim_60        0, 0
    sound_play_43          0x277F    ;= "stop se343"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L4104
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3B10, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3AE8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3AE8:
    if_flag_47             L3B10, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3B10:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3B4C
L3B40:
    set_handler_55         0
    ret_7
L3B4C:
    var_set_19             1, 0
    music_save_97
    if_var_21              L3B84, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L3B84:
    if_var_21              L3BAC, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L3BAC:
    field_screen_153       0, 0
    if_var_21              L3BF8, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L3BF8:
    if_var_21              L3C58, 1, 0
    if_flag_47             L3C30, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3C30:
    if_flag_47             L3C58, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3C58:
    if_var_21              L3C80, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L3C80:
    if_var_21              L3CA8, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L3CA8:
    if_var_21              L3CD0, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L3CD0:
    if_var_21              L3CF8, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L3CF8:
    if_var_21              L3D20, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L3D20:
    if_var_21              L3D48, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L3D48:
    if_var_21              L3D70, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L3D70:
    if_var_21              L3D98, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L3D98:
    if_var_21              L3DC0, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L3DC0:
    if_var_21              L3DE8, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L3DE8:
    if_var_21              L3E10, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L3E10:
    if_var_21              L3E38, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L3E38:
    if_var_21              L3E60, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L3E60:
    if_var_21              L3E88, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L3E88:
    if_var_21              L3EB0, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L3EB0:
    if_var_21              L3ED8, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L3ED8:
    if_var_21              L3F00, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L3F00:
    if_var_21              L3F28, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L3F28:
    if_var_21              L3F50, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L3F50:
    if_var_21              L3F78, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L3F78:
    if_var_21              L3FA0, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L3FA0:
    if_var_21              L3FC8, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L3FC8:
    if_var_21              L3FF0, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L3FF0:
    if_var_21              L4018, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L4018:
    if_var_21              L4040, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L4040:
    ret_7
L4044:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4084:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L40C4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4104:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4144:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L421C:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L42F4:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L43CC:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L44A4:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -32, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L457C:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x20, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4654:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -64, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L472C:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x40, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4804:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x2A, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L48DC:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L49B4:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4A8C:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x2A, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4B64:
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0, 0x2C, -1, 0
    actor_wait_anim_80     0, 0
    actor_shadow_134       0, 0, 0
    sound_play_43          0x1C    ;= "se105: jump (inferred)"
    actor_move_rel_76      0, -1, 8, -4, 0x2000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 8, 4, 0x2000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 0, 0x38, 0x3000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_set_frame_79     0, 0x2F, 1, 0
    actor_wait_anim_80     0, 0
    actor_move_rel_76      0, -1, 0x10, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4CF8:
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0, 0x2D, -1, 0
    actor_wait_anim_80     0, 0
    actor_shadow_134       0, 0, 0
    sound_play_43          0x1C    ;= "se105: jump (inferred)"
    actor_move_rel_76      0, -1, -8, -4, 0x2000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, -8, 4, 0x2000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 0, 0x38, 0x3000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_set_frame_79     0, 0x30, 1, 0
    actor_wait_anim_80     0, 0
    actor_move_rel_76      0, -1, -16, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4E8C:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x384, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L4F88
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L4F88:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4FC4:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x385, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L50C0
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L50C0:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L50FC:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x384, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         5
    spawn_slot_22          0, L5364
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5364:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L53A0:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x385, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         5
    spawn_slot_22          0, L5608
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5608:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L5644:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L5680:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L56BC:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L570C:
    exit_0
.data
.points  ; id, x, y
    .point 405, 336, 392
    .point 404, 640, 176
    .point 403, 240, 232
    .point 402, 320, 80
    .point 401, 656, 328
    .point 400, 112, 136
    .point 109, 288, 336
    .point 108, 560, 312
    .point 107, 304, 328
    .point 106, 272, 344
    .point 104, 336, 376
    .point 105, 368, 392
    .point 101, 560, 392
    .point 100, 592, 376
    .point 103, 640, 352
    .point 102, 592, 408
    .point 1, 176, 424
    .point 0, 433, 88
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 6,  240, 344,  272, 328,  312, 348,  280, 364
    .area 5,  96, 240,  144, 216,  176, 232,  128, 256
    .area 4,  544, 320,  592, 296,  624, 312,  576, 336
    .area 3,  464, 168,  496, 152,  536, 172,  504, 188
    .area 2,  432, 104,  401, 120,  368, 104,  400, 88
    .area 1,  160, 448,  129, 464,  96, 448,  128, 432
    .area 0,  512, 64,  481, 80,  448, 64,  480, 48
