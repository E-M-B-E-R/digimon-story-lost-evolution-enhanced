; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3D00, 0x3D62, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xE7, 0, 0
    op41                   0x18
    op69                   L0C58
    stage_trigger_99       -1, L0E30
    call_6                 L01A0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0DFC
    goto_10                L0B90
L008C:
    flag_goto_47           L013C, 0x452, 1
    flag_goto_47           L013C, 0x532, 0
    actor_spawn_53         0x6A, 0, 9, 0x18A, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xA, 0x18A, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 0xB, 0x18A, 1, 0, 7, 2, 0, 0, 0
L013C:
    actor_spawn_53         0x1F5, L3CFC, 0x12, 0x270, 0, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L3CFC, 0x13, 0x271, 5, 3, 7, 2, 0, 0, 0
    ret_7
L01A0:
    op52                   0, L0AB4, 1, 0
    op52                   1, L0AE0, 1, 0
    op52                   2, L0B0C, 1, 0
    op52                   3, L0B38, 1, 0
    op52                   4, L0B64, 1, 0
    op52                   6, L021C, 1, 0
    ret_7
L021C:
    flag_goto_47           L0248, 0x452, 1
    flag_goto_47           L0248, 0x532, 0
    set_handler_55         L024C
    run_handler_56
L0248:
    exit_0
L024C:
    flag_set_45            0x532
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
    op41                   -1
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xA, 0
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    op81                   0xB, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    op41                   0x33
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x6B, 0x1000, 0
    actor_place_77         0xA, -1, 0x67, 0x1000, 0
    actor_place_77         0xB, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
    camera_look_at_74      0xA, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18A, 0x624
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18A, 0x625
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x18A, 0x626
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18A, 0x626
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x170, -1, 0x16F, 0x171
    op103                  0x26
    op104                  9
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L072C, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x532
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L072C:
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x533
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x18A, 0x628
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18A, 0x629
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18A, 0x62A
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    spawn_slot_22          0, L0A18
    spawn_slot_22          1, L0A4C
    spawn_slot_22          2, L0A80
    sound_play_43          0x65
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    textbox_open_90        0, 7, 0
    say_93                 0, 0x195, 0x62B
    textbox_close_92
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    say_93                 0, 0x195, 0x62C
    textbox_close_92
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xE3, 0x65, 0
    ret_7
L0A18:
    obj_create_128         0, 0x9E1, 0, 0x67, 0xF, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L0A4C:
    obj_create_128         0, 0x9E1, 0, 0x69, 0xF, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L0A80:
    obj_create_128         0, 0x9E1, 0, 0x6B, 0xF, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L0AB4:
    set_handler_55         L0AC0
    exit_0
L0AC0:
    call_6                 L0DE0
    obj_destroy_51         0
    warp_70                0xE2, 0, 0
L0AE0:
    set_handler_55         L0AEC
    exit_0
L0AEC:
    call_6                 L0DE0
    obj_destroy_51         0
    warp_70                0xE4, 0, 0
L0B0C:
    set_handler_55         L0B18
    exit_0
L0B18:
    call_6                 L0DE0
    obj_destroy_51         0
    warp_70                0xE4, 1, 0
L0B38:
    set_handler_55         L0B44
    exit_0
L0B44:
    call_6                 L0DE0
    obj_destroy_51         0
    warp_70                0xE7, 3, 0
L0B64:
    set_handler_55         L0B70
    exit_0
L0B70:
    call_6                 L0DE0
    obj_destroy_51         0
    warp_70                0xE7, 1, 0
L0B90:
    op158
    op153                  0, 0
    op176
    op57
L0BA8:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0C48, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0C28, 0, 0
    op175                  1
    branch5_5              L0C30
L0C28:
    op175                  0
L0C30:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0C48:
    wait_frames_11         0
    jump_1                 L0BA8
L0C58:
    set_handler_55         L0C64
    exit_0
L0C64:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0CA8, 0x77, 1
    goto_10                L0CB8
L0CA8:
    op57
    set_handler_55         0
    ret_7
L0CB8:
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
    spawn_slot_22          0, L3CAC
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0DE0
    flag_goto_47           L0DB8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0DB8:
    flag_goto_47           L0DE0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0DE0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0DFC:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0E30:
    set_handler_55         L0E3C
    exit_0
L0E3C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L13CC, 0x65, 1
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
    flag_goto_47           L1304, 0x577, 1
    flag_goto_47           L1304, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1304:
    flag_goto_47           L13A4, 0x453, 0
    flag_goto_47           L133C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L133C:
    flag_goto_47           L1364, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1364:
    flag_goto_47           L138C, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L138C:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L13A4:
    flag_goto_47           L13CC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L13CC:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L13F0:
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
    if_var_goto_21         L14DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L14DC:
    if_var_goto_21         L1518, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1518:
    if_var_goto_21         L1610, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2634
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L213C
L1610:
    set_handler_55         0
    ret_7
L161C:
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
    if_var_goto_21         L1708, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1708:
    if_var_goto_21         L18D8, 0x5000, -1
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
    spawn_slot_22          0, L2674
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L18A8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1880, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1880:
    flag_goto_47           L18A8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L18A8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L213C
L18D8:
    set_handler_55         0
    ret_7
L18E4:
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
    if_var_goto_21         L19D0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L19D0:
    if_var_goto_21         L1BA0, 0x5000, -1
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
    spawn_slot_22          0, L26B4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1B70, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1B48, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1B48:
    flag_goto_47           L1B70, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1B70:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L213C
L1BA0:
    set_handler_55         0
    ret_7
L1BAC:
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
    if_var_goto_21         L1C98, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1C98:
    if_var_goto_21         L1E68, 0x5000, -1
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
    spawn_slot_22          0, L26F4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1E38, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1E10, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1E10:
    flag_goto_47           L1E38, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1E38:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L213C
L1E68:
    set_handler_55         0
    ret_7
L1E74:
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
    if_var_goto_21         L1F60, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1F60:
    if_var_goto_21         L2130, 0x5000, -1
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
    spawn_slot_22          0, L26F4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2100, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L20D8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L20D8:
    flag_goto_47           L2100, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2100:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L213C
L2130:
    set_handler_55         0
    ret_7
L213C:
    op19                   1, 0
    op97
    if_var_goto_21         L2174, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2174:
    if_var_goto_21         L219C, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L219C:
    op153                  0, 0
    if_var_goto_21         L21E8, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L21E8:
    if_var_goto_21         L2248, 1, 0
    flag_goto_47           L2220, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2220:
    flag_goto_47           L2248, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2248:
    if_var_goto_21         L2270, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2270:
    if_var_goto_21         L2298, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2298:
    if_var_goto_21         L22C0, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L22C0:
    if_var_goto_21         L22E8, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L22E8:
    if_var_goto_21         L2310, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2310:
    if_var_goto_21         L2338, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2338:
    if_var_goto_21         L2360, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2360:
    if_var_goto_21         L2388, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2388:
    if_var_goto_21         L23B0, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L23B0:
    if_var_goto_21         L23D8, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L23D8:
    if_var_goto_21         L2400, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2400:
    if_var_goto_21         L2428, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2428:
    if_var_goto_21         L2450, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2450:
    if_var_goto_21         L2478, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2478:
    if_var_goto_21         L24A0, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L24A0:
    if_var_goto_21         L24C8, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L24C8:
    if_var_goto_21         L24F0, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L24F0:
    if_var_goto_21         L2518, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2518:
    if_var_goto_21         L2540, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2540:
    if_var_goto_21         L2568, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2568:
    if_var_goto_21         L2590, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2590:
    if_var_goto_21         L25B8, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L25B8:
    if_var_goto_21         L25E0, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L25E0:
    if_var_goto_21         L2608, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2608:
    if_var_goto_21         L2630, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2630:
    ret_7
L2634:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2674:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L26B4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L26F4:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2734:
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
L280C:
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
L28E4:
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
L29BC:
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
L2A94:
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
L2B6C:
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
L2C44:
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
L2D1C:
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
L2DF4:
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
L2ECC:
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
L2FA4:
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
L307C:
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
L3154:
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
L32E8:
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
L347C:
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
    spawn_slot_22          0, L3578
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3578:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L35B4:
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
    spawn_slot_22          0, L36B0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L36B0:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L36EC:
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
    spawn_slot_22          0, L3954
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3954:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3990:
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
    spawn_slot_22          0, L3BF8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3BF8:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3C34:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3C70:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3CAC:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3CFC:
    exit_0
.data
; data tables
    .word 0x17001FE, 0x1F50068, 0x6001A0, 0x16001F4, 0x6B0060, 0xA00120, 0x100006A, 0x6900B0
    .word 0xB00140, 0x1200068, 0x6700C0, 0xA80130, 0x1100066, 0x6500B8, 0xA00140, 0x1500064
    .word 0x40098, 0xF000C0, 0x1100003, 0x20118, 0x1280150, 0x2100001, 0xC8, 0x700180
    .word 0x6FFFF, 0x800140, 0xA00180, 0xA80170, 0x880130, 0x1600005, 0x1500070, 0x1700068
    .word 0x1800058, 0x40060, 0x10800B0, 0xF80090, 0xF000A0, 0x10000C0, 0x1000003, 0xE00130
    .word 0xF00120, 0x1100118, 0x20128, 0x1400160, 0x1380150, 0x1280170, 0x1300180, 0x2200001
    .word 0x21000E0, 0x23000D8, 0x24000C8, 0xD0, 0x6801B0, 0x580190, 0x5001A0, 0x6001C0
    .byte 0xFF, 0xFF
