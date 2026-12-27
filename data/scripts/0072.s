; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5B80, 0x5C9C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x4C, 0, 0
    music_play_41          0x1B    ;= "bm207: Pallet Amazon and Proxy Island"
    menu_script_69         L2AD8
    stage_trigger_99       -1, L2CB0
    call_6                 L0270
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L2C7C
    goto_10                L2A10
L008C:
    if_flag_47             L014C, 0x450, 1    ;= "story part 3"
    if_flag_47             L014C, 0x4D4, 1
    if_flag_47             L014C, 0x4D5, 0
    actor_spawn_53         0x7E, 0, 9, 0x182, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7D, 0, 0xA, 0x1B9, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x80, 0, 0xB, 0x1B9, 1, 0, 7, 2, 0, 0, 0
L014C:
    if_flag_47             L01BC, 0x9C1, 0    ;= "opened with: Palette Amazon Key"
    actor_spawn_53         0x1F5, L5B7C, 0x12, 0x26F, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L5B7C, 0x13, 0x271, 4, 3, 7, 2, 0, 0, 0
L01BC:
    if_flag_47             L022C, 0x9C1, 1    ;= "opened with: Palette Amazon Key"
    actor_spawn_53         0x1F5, L5B7C, 0x12, 0x270, 1, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L5B7C, 0x13, 0x271, 5, 3, 7, 2, 0, 0, 0
L022C:
    if_flag_47             L026C, 0x7E8, 0    ;= "got: Palette Amazon Key"
    actor_spawn_53         0x258, L2250, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L026C:
    ret_7
L0270:
    area_trigger_52        0, L26D0, 1, 0
    area_trigger_52        1, L26FC, 1, 0
    area_trigger_52        2, L2728, 1, 0
    area_trigger_52        3, L2754, 1, 0
    area_trigger_52        4, L2328, 3, 0
    area_trigger_52        6, L0314, 1, 0
    area_trigger_52        7, L1490, 1, 0
    area_trigger_52        0x320, L2780, 1, 0
    ret_7
L0314:
    if_flag_47             L0350, 0x450, 1    ;= "story part 3"
    if_flag_47             L0350, 0x4D2, 1
    if_flag_47             L0350, 0x4D3, 0
    set_handler_55         L0354
    run_handler_56
L0350:
    exit_0
L0354:
    flag_set_45            0x4D3
    control_off_58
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
    actor_move_rel_76      0, -1, 0x10, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x65, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_spawn_53         0x65, 0, 9, 0x182, 3, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2E4    ;= "Is this South Bridge? It's a more tranquil of a place than I expected."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x195, 0x2E5    ;= "^P, Asuka, have you managed to reach South Bridge?"
    textbox_close_92
    camera_set_72          0x32, 0x96, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    say_93                 0, 0x195, 0x2E6    ;= "If there's a DigiPort there, don't forget to open it, alright? If you do that, the address will be recorded."
    textbox_close_92
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2E7    ;= "With the address, we won't have to travel underground anymore?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x195, 0x2E8    ;= "Yup. From then onwards, you can simply use the DigiShip. There should be a key in a box somewhere nearby. Try to find it."
    textbox_close_92
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2E9    ;= "Got it! We'll go find the key. Then we can open up the DigiPort's gate!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x195, 0x2EA    ;= "Just be careful not to get separated over there. The fact that the addresses were deleted from the ship's system... Someone did that on purpose, that much we know for sure."
    textbox_close_92
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 3, 0
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2EB    ;= "Do you think that goes for Hiroyuki's disappearance too? That that same someone took him and sent the ship back?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2C, -1, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0xF
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_spawn_53         0x6E, 0, 0xA, 0x1B9, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x83, 0, 0xB, 0x1B9, 7, 0, 7, 2, 0, 0, 0
    actor_place_77         0xA, -1, 0x6B, 0x2000, 0
    actor_place_77         0xB, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_place_77         0xA, -1, 0x6C, 0x2000, 0
    actor_place_77         0xB, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_emote_81         8, 4, 0
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x6A, 0x1000, 0
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x2EC    ;= "You two are ^P and Asuka, right?"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2ED    ;= "...Who are you guys? How do you know our names?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1B9, 0x2EE    ;= "Your ally asked us to come and get you. They said you'd understand if we told you that, and come with us. So hurry up and come with us."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2EF    ;= "Our ally? Well, we ARE missing three of our friends, but... Who told you this? Who asked you to come here?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         0xA, 6, 0
    actor_emote_81         0xB, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x2F0    ;= "Your ally told us. They told us to bring you with us. They said you'd absolutely understand if we said that!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_emote_81         8, 6, 0
    actor_emote_81         9, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2F1    ;= "It doesn't look like they understand what we're saying...? Even though we asked who these so-called 'allies' are..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1B9, 0x2F2    ;= "Your ally told us to bring you back with us. They told us to do everything in our power to bring you back. So you must... Come with us!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x16, -1, 0x17, -1    ;= "-" | "Kuwagamon" | "-" | "Kuwagamon" | "-"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  7
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L0E64, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4D3
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L0E64:
    image_show_68          1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4D4
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x2F3    ;= "To attack an ally's friends... We can never be allies with someone like that! Traitors! We'll get you for this!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_place_77         0xA, -1, 0x6E, 0x2000, 0
    actor_place_77         0xB, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2F4    ;= "Hey! Wait! Who put you up to this!?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         9, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0x3C
    actor_place_77         0xA, -1, 0x71, 0, 0
    wait_actor_idle_78     0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 5, 0
    textbox_open_90        0, 9, 0
    textbox_shake_124      4, 0x20000000
    say_93                 9, 0x182, 0x2F5    ;= "Kyaaah! Wait, what are you doing?! Stop! Let go of me! Let go, you idiots!"
    textbox_close_92
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    music_play_41          0x2D    ;= "bm500"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x84, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    camera_set_72          0x14A, 0xD4, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x2F6    ;= "You aren't our ally! There's only one we can call that! Returning with just one is sufficient... We have no use for you."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         0xA, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x73, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x74, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x75, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x76, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    music_play_41          -1    ;= "stop"
    map_unload_51          0
    warp_70                0x48, 0x84, 0    ;= "Pallet Amazon, map 2181"
    ret_7
L1490:
    if_flag_47             L14CC, 0x450, 1    ;= "story part 3"
    if_flag_47             L14CC, 0x4D4, 1
    if_flag_47             L14CC, 0x4D5, 0
    set_handler_55         L14D0
    run_handler_56
L14CC:
    exit_0
L14D0:
    flag_set_45            0x4D5
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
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
    actor_place_77         0, -1, 0x82, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x78, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x78, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_set_72          0x1C0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2F7    ;= "Enough already, guys! Stop this! Stop being so jittery and explain things more clearly!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x2F8    ;= "We told you, the one calling for you is not an enemy! They're your ally! Why don't you get that!?"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1B9, 0x2F9    ;= "We don't have any interest, let alone a grudge against you! Plus, it's not like we wanted to touch your flabby body, get it?"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2FA    ;= "F...flabby!? That's it! Who isn't squishy in comparison to tough-shelled bugs like you?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1B9, 0x2FB    ;= "Enough of this, we'll just carry you there, ourselves. Hurry up and catch that child!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x2FC    ;= "Ouch! Why are you resisting!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2FD    ;= "Isn't it obvious I'd resist?! If you come any closer, I'll rip those beetle horns of yours right off!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         9, 5, 0x7F, 0x1000, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x2B, -1, 0
    wait_frames_11         0xF
    actor_emote_81         9, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_spawn_53         0x81, 0, 0xC, 0x1D5, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 7, 0
    textbox_open_90        0, 9, 0
    say_93                 9, 0x1D5, 0x2FE    ;= "Stop this, Kuwagamon!"
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x7C, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x2FF    ;= "Our Tamer would not appreciate such violent behaviour. You were told to find and bring back these guys... weren't you?"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x300    ;= "That's what we tried to tell them but they refused to listen! It's not like we hurt them, did we?"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         8, -1, 0x79, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x7A, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xC, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    actor_place_77         9, -1, 0x7E, 0x2000, 0
    wait_actor_idle_78     9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x301    ;= "^P! Help me!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xC, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x302    ;= "So you're ^P?"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x303    ;= "We've come here on a mission from our Tamer. In order for us to decide if you can return with us, I'll ask you to confirm right here and now,"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x304    ;= "Are you friend, or foe? Answer me, ^P!"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    wait_frames_11         0x3C
L1D64:
    choice_110             1, 0, 1, 0x306, 0x307, 0x306, 0x305    ;= "Of course I am!" | "That's absurd..." | "Of course I am!" | "Are you WarGrowlmon's friend?"
    if_var_21              L1DE0, 0, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x308    ;= "Hmph... I simply cannot believe that. I'll ask you once more, are you friend? Or are you foe?"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
L1DE0:
    if_var_21              L1DF8, 0, 1
    jump_2                 L1E00
L1DF8:
    jump_1                 L1D64
L1E00:
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x309    ;= "I see. I'll be sure to tell that to our Tamer... That their only surviving ally is Asuka!"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x19, -1, 0x18, -1, 0x1A    ;= "Kuwagamon" | "-" | "WarGrowlmon" | "-" | "Kuwagamon"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  7
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L1EDC, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4D5
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1EDC:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4D6
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x30A    ;= "It's clear that you are our enemy. I'll bring Asuka back to our Tamer. Don't bother following."
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    spawn_slot_22          0, L2170
    spawn_slot_22          1, L21A8
    spawn_slot_22          2, L21E0
    spawn_slot_22          3, L2218
    sound_play_43          0x65    ;= "se333"
    actor_place_77         9, -1, 1, 0, 0
    actor_place_77         0xA, -1, 1, 0, 0
    actor_place_77         0xB, -1, 1, 0, 0
    actor_place_77         0xC, -1, 1, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0xF
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_place_77         8, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2F, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x48, 0x7D, 0    ;= "Pallet Amazon, map 2181"
    ret_7
L2170:
    obj_create_59          0, 0x9E1, 0, 0x258, 0x64, 0xF, 0, 0x5A, 2, 0
    wait_frames_11         0x5A
    exit_0
L21A8:
    obj_create_59          0, 0x9E1, 0, 0x240, 0x70, 0xF, 0, 0x5A, 2, 0
    wait_frames_11         0x5A
    exit_0
L21E0:
    obj_create_59          0, 0x9E1, 0, 0x228, 0x64, 0xF, 0, 0x5A, 2, 0
    wait_frames_11         0x5A
    exit_0
L2218:
    obj_create_59          0, 0x9E1, 0, 0x228, 0x7C, 0xF, 0, 0x5A, 2, 0
    wait_frames_11         0x5A
    exit_0
L2250:
    if_flag_47             L2280, 0x7E8, 0    ;= "got: Palette Amazon Key"
    if_facing_115          L2280, 0, 7, 0
    set_handler_55         L2284
    run_handler_56
L2280:
    exit_0
L2284:
    control_off_58
    sound_play_43          0x20    ;= "se109: chest opens"
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x37F, 1    ;= "Palette Amazon Key"
    say_93                 0, 0, 0x7F0    ;= "Obtained a key item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x7E8    ;= "got: Palette Amazon Key"
    control_on_57
    ret_7
L2328:
    if_flag_47             L2344, 0x9C1, 0    ;= "opened with: Palette Amazon Key"
    set_handler_55         L2348
    run_handler_56
L2344:
    exit_0
L2348:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_change_sprite_132 0, 0, 0x17E, 4, 0, 7, 2
    wait_frames_11         0x1E
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_place_77         0, -1, 0x1FE, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    if_item_141            L2628, 0x37F, 1    ;= "Palette Amazon Key"
    flag_set_45            0x9C1    ;= "opened with: Palette Amazon Key"
    area_unlock_118        6
    actor_set_frame_79     0x13, 6, -1, 0
    sound_play_43          0x6C    ;= "se340"
    actor_wait_anim_80     0x13, 0
    sound_wait_44          0x6C    ;= "se340"
    actor_set_frame_79     0x13, 5, -1, 0
    wait_frames_11         0xF
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     0x12, 2, -1, 0
    sound_play_43          0x61    ;= "se329"
    actor_wait_anim_80     0x12, 0
    sound_wait_44          0x61    ;= "se329"
    actor_set_frame_79     0x12, 1, -1, 0
    wait_frames_11         0x1E
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    say_93                 0, 0, 0x759    ;= "The DigiPort Gate opened!"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    call_6                 L2C60
    map_unload_51          0
    warp_70                0x48, 0x1FF, 0    ;= "Pallet Amazon, map 2181"
    jump_5                 L26CC
L2628:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x758    ;= "You do not have the key to open this gate!"
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    control_on_57
L26CC:
    ret_7
L26D0:
    set_handler_55         L26DC
    exit_0
L26DC:
    call_6                 L2C60
    map_unload_51          0
    warp_70                0x4D, 1, 0    ;= "Pallet Amazon, map 2186"
L26FC:
    set_handler_55         L2708
    exit_0
L2708:
    call_6                 L2C60
    map_unload_51          0
    warp_70                0x4D, 0, 0    ;= "Pallet Amazon, map 2186"
L2728:
    set_handler_55         L2734
    exit_0
L2734:
    call_6                 L2C60
    map_unload_51          0
    warp_70                0x49, 0, 0    ;= "Pallet Amazon, map 2182"
L2754:
    set_handler_55         L2760
    exit_0
L2760:
    call_6                 L2C60
    map_unload_51          0
    warp_70                0x47, 0, 0    ;= "Pallet Amazon Port, map 2180"
L2780:
    set_handler_55         L278C
    exit_0
L278C:
    control_off_58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x320, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    party_find_field_skill_136 4, 0
    if_var_21              L299C, 0x5000, -1
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    actor_change_sprite_132 0, 0, v0, 5, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    actor_place_77         0, -1, 0x321, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_frame_79     0, 0x21, -1, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74B    ;= "You used the 'Dig' skill!"
    textbox_close_92
    wait_frames_11         0xF
    spawn_slot_22          0, L5AB4
    actor_remove_83        0, 0
    slot_wait_27           0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    actor_remove_83        0, 0
    map_unload_51          0
    warp_70                0x40, 0, 0    ;= "North Cave, map 2154"
L299C:
    if_var_21              L2A04, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74A    ;= "You do not have a Digimon with the skill 'Dig' in your party."
    textbox_close_92
    actor_place_77         0, -1, 0x322, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2A04:
    set_handler_55         0
    ret_7
L2A10:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L2A28:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L2AC8, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L2AA8, 0, 0
    digireport_175         1
    jump_5                 L2AB0
L2AA8:
    digireport_175         0
L2AB0:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L2AC8:
    wait_frames_11         0
    jump_1                 L2A28
L2AD8:
    set_handler_55         L2AE4
    exit_0
L2AE4:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L2B28, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L2B38
L2B28:
    control_on_57
    set_handler_55         0
    ret_7
L2B38:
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
    spawn_slot_22          0, L5B2C
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L2C60
    if_flag_47             L2C38, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L2C38:
    if_flag_47             L2C60, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L2C60:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2C7C:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2CB0:
    set_handler_55         L2CBC
    exit_0
L2CBC:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L324C, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L3184, 0x577, 1
    if_flag_47             L3184, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L3184:
    if_flag_47             L3224, 0x453, 0    ;= "story finished"
    if_flag_47             L31BC, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L31BC:
    if_flag_47             L31E4, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L31E4:
    if_flag_47             L320C, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L320C:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L3224:
    if_flag_47             L324C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L324C:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L3270:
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
    if_var_21              L335C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L335C:
    if_var_21              L3398, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3398:
    if_var_21              L3490, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L44B4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L3FBC
L3490:
    set_handler_55         0
    ret_7
L349C:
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
    if_var_21              L3588, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3588:
    if_var_21              L3758, 0x5000, -1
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
    spawn_slot_22          0, L44F4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3728, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3700, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3700:
    if_flag_47             L3728, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3728:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3FBC
L3758:
    set_handler_55         0
    ret_7
L3764:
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
    if_var_21              L3850, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3850:
    if_var_21              L3A20, 0x5000, -1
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
    spawn_slot_22          0, L4534
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L39F0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L39C8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L39C8:
    if_flag_47             L39F0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L39F0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3FBC
L3A20:
    set_handler_55         0
    ret_7
L3A2C:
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
    if_var_21              L3B18, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3B18:
    if_var_21              L3CE8, 0x5000, -1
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
    spawn_slot_22          0, L4574
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3CB8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3C90, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3C90:
    if_flag_47             L3CB8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3CB8:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3FBC
L3CE8:
    set_handler_55         0
    ret_7
L3CF4:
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
    if_var_21              L3DE0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3DE0:
    if_var_21              L3FB0, 0x5000, -1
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
    spawn_slot_22          0, L4574
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3F80, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3F58, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3F58:
    if_flag_47             L3F80, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3F80:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3FBC
L3FB0:
    set_handler_55         0
    ret_7
L3FBC:
    var_set_19             1, 0
    music_save_97
    if_var_21              L3FF4, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L3FF4:
    if_var_21              L401C, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L401C:
    field_screen_153       0, 0
    if_var_21              L4068, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L4068:
    if_var_21              L40C8, 1, 0
    if_flag_47             L40A0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L40A0:
    if_flag_47             L40C8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L40C8:
    if_var_21              L40F0, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L40F0:
    if_var_21              L4118, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L4118:
    if_var_21              L4140, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L4140:
    if_var_21              L4168, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L4168:
    if_var_21              L4190, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L4190:
    if_var_21              L41B8, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L41B8:
    if_var_21              L41E0, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L41E0:
    if_var_21              L4208, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L4208:
    if_var_21              L4230, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L4230:
    if_var_21              L4258, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L4258:
    if_var_21              L4280, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L4280:
    if_var_21              L42A8, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L42A8:
    if_var_21              L42D0, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L42D0:
    if_var_21              L42F8, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L42F8:
    if_var_21              L4320, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L4320:
    if_var_21              L4348, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L4348:
    if_var_21              L4370, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L4370:
    if_var_21              L4398, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L4398:
    if_var_21              L43C0, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L43C0:
    if_var_21              L43E8, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L43E8:
    if_var_21              L4410, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L4410:
    if_var_21              L4438, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L4438:
    if_var_21              L4460, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L4460:
    if_var_21              L4488, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L4488:
    if_var_21              L44B0, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L44B0:
    ret_7
L44B4:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L44F4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4534:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4574:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L45B4:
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
L468C:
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
L4764:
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
L483C:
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
L4914:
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
L49EC:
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
L4AC4:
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
L4B9C:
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
L4C74:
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
L4D4C:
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
L4E24:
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
L4EFC:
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
L4FD4:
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
L5168:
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
L52FC:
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
    spawn_slot_22          0, L53F8
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L53F8:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5434:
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
    spawn_slot_22          0, L5530
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5530:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L556C:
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
    spawn_slot_22          0, L57D4
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L57D4:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L5810:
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
    spawn_slot_22          0, L5A78
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5A78:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L5AB4:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L5AF0:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L5B2C:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5B7C:
    exit_0
.data
.points  ; id, x, y
    .point 802, 112, 72
    .point 801, 64, 96
    .point 800, 88, 84
    .point 600, 416, 80
    .point 511, 120, 268
    .point 510, 96, 256
    .point 501, 144, 216
    .point 500, 80, 248
    .point 132, 416, 336
    .point 131, 408, 276
    .point 130, 480, 192
    .point 129, 656, 216
    .point 128, 552, 100
    .point 127, 616, 92
    .point 126, 600, 100
    .point 125, 576, 112
    .point 124, 552, 124
    .point 123, 536, 132
    .point 122, 512, 144
    .point 121, 528, 152
    .point 120, 464, 184
    .point 119, 456, 316
    .point 118, 496, 200
    .point 117, 528, 216
    .point 116, 480, 240
    .point 115, 528, 264
    .point 114, 480, 288
    .point 113, 496, 296
    .point 112, 448, 352
    .point 111, 352, 304
    .point 110, 376, 292
    .point 109, 288, 240
    .point 108, 308, 260
    .point 107, 344, 276
    .point 106, 304, 232
    .point 105, 340, 244
    .point 104, 376, 260
    .point 103, 176, 248
    .point 102, 256, 208
    .point 101, 240, 200
    .point 100, 112, 136
    .point 0, 672, 256
    .point 1, 672, 416
    .point 2, 400, 440
    .point 3, 96, 192
    .point 4, 88, 84
    .point 5, 112, 72
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 800,  64, 80,  80, 72,  112, 88,  96, 96
    .area 7,  480, 208,  464, 200,  496, 184,  512, 192
    .area 6,  80, 136,  256, 48,  288, 64,  112, 152
    .area 5,  96, 96,  64, 80,  80, 72,  112, 88
    .area 0,  752, 280,  721, 296,  688, 280,  720, 264
    .area 1,  752, 440,  721, 456,  688, 440,  720, 424
    .area 2,  384, 464,  353, 480,  320, 464,  352, 448
    .area 3,  80, 168,  49, 184,  16, 168,  48, 152
    .area 4,  96, 272,  80, 264,  112, 248,  128, 256
