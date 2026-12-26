; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x39C0, 0x39FE, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x57, 0, 0
    op41                   0x17
    op69                   L0918
    stage_trigger_99       -1, L0AF0
    call_6                 L01C0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0ABC
    goto_10                L0850
L008C:
    flag_goto_47           L00DC, 0x693, 1
    flag_goto_47           L00DC, 0x696, 0
    actor_spawn_53         0x190, L023C, 0x12, 0x1A6, 3, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L014C, 0x9D9, 0
    actor_spawn_53         0x1F5, L39BC, 0x13, 0x276, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L39BC, 0x14, 0x279, 0, 3, 7, 2, 0, 0, 0
L014C:
    flag_goto_47           L01BC, 0x9D9, 1
    actor_spawn_53         0x1F5, L39BC, 0x13, 0x276, 1, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L39BC, 0x14, 0x279, 1, 3, 7, 2, 0, 0, 0
L01BC:
    ret_7
L01C0:
    op52                   0, L07CC, 1, 0
    op52                   1, L07F8, 1, 0
    op52                   2, L0824, 1, 0
    op52                   3, L035C, 3, 0
    op52                   4, L03C4, 3, 0
    op52                   5, L042C, 3, 0
    ret_7
L023C:
    flag_goto_47           L0268, 0x693, 1
    flag_goto_47           L0268, 0x696, 0
    set_handler_55         L0288
    run_handler_56
L0268:
    flag_goto_47           L0284, 0x696, 1
    set_handler_55         L02FC
    run_handler_56
L0284:
    exit_0
L0288:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A6, 0x9CD
    textbox_close_92
    give_item_121          0x329, -1
    flag_set_45            0x696
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L02FC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A6, 0x9CF
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L035C:
    set_handler_55         L036C
    run_handler_56
    exit_0
L036C:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2AB4
    ret_7
L03C4:
    set_handler_55         L03D4
    run_handler_56
    exit_0
L03D4:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2D3C
    ret_7
L042C:
    flag_goto_47           L0448, 0x9D9, 0
    set_handler_55         L044C
    run_handler_56
L0448:
    exit_0
L044C:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 4, 0, 7, 2
    wait_frames_11         0x1E
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    actor_place_77         0, -1, 0x1FE, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    op141                  L0724, 0x397, 1
    flag_set_45            0x9D9
    actor_set_frame_79     0x14, 2, -1, 0
    sound_play_43          0x6C
    op80                   0x14, 0
    sound_wait_44          0x6C
    actor_set_frame_79     0x14, 1, -1, 0
    wait_frames_11         0xF
    camera_look_at_74      0x13, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     0x13, 2, -1, 0
    sound_play_43          0x61
    op80                   0x13, 0
    sound_wait_44          0x61
    actor_set_frame_79     0x13, 1, -1, 0
    wait_frames_11         0x1E
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    say_93                 0, 0, 0x76B
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    call_6                 L0AA0
    obj_destroy_51         0
    warp_70                0x53, 0x1FF, 0
    branch5_5              L07C8
L0724:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x76A
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L07C8:
    ret_7
L07CC:
    set_handler_55         L07D8
    exit_0
L07D8:
    call_6                 L0AA0
    obj_destroy_51         0
    warp_70                0x54, 2, 0
L07F8:
    set_handler_55         L0804
    exit_0
L0804:
    call_6                 L0AA0
    obj_destroy_51         0
    warp_70                0x52, 1, 0
L0824:
    set_handler_55         L0830
    exit_0
L0830:
    call_6                 L0AA0
    obj_destroy_51         0
    warp_70                0x52, 0, 0
L0850:
    op158
    op153                  0, 0
    op176
    op57
L0868:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0908, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L08E8, 0, 0
    op175                  1
    branch5_5              L08F0
L08E8:
    op175                  0
L08F0:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0908:
    wait_frames_11         0
    jump_1                 L0868
L0918:
    set_handler_55         L0924
    exit_0
L0924:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0968, 0x77, 1
    goto_10                L0978
L0968:
    op57
    set_handler_55         0
    ret_7
L0978:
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
    spawn_slot_22          0, L396C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0AA0
    flag_goto_47           L0A78, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0A78:
    flag_goto_47           L0AA0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0AA0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0ABC:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0AF0:
    set_handler_55         L0AFC
    exit_0
L0AFC:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L108C, 0x65, 1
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
    flag_goto_47           L0FC4, 0x577, 1
    flag_goto_47           L0FC4, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L0FC4:
    flag_goto_47           L1064, 0x453, 0
    flag_goto_47           L0FFC, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L0FFC:
    flag_goto_47           L1024, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1024:
    flag_goto_47           L104C, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L104C:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1064:
    flag_goto_47           L108C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L108C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L10B0:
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
    if_var_goto_21         L119C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L119C:
    if_var_goto_21         L11D8, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L11D8:
    if_var_goto_21         L12D0, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L22F4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1DFC
L12D0:
    set_handler_55         0
    ret_7
L12DC:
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
    if_var_goto_21         L13C8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L13C8:
    if_var_goto_21         L1598, 0x5000, -1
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
    spawn_slot_22          0, L2334
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1568, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1540, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1540:
    flag_goto_47           L1568, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1568:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1DFC
L1598:
    set_handler_55         0
    ret_7
L15A4:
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
    if_var_goto_21         L1690, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1690:
    if_var_goto_21         L1860, 0x5000, -1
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
    spawn_slot_22          0, L2374
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1830, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1808, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1808:
    flag_goto_47           L1830, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1830:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1DFC
L1860:
    set_handler_55         0
    ret_7
L186C:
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
    if_var_goto_21         L1958, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1958:
    if_var_goto_21         L1B28, 0x5000, -1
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
    spawn_slot_22          0, L23B4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1AF8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1AD0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1AD0:
    flag_goto_47           L1AF8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1AF8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1DFC
L1B28:
    set_handler_55         0
    ret_7
L1B34:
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
    if_var_goto_21         L1C20, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1C20:
    if_var_goto_21         L1DF0, 0x5000, -1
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
    spawn_slot_22          0, L23B4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1DC0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1D98, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1D98:
    flag_goto_47           L1DC0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1DC0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1DFC
L1DF0:
    set_handler_55         0
    ret_7
L1DFC:
    op19                   1, 0
    op97
    if_var_goto_21         L1E34, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1E34:
    if_var_goto_21         L1E5C, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1E5C:
    op153                  0, 0
    if_var_goto_21         L1EA8, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1EA8:
    if_var_goto_21         L1F08, 1, 0
    flag_goto_47           L1EE0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1EE0:
    flag_goto_47           L1F08, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1F08:
    if_var_goto_21         L1F30, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L1F30:
    if_var_goto_21         L1F58, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L1F58:
    if_var_goto_21         L1F80, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L1F80:
    if_var_goto_21         L1FA8, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L1FA8:
    if_var_goto_21         L1FD0, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L1FD0:
    if_var_goto_21         L1FF8, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L1FF8:
    if_var_goto_21         L2020, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2020:
    if_var_goto_21         L2048, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2048:
    if_var_goto_21         L2070, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2070:
    if_var_goto_21         L2098, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2098:
    if_var_goto_21         L20C0, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L20C0:
    if_var_goto_21         L20E8, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L20E8:
    if_var_goto_21         L2110, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2110:
    if_var_goto_21         L2138, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2138:
    if_var_goto_21         L2160, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2160:
    if_var_goto_21         L2188, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2188:
    if_var_goto_21         L21B0, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L21B0:
    if_var_goto_21         L21D8, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L21D8:
    if_var_goto_21         L2200, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2200:
    if_var_goto_21         L2228, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2228:
    if_var_goto_21         L2250, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2250:
    if_var_goto_21         L2278, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2278:
    if_var_goto_21         L22A0, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L22A0:
    if_var_goto_21         L22C8, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L22C8:
    if_var_goto_21         L22F0, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L22F0:
    ret_7
L22F4:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2334:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2374:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L23B4:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L23F4:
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
L24CC:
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
L25A4:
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
L267C:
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
L2754:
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
L282C:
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
L2904:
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
L29DC:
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
L2AB4:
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
L2B8C:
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
L2C64:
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
L2D3C:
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
L2E14:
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
L2FA8:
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
L313C:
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
    spawn_slot_22          0, L3238
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3238:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3274:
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
    spawn_slot_22          0, L3370
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3370:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L33AC:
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
    spawn_slot_22          0, L3614
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3614:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3650:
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
    spawn_slot_22          0, L38B8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L38B8:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L38F4:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3930:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L396C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L39BC:
    exit_0
.data
; data tables
    .word 0x11801FF, 0x1FE0044, 0x380130, 0x19001F5, 0x1F40058, 0x300140, 0xA00190, 0xF0
    .word 0x4801B0, 0x600001, 0x20110, 0x800060, 0x1400003, 0x400B8, 0x800150, 0xFFFF
    .word 0x300200, 0x4001E1, 0x3001C0, 0x2001E0, 0x500001, 0x3100F8, 0x100108, 0x3000F8
    .word 0x200E8, 0x680050, 0x780031, 0x680010, 0x580030, 0x1400003, 0x15000B0, 0x14000B8
    .word 0x13000C0, 0x400B8, 0x780150, 0x800160, 0x880150, 0x800140, 0x1100005, 0x1200038
    .word 0x1400030, 0x1300040, 0xFFFF0048
