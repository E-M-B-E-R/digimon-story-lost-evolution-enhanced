; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4064, 0x40C0, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x54, 0, 0
    op41                   0x17
    op69                   L0FBC
    stage_trigger_99       -1, L1194
    flag_goto_47           L0094, 0x450, 1
    flag_goto_47           L0094, 0x4DA, 1
    flag_goto_47           L0094, 0x4DB, 0
    call_6                 L0264
L0094:
    call_6                 L01E8
    call_6                 L00C4
    op54                   4, 0, 0
    call_6                 L1160
    goto_10                L0EF4
L00C4:
    flag_goto_47           L0114, 0x693, 1
    flag_goto_47           L0114, 0x694, 0
    actor_spawn_53         0x190, L0838, 0x12, 0x196, 5, 1, 7, 2, 0, 0, 0
L0114:
    flag_goto_47           L0164, 0x6A7, 1
    flag_goto_47           L0164, 0x6A9, 0
    actor_spawn_53         0x191, L0958, 0x13, 0x26B, 0, 3, 7, 2, 0, 0, 0
L0164:
    flag_goto_47           L01A4, 0x7EF, 0
    actor_spawn_53         0x258, L09E8, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L01A4:
    flag_goto_47           L01E4, 0x928, 0
    actor_spawn_53         0x2BD, L4060, 0x14, 0x284, 0, 3, 7, 2, 0, 0, 0
L01E4:
    ret_7
L01E8:
    op52                   0, L0E70, 1, 0
    op52                   1, L0E9C, 1, 0
    op52                   2, L0EC8, 1, 0
    op52                   3, L0DA0, 3, 0
    op52                   4, L0E08, 3, 0
    op52                   0x2BC, L0AC0, 1, 0
    ret_7
L0264:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    flag_set_45            0x4DB
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_spawn_53         0x65, 0, 9, 0x181, 7, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    say_93                 0, 0x195, 0x337
    textbox_close_92
    op81                   8, 2, 0
    op81                   9, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x338
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    say_93                 0, 0x195, 0x339
    textbox_close_92
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x33A
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    say_93                 0, 0x195, 0x33B
    textbox_close_92
    wait_frames_11         0x1E
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x33C
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    say_93                 0, 0x195, 0x33D
    textbox_close_92
    op81                   8, 1, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x33E
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    say_93                 0, 0x195, 0x33F
    textbox_close_92
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x340
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 2, 0, 0
    wait_actor_idle_78     9, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x50, 0x65, 0
    ret_7
L0838:
    flag_goto_47           L0864, 0x693, 1
    flag_goto_47           L0864, 0x694, 0
    set_handler_55         L0884
    run_handler_56
L0864:
    flag_goto_47           L0880, 0x694, 1
    set_handler_55         L08F8
    run_handler_56
L0880:
    exit_0
L0884:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x196, 0x9C7
    textbox_close_92
    give_item_121          0x327, -1
    flag_set_45            0x694
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L08F8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x196, 0x9C9
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0958:
    set_handler_55         L0968
    run_handler_56
    exit_0
L0968:
    op58
    op83                   0x13, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x32C, 1
    say_93                 0, 0, 0x9DF
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x6A9
    op57
    set_handler_55         0
    ret_7
L09E8:
    flag_goto_47           L0A18, 0x7EF, 0
    op115                  L0A18, 0, 0xC1, 0
    set_handler_55         L0A1C
    run_handler_56
L0A18:
    exit_0
L0A1C:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x397, 1
    say_93                 0, 0, 0x7F0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7EF
    op57
    ret_7
L0AC0:
    flag_goto_47           L0ADC, 0x928, 0
    set_handler_55         L0AE0
    run_handler_56
L0ADC:
    exit_0
L0AE0:
    op58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x2BC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    op136                  2, 0
    if_var_goto_21         L0D34, 0x5000, -1
    flag_set_45            0x928
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 7, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x73D
    textbox_close_92
    actor_set_frame_79     0x14, 1, -1, 0
    sound_play_43          0x7D
    op80                   0x14, 0
    sound_wait_44          0x7D
    wait_frames_11         0xF
    actor_set_frame_79     0, 0, -1, 0
    op95                   0x20
    sound_play_43          0x7F
    sound_wait_44          0x7F
    wait_frames_11         0x14
    op95                   -1
    actor_set_pose_114     0, 1, 7, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, -1, 7, 0, 7, 2
    obj_destroy_51         0
    warp_70                0x50, 0x2BC, 0
L0D34:
    if_var_goto_21         L0D9C, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x73C
    textbox_close_92
    actor_place_77         0, -1, 0x2BE, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0D9C:
    ret_7
L0DA0:
    set_handler_55         L0DB0
    run_handler_56
    exit_0
L0DB0:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3308
    ret_7
L0E08:
    set_handler_55         L0E18
    run_handler_56
    exit_0
L0E18:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3230
    ret_7
L0E70:
    set_handler_55         L0E7C
    exit_0
L0E7C:
    call_6                 L1144
    obj_destroy_51         0
    warp_70                0x51, 2, 0
L0E9C:
    set_handler_55         L0EA8
    exit_0
L0EA8:
    call_6                 L1144
    obj_destroy_51         0
    warp_70                0x51, 1, 0
L0EC8:
    set_handler_55         L0ED4
    exit_0
L0ED4:
    call_6                 L1144
    obj_destroy_51         0
    warp_70                0x4F, 0, 0
L0EF4:
    op158
    op153                  0, 0
    op176
    op57
L0F0C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0FAC, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0F8C, 0, 0
    op175                  1
    branch5_5              L0F94
L0F8C:
    op175                  0
L0F94:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0FAC:
    wait_frames_11         0
    jump_1                 L0F0C
L0FBC:
    set_handler_55         L0FC8
    exit_0
L0FC8:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L100C, 0x77, 1
    goto_10                L101C
L100C:
    op57
    set_handler_55         0
    ret_7
L101C:
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    spawn_slot_22          0, L4010
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1144
    flag_goto_47           L111C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L111C:
    flag_goto_47           L1144, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1144:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1160:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1194:
    set_handler_55         L11A0
    exit_0
L11A0:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1730, 0x65, 1
    draw_68                1, 0, 0x10, 0
    op126
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x18, 0, 0
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    actor_set_frame_79     0, 0x35, -1, 0
    actor_show_134         0, 0, 0
    screen_fade_86         0, 1, 0x10
    spawn_task_109
    wait_frames_11         0x1E
    sound_play_43          0x8A
    sound_wait_44          0x8A
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x16, 0, 1
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x14, 0, 2
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x12, 0, 3
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x10, 0, 4
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0xE, 0, 5
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0xC, 0, 6
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0xA, 0, 7
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 8, 0, 8
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 6, 0, 9
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 4, 0, 0xA
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 2, 0, 0xB
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    draw_68                0, 0, -1, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    draw_68                1, 0, -1, 0
    flag_set_45            0x68
    flag_goto_47           L1668, 0x577, 1
    flag_goto_47           L1668, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1668:
    flag_goto_47           L1708, 0x453, 0
    flag_goto_47           L16A0, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L16A0:
    flag_goto_47           L16C8, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L16C8:
    flag_goto_47           L16F0, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L16F0:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1708:
    flag_goto_47           L1730, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1730:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1754:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L1840, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1840:
    if_var_goto_21         L187C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L187C:
    if_var_goto_21         L1974, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2998
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L24A0
L1974:
    set_handler_55         0
    ret_7
L1980:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L1A6C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1A6C:
    if_var_goto_21         L1C3C, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    obj_create_59          0, 0x9D9, 0, 0x1F2, 0x28, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F
    op63                   0x170, 0x6A, 0x2000
    op60                   1, 1
    op65
    op60                   0, 0
    sound_play_43          0x277F
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L29D8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1C0C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1BE4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1BE4:
    flag_goto_47           L1C0C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1C0C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L24A0
L1C3C:
    set_handler_55         0
    ret_7
L1C48:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L1D34, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1D34:
    if_var_goto_21         L1F04, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    obj_create_59          0, 0x9D9, 0, 0x140, 0x10, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F
    op63                   0x92, 0x6A, 0x2000
    op60                   1, 1
    op65
    op60                   0, 0
    sound_play_43          0x277F
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L2A18
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1ED4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1EAC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1EAC:
    flag_goto_47           L1ED4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1ED4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L24A0
L1F04:
    set_handler_55         0
    ret_7
L1F10:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L1FFC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1FFC:
    if_var_goto_21         L21CC, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    obj_create_59          0, 0x9D9, 0, 0x1E6, 0x18, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F
    op63                   0x150, 0x6A, 0x2000
    op60                   1, 1
    op65
    op60                   0, 0
    sound_play_43          0x277F
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L2A58
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L219C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2174, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2174:
    flag_goto_47           L219C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L219C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L24A0
L21CC:
    set_handler_55         0
    ret_7
L21D8:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L22C4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L22C4:
    if_var_goto_21         L2494, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    obj_create_59          0, 0x9D9, 0, 0x1C0, 0x30, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F
    op63                   0x150, 0x6A, 0x2000
    op60                   1, 1
    op65
    op60                   0, 0
    sound_play_43          0x277F
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L2A58
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2464, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L243C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L243C:
    flag_goto_47           L2464, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2464:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L24A0
L2494:
    set_handler_55         0
    ret_7
L24A0:
    op19                   1, 0
    op97
    if_var_goto_21         L24D8, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L24D8:
    if_var_goto_21         L2500, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2500:
    op153                  0, 0
    if_var_goto_21         L254C, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L254C:
    if_var_goto_21         L25AC, 1, 0
    flag_goto_47           L2584, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2584:
    flag_goto_47           L25AC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L25AC:
    if_var_goto_21         L25D4, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L25D4:
    if_var_goto_21         L25FC, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L25FC:
    if_var_goto_21         L2624, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2624:
    if_var_goto_21         L264C, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L264C:
    if_var_goto_21         L2674, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2674:
    if_var_goto_21         L269C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L269C:
    if_var_goto_21         L26C4, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L26C4:
    if_var_goto_21         L26EC, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L26EC:
    if_var_goto_21         L2714, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2714:
    if_var_goto_21         L273C, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L273C:
    if_var_goto_21         L2764, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2764:
    if_var_goto_21         L278C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L278C:
    if_var_goto_21         L27B4, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L27B4:
    if_var_goto_21         L27DC, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L27DC:
    if_var_goto_21         L2804, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2804:
    if_var_goto_21         L282C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L282C:
    if_var_goto_21         L2854, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2854:
    if_var_goto_21         L287C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L287C:
    if_var_goto_21         L28A4, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L28A4:
    if_var_goto_21         L28CC, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L28CC:
    if_var_goto_21         L28F4, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L28F4:
    if_var_goto_21         L291C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L291C:
    if_var_goto_21         L2944, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2944:
    if_var_goto_21         L296C, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L296C:
    if_var_goto_21         L2994, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2994:
    ret_7
L2998:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L29D8:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2A18:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2A58:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2A98:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2B70:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2C48:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2D20:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2DF8:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -32, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2ED0:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x20, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L2FA8:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -64, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L3080:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x40, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L3158:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x2A, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L3230:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L3308:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L33E0:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x2A, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L34B8:
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0, 0x2C, -1, 0
    op80                   0, 0
    actor_show_134         0, 0, 0
    sound_play_43          0x1C
    actor_move_rel_76      0, -1, 8, -4, 0x2000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 8, 4, 0x2000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 0, 0x38, 0x3000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    sound_play_43          0x72
    actor_set_frame_79     0, 0x2F, 1, 0
    op80                   0, 0
    actor_move_rel_76      0, -1, 0x10, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L364C:
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0, 0x2D, -1, 0
    op80                   0, 0
    actor_show_134         0, 0, 0
    sound_play_43          0x1C
    actor_move_rel_76      0, -1, -8, -4, 0x2000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, -8, 4, 0x2000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 0, 0x38, 0x3000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    sound_play_43          0x72
    actor_set_frame_79     0, 0x30, 1, 0
    op80                   0, 0
    actor_move_rel_76      0, -1, -16, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L37E0:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x384, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L38DC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L38DC:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3918:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x385, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L3A14
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3A14:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A50:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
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
    spawn_slot_22          0, L3CB8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3CB8:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3CF4:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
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
    spawn_slot_22          0, L3F5C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3F5C:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3F98:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3FD4:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4010:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4060:
    exit_0
.data
; data tables
    .word 0xB002BE, 0x2BD00C8, 0xB40088, 0xA002BC, 0x25800C0, 0xE80070, 0x1400191, 0x19000A0
    .word 0xE001A0, 0x1700066, 0x650058, 0x600180, 0x1A00064, 0x50050, 0xBC0098, 0x1A00000
    .word 0x10050, 0x12001A0, 0x600002, 0x300B0, 0xF00170, 0x1600004, 0xFFFF00B8, 0x8002BC
    .word 0xA000C0, 0xB000B0, 0x9000B8, 0x500C8, 0xC80090, 0xC00080, 0xB000A0, 0xB800B0
    .word 0x1F00000, 0x1D10038, 0x1B00048, 0x1D00038, 0x10028, 0x10801F0, 0x11801D1, 0x10801B0
    .word 0xF801D0, 0x500002, 0x3100C8, 0x1000D8, 0x3000C8, 0x300B8, 0xE80170, 0xF00180
    .word 0xF80170, 0xF00160, 0x1600004, 0x17000B0, 0x16000B8, 0x15000C0, 0xFFFF00B8
