; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5F0C, 0x5F5C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x9C, 0, 0
    music_play_41          0xF    ;= "bm107: Union and leader rooms"
    menu_script_69         L2E64
    call_6                 L0284
    call_6                 L0080
    player_place_54        4, 0, 0
    call_6                 L3008
    goto_10                L2D9C
L0080:
    if_flag_47             L01C0, 0x451, 1    ;= "story part 4"
    if_flag_47             L0140, 0x508, 1
    if_flag_47             L0140, 0x509, 0
    actor_spawn_53         0x67, 0, 9, 0x240, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 0xA, 0x241, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, 0, 0xB, 0x242, 3, 0, 7, 2, 0, 0, 0
L0140:
    if_flag_47             L01C0, 0x50A, 1
    if_flag_47             L01C0, 0x50B, 0
    actor_spawn_53         0x6C, 0, 9, 0x187, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6D, 0, 0xA, 0x1D1, 5, 0, 7, 2, 0, 0, 0
L01C0:
    if_flag_47             L0200, 0x50A, 1
    actor_spawn_53         0x67, L19A8, 0x12, 0x240, 3, 1, 7, 2, 0, 0, 0
L0200:
    if_flag_47             L0240, 0x50A, 1
    actor_spawn_53         0x68, L2040, 0x13, 0x241, 3, 1, 7, 2, 0, 0, 0
L0240:
    if_flag_47             L0280, 0x50A, 1
    actor_spawn_53         0x69, L26D8, 0x14, 0x242, 3, 1, 7, 2, 0, 0, 0
L0280:
    ret_7
L0284:
    area_trigger_52        0, L2D70, 1, 0
    area_trigger_52        1, L0FF0, 1, 0
    area_trigger_52        2, L02C4, 1, 0
    ret_7
L02C4:
    if_flag_47             L0300, 0x451, 1    ;= "story part 4"
    if_flag_47             L0300, 0x508, 1
    if_flag_47             L0300, 0x509, 0
    set_handler_55         L0304
    run_handler_56
L0300:
    exit_0
L0304:
    flag_set_45            0x509
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     0xB, 3, -1, 0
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
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x240, 0x444    ;= "Oh! I see you brought back the Ebe Pop, nume! Did those Ebemon get angry at you, nume?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x240, 0x445    ;= "Well, I guess that's obvious, considering you took their treasure. More importantly, hand that over to us, nume."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
L05BC:
    choice_110             1, 0, 1, 0x447, 0x448, 0x447, 0x446    ;= "As promised, hand it over." | "It'll go to waste, don't hand it over." | "As promised, hand it over." | "Hand over the Ebe Pop?"
    if_var_21              L05F4, 0, 0
    jump_2                 L0658
L05F4:
    if_var_21              L0650, 0, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x240, 0x449    ;= "What? You won't hand it over? That's unfair, you promised, nume! So you were trying to fool us?! Just hand it over, nume!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L0650:
    jump_1                 L05BC
L0658:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x240, 0x44A    ;= "This is the real deal, nume... Now, we can use this..."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x241, 0x44B    ;= "Numemon A Excellent Combine, nume!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x242, 0x44C    ;= "Numemon B Brilliant Combine, nume!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_place_77         0xA, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x2000, 0
    actor_set_frame_79     8, 0xE, -1, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    spawn_slot_22          0, L0FB8
    actor_place_77         9, -1, 0, 0, 0
    actor_place_77         0xA, -1, 0, 0, 0
    actor_place_77         0xB, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    sound_play_43          0x75    ;= "se349"
    wait_frames_11         0x1E
    actor_spawn_53         0x67, 0, 0xC, 0x1FE, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 3, 0
    sound_wait_44          0x75    ;= "se349"
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1FE, 0x44D    ;= "Numememememe...♪ Now you're nothing but small fry compared to us, nume!"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_emote_81         8, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1FE, 0x44E    ;= "We apologize for fooling you, but a win is a win, nume! There's no point in playing fair if you're just gonna lose, nume!"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x77, -1, -1, -1    ;= "-" | "GiantNumemon" | "-" | "-" | "-"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x19
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L0A8C, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x509
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L0A8C:
    actor_place_77         9, -1, 0x67, 0, 0
    actor_place_77         0xA, -1, 0x68, 0, 0
    actor_place_77         0xB, -1, 0x69, 0, 0
    actor_place_77         0xC, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_set_frame_79     9, 0x28, -1, 0
    actor_set_frame_79     0xA, 0x28, -1, 0
    actor_set_frame_79     0xB, 0x28, -1, 0
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x50A
    wait_frames_11         0x5A
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x29, -1, 0
    actor_set_frame_79     0xA, 0x29, -1, 0
    actor_set_frame_79     0xB, 0x29, -1, 0
    wait_frames_11         0x5A
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    wait_frames_11         0xF
    actor_emote_81         9, 1, 0
    actor_emote_81         0xA, 1, 0
    actor_emote_81         0xB, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x242, 0x44F    ;= "How strange, nume... Despite becoming giant, we still weren't strong enough, nume..."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x241, 0x450    ;= "In fact, despite becoming bigger, it appears we only got weaker..."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_emote_81         9, 2, 0
    actor_emote_81         0xA, 2, 0
    actor_emote_81         0xB, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x240, 0x451    ;= "I guess at this stage, we have no choice but to accept defeat, nume!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x241, 0x452    ;= "To protect our Champion's image, let me just say this, nume! Everything we've done until now has been of our own will! Our Champion has not ordered us to do any of this, nume!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x242, 0x453    ;= "We just wanted to show them that we're unbeatable, nume. But I want to say that it's fine, now, you can pass through. That's all, nume..."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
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
    warp_70                0x98, 0x65, 0    ;= "South Leader Room, map 2375"
    ret_7
L0FB8:
    obj_create_59          0, 0x9E4, 0, 0xD0, 0x190, 0xE, 0, 0xA, 2, 0
    wait_frames_11         0xB4
    exit_0
L0FF0:
    if_flag_47             L102C, 0x451, 1    ;= "story part 4"
    if_flag_47             L102C, 0x50A, 1
    if_flag_47             L102C, 0x50B, 0
    set_handler_55         L1030
    run_handler_56
L102C:
    exit_0
L1030:
    flag_set_45            0x50B
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0xA, 3, -1, 0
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
    actor_place_77         0, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x6A, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x454    ;= "Hmph. So you've finally arrived."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x455    ;= "What's with that surprised look? Considering the Numemon... Wasn't it obvious that the Local Champion would be us Bandits?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x456    ;= "Their battle style is always so unsightly and clumsy. It's just impossible to rely on those guys."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x38, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x457    ;= "You're saying they tried their best...? That's why I said it's so difficult to watch. Why bother trying to praise your oppenents? That truly is disgraceful."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x458    ;= "You think we Bandits are on the same level as those Digimon? Then it's about time I open your eyes... And show you just how different we are!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 5, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x142, -1, 0x143, -1    ;= "-" | "EXEraser α" | "-" | "Lilithmon" | "-"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x19
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L1510, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x50B
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1510:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x50C
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x459    ;= "Ahhh, I lost... I guess those Numemon really did get stronger, Since they were able to rile up a Tamer like you, after all. So tell me, were they strong?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x45A    ;= "Is that so? I'm glad... Then I guess it'll be alright if we leave them be."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x45B    ;= "Sorry, but can you tell the Numemon something for us? We'll be leaving for a bit, so tell them to protect this city well."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x45C    ;= "Oh, I also need to give you this. It's the key to the next city."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x3A0, 1    ;= "West City Address"
    say_93                 0, 0, 0x45D    ;= "Obtained a Key Item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_pose_114     8, 1, 4, 0
    actor_set_pose_114     8, 1, 1, 0
    spawn_slot_22          0, L1938
    spawn_slot_22          1, L1970
    sound_play_43          0x65    ;= "se333"
    actor_place_77         9, -1, 0, 0, 0
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0x3C
    slot_stop_26           0
    slot_stop_26           1
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x98, 0x6B, 0    ;= "South Leader Room, map 2375"
    ret_7
L1938:
    obj_create_59          0, 0x9E1, 0, 0x208, 0xDC, 0xF, 0, 0x14, 2, 0
    wait_frames_11         0x5A
    exit_0
L1970:
    obj_create_59          0, 0x9E1, 0, 0x220, 0xE8, 0xF, 0, 0x14, 2, 0
    wait_frames_11         0x5A
    exit_0
L19A8:
    if_flag_47             L19E4, 0x451, 1    ;= "story part 4"
    if_flag_47             L19E4, 0xAF2, 0
    if_flag_47             L19E4, 0x50C, 0
    set_handler_55         L1C10
    run_handler_56
L19E4:
    if_flag_47             L1A20, 0x451, 1    ;= "story part 4"
    if_flag_47             L1A20, 0xAF2, 0
    if_flag_47             L1A20, 0x50C, 1
    set_handler_55         L1C70
    run_handler_56
L1A20:
    if_flag_47             L1A6C, 0x451, 1    ;= "story part 4"
    if_flag_47             L1A6C, 0x50C, 1
    if_flag_47             L1A6C, 0xAF2, 1
    if_flag_47             L1A6C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1CD8
    run_handler_56
L1A6C:
    if_flag_47             L1AA8, 0x451, 1    ;= "story part 4"
    if_flag_47             L1AA8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1AA8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1D38
    run_handler_56
L1AA8:
    if_flag_47             L1AE4, 0x451, 1    ;= "story part 4"
    if_flag_47             L1AE4, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1AE4, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1D98
    run_handler_56
L1AE4:
    if_flag_47             L1B20, 0x451, 1    ;= "story part 4"
    if_flag_47             L1B20, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1B20, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1DF8
    run_handler_56
L1B20:
    if_flag_47             L1B4C, 0x451, 1    ;= "story part 4"
    if_flag_47             L1B4C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L1E58
    run_handler_56
L1B4C:
    if_flag_47             L1B68, 0x452, 1    ;= "story part 5"
    set_handler_55         L1EB8
    run_handler_56
L1B68:
    if_flag_47             L1BA4, 0x453, 1    ;= "story finished"
    if_flag_47             L1BA4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1BA4, 0xB3D, 0
    set_handler_55         L1F18
    run_handler_56
L1BA4:
    if_flag_47             L1BE0, 0x453, 1    ;= "story finished"
    if_flag_47             L1BE0, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1BE0, 0xB3D, 1
    set_handler_55         L1F80
    run_handler_56
L1BE0:
    if_flag_47             L1C0C, 0x453, 1    ;= "story finished"
    if_flag_47             L1C0C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1FE0
    run_handler_56
L1C0C:
    exit_0
L1C10:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD70    ;= "The one you want to meet is the Local Champion, right? What I'm saying is, we'll let you go... so go, nume!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1C70:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD71    ;= "They told us to protect this place, nume? I see... So the Champion probably had no intention of returning... ...I understand. We'll take care of it, nume."
    textbox_close_92
    flag_set_45            0xAF2
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1CD8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD72    ;= "Until Tres... I mean, the Champion returns... No matter what happens, we'll protect this place until the end!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D38:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD73    ;= "Congratulations on ranking up to Bronze Tamer♪ Wait... who wants to celebrate for you, numeee?! What are you doing, coming here to boast, nume?! I'm gonna kick your butt for sure!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D98:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD74    ;= "Congratulations on ranking up to Silver Tamer♪ Wait... who wants to celebrate for you, numeee?! I'll turn all your party members into Numemon, nume!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1DF8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD75    ;= "Congratulations on ranking up to Gold Tamer♪ Wait... who wants to celebrate for you, numeee?! What's with that smug look?! I'll wipe that smirk off your face!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1E58:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD76    ;= "Congratulations on ranking up to Platinum Tamer♪ This time I'll celebrate with you sincerely, nume. So you'll go and save the Numemon! You must, as the Tamer greater than anyone else, nume!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1EB8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xEAA    ;= "Congratulations on facing off against the Selectors!♪ I'll put half my trust in you, nume! And the other half goes towards the Bandits, nume! It's still too early to lose hope, nume!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F18:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xF61    ;= "I always wished someone would take down the Selectors, But I never thought someone would actually do it, nume!"
    textbox_close_92
    flag_set_45            0xB3D
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F80:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xF62    ;= "You've become quite the incredible Tamer, haven't you, nume? You've certainly overtaken all expectations the Numemon had."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1FE0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xF63    ;= "Congratulations on becoming a Legend Tamer♪ Celebrating this is the very least I can do, nume! After all, you saved all those who had been kidnapped! And you didn't even break a sweat!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2040:
    if_flag_47             L207C, 0x451, 1    ;= "story part 4"
    if_flag_47             L207C, 0xAF3, 0
    if_flag_47             L207C, 0x50C, 0
    set_handler_55         L22A8
    run_handler_56
L207C:
    if_flag_47             L20B8, 0x451, 1    ;= "story part 4"
    if_flag_47             L20B8, 0xAF3, 0
    if_flag_47             L20B8, 0x50C, 1
    set_handler_55         L2308
    run_handler_56
L20B8:
    if_flag_47             L2104, 0x451, 1    ;= "story part 4"
    if_flag_47             L2104, 0x50C, 1
    if_flag_47             L2104, 0xAF3, 1
    if_flag_47             L2104, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L2370
    run_handler_56
L2104:
    if_flag_47             L2140, 0x451, 1    ;= "story part 4"
    if_flag_47             L2140, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L2140, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L23D0
    run_handler_56
L2140:
    if_flag_47             L217C, 0x451, 1    ;= "story part 4"
    if_flag_47             L217C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L217C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L2430
    run_handler_56
L217C:
    if_flag_47             L21B8, 0x451, 1    ;= "story part 4"
    if_flag_47             L21B8, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L21B8, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2490
    run_handler_56
L21B8:
    if_flag_47             L21E4, 0x451, 1    ;= "story part 4"
    if_flag_47             L21E4, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L24F0
    run_handler_56
L21E4:
    if_flag_47             L2200, 0x452, 1    ;= "story part 5"
    set_handler_55         L2550
    run_handler_56
L2200:
    if_flag_47             L223C, 0x453, 1    ;= "story finished"
    if_flag_47             L223C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L223C, 0xB3E, 0
    set_handler_55         L25B0
    run_handler_56
L223C:
    if_flag_47             L2278, 0x453, 1    ;= "story finished"
    if_flag_47             L2278, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2278, 0xB3E, 1
    set_handler_55         L2618
    run_handler_56
L2278:
    if_flag_47             L22A4, 0x453, 1    ;= "story finished"
    if_flag_47             L22A4, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L2678
    run_handler_56
L22A4:
    exit_0
L22A8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD77    ;= "Hurry before I change my mind! Get going, nume!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2308:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD78    ;= "No matter what people say when they come here... The only one who we'll always follow and obey... Is the Local Champion, nume."
    textbox_close_92
    flag_set_45            0xAF3
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2370:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD79    ;= "......... So we are to defend this place, nume? Alright, we'll do whatever the Local Champion asks us to, nume."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L23D0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD7A    ;= "A Bronze Tamer isn't rare at all. Even over on Motherboard Continent there was at least 100! ......... ......... Then one day, they all just disappeared, nume."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2430:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD7B    ;= "A Silver Tamer isn't rare at all. There were about 100 of them in the Digital World! ......... ......... But where on earth did they go, nume...?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2490:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD7C    ;= "A Gold Tamer isn't rare at all. There were at least 3 of them that we know about, nume! ......... ......... But I don't feel like talking about that right now..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L24F0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD7D    ;= "A Platinum Tamer isn't rare at all. When the world is on the verge of destruction... It's said that a Tamer would appear and save us all... ......... ......... You've become that Tamer spoken of in legends, nume! So you gotta save us! Go and show the world what you're made of!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2550:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xEAB    ;= "People who fight the Selectors aren't rare at all, nume. There was about 30 of them in the Digital World! ......... ......... But then, you're the only one who's left..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L25B0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xF64    ;= "You're the first person to ever defeat a Selector, nume. I've never seen anyone as strong as you, Nor as hardworking or as kind as you, nume! The only ones who could possibly outdo you... Would be the Bandits, nume!"
    textbox_close_92
    flag_set_45            0xB3E
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2618:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xF65    ;= "You're incredible, you know that? I've never heard of anyone like you, nume. My heart always races whenever I hear about your efforts. Since I've secretly respected you, nume."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2678:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xF66    ;= "Aside from you, I've never heard of anyone else getting Legend Rank. I'd never even heard of it until I heard about you, nume."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L26D8:
    if_flag_47             L2714, 0x451, 1    ;= "story part 4"
    if_flag_47             L2714, 0xAF4, 0
    if_flag_47             L2714, 0x50C, 0
    set_handler_55         L2940
    run_handler_56
L2714:
    if_flag_47             L2750, 0x451, 1    ;= "story part 4"
    if_flag_47             L2750, 0xAF4, 0
    if_flag_47             L2750, 0x50C, 1
    set_handler_55         L29A0
    run_handler_56
L2750:
    if_flag_47             L279C, 0x451, 1    ;= "story part 4"
    if_flag_47             L279C, 0x50C, 1
    if_flag_47             L279C, 0xAF4, 1
    if_flag_47             L279C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L2A08
    run_handler_56
L279C:
    if_flag_47             L27D8, 0x451, 1    ;= "story part 4"
    if_flag_47             L27D8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L27D8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L2A68
    run_handler_56
L27D8:
    if_flag_47             L2814, 0x451, 1    ;= "story part 4"
    if_flag_47             L2814, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L2814, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L2AC8
    run_handler_56
L2814:
    if_flag_47             L2850, 0x451, 1    ;= "story part 4"
    if_flag_47             L2850, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L2850, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2B28
    run_handler_56
L2850:
    if_flag_47             L287C, 0x451, 1    ;= "story part 4"
    if_flag_47             L287C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L2B88
    run_handler_56
L287C:
    if_flag_47             L2898, 0x452, 1    ;= "story part 5"
    set_handler_55         L2BE8
    run_handler_56
L2898:
    if_flag_47             L28D4, 0x453, 1    ;= "story finished"
    if_flag_47             L28D4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L28D4, 0xB3F, 0
    set_handler_55         L2C48
    run_handler_56
L28D4:
    if_flag_47             L2910, 0x453, 1    ;= "story finished"
    if_flag_47             L2910, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2910, 0xB3F, 1
    set_handler_55         L2CB0
    run_handler_56
L2910:
    if_flag_47             L293C, 0x453, 1    ;= "story finished"
    if_flag_47             L293C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L2D10
    run_handler_56
L293C:
    exit_0
L2940:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD7E    ;= "Fine, since we lost we'll allow you to pass, nume. Now hurry and go!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L29A0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD7F    ;= "What? The Local Champion disappeared? I see, so she's really gone, nume..."
    textbox_close_92
    flag_set_45            0xAF4
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2A08:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD80    ;= "Until the day we are able to meet that person again... We'll get stronger and stronger, nume!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2A68:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD81    ;= "So you're a Bronze Tamer, now? Then that means... You won at least once at the DigiColosseum, right, nume? I guess no matter how hard we work, the gap is just too wide..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2AC8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD82    ;= "So you're a Silver Tamer, now? Guess that's how things are. We, who lost our Tamers, can't possibly hope to keep up, nume."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2B28:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD83    ;= "So you're a Gold Tamer, now? I guess all I can do is laugh. I mean, you're not longer at a level we can compete with, nume. For some reason, I feel both relieved and disappointed, nume."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2B88:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD84    ;= "So you're a Platinum Tamer, now? I see, then... You also defeated the Bandits in their released Digicore form? ........ Then, in place of the Bandits... You've gotta go save the world! You're the strongest Tamer in the Digital World, right, nume? So you have to go and defeat the Selectors, no matter what!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2BE8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xEAC    ;= "You're finally going to go fight the Selectors? Numemememe...♪ I've been waiting to hear that♪ I really believe in you! I know you can do it, nume!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2C48:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xF67    ;= "You really did save the Digital World, nume... Thank you so much! I'm glad I chose to believe in you! You're the best Tamer in the entire world, nume♪ ........ Well, aside from the Bandits, of course!"
    textbox_close_92
    flag_set_45            0xB3F
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2CB0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xF68    ;= "You did a great job out there, but I can't help but ask... What are you doing wandering about around here, nume? Do you have too much free time?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2D10:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xF69    ;= "Legend Tamer...? I've heard of it, but... Is it some legendary rank or something like that, nume? And here I thought you'd retired from being a Tamer, nume."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2D70:
    set_handler_55         L2D7C
    exit_0
L2D7C:
    call_6                 L2FEC
    map_unload_51          0
    warp_70                0x9A, 1, 0    ;= "South City, map 2377"
L2D9C:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L2DB4:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L2E54, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L2E34, 0, 0
    digireport_175         1
    jump_5                 L2E3C
L2E34:
    digireport_175         0
L2E3C:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L2E54:
    wait_frames_11         0
    jump_1                 L2DB4
L2E64:
    set_handler_55         L2E70
    exit_0
L2E70:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L2EB4, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L2EC4
L2EB4:
    control_on_57
    set_handler_55         0
    ret_7
L2EC4:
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
    spawn_slot_22          0, L5EB8
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L2FEC
    if_flag_47             L2FC4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L2FC4:
    if_flag_47             L2FEC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L2FEC:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L3008:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L303C:
    set_handler_55         L3048
    exit_0
L3048:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L35D8, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L3510, 0x577, 1
    if_flag_47             L3510, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L3510:
    if_flag_47             L35B0, 0x453, 0    ;= "story finished"
    if_flag_47             L3548, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L3548:
    if_flag_47             L3570, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3570:
    if_flag_47             L3598, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L3598:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L35B0:
    if_flag_47             L35D8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L35D8:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L35FC:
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
    if_var_21              L36E8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L36E8:
    if_var_21              L3724, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3724:
    if_var_21              L381C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4840
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L4348
L381C:
    set_handler_55         0
    ret_7
L3828:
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
    if_var_21              L3914, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3914:
    if_var_21              L3AE4, 0x5000, -1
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
    spawn_slot_22          0, L4880
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3AB4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3A8C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3A8C:
    if_flag_47             L3AB4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3AB4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4348
L3AE4:
    set_handler_55         0
    ret_7
L3AF0:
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
    if_var_21              L3BDC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3BDC:
    if_var_21              L3DAC, 0x5000, -1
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
    spawn_slot_22          0, L48C0
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3D7C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3D54, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3D54:
    if_flag_47             L3D7C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3D7C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4348
L3DAC:
    set_handler_55         0
    ret_7
L3DB8:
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
    if_var_21              L3EA4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3EA4:
    if_var_21              L4074, 0x5000, -1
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
    spawn_slot_22          0, L4900
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4044, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L401C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L401C:
    if_flag_47             L4044, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4044:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4348
L4074:
    set_handler_55         0
    ret_7
L4080:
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
    if_var_21              L416C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L416C:
    if_var_21              L433C, 0x5000, -1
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
    spawn_slot_22          0, L4900
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L430C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L42E4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L42E4:
    if_flag_47             L430C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L430C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4348
L433C:
    set_handler_55         0
    ret_7
L4348:
    var_set_19             1, 0
    music_save_97
    if_var_21              L4380, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L4380:
    if_var_21              L43A8, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L43A8:
    field_screen_153       0, 0
    if_var_21              L43F4, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L43F4:
    if_var_21              L4454, 1, 0
    if_flag_47             L442C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L442C:
    if_flag_47             L4454, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4454:
    if_var_21              L447C, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L447C:
    if_var_21              L44A4, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L44A4:
    if_var_21              L44CC, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L44CC:
    if_var_21              L44F4, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L44F4:
    if_var_21              L451C, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L451C:
    if_var_21              L4544, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L4544:
    if_var_21              L456C, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L456C:
    if_var_21              L4594, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L4594:
    if_var_21              L45BC, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L45BC:
    if_var_21              L45E4, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L45E4:
    if_var_21              L460C, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L460C:
    if_var_21              L4634, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L4634:
    if_var_21              L465C, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L465C:
    if_var_21              L4684, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L4684:
    if_var_21              L46AC, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L46AC:
    if_var_21              L46D4, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L46D4:
    if_var_21              L46FC, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L46FC:
    if_var_21              L4724, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L4724:
    if_var_21              L474C, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L474C:
    if_var_21              L4774, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L4774:
    if_var_21              L479C, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L479C:
    if_var_21              L47C4, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L47C4:
    if_var_21              L47EC, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L47EC:
    if_var_21              L4814, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L4814:
    if_var_21              L483C, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L483C:
    ret_7
L4840:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4880:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L48C0:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4900:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4940:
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
L4A18:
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
L4AF0:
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
L4BC8:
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
L4CA0:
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
L4D78:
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
L4E50:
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
L4F28:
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
L5000:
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
L50D8:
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
L51B0:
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
L5288:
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
L5360:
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
L54F4:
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
L5688:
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
    spawn_slot_22          0, L5784
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5784:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L57C0:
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
    spawn_slot_22          0, L58BC
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L58BC:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L58F8:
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
    spawn_slot_22          0, L5B60
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5B60:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L5B9C:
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
    spawn_slot_22          0, L5E04
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5E04:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L5E40:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L5E7C:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L5EB8:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5F08:
    exit_0
.data
.points  ; id, x, y
    .point 111, 496, 232
    .point 110, 520, 244
    .point 109, 544, 232
    .point 108, 520, 220
    .point 107, 480, 240
    .point 106, 448, 256
    .point 105, 224, 384
    .point 104, 192, 400
    .point 103, 208, 392
    .point 102, 224, 400
    .point 101, 240, 408
    .point 100, 288, 432
    .point 0, 400, 696
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  352, 704,  384, 720,  352, 736,  320, 720
    .area 1,  464, 264,  448, 272,  416, 256,  432, 248
    .area 2,  272, 440,  304, 424,  320, 432,  288, 448
    .area 3,  496, 552,  528, 536,  544, 544,  512, 560
    .area 4,  576, 624,  560, 632,  528, 616,  544, 608
