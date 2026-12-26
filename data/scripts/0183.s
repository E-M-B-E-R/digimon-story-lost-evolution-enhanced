; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3730, 0x376E, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xBB, 0, 0
    op41                   0x1B
    op69                   L0688
    stage_trigger_99       -1, L0860
    call_6                 L00D0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L082C
    goto_10                L05C0
L008C:
    flag_goto_47           L00CC, 0x934, 0
    actor_spawn_53         0x2BD, L372C, 0x12, 0x285, 0, 3, 7, 2, 0, 0, 0
L00CC:
    ret_7
L00D0:
    op52                   0, L0510, 1, 0
    op52                   1, L053C, 1, 0
    op52                   2, L0568, 1, 0
    op52                   3, L0594, 1, 0
    op52                   4, L0440, 3, 0
    op52                   5, L04A8, 3, 0
    op52                   0x2BC, L0160, 1, 0
    ret_7
L0160:
    flag_goto_47           L017C, 0x934, 0
    set_handler_55         L0180
    run_handler_56
L017C:
    exit_0
L0180:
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
    actor_set_pose_114     0, 1, 1, 0
    op136                  2, 0
    if_var_goto_21         L03D4, 0x5000, -1
    flag_set_45            0x934
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 1, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x73D
    textbox_close_92
    actor_set_frame_79     0x12, 1, -1, 0
    sound_play_43          0x7D
    op80                   0x12, 0
    sound_wait_44          0x7D
    wait_frames_11         0xF
    actor_set_frame_79     0, 0, -1, 0
    op95                   0x20
    sound_play_43          0x7F
    sound_wait_44          0x7F
    wait_frames_11         0x14
    op95                   -1
    actor_set_pose_114     0, 1, 1, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, -1, 5, 0, 7, 2
    obj_destroy_51         0
    warp_70                0xB7, 0x2BC, 0
L03D4:
    if_var_goto_21         L043C, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x73C
    textbox_close_92
    actor_place_77         0, -1, 0x2BE, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L043C:
    ret_7
L0440:
    set_handler_55         L0450
    run_handler_56
    exit_0
L0450:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2164
    ret_7
L04A8:
    set_handler_55         L04B8
    run_handler_56
    exit_0
L04B8:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L23EC
    ret_7
L0510:
    set_handler_55         L051C
    exit_0
L051C:
    call_6                 L0810
    obj_destroy_51         0
    warp_70                0xB6, 2, 0
L053C:
    set_handler_55         L0548
    exit_0
L0548:
    call_6                 L0810
    obj_destroy_51         0
    warp_70                0xB6, 1, 0
L0568:
    set_handler_55         L0574
    exit_0
L0574:
    call_6                 L0810
    obj_destroy_51         0
    warp_70                0xB8, 1, 0
L0594:
    set_handler_55         L05A0
    exit_0
L05A0:
    call_6                 L0810
    obj_destroy_51         0
    warp_70                0xB8, 0, 0
L05C0:
    op158
    op153                  0, 0
    op176
    op57
L05D8:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0678, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0658, 0, 0
    op175                  1
    branch5_5              L0660
L0658:
    op175                  0
L0660:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0678:
    wait_frames_11         0
    jump_1                 L05D8
L0688:
    set_handler_55         L0694
    exit_0
L0694:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L06D8, 0x77, 1
    goto_10                L06E8
L06D8:
    op57
    set_handler_55         0
    ret_7
L06E8:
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
    spawn_slot_22          0, L36DC
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0810
    flag_goto_47           L07E8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L07E8:
    flag_goto_47           L0810, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0810:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L082C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0860:
    set_handler_55         L086C
    exit_0
L086C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L0DFC, 0x65, 1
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
    flag_goto_47           L0D34, 0x577, 1
    flag_goto_47           L0D34, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L0D34:
    flag_goto_47           L0DD4, 0x453, 0
    flag_goto_47           L0D6C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L0D6C:
    flag_goto_47           L0D94, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0D94:
    flag_goto_47           L0DBC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L0DBC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0DD4:
    flag_goto_47           L0DFC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0DFC:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L0E20:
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
    if_var_goto_21         L0F0C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0F0C:
    if_var_goto_21         L0F48, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0F48:
    if_var_goto_21         L1040, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2064
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1B6C
L1040:
    set_handler_55         0
    ret_7
L104C:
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
    if_var_goto_21         L1138, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1138:
    if_var_goto_21         L1308, 0x5000, -1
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
    spawn_slot_22          0, L20A4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L12D8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L12B0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L12B0:
    flag_goto_47           L12D8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L12D8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1B6C
L1308:
    set_handler_55         0
    ret_7
L1314:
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
    if_var_goto_21         L1400, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1400:
    if_var_goto_21         L15D0, 0x5000, -1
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
    spawn_slot_22          0, L20E4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L15A0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1578, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1578:
    flag_goto_47           L15A0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L15A0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1B6C
L15D0:
    set_handler_55         0
    ret_7
L15DC:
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
    if_var_goto_21         L16C8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L16C8:
    if_var_goto_21         L1898, 0x5000, -1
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
    spawn_slot_22          0, L2124
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1868, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1840, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1840:
    flag_goto_47           L1868, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1868:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1B6C
L1898:
    set_handler_55         0
    ret_7
L18A4:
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
    if_var_goto_21         L1990, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1990:
    if_var_goto_21         L1B60, 0x5000, -1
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
    spawn_slot_22          0, L2124
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1B30, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1B08, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1B08:
    flag_goto_47           L1B30, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1B30:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1B6C
L1B60:
    set_handler_55         0
    ret_7
L1B6C:
    op19                   1, 0
    op97
    if_var_goto_21         L1BA4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1BA4:
    if_var_goto_21         L1BCC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1BCC:
    op153                  0, 0
    if_var_goto_21         L1C18, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1C18:
    if_var_goto_21         L1C78, 1, 0
    flag_goto_47           L1C50, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1C50:
    flag_goto_47           L1C78, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1C78:
    if_var_goto_21         L1CA0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L1CA0:
    if_var_goto_21         L1CC8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L1CC8:
    if_var_goto_21         L1CF0, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L1CF0:
    if_var_goto_21         L1D18, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L1D18:
    if_var_goto_21         L1D40, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L1D40:
    if_var_goto_21         L1D68, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L1D68:
    if_var_goto_21         L1D90, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L1D90:
    if_var_goto_21         L1DB8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L1DB8:
    if_var_goto_21         L1DE0, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L1DE0:
    if_var_goto_21         L1E08, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L1E08:
    if_var_goto_21         L1E30, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L1E30:
    if_var_goto_21         L1E58, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L1E58:
    if_var_goto_21         L1E80, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L1E80:
    if_var_goto_21         L1EA8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L1EA8:
    if_var_goto_21         L1ED0, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L1ED0:
    if_var_goto_21         L1EF8, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L1EF8:
    if_var_goto_21         L1F20, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L1F20:
    if_var_goto_21         L1F48, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L1F48:
    if_var_goto_21         L1F70, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L1F70:
    if_var_goto_21         L1F98, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L1F98:
    if_var_goto_21         L1FC0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L1FC0:
    if_var_goto_21         L1FE8, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L1FE8:
    if_var_goto_21         L2010, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2010:
    if_var_goto_21         L2038, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2038:
    if_var_goto_21         L2060, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2060:
    ret_7
L2064:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L20A4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L20E4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2124:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2164:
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
L223C:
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
L2314:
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
L23EC:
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
L24C4:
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
L259C:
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
L2674:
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
L274C:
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
L2824:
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
L28FC:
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
L29D4:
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
L2AAC:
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
L2B84:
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
L2D18:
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
L2EAC:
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
    spawn_slot_22          0, L2FA8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L2FA8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2FE4:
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
    spawn_slot_22          0, L30E0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L30E0:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L311C:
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
    spawn_slot_22          0, L3384
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3384:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L33C0:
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
    spawn_slot_22          0, L3628
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3628:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3664:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L36A0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L36DC:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L372C:
    exit_0
.data
; data tables
    .word 0x10002BE, 0x2BD0068, 0x540128, 0x11002BC, 0x60, 0x480140, 0x2600001, 0x20048
    .word 0x1380080, 0x600003, 0x400A8, 0xB80290, 0x2A00005, 0x60080, 0x5C0114, 0x2BCFFFF
    .word 0x580100, 0x500110, 0x600130, 0x680120, 0x1900000, 0x1710030, 0x1500040, 0x1700030
    .word 0x10020, 0x3002B0, 0x400291, 0x300270, 0x200290, 0x700002, 0x510150, 0x300160
    .word 0x500150, 0x30140, 0xC00050, 0xD00031, 0xC00010, 0xB00030, 0x2900004, 0x2A000B0
    .word 0x29000B8, 0x28000C0, 0x500B8, 0x7802A0, 0x8002B0, 0x8802A0, 0x800290, 0x1200006
    .word 0x1000068, 0x1100058, 0x1300050, 0xFFFF0060
