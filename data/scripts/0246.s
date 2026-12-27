; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5E20, 0x5ED6, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xFA, 0, 0
    music_play_41          0x21    ;= "bm213: deserts"
    menu_script_69         L2D78
    stage_trigger_99       -1, L2F50
    call_6                 L02D0
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L2F1C
    goto_10                L2CB0
L008C:
    if_flag_47             L011C, 0x77A, 1    ;= "quest 41 step 2 done: A Phantom? The Grave-Robbing culprit!"
    if_flag_47             L011C, 0x77B, 1    ;= "quest 41 step 3 done: A Phantom? The Grave-Robbing culprit!"
    if_flag_47             L011C, 0x77C, 0    ;= "quest 41 step 4 done: A Phantom? The Grave-Robbing culprit!"
    actor_spawn_53         0x190, L5E1C, 0x12, 0x212, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x191, L5E1C, 0x13, 0x213, 1, 0, 7, 2, 0, 0, 0
L011C:
    if_flag_47             L01EC, 0x7A1, 1    ;= "quest 45 started: The desert legend of the Golden clad Digimon."
    if_flag_47             L016C, 0x7A2, 0    ;= "quest 45 step 2 done: The desert legend of the Golden clad Digimon."
    actor_spawn_53         0x193, L5E1C, 0x14, 0x235, 3, 0, 7, 2, 0, 0, 0
L016C:
    if_flag_47             L01AC, 0x7A3, 0    ;= "quest 45 step 3 done: The desert legend of the Golden clad Digimon."
    actor_spawn_53         0x194, L5E1C, 0x15, 0x236, 3, 0, 7, 2, 0, 0, 0
L01AC:
    if_flag_47             L01EC, 0x7A4, 0    ;= "quest 45 step 4 done: The desert legend of the Golden clad Digimon."
    actor_spawn_53         0x195, L5E1C, 0x16, 0x208, 5, 0, 7, 2, 0, 0, 0
L01EC:
    if_flag_47             L023C, 0x7A4, 1    ;= "quest 45 step 4 done: The desert legend of the Golden clad Digimon."
    if_flag_47             L023C, 0x7A6, 0    ;= "quest 45 finished: The desert legend of the Golden clad Digimon."
    actor_spawn_53         0x6B, L29C0, 0x17, 0x237, 5, 1, 7, 2, 0, 0, 0
L023C:
    if_flag_47             L028C, 0x779, 1    ;= "quest 41 started: A Phantom? The Grave-Robbing culprit!"
    if_flag_47             L028C, 0x77A, 0    ;= "quest 41 step 2 done: A Phantom? The Grave-Robbing culprit!"
    actor_spawn_53         0x192, L2568, 0x18, 0x26B, 0, 3, 7, 2, 0, 0, 0
L028C:
    if_flag_47             L02CC, 0x841, 0
    actor_spawn_53         0x258, L2A40, 0x1B, 0x26A, 3, 3, 7, 2, 0, 0, 0
L02CC:
    ret_7
L02D0:
    area_trigger_52        0, L2C00, 1, 0
    area_trigger_52        1, L2C2C, 1, 0
    area_trigger_52        2, L2C58, 1, 0
    area_trigger_52        3, L2C84, 1, 0
    area_trigger_52        4, L0374, 1, 0
    area_trigger_52        5, L0E54, 1, 0
    area_trigger_52        6, L1394, 1, 0
    area_trigger_52        7, L18CC, 1, 0
    ret_7
L0374:
    if_flag_47             L03B0, 0x77A, 1    ;= "quest 41 step 2 done: A Phantom? The Grave-Robbing culprit!"
    if_flag_47             L03B0, 0x77B, 1    ;= "quest 41 step 3 done: A Phantom? The Grave-Robbing culprit!"
    if_flag_47             L03B0, 0x77C, 0    ;= "quest 41 step 4 done: A Phantom? The Grave-Robbing culprit!"
    set_handler_55         L03E0
    run_handler_56
L03B0:
    if_flag_47             L03DC, 0x7A4, 1    ;= "quest 45 step 4 done: The desert legend of the Golden clad Digimon."
    if_flag_47             L03DC, 0x7A5, 0    ;= "quest 45 step 5 done: The desert legend of the Golden clad Digimon."
    set_handler_55         L1E30
    run_handler_56
L03DC:
    exit_0
L03E0:
    flag_set_45            0x9A2
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 1, 0
    actor_set_pose_114     0x13, 3, 1, 0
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
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    actor_spawn_53         0x68, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         0xF
    actor_emote_81         0x12, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x12, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x13, 3, 5, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_place_77         8, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x212, 0xB8C    ;= "What, did you come here for my treasure, too??"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x213, 0xB8D    ;= "I see, I knew it! You're here for my treasure! If you can overlook this, I'll share some treasure with you!"
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x212, 0xB8E    ;= "I know! I'll give you some gold! What do you think? We cool?"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0x3C
    choice_110             1, 0, 1, 0xB90, 0xB91, 0xB90, 0xB8F    ;= "Don't befriend a criminal!" | "Hmmm... I can't be your friend." | "Don't befriend a criminal!" | "Befriend a criminal?"
    actor_set_frame_79     8, 0x38, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_emote_81         0x12, 3, 0
    actor_emote_81         0x13, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x12, 0
    actor_wait_emote_82    0x13, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x213, 0xB92    ;= "I see! That so? Then I won't show any mercy!"
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x212, 0xB93    ;= "Very well then! I'll just have to force your silence!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x7D, -1, -1, -1, 0x7E    ;= "Jijimon" | "-" | "-" | "-" | "Babamon"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x15
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L0958, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x9A2
    if_flag_47             L0930, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L0930:
    if_flag_47             L0958, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L0958:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x77C    ;= "quest 41 step 4 done: A Phantom? The Grave-Robbing culprit!"
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x212, 0xB94    ;= "Grrr... To think Tamers are this strong..."
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x213, 0xB95    ;= "If you'd joined me, we could have made tons of bank!"
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x212, 0xB96    ;= "Damn it! I'm leaving!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L0DE4
    sound_play_43          0x65    ;= "se333"
    actor_place_77         0x12, -1, 0, 0, 0
    wait_actor_idle_78     0x12, 0
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x213, 0xB97    ;= "What a shame... You really don't wanna join me?"
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x213, 0xB98    ;= "Hmph!"
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    spawn_slot_22          1, L0E1C
    sound_play_43          0x65    ;= "se333"
    actor_place_77         0x13, -1, 0, 0, 0
    wait_actor_idle_78     0x13, 0
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0xF
    actor_spawn_53         0x6A, 0, 9, 0x26B, 0, 2, 7, 2, 0, 0, 0
    sound_play_43          0x1D    ;= "se106"
    sound_wait_44          0x1D    ;= "se106"
    wait_frames_11         0xF
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_remove_83        9, 0
    sound_play_43          0x76    ;= "se350"
    sound_wait_44          0x76    ;= "se350"
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    wait_frames_11         0xF
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x344, 1    ;= "Golden Mask"
    say_93                 0, 0, 0xB99    ;= "Obtained a Key Item! Golden Mask"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0x1E
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        0x12, 0
    actor_remove_83        0x13, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xF6, 0x6B, 0    ;= "Class Desert, map 2585"
    ret_7
L0DE4:
    obj_create_59          0, 0x9E1, 0, 0x240, 0x90, 0xF, 0, 0x78, 2, 0
    wait_frames_11         0x5A
    exit_0
L0E1C:
    obj_create_59          0, 0x9E1, 0, 0x260, 0xA0, 0xF, 0, 0x78, 2, 0
    wait_frames_11         0x5A
    exit_0
L0E54:
    if_flag_47             L0E80, 0x7A1, 1    ;= "quest 45 started: The desert legend of the Golden clad Digimon."
    if_flag_47             L0E80, 0x7A2, 0    ;= "quest 45 step 2 done: The desert legend of the Golden clad Digimon."
    set_handler_55         L0E84
    run_handler_56
L0E80:
    exit_0
L0E84:
    flag_set_45            0x9A6
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x14, 3, 3, 0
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
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x6C, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_set_72          0x164, 0x144, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x235, 0xBA7    ;= "This is where golden-clad Digimon gather. If you want to join, you must also be golden-clad. And... you must be strong! Are you strong?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_frame_79     8, 0x32, -1, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x235, 0xBA8    ;= "You may not be golden-clad, but I admire your enthusiasm! Let's fight!"
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, -1, 0x81, 0x82, -1    ;= "-" | "-" | "Eaglemon" | "SuperStarmon" | "-"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x15
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L1180, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x9A6
    if_flag_47             L1158, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1158:
    if_flag_47             L1180, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L1180:
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     8, 1, 7, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x7A2    ;= "quest 45 step 2 done: The desert legend of the Golden clad Digimon."
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x235, 0xBA9    ;= "You have golden talent, that's for sure. But... You've still got a long way ahead of you, haven't you?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x235, 0xBAA    ;= "In that case, go forth! I'll go on ahead!"
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_place_77         0x14, -1, 0x73, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x74, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x194, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 7, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        0x14, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xF6, 0x6C, 0    ;= "Class Desert, map 2585"
    ret_7
L1394:
    if_flag_47             L13C0, 0x7A2, 1    ;= "quest 45 step 2 done: The desert legend of the Golden clad Digimon."
    if_flag_47             L13C0, 0x7A3, 0    ;= "quest 45 step 3 done: The desert legend of the Golden clad Digimon."
    set_handler_55         L13C4
    run_handler_56
L13C0:
    exit_0
L13C4:
    flag_set_45            0x9A8
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x15, 3, 3, 0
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
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x6D, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    wait_frames_11         0xF
    actor_place_77         0x15, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0x15, 0
    actor_set_pose_114     0x15, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x236, 0xBAB    ;= "My golden-clad body is number one in this world... maybe. But to be the best in the world also requires top strength! If you want to pass through, you'll need to beat me, first!"
    textbox_close_92
    actor_set_pose_114     0x15, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, -1, 0x83, 0x84, -1    ;= "-" | "-" | "Goldramon" | "Eaglemon" | "-"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x15
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L167C, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x9A8
    if_flag_47             L1654, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1654:
    if_flag_47             L167C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L167C:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x7A3    ;= "quest 45 step 3 done: The desert legend of the Golden clad Digimon."
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x236, 0xBAC    ;= "Hmph! You may not be golden-clad, but you're certainly strong! Do you intend on continuing?"
    textbox_close_92
    actor_set_pose_114     0x15, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_emote_81         0x15, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x15, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x236, 0xBAD    ;= "Aren't you brave! Then I shall go on ahead."
    textbox_close_92
    actor_set_pose_114     0x15, 3, -1, 0
    actor_place_77         0x15, -1, 0x194, 0x2000, 0
    wait_actor_idle_78     0x15, 0
    actor_place_77         0x15, -1, 0x75, 0x2000, 0
    wait_actor_idle_78     0x15, 0
    actor_place_77         0x15, -1, 0x76, 0x2000, 0
    wait_actor_idle_78     0x15, 0
    actor_place_77         0x15, -1, 0x6F, 0xA000, 0
    wait_actor_idle_78     0x15, 0
    actor_set_pose_114     0x15, 3, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        0x15, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xF6, 0x6D, 0    ;= "Class Desert, map 2585"
    ret_7
L18CC:
    if_flag_47             L18F8, 0x7A3, 1    ;= "quest 45 step 3 done: The desert legend of the Golden clad Digimon."
    if_flag_47             L18F8, 0x7A4, 0    ;= "quest 45 step 4 done: The desert legend of the Golden clad Digimon."
    set_handler_55         L18FC
    run_handler_56
L18F8:
    exit_0
L18FC:
    flag_set_45            0x9AA
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x16, 3, 5, 0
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
    actor_place_77         0, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    actor_spawn_53         0x6F, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_place_77         0x16, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0x16, 0
    actor_set_pose_114     0x16, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x208, 0xBAE    ;= "You see my beautiful golden-clad shell? Don't you get it?? Take a look! The shine on this part is completely different to this part!"
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x208, 0xBAF    ;= "You... you don't get it?! You're deplorable! I'll have to teach you a lesson!"
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, -1, 0x85, 0x86, -1    ;= "-" | "-" | "PrinceMamemon" | "Goldramon" | "-"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x15
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L1C4C, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x9AA
    if_flag_47             L1C24, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1C24:
    if_flag_47             L1C4C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L1C4C:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x7A4    ;= "quest 45 step 4 done: The desert legend of the Golden clad Digimon."
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x208, 0xBB0    ;= "You're quite powerful! In that case... Would you like to continue forward and see someone even more golden?"
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_emote_81         0x16, 5, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x16, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x208, 0xBB1    ;= "That's it! You understand what makes being golden-clad so great! The legendary golden-clad Digimon is just beyond here."
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    actor_place_77         0x16, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0x16, 0
    actor_set_pose_114     0x16, 3, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        0x16, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xF6, 0x6F, 0    ;= "Class Desert, map 2585"
    ret_7
L1E30:
    flag_set_45            0x9AC
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x17, 3, 5, 0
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
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    actor_spawn_53         0x68, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    wait_frames_11         0xF
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    camera_look_at_74      0x17, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x17, 4, -1, 0
    say_93                 0x17, 0x237, 0xBB2    ;= "You've done well coming this far! I am the legend itself! Let me guess... You'd like a golden shine greater than any other, correct?"
    textbox_close_92
    actor_set_pose_114     0x17, 3, -1, 0
    actor_place_77         8, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0x1E
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x17, 4, -1, 0
    say_93                 0x17, 0x237, 0xBB3    ;= "Very well... Let us begin!"
    textbox_close_92
    actor_set_pose_114     0x17, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, -1, 0x87, 0x88, -1    ;= "-" | "-" | "Pharaohmon" | "PrinceMamemon" | "-"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x15
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L21BC, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x9AC
    if_flag_47             L2194, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L2194:
    if_flag_47             L21BC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L21BC:
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x191, L5E1C, 0x14, 0x235, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0x14, 3, 5, 0
    actor_spawn_53         0x72, L5E1C, 0x15, 0x236, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0x15, 3, 5, 0
    actor_spawn_53         0x71, L5E1C, 0x16, 0x208, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0x16, 3, 5, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x7A5    ;= "quest 45 step 5 done: The desert legend of the Golden clad Digimon."
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x17, 4, -1, 0
    say_93                 0x17, 0x237, 0xBB4    ;= "Look at that! That strength! That shine! Your body may not be golden... But you sure do shine!"
    textbox_close_92
    actor_set_pose_114     0x17, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x236, 0xBB5    ;= "Being golden-clad is great, though a little heavy."
    textbox_close_92
    actor_set_pose_114     0x15, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x235, 0xBB6    ;= "Anyway, would you like to try on some gold?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x208, 0xBB7    ;= "Would you like me to lend you my golden crown?"
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x17, 4, -1, 0
    say_93                 0x17, 0x237, 0xBB8    ;= "Everyone here will now accept you as one of our group. Let's polish our skills and shine bright again someday!"
    textbox_close_92
    actor_set_pose_114     0x17, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        0x14, 0
    actor_remove_83        0x15, 0
    actor_remove_83        0x16, 0
    actor_remove_83        0x17, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xF6, 0x69, 0    ;= "Class Desert, map 2585"
    ret_7
L2568:
    set_handler_55         L2578
    run_handler_56
    exit_0
L2578:
    control_off_58
    actor_remove_83        0x18, 0
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x342, 1    ;= "Gem Fragment"
    say_93                 0, 0, 0xAD2    ;= "Obtained a Key Item! Jewel Shard"
    sound_wait_44          0x7F    ;= "se359: got an item"
    music_volume_95        -1
    textbox_close_92
    flag_set_45            0x77A    ;= "quest 41 step 2 done: A Phantom? The Grave-Robbing culprit!"
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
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
    actor_place_77         0, -1, 0x192, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x192, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         0xF
    actor_spawn_53         0x64, 0, 9, 0x212, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    wait_frames_11         0xF
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_emote_81         8, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    actor_place_77         8, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xF6, 0x66, 0    ;= "Class Desert, map 2585"
    set_handler_55         0
    ret_7
L29C0:
    if_flag_47             L29DC, 0x7A5, 1    ;= "quest 45 step 5 done: The desert legend of the Golden clad Digimon."
    set_handler_55         L29E0
    run_handler_56
L29DC:
    exit_0
L29E0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x237, 0xAF9    ;= "If you want to become sparkling gold, you must keep training! Be sure to tell this to your friends over in the Farm, too!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2A40:
    if_flag_47             L2A70, 0x841, 0
    if_facing_115          L2A70, 0, 0xC1, 0
    set_handler_55         L2A74
    run_handler_56
L2A70:
    exit_0
L2A74:
    control_off_58
    sound_play_43          0x20    ;= "se109: chest opens"
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x13F, -1, 0x13E, -1, 0x140    ;= "Kuramon" | "-" | "IPDramon PM" | "-" | "Azulongmon"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x15
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L2B70, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L2B48, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L2B48:
    if_flag_47             L2B70, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2B70:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x31, 1    ;= "Omnimon Blade"
    say_93                 0, 0, 0x7E9    ;= "Obtained an equipable item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x841
    control_on_57
    ret_7
L2C00:
    set_handler_55         L2C0C
    exit_0
L2C0C:
    call_6                 L2F00
    map_unload_51          0
    warp_70                0xF2, 0, 0    ;= "Class Desert, map 2581"
L2C2C:
    set_handler_55         L2C38
    exit_0
L2C38:
    call_6                 L2F00
    map_unload_51          0
    warp_70                0xF3, 0, 0    ;= "Class Desert, map 2582"
L2C58:
    set_handler_55         L2C64
    exit_0
L2C64:
    call_6                 L2F00
    map_unload_51          0
    warp_70                0xF5, 1, 0    ;= "Class Desert, map 2584"
L2C84:
    set_handler_55         L2C90
    exit_0
L2C90:
    call_6                 L2F00
    map_unload_51          0
    warp_70                0xF5, 0, 0    ;= "Class Desert, map 2584"
L2CB0:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L2CC8:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L2D68, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L2D48, 0, 0
    digireport_175         1
    jump_5                 L2D50
L2D48:
    digireport_175         0
L2D50:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L2D68:
    wait_frames_11         0
    jump_1                 L2CC8
L2D78:
    set_handler_55         L2D84
    exit_0
L2D84:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L2DC8, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L2DD8
L2DC8:
    control_on_57
    set_handler_55         0
    ret_7
L2DD8:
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
    spawn_slot_22          0, L5DCC
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L2F00
    if_flag_47             L2ED8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L2ED8:
    if_flag_47             L2F00, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L2F00:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2F1C:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2F50:
    set_handler_55         L2F5C
    exit_0
L2F5C:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L34EC, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L3424, 0x577, 1
    if_flag_47             L3424, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L3424:
    if_flag_47             L34C4, 0x453, 0    ;= "story finished"
    if_flag_47             L345C, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L345C:
    if_flag_47             L3484, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3484:
    if_flag_47             L34AC, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L34AC:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L34C4:
    if_flag_47             L34EC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L34EC:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L3510:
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
    if_var_21              L35FC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L35FC:
    if_var_21              L3638, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3638:
    if_var_21              L3730, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4754
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L425C
L3730:
    set_handler_55         0
    ret_7
L373C:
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
    if_var_21              L3828, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3828:
    if_var_21              L39F8, 0x5000, -1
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
    spawn_slot_22          0, L4794
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L39C8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L39A0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L39A0:
    if_flag_47             L39C8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L39C8:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L425C
L39F8:
    set_handler_55         0
    ret_7
L3A04:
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
    if_var_21              L3AF0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3AF0:
    if_var_21              L3CC0, 0x5000, -1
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
    spawn_slot_22          0, L47D4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3C90, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3C68, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3C68:
    if_flag_47             L3C90, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3C90:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L425C
L3CC0:
    set_handler_55         0
    ret_7
L3CCC:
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
    if_var_21              L3DB8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3DB8:
    if_var_21              L3F88, 0x5000, -1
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
    spawn_slot_22          0, L4814
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3F58, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3F30, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3F30:
    if_flag_47             L3F58, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3F58:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L425C
L3F88:
    set_handler_55         0
    ret_7
L3F94:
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
    if_var_21              L4080, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4080:
    if_var_21              L4250, 0x5000, -1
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
    spawn_slot_22          0, L4814
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4220, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L41F8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L41F8:
    if_flag_47             L4220, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4220:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L425C
L4250:
    set_handler_55         0
    ret_7
L425C:
    var_set_19             1, 0
    music_save_97
    if_var_21              L4294, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L4294:
    if_var_21              L42BC, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L42BC:
    field_screen_153       0, 0
    if_var_21              L4308, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L4308:
    if_var_21              L4368, 1, 0
    if_flag_47             L4340, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4340:
    if_flag_47             L4368, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4368:
    if_var_21              L4390, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L4390:
    if_var_21              L43B8, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L43B8:
    if_var_21              L43E0, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L43E0:
    if_var_21              L4408, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L4408:
    if_var_21              L4430, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L4430:
    if_var_21              L4458, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L4458:
    if_var_21              L4480, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L4480:
    if_var_21              L44A8, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L44A8:
    if_var_21              L44D0, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L44D0:
    if_var_21              L44F8, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L44F8:
    if_var_21              L4520, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L4520:
    if_var_21              L4548, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L4548:
    if_var_21              L4570, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L4570:
    if_var_21              L4598, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L4598:
    if_var_21              L45C0, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L45C0:
    if_var_21              L45E8, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L45E8:
    if_var_21              L4610, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L4610:
    if_var_21              L4638, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L4638:
    if_var_21              L4660, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L4660:
    if_var_21              L4688, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L4688:
    if_var_21              L46B0, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L46B0:
    if_var_21              L46D8, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L46D8:
    if_var_21              L4700, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L4700:
    if_var_21              L4728, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L4728:
    if_var_21              L4750, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L4750:
    ret_7
L4754:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4794:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L47D4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4814:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4854:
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
L492C:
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
L4A04:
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
L4ADC:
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
L4BB4:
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
L4C8C:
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
L4D64:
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
L4E3C:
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
L4F14:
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
L4FEC:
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
L50C4:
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
L519C:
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
L5274:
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
L5408:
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
L559C:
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
    spawn_slot_22          0, L5698
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5698:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L56D4:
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
    spawn_slot_22          0, L57D0
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L57D0:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L580C:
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
    spawn_slot_22          0, L5A74
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5A74:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L5AB0:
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
    spawn_slot_22          0, L5D18
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5D18:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L5D54:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L5D90:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L5DCC:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5E1C:
    exit_0
.data
.points  ; id, x, y
    .point 118, 416, 240
    .point 117, 320, 336
    .point 116, 400, 392
    .point 115, 432, 424
    .point 114, 544, 128
    .point 113, 640, 176
    .point 112, 480, 208
    .point 111, 448, 224
    .point 110, 336, 360
    .point 109, 368, 376
    .point 108, 496, 472
    .point 107, 576, 160
    .point 106, 592, 152
    .point 105, 544, 176
    .point 104, 528, 184
    .point 103, 176, 160
    .point 102, 176, 152
    .point 101, 112, 200
    .point 100, 16, 248
    .point 405, 512, 192
    .point 404, 304, 344
    .point 403, 448, 432
    .point 402, 144, 136
    .point 401, 608, 160
    .point 400, 576, 144
    .point 600, 224, 96
    .point 0, 672, 416
    .point 1, 336, 696
    .point 2, 96, 512
    .point 3, 96, 208
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 7,  448, 240,  416, 224,  432, 216,  464, 232
    .area 6,  384, 368,  400, 376,  368, 392,  352, 384
    .area 5,  512, 464,  528, 472,  496, 488,  480, 480
    .area 0,  752, 440,  721, 456,  688, 440,  720, 424
    .area 1,  416, 720,  385, 736,  352, 720,  384, 704
    .area 2,  80, 536,  49, 552,  16, 536,  48, 520
    .area 3,  80, 232,  49, 248,  16, 232,  48, 216
    .area 4,  528, 200,  496, 184,  512, 176,  544, 192
