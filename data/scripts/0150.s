; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x66D4, 0x6736, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x9A, 0, 0
    music_play_41          0xE    ;= "bm106: South City and North City"
    menu_script_69         L362C
    stage_trigger_99       -1, L3804
    call_6                 L01F0
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L37D0
    goto_10                L3564
L008C:
    if_flag_47             L00EC, 0x451, 1    ;= "story part 4"
    if_flag_47             L00EC, 0x4FA, 1
    if_flag_47             L00EC, 0x4FF, 0
    actor_spawn_53         0x6D, 0, 9, 0x23C, 1, 0, 7, 2, 0, 0, 0
L00EC:
    actor_spawn_53         0x64, L0230, 0x12, 0x21B, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L23F4, 0x13, 0x21C, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L07D8, 0x14, 0x21A, 5, 1, 7, 2, 0, 0, 0
    if_flag_47             L01BC, 0x453, 0    ;= "story finished"
    actor_spawn_53         0x67, L29C8, 0x15, 0x23F, 3, 1, 7, 2, 0, 0, 0
L01BC:
    actor_spawn_53         0x68, L2E84, 0x16, 0x219, 3, 1, 7, 2, 0, 0, 0
    ret_7
L01F0:
    area_trigger_52        0, L350C, 1, 0
    area_trigger_52        1, L3538, 1, 0
    area_trigger_52        2, L0D80, 1, 0
    ret_7
L0230:
    if_flag_47             L026C, 0x451, 1    ;= "story part 4"
    if_flag_47             L026C, 0x4FA, 1
    if_flag_47             L026C, 0x4FB, 0
    set_handler_55         L0488
    run_handler_56
L026C:
    if_flag_47             L02A8, 0x451, 1    ;= "story part 4"
    if_flag_47             L02A8, 0x4FC, 1
    if_flag_47             L02A8, 0x50C, 0
    set_handler_55         L1C64
    run_handler_56
L02A8:
    if_flag_47             L02E4, 0x451, 1    ;= "story part 4"
    if_flag_47             L02E4, 0x50C, 1
    if_flag_47             L02E4, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1CC4
    run_handler_56
L02E4:
    if_flag_47             L0320, 0x451, 1    ;= "story part 4"
    if_flag_47             L0320, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0320, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1D24
    run_handler_56
L0320:
    if_flag_47             L035C, 0x451, 1    ;= "story part 4"
    if_flag_47             L035C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L035C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1D84
    run_handler_56
L035C:
    if_flag_47             L0398, 0x451, 1    ;= "story part 4"
    if_flag_47             L0398, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0398, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1DE4
    run_handler_56
L0398:
    if_flag_47             L03C4, 0x451, 1    ;= "story part 4"
    if_flag_47             L03C4, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L1E44
    run_handler_56
L03C4:
    if_flag_47             L03E0, 0x452, 1    ;= "story part 5"
    set_handler_55         L1EA4
    run_handler_56
L03E0:
    if_flag_47             L041C, 0x453, 1    ;= "story finished"
    if_flag_47             L041C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L041C, 0xB30, 0
    set_handler_55         L1F04
    run_handler_56
L041C:
    if_flag_47             L0458, 0x453, 1    ;= "story finished"
    if_flag_47             L0458, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0458, 0xB30, 1
    set_handler_55         L1F6C
    run_handler_56
L0458:
    if_flag_47             L0484, 0x453, 1    ;= "story finished"
    if_flag_47             L0484, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1FCC
    run_handler_56
L0484:
    exit_0
L0488:
    flag_set_45            0x4FB
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xA
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    actor_face_actor_106   0x12, 0, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x21B, 0x40D    ;= "Stop right there, nume! Turn around and leave right away! Anyone who's not Numemon is considered an enemy, nume!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_emote_81         0, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x21B, 0x40E    ;= "I warned you, nume!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x67, 0x66, -1, -1    ;= "-" | "Budmon" | "Numemon" | "-" | "-"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x19
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L0700, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4FB
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L0700:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4FC
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x21B, 0x40F    ;= "Nu-Nu-Nume! Remember this! This isn't the end, nume! I won't give up until you leave this place, nume!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    party_actors_place_125
    control_on_57
    ret_7
L07D8:
    if_flag_47             L0814, 0x451, 1    ;= "story part 4"
    if_flag_47             L0814, 0x4FA, 1
    if_flag_47             L0814, 0x4FD, 0
    set_handler_55         L0A30
    run_handler_56
L0814:
    if_flag_47             L0850, 0x451, 1    ;= "story part 4"
    if_flag_47             L0850, 0x4FE, 1
    if_flag_47             L0850, 0x50C, 0
    set_handler_55         L202C
    run_handler_56
L0850:
    if_flag_47             L088C, 0x451, 1    ;= "story part 4"
    if_flag_47             L088C, 0x50C, 1
    if_flag_47             L088C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L208C
    run_handler_56
L088C:
    if_flag_47             L08C8, 0x451, 1    ;= "story part 4"
    if_flag_47             L08C8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L08C8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L20EC
    run_handler_56
L08C8:
    if_flag_47             L0904, 0x451, 1    ;= "story part 4"
    if_flag_47             L0904, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0904, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L214C
    run_handler_56
L0904:
    if_flag_47             L0940, 0x451, 1    ;= "story part 4"
    if_flag_47             L0940, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0940, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L21AC
    run_handler_56
L0940:
    if_flag_47             L096C, 0x451, 1    ;= "story part 4"
    if_flag_47             L096C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L220C
    run_handler_56
L096C:
    if_flag_47             L0988, 0x452, 1    ;= "story part 5"
    set_handler_55         L226C
    run_handler_56
L0988:
    if_flag_47             L09C4, 0x453, 1    ;= "story finished"
    if_flag_47             L09C4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L09C4, 0xB32, 0
    set_handler_55         L22CC
    run_handler_56
L09C4:
    if_flag_47             L0A00, 0x453, 1    ;= "story finished"
    if_flag_47             L0A00, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0A00, 0xB32, 1
    set_handler_55         L2334
    run_handler_56
L0A00:
    if_flag_47             L0A2C, 0x453, 1    ;= "story finished"
    if_flag_47             L0A2C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L2394
    run_handler_56
L0A2C:
    exit_0
L0A30:
    flag_set_45            0x4FD
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_set_pose_114     0x14, 3, -1, 0
    wait_frames_11         0xA
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    actor_face_actor_106   0x14, 0, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x21A, 0x410    ;= "Why did you purposely decide to come here, nume? Did you look at us and see us as an easy win, nume?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_emote_81         0, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x21A, 0x411    ;= "It's a little late to feign ignorance, nume! I'll take you up on that challenge!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, -1, 0x69, 0x68, -1    ;= "-" | "-" | "Tokomon" | "Numemon" | "-"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x19
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L0CA8, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4FD
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L0CA8:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4FE
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x21A, 0x412    ;= "In reality, it seems fighting isn't as bad as I thought, nume. Running away, hiding, cowering, shivering, crying... It was much scarier back when I was a coward, nume!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    party_actors_place_125
    control_on_57
    ret_7
L0D80:
    if_flag_47             L0DBC, 0x451, 1    ;= "story part 4"
    if_flag_47             L0DBC, 0x4FA, 1
    if_flag_47             L0DBC, 0x4FF, 0
    set_handler_55         L0DC0
    run_handler_56
L0DBC:
    exit_0
L0DC0:
    flag_set_45            0x4FF
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     9, 3, -1, 0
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
    actor_spawn_53         0x6F, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x413    ;= "A-are you an enemy of the Numemon, nume?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2D, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x414    ;= "We won't be fooled by your lies so easily, nume! I know the second we let our guard down, you'll strike, nume!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     9, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x415    ;= "Team Numemon, Assemble!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_spawn_53         0x6B, 0, 0xA, 0x23D, 1, 0, 7, 2, 0, 0, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23D, 0x416    ;= "What's wrong? Did something happen, nume?"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         0xA, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, -1, 0
    wait_frames_11         0xF
    actor_spawn_53         0x6B, 0, 0xB, 0x23E, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23D, 0x417    ;= "You called for us? What's up, nume?"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x418    ;= "Beating up the opposing enemy, nume! That is our - Team Numemon's - duty, nume!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_emote_81         0xA, 0, 0
    actor_emote_81         0xB, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x419    ;= "I-is what I want to say, b-but... W-w-what should we do, nume?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23D, 0x41A    ;= "Think about that before you bother calling us out, nume!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x23E, 0x41B    ;= "We've got no choice now but to fight, nume!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x41C    ;= "T-t-t-t-that's right... We must fight, nume! It's not scary, nume!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_place_77         8, 5, 0x71, 0x1000, 0
    actor_set_frame_79     8, 0xE, -1, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_place_77         9, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_place_77         0xA, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 1, 0
    actor_place_77         0xB, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x41D    ;= "I'm not afraid, nume! That's right, I'm not afraid, nume!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23D, 0x41E    ;= "We won't lose, nume!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x23E, 0x41F    ;= "We'd never lose to the likes of you, nume!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x6A, -1, 0x6B, 0x6C    ;= "-" | "Numemon" | "-" | "Numemon" | "Numemon"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x19
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L1664, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4FF
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1664:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x500
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23D, 0x420    ;= "G...gah! What a disgrace, nume!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x23E, 0x421    ;= "We can't lose to someone as insignificant as you, nume!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23D, 0x422    ;= "The fight has only just begun, nume... One of us has managed to get ahold of a super power-up serum!"
    say_93                 0xA, 0x23D, 0x423    ;= "I wonder if you can figure out which one of us has it, nume?!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x23E, 0x424    ;= "No, of course you can't, nume. Now you've let your guard down... It's time for super-powered Numemon to unleash its ultimate..."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     9, 0x29, -1, 0
    wait_frames_11         0x5A
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x23C, 0x425    ;= "Nume Nume Numeme♪"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_emote_81         0xA, 0, 0
    actor_emote_81         0xB, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xB, 3, 7, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xB, 3, 7, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x23E, 0x426    ;= "Y-you figured it out, nume?!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x23E, 0x427    ;= "Oh no...! Retreat, nume!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     9, 3, 5, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_place_77         0xB, -1, 0x6B, 0x2000, 0
    actor_place_77         0xA, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0, 0, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x428    ;= "Huh? What's wrong? Where are you going, nume?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    wait_frames_11         0xF
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x96, 0x71, 0    ;= "South City, map 2373"
    ret_7
L1C64:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xD1A    ;= "Someone who laughs over Numemon will cry over Numemon. It takes a Numemon to know a Numemon! ...Huh? That's obvious, you say...?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1CC4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xD1B    ;= "The Local Champion has been defeated, nume?! Is this the end of Numemon City...? No, we cannot allow that to happen! We'll protect the city that that person has built!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D24:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xD1C    ;= "...Nume? You got a Tamer Rank, nume? Ain't that cheeky! Apologize to the Numemon statue!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D84:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xD1D    ;= "...Nume, Nume? Your Tamer Rank went up...?! S...Silver Tamer?! Ain't that cheeky! Apologize to the Numemon statue!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1DE4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xD1E    ;= "...Nume, Nume, Nume?! Your rank has gone up ridiculously high, nume! Since when were you Gold Rank?! Ain't that cheeky! Apologize to the Numemon statue!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1E44:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xD1F    ;= "...What?! You're gonna save the world? That's utter nonsense, nume! Focus on saving the Numemon before you save the world!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1EA4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xE9D    ;= "...Huh? You're going to save the world? What nonsense are you on about!? Stop spacing out! Go home and get some sleep!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F04:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xF3D    ;= "I still refuse to accept that you saved our world, nume! I mean, why haven't the Bandits returned yet, huh?! When they return, then I'll finally accept it, nume."
    textbox_close_92
    flag_set_45            0xB30
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F6C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xF3E    ;= "To be honest, it doesn't matter to me if the Bandits don't come back. So long as they're safe, that's all that matters to me, nume. Thank you for saving us, and our world, nume. You're the 4th best Tamer in the world, nume."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1FCC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xF3F    ;= "......... Legend Tamer? What's that? Is it edible?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L202C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xD26    ;= "I feel regret, nume..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L208C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xD27    ;= "So you defeated the Local Champion, nume? ......... I feel regret, nume... We wanted to protect the person who always cared for the Numemon. Who supported and trusted the Numemon... We really wanted to do that, nume..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L20EC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xD28    ;= "You're a Bronze Tamer now? So you went to the DigiColosseum? I'm glad, nume. You being so skilled now... Will bring comfort to the hearts of those you defeated earlier."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L214C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xD29    ;= "You're a Silver Tamer now, nume? You've been working hard, huh? I guess it'd be expected I lost to a Tamer like you, nume! Ahhh, it was inevitable, nume!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L21AC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xD2A    ;= "You're a Gold Tamer, now...? You've become too great! It's all too much, nume! If you get too carried away, I'll just pour glue on your Digivice!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L220C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xD2B    ;= "Both Tamers and Digimon were kidnapped by the Selectors, nume? And you don't know what happened to the Bandits, after? ......... ......... So that's why Tres said that to us... 'Protect the Numemon here!' 'Don't leave this place!' They're always going off by themselves and leaving us alone. Are we really that unreliable...?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L226C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xE9F    ;= "You're up against the Selectors? Well you can do whatever you want. I don't have to worry about you, nor the Bandits, nume. Just return home safely, got it? ...Make sure you come back, nume!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L22CC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xF43    ;= "You defeated the Selectors, nume! And you rescued everyone who'd been kidnapped, nume! In that case, all the Tamers, all the Digimon, and the Bandits too, They'll be returning soon, nume! ......... But I wonder if they will...?"
    textbox_close_92
    flag_set_45            0xB32
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2334:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xF44    ;= "If I just keep waiting here, the Bandits will return eventually♪ Nume nume nume... nume...♪"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2394:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xF45    ;= "Legend Tamer? What's that? Legendary? Well, that doesn't really matter to the Numemon here, nume. But congratulations, nonetheless. It's a rank worthy of someone like you, nume♪"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L23F4:
    if_flag_47             L2420, 0x451, 1    ;= "story part 4"
    if_flag_47             L2420, 0x50C, 0
    set_handler_55         L2600
    run_handler_56
L2420:
    if_flag_47             L245C, 0x451, 1    ;= "story part 4"
    if_flag_47             L245C, 0x50C, 1
    if_flag_47             L245C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L2660
    run_handler_56
L245C:
    if_flag_47             L2498, 0x451, 1    ;= "story part 4"
    if_flag_47             L2498, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L2498, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L26C0
    run_handler_56
L2498:
    if_flag_47             L24D4, 0x451, 1    ;= "story part 4"
    if_flag_47             L24D4, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L24D4, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L2720
    run_handler_56
L24D4:
    if_flag_47             L2510, 0x451, 1    ;= "story part 4"
    if_flag_47             L2510, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L2510, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2780
    run_handler_56
L2510:
    if_flag_47             L253C, 0x451, 1    ;= "story part 4"
    if_flag_47             L253C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L27E0
    run_handler_56
L253C:
    if_flag_47             L2558, 0x452, 1    ;= "story part 5"
    set_handler_55         L2840
    run_handler_56
L2558:
    if_flag_47             L2594, 0x453, 1    ;= "story finished"
    if_flag_47             L2594, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2594, 0xB31, 0
    set_handler_55         L28A0
    run_handler_56
L2594:
    if_flag_47             L25D0, 0x453, 1    ;= "story finished"
    if_flag_47             L25D0, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L25D0, 0xB31, 1
    set_handler_55         L2908
    run_handler_56
L25D0:
    if_flag_47             L25FC, 0x453, 1    ;= "story finished"
    if_flag_47             L25FC, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L2968
    run_handler_56
L25FC:
    exit_0
L2600:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xD20    ;= "This place is South City, but it's been changed to Numemon City♪ It's a Numemon town by Numemon for Numemon, nume!♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2660:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xD21    ;= "The Local Champion has lost?! Then that means you'll be the new Champion here...? ...What? There'll be no more Champion...? Only the Numemon will protect this place from now on...? ......... It'll be our pleasure, nume!!!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L26C0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xD22    ;= "When I first came to this city... The Local Champion, Tres, told us this, nume... 'If you want to protect yourself and your friends, then fight.' From then on, the Numemon stopped being afraid, nume. There's no place left to run, all we can do now is fight. But for some reason... we're really happy about that, nume..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2720:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xD23    ;= "When I first came to this city... The Local Champion, Tres, told us this, nume... 'If you want to protect yourself and your friends, then fight.' From then on, the Numemon stopped being afraid, nume. There's no place left to run, all we can do now is fight. But for some reason... we're really happy about that, nume..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2780:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xD24    ;= "When I first came to this city... The Local Champion, Tres, told us this, nume... 'If you want to protect yourself and your friends, then fight.' From then on, the Numemon stopped being afraid, nume. There's no place left to run, all we can do now is fight. But for some reason... we're really happy about that, nume..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L27E0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xD25    ;= "Finally, the Selectors have come to attack the DigiColosseum. ......... ......... ...The Bandits have always been there for the Numemon, nume. We thought we'd be fine, so long as the Bandits were here... As for those who remain in the Digital World... I guess you're the only other one we can rely on?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2840:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xE9E    ;= "You're gonna fight the Selectors? I'm glad, nume. Good luck saving everyone who was kidnapped, nume!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L28A0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xF40    ;= "Everyone's been coming back since you defeated the Selectors!♪ I'm sure the Bandits will also return someday, nume...♪ I want to see them really bad, but at the same time, I don't, nume♪ I don't want that shock of seeing how strong they've become.♪"
    textbox_close_92
    flag_set_45            0xB31
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2908:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xF41    ;= "We're just doing as Tres told us, nume. To protect ourselves, our friends, and our home, nume."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2968:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xF42    ;= "Legend Tamer...? So you've become legendary... Congratulations on that! You're really something, nume♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L29C8:
    if_flag_47             L2A04, 0x451, 1    ;= "story part 4"
    if_flag_47             L2A04, 0x50C, 0
    if_flag_47             L2A04, 0xAEA, 0
    set_handler_55         L2B7C
    run_handler_56
L2A04:
    if_flag_47             L2A40, 0x451, 1    ;= "story part 4"
    if_flag_47             L2A40, 0x50C, 0
    if_flag_47             L2A40, 0xAEA, 1
    set_handler_55         L2BE4
    run_handler_56
L2A40:
    if_flag_47             L2A7C, 0x451, 1    ;= "story part 4"
    if_flag_47             L2A7C, 0x50C, 1
    if_flag_47             L2A7C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L2C44
    run_handler_56
L2A7C:
    if_flag_47             L2AB8, 0x451, 1    ;= "story part 4"
    if_flag_47             L2AB8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L2AB8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L2CA4
    run_handler_56
L2AB8:
    if_flag_47             L2AF4, 0x451, 1    ;= "story part 4"
    if_flag_47             L2AF4, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L2AF4, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L2D04
    run_handler_56
L2AF4:
    if_flag_47             L2B30, 0x451, 1    ;= "story part 4"
    if_flag_47             L2B30, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L2B30, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2D64
    run_handler_56
L2B30:
    if_flag_47             L2B5C, 0x451, 1    ;= "story part 4"
    if_flag_47             L2B5C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L2DC4
    run_handler_56
L2B5C:
    if_flag_47             L2B78, 0x452, 1    ;= "story part 5"
    set_handler_55         L2E24
    run_handler_56
L2B78:
    exit_0
L2B7C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD2C    ;= "Hey you... Have we met before? Nah, I'm sure I don't have any acquaintances anymore. My only allies are the Numemon of this city, who gave me shelter. All the other Geremon have been erased."
    textbox_close_92
    flag_set_45            0xAEA
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2BE4:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD2D    ;= "You look strong... What's it feel like? My partner was erased... I felt so unbearably frustrated. So much so I vowed to train my skills and get stronger... But I guess it's too late for that, isn't it?"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2C44:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD2E    ;= "You defeated the Local Champion? Then that means the Numemon couldn't stop you... But they were honorable, weren't they? They didn't run away. ...Unlike me."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2CA4:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD2F    ;= "You're already a Bronze Tamer? That's great... really."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2D04:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD30    ;= "Since when did you achieve the rank of Silver Tamer? That's no easy feat. Really. It's worthy of respect."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2D64:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD31    ;= "You've reached Gold Tamer?! Whoa! That's incredible! I bet nothing scares you now, right?!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2DC4:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD32    ;= "Everyone's gone... Did the Selectors erase everyone? Say... do you plan on rescuing everyone...? ......... I see... I finally understand now. I always wondered what the point was in getting so strong... I only thought about myself, so that's why I didn't understand..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2E24:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xEA0    ;= "Ah, I see, you're off to help save the others. As expected of a Platinum Tamer, I see you in a new light now. I never thought Tamers truly lived up to their ranks, but... Being a Platinum Tamer really does suit you♪"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2E84:
    if_flag_47             L2EC0, 0x451, 1    ;= "story part 4"
    if_flag_47             L2EC0, 0x50C, 0
    if_flag_47             L2EC0, 0xAEB, 0
    set_handler_55         L30DC
    run_handler_56
L2EC0:
    if_flag_47             L2EFC, 0x451, 1    ;= "story part 4"
    if_flag_47             L2EFC, 0x50C, 0
    if_flag_47             L2EFC, 0xAEB, 1
    set_handler_55         L3144
    run_handler_56
L2EFC:
    if_flag_47             L2F38, 0x451, 1    ;= "story part 4"
    if_flag_47             L2F38, 0x50C, 1
    if_flag_47             L2F38, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L31A4
    run_handler_56
L2F38:
    if_flag_47             L2F74, 0x451, 1    ;= "story part 4"
    if_flag_47             L2F74, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L2F74, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L3204
    run_handler_56
L2F74:
    if_flag_47             L2FB0, 0x451, 1    ;= "story part 4"
    if_flag_47             L2FB0, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L2FB0, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L3264
    run_handler_56
L2FB0:
    if_flag_47             L2FEC, 0x451, 1    ;= "story part 4"
    if_flag_47             L2FEC, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L2FEC, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L32C4
    run_handler_56
L2FEC:
    if_flag_47             L3018, 0x451, 1    ;= "story part 4"
    if_flag_47             L3018, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L3324
    run_handler_56
L3018:
    if_flag_47             L3034, 0x452, 1    ;= "story part 5"
    set_handler_55         L3384
    run_handler_56
L3034:
    if_flag_47             L3070, 0x453, 1    ;= "story finished"
    if_flag_47             L3070, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L3070, 0xB34, 0
    set_handler_55         L33E4
    run_handler_56
L3070:
    if_flag_47             L30AC, 0x453, 1    ;= "story finished"
    if_flag_47             L30AC, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L30AC, 0xB34, 1
    set_handler_55         L344C
    run_handler_56
L30AC:
    if_flag_47             L30D8, 0x453, 1    ;= "story finished"
    if_flag_47             L30D8, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L34AC
    run_handler_56
L30D8:
    exit_0
L30DC:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD33    ;= "Oh! What? You... are you a Tamer? Well, well, well! ... Wait! Then, what do you want?? You wanna defeat the Champion? Again, again, again! That's so reckless! Very reckless indeed! Right?! That person is scary strong! They'll make you shriek in fear! Just being glared at is enough to make your teeth chatter! Cold sweat will be gushing out! Don't you get it?!"
    textbox_close_92
    flag_set_45            0xAEB
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3144:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD34    ;= "So you should just be a good kid and turn around, got it?! I won't say anything bad! So you'll do that... right?!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L31A4:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD35    ;= "Well, well, well?! You won?! Against the Local Champion!? Really?! You truly won?! Well, well, well!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3204:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD36    ;= "W-well, well, well! You ranked up to Bronze?! Isn't that great?! Well done! Congratulations!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3264:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD37    ;= "W-well, well, well! You ranked up to Silver?! Again!? I'm in shock! You did well! Great!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L32C4:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD38    ;= "W-well, well, well! You ranked up to Gold?! I cannot believe you! That's wonderful, isn't it?!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3324:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD39    ;= "W-well, well well! The Selectors have struck?! Are you okay?! How about everyone else?! ......... They were taken?! Where?! You don't know! Well, well, well! That's terrible! Truly dreadful!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3384:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xEA1    ;= "W-w-w-what?! You're gonna fight the Selectors?! You're so reliable! Good luck out there!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L33E4:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xF46    ;= "Oh my! You defeated them? The Selectors?? Oh my my my! No way, darling! Aren't you just something! I can't believe it, my dear! What an achievement, huh?!"
    textbox_close_92
    flag_set_45            0xB34
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L344C:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xF47    ;= "You did so well, my dear! You worked so hard, I'm sure, darling!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L34AC:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xF48    ;= "What's this? Legend Tamer?? Oh my my my! No way, darling! You're a legend now?! Really truly?! My my my! You're such the little achiever, my dear, aren't you?!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L350C:
    set_handler_55         L3518
    exit_0
L3518:
    call_6                 L37B4
    map_unload_51          0
    warp_70                0x90, 2, 0    ;= "Thriller Ruins, map 2367"
L3538:
    set_handler_55         L3544
    exit_0
L3544:
    call_6                 L37B4
    map_unload_51          0
    warp_70                0x97, 0, 0    ;= "South City, map 2374"
L3564:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L357C:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L361C, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L35FC, 0, 0
    digireport_175         1
    jump_5                 L3604
L35FC:
    digireport_175         0
L3604:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L361C:
    wait_frames_11         0
    jump_1                 L357C
L362C:
    set_handler_55         L3638
    exit_0
L3638:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L367C, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L368C
L367C:
    control_on_57
    set_handler_55         0
    ret_7
L368C:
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
    spawn_slot_22          0, L6680
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L37B4
    if_flag_47             L378C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L378C:
    if_flag_47             L37B4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L37B4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L37D0:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3804:
    set_handler_55         L3810
    exit_0
L3810:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L3DA0, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L3CD8, 0x577, 1
    if_flag_47             L3CD8, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L3CD8:
    if_flag_47             L3D78, 0x453, 0    ;= "story finished"
    if_flag_47             L3D10, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L3D10:
    if_flag_47             L3D38, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3D38:
    if_flag_47             L3D60, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L3D60:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L3D78:
    if_flag_47             L3DA0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3DA0:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L3DC4:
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
    if_var_21              L3EB0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3EB0:
    if_var_21              L3EEC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3EEC:
    if_var_21              L3FE4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L5008
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L4B10
L3FE4:
    set_handler_55         0
    ret_7
L3FF0:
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
    if_var_21              L40DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L40DC:
    if_var_21              L42AC, 0x5000, -1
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
    spawn_slot_22          0, L5048
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L427C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4254, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4254:
    if_flag_47             L427C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L427C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4B10
L42AC:
    set_handler_55         0
    ret_7
L42B8:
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
    if_var_21              L43A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L43A4:
    if_var_21              L4574, 0x5000, -1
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
    spawn_slot_22          0, L5088
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4544, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L451C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L451C:
    if_flag_47             L4544, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4544:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4B10
L4574:
    set_handler_55         0
    ret_7
L4580:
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
    if_var_21              L466C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L466C:
    if_var_21              L483C, 0x5000, -1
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
    spawn_slot_22          0, L50C8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L480C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L47E4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L47E4:
    if_flag_47             L480C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L480C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4B10
L483C:
    set_handler_55         0
    ret_7
L4848:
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
    if_var_21              L4934, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4934:
    if_var_21              L4B04, 0x5000, -1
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
    spawn_slot_22          0, L50C8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4AD4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4AAC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4AAC:
    if_flag_47             L4AD4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4AD4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4B10
L4B04:
    set_handler_55         0
    ret_7
L4B10:
    var_set_19             1, 0
    music_save_97
    if_var_21              L4B48, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L4B48:
    if_var_21              L4B70, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L4B70:
    field_screen_153       0, 0
    if_var_21              L4BBC, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L4BBC:
    if_var_21              L4C1C, 1, 0
    if_flag_47             L4BF4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4BF4:
    if_flag_47             L4C1C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4C1C:
    if_var_21              L4C44, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L4C44:
    if_var_21              L4C6C, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L4C6C:
    if_var_21              L4C94, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L4C94:
    if_var_21              L4CBC, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L4CBC:
    if_var_21              L4CE4, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L4CE4:
    if_var_21              L4D0C, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L4D0C:
    if_var_21              L4D34, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L4D34:
    if_var_21              L4D5C, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L4D5C:
    if_var_21              L4D84, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L4D84:
    if_var_21              L4DAC, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L4DAC:
    if_var_21              L4DD4, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L4DD4:
    if_var_21              L4DFC, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L4DFC:
    if_var_21              L4E24, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L4E24:
    if_var_21              L4E4C, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L4E4C:
    if_var_21              L4E74, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L4E74:
    if_var_21              L4E9C, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L4E9C:
    if_var_21              L4EC4, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L4EC4:
    if_var_21              L4EEC, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L4EEC:
    if_var_21              L4F14, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L4F14:
    if_var_21              L4F3C, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L4F3C:
    if_var_21              L4F64, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L4F64:
    if_var_21              L4F8C, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L4F8C:
    if_var_21              L4FB4, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L4FB4:
    if_var_21              L4FDC, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L4FDC:
    if_var_21              L5004, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L5004:
    ret_7
L5008:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5048:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5088:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L50C8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5108:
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
L51E0:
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
L52B8:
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
L5390:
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
L5468:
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
L5540:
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
L5618:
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
L56F0:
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
L57C8:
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
L58A0:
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
L5978:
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
L5A50:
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
L5B28:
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
L5CBC:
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
L5E50:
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
    spawn_slot_22          0, L5F4C
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5F4C:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5F88:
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
    spawn_slot_22          0, L6084
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L6084:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L60C0:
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
    spawn_slot_22          0, L6328
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L6328:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L6364:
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
    spawn_slot_22          0, L65CC
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L65CC:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L6608:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L6644:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L6680:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L66D0:
    exit_0
.data
.points  ; id, x, y
    .point 113, 176, 376
    .point 112, 160, 400
    .point 111, 144, 392
    .point 110, 129, 384
    .point 109, 96, 416
    .point 108, 64, 432
    .point 107, 32, 448
    .point 106, 479, 240
    .point 105, 384, 368
    .point 104, 177, 200
    .point 103, 304, 136
    .point 102, 496, 232
    .point 101, 528, 344
    .point 100, 368, 360
    .point 0, 592, 440
    .point 1, 112, 408
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 2,  96, 384,  112, 376,  176, 408,  160, 416
    .area 1,  48, 408,  96, 432,  64, 448,  16, 424
    .area 0,  592, 472,  656, 440,  688, 456,  624, 488
