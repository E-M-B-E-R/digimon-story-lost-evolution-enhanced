; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x38EC, 0x3924, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xD7, 0, 0
    op41                   0x16
    op69                   L0844
    stage_trigger_99       -1, L0A1C
    call_6                 L0210
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L09E8
    goto_10                L077C
L008C:
    flag_goto_47           L00DC, 0x6ED, 1
    flag_goto_47           L00DC, 0x6F1, 0
    actor_spawn_53         0x190, L0264, 0x12, 0x1E9, 3, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L011C, 0x45C, 0
    actor_spawn_53         0x12C, L38E8, 0x13, 0x27F, 0, 3, 7, 2, 0, 0, 0
L011C:
    flag_goto_47           L015C, 0x45C, 1
    actor_spawn_53         0x12C, L38E8, 0x13, 0x27F, 1, 3, 7, 2, 0, 0, 0
L015C:
    flag_goto_47           L01CC, 0x45B, 0
    actor_spawn_53         0x12D, L38E8, 0x14, 0x280, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x12D, L38E8, 0x15, 0x281, 0, 3, 7, 2, 0, 0, 0
L01CC:
    flag_goto_47           L020C, 0x82B, 0
    actor_spawn_53         0x258, L04B4, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L020C:
    ret_7
L0210:
    op52                   0, L06F8, 1, 0
    op52                   1, L0724, 1, 0
    op52                   2, L0750, 1, 0
    op52                   3, L0588, 3, 0
    ret_7
L0264:
    flag_goto_47           L0290, 0x6ED, 1
    flag_goto_47           L0290, 0x6EE, 0
    set_handler_55         L0318
    run_handler_56
L0290:
    flag_goto_47           L02BC, 0x6EE, 1
    flag_goto_47           L02BC, 0x6EF, 0
    set_handler_55         L0380
    run_handler_56
L02BC:
    flag_goto_47           L02E8, 0x6EF, 1
    flag_goto_47           L02E8, 0x6F0, 0
    set_handler_55         L03E0
    run_handler_56
L02E8:
    flag_goto_47           L0314, 0x6F0, 1
    flag_goto_47           L0314, 0x6F1, 0
    set_handler_55         L0454
    run_handler_56
L0314:
    exit_0
L0318:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1E9, 0xA1E
    textbox_close_92
    flag_set_45            0x6EE
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0380:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1E9, 0xA1F
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L03E0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1E9, 0xA20
    give_item_121          0x332, -1
    textbox_close_92
    flag_set_45            0x6F0
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0454:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1E9, 0xA22
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L04B4:
    flag_goto_47           L04E4, 0x82B, 0
    op115                  L04E4, 0, 0xC1, 0
    set_handler_55         L04E8
    run_handler_56
L04E4:
    exit_0
L04E8:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    op122                  0x7D0
    say_93                 0, 0, 0x7F1
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x82B
    op57
    ret_7
L0588:
    op115                  L05D4, 0, 0xC1, 0
    flag_goto_47           L05B8, 0x45C, 0
    set_handler_55         L05D8
    run_handler_56
L05B8:
    flag_goto_47           L05D4, 0x45C, 1
    set_handler_55         L068C
    run_handler_56
L05D4:
    exit_0
L05D8:
    op58
    actor_set_pose_114     0, 1, 7, 0
    sound_play_43          0x1E
    sound_wait_44          0x1E
    actor_set_frame_79     0x13, 2, -1, 0
    wait_frames_11         0x3C
    actor_set_frame_79     0x13, 1, -1, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x7F2
    textbox_close_92
    flag_set_45            0x45C
    op132                  0, 0, -1, 7, 0, 7, 2
    op57
    ret_7
L068C:
    op58
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x7F3
    textbox_close_92
    op132                  0, 0, -1, 7, 0, 7, 2
    op57
    ret_7
L06F8:
    set_handler_55         L0704
    exit_0
L0704:
    call_6                 L09CC
    obj_destroy_51         0
    warp_70                0xD0, 0, 0
L0724:
    set_handler_55         L0730
    exit_0
L0730:
    call_6                 L09CC
    obj_destroy_51         0
    warp_70                0xD4, 2, 0
L0750:
    set_handler_55         L075C
    exit_0
L075C:
    call_6                 L09CC
    obj_destroy_51         0
    warp_70                0xD2, 1, 0
L077C:
    op158
    op153                  0, 0
    op176
    op57
L0794:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0834, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0814, 0, 0
    op175                  1
    branch5_5              L081C
L0814:
    op175                  0
L081C:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0834:
    wait_frames_11         0
    jump_1                 L0794
L0844:
    set_handler_55         L0850
    exit_0
L0850:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0894, 0x77, 1
    goto_10                L08A4
L0894:
    op57
    set_handler_55         0
    ret_7
L08A4:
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
    spawn_slot_22          0, L3898
    wait_frames_11         0x5A
    op26                   0
    call_6                 L09CC
    flag_goto_47           L09A4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L09A4:
    flag_goto_47           L09CC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L09CC:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L09E8:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0A1C:
    set_handler_55         L0A28
    exit_0
L0A28:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L0FB8, 0x65, 1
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
    flag_goto_47           L0EF0, 0x577, 1
    flag_goto_47           L0EF0, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L0EF0:
    flag_goto_47           L0F90, 0x453, 0
    flag_goto_47           L0F28, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L0F28:
    flag_goto_47           L0F50, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0F50:
    flag_goto_47           L0F78, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L0F78:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0F90:
    flag_goto_47           L0FB8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0FB8:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L0FDC:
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
    if_var_goto_21         L10C8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L10C8:
    if_var_goto_21         L1104, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1104:
    if_var_goto_21         L11FC, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2220
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1D28
L11FC:
    set_handler_55         0
    ret_7
L1208:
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
    if_var_goto_21         L12F4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L12F4:
    if_var_goto_21         L14C4, 0x5000, -1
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
    spawn_slot_22          0, L2260
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1494, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L146C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L146C:
    flag_goto_47           L1494, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1494:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1D28
L14C4:
    set_handler_55         0
    ret_7
L14D0:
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
    if_var_goto_21         L15BC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L15BC:
    if_var_goto_21         L178C, 0x5000, -1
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
    spawn_slot_22          0, L22A0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L175C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1734, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1734:
    flag_goto_47           L175C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L175C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1D28
L178C:
    set_handler_55         0
    ret_7
L1798:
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
    if_var_goto_21         L1884, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1884:
    if_var_goto_21         L1A54, 0x5000, -1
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
    spawn_slot_22          0, L22E0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1A24, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L19FC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L19FC:
    flag_goto_47           L1A24, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1A24:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1D28
L1A54:
    set_handler_55         0
    ret_7
L1A60:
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
    if_var_goto_21         L1B4C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1B4C:
    if_var_goto_21         L1D1C, 0x5000, -1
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
    spawn_slot_22          0, L22E0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1CEC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1CC4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1CC4:
    flag_goto_47           L1CEC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1CEC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1D28
L1D1C:
    set_handler_55         0
    ret_7
L1D28:
    op19                   1, 0
    op97
    if_var_goto_21         L1D60, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1D60:
    if_var_goto_21         L1D88, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1D88:
    op153                  0, 0
    if_var_goto_21         L1DD4, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1DD4:
    if_var_goto_21         L1E34, 1, 0
    flag_goto_47           L1E0C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1E0C:
    flag_goto_47           L1E34, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1E34:
    if_var_goto_21         L1E5C, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L1E5C:
    if_var_goto_21         L1E84, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L1E84:
    if_var_goto_21         L1EAC, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L1EAC:
    if_var_goto_21         L1ED4, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L1ED4:
    if_var_goto_21         L1EFC, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L1EFC:
    if_var_goto_21         L1F24, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L1F24:
    if_var_goto_21         L1F4C, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L1F4C:
    if_var_goto_21         L1F74, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L1F74:
    if_var_goto_21         L1F9C, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L1F9C:
    if_var_goto_21         L1FC4, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L1FC4:
    if_var_goto_21         L1FEC, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L1FEC:
    if_var_goto_21         L2014, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2014:
    if_var_goto_21         L203C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L203C:
    if_var_goto_21         L2064, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2064:
    if_var_goto_21         L208C, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L208C:
    if_var_goto_21         L20B4, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L20B4:
    if_var_goto_21         L20DC, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L20DC:
    if_var_goto_21         L2104, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2104:
    if_var_goto_21         L212C, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L212C:
    if_var_goto_21         L2154, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2154:
    if_var_goto_21         L217C, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L217C:
    if_var_goto_21         L21A4, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L21A4:
    if_var_goto_21         L21CC, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L21CC:
    if_var_goto_21         L21F4, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L21F4:
    if_var_goto_21         L221C, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L221C:
    ret_7
L2220:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2260:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L22A0:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L22E0:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2320:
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
L23F8:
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
L24D0:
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
L25A8:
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
L2680:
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
L2758:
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
L2830:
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
L2908:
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
L29E0:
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
L2AB8:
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
L2B90:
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
L2C68:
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
L2D40:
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
L2ED4:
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
L3068:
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
    spawn_slot_22          0, L3164
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3164:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L31A0:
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
    spawn_slot_22          0, L329C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L329C:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L32D8:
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
    spawn_slot_22          0, L3540
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3540:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L357C:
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
    spawn_slot_22          0, L37E4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L37E4:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3820:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L385C:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3898:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L38E8:
    exit_0
.data
; data tables
    .word 0x220012E, 0x12D00A8, 0xC80228, 0x50012C, 0x1900050, 0x1300170, 0x300258, 0xB0
    .word 0x500290, 0x2A00001, 0x20118, 0x1300070, 0x680003, 0xFFFF005C, 0x2800000, 0x2610038
    .word 0x2400048, 0x2600038, 0x10028, 0x10002F0, 0x11002D1, 0x10002B0, 0xF002D0, 0x600002
    .word 0x410148, 0x200158, 0x400148, 0x30138, 0x580080, 0x680060, 0x600050, 0x500070
    .byte 0xFF, 0xFF
