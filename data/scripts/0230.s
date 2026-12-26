; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3D28, 0x3D7E, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xEA, 0, 0
    op41                   0x18
    op69                   L0C80
    stage_trigger_99       -1, L0E58
    call_6                 L01D0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0E24
    goto_10                L0BB8
L008C:
    flag_goto_47           L014C, 0x452, 1
    flag_goto_47           L014C, 0x533, 1
    flag_goto_47           L014C, 0x534, 0
    actor_spawn_53         0x66, 0, 9, 0x18A, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 0xA, 0x18A, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, 0, 0xB, 0x18A, 3, 0, 7, 2, 0, 0, 0
L014C:
    flag_goto_47           L018C, 0x832, 0
    actor_spawn_53         0x258, L0954, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L018C:
    flag_goto_47           L01CC, 0x833, 0
    actor_spawn_53         0x259, L0A28, 0x1A, 0x269, 3, 3, 7, 2, 0, 0, 0
L01CC:
    ret_7
L01D0:
    op52                   0, L0B00, 1, 0
    op52                   1, L0B2C, 1, 0
    op52                   2, L0B58, 1, 0
    op52                   3, L0B84, 3, 0
    op52                   4, L0238, 1, 0
    ret_7
L0238:
    flag_goto_47           L0274, 0x452, 1
    flag_goto_47           L0274, 0x533, 1
    flag_goto_47           L0274, 0x534, 0
    set_handler_55         L0278
    run_handler_56
L0274:
    exit_0
L0278:
    flag_set_45            0x534
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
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
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op41                   0x33
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18A, 0x62D
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x18A, 0x62E
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18A, 0x62F
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  0x173, 0x172, -1, -1, 0x174
    op103                  0x26
    op104                  9
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0648, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x534
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0648:
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x535
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18A, 0x630
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x18A, 0x631
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18A, 0x632
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    camera_set_72          0xE0, 0, 0x1800, 0
    wait_camera_73         0
    actor_place_77         0xB, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 3, 0
    spawn_slot_22          0, L35A0
    op83                   0xB, 0
    op27                   0
    actor_place_77         0xA, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    spawn_slot_22          0, L35A0
    op83                   0xA, 0
    op27                   0
    actor_place_77         9, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    spawn_slot_22          0, L35A0
    op83                   9, 0
    op27                   0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xE6, 0x65, 0
    ret_7
L0954:
    flag_goto_47           L0984, 0x832, 0
    op115                  L0984, 0, 7, 0
    set_handler_55         L0988
    run_handler_56
L0984:
    exit_0
L0988:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    op122                  0x2710
    say_93                 0, 0, 0x7F1
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x832
    op57
    ret_7
L0A28:
    flag_goto_47           L0A58, 0x833, 0
    op115                  L0A58, 0, 0xC1, 0
    set_handler_55         L0A5C
    run_handler_56
L0A58:
    exit_0
L0A5C:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1A, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1A, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          9, 3
    say_93                 0, 0, 0x7E8
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x833
    op57
    ret_7
L0B00:
    set_handler_55         L0B0C
    exit_0
L0B0C:
    call_6                 L0E08
    obj_destroy_51         0
    warp_70                0xE5, 1, 0
L0B2C:
    set_handler_55         L0B38
    exit_0
L0B38:
    call_6                 L0E08
    obj_destroy_51         0
    warp_70                0xE5, 2, 0
L0B58:
    set_handler_55         L0B64
    exit_0
L0B64:
    call_6                 L0E08
    obj_destroy_51         0
    warp_70                0xE5, 3, 0
L0B84:
    set_handler_55         L0B90
    exit_0
L0B90:
    call_6                 L34A4
    call_6                 L0E08
    obj_destroy_51         0
    warp_70                0xEA, 0, 0
L0BB8:
    op158
    op153                  0, 0
    op176
    op57
L0BD0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0C70, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0C50, 0, 0
    op175                  1
    branch5_5              L0C58
L0C50:
    op175                  0
L0C58:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0C70:
    wait_frames_11         0
    jump_1                 L0BD0
L0C80:
    set_handler_55         L0C8C
    exit_0
L0C8C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0CD0, 0x77, 1
    goto_10                L0CE0
L0CD0:
    op57
    set_handler_55         0
    ret_7
L0CE0:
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
    spawn_slot_22          0, L3CD4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0E08
    flag_goto_47           L0DE0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0DE0:
    flag_goto_47           L0E08, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0E08:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0E24:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0E58:
    set_handler_55         L0E64
    exit_0
L0E64:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L13F4, 0x65, 1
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
    flag_goto_47           L132C, 0x577, 1
    flag_goto_47           L132C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L132C:
    flag_goto_47           L13CC, 0x453, 0
    flag_goto_47           L1364, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1364:
    flag_goto_47           L138C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L138C:
    flag_goto_47           L13B4, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L13B4:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L13CC:
    flag_goto_47           L13F4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L13F4:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1418:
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
    if_var_goto_21         L1504, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1504:
    if_var_goto_21         L1540, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1540:
    if_var_goto_21         L1638, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L265C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2164
L1638:
    set_handler_55         0
    ret_7
L1644:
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
    if_var_goto_21         L1730, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1730:
    if_var_goto_21         L1900, 0x5000, -1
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
    spawn_slot_22          0, L269C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L18D0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L18A8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L18A8:
    flag_goto_47           L18D0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L18D0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2164
L1900:
    set_handler_55         0
    ret_7
L190C:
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
    if_var_goto_21         L19F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L19F8:
    if_var_goto_21         L1BC8, 0x5000, -1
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
    spawn_slot_22          0, L26DC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1B98, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1B70, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1B70:
    flag_goto_47           L1B98, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1B98:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2164
L1BC8:
    set_handler_55         0
    ret_7
L1BD4:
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
    if_var_goto_21         L1CC0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1CC0:
    if_var_goto_21         L1E90, 0x5000, -1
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
    spawn_slot_22          0, L271C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1E60, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1E38, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1E38:
    flag_goto_47           L1E60, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1E60:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2164
L1E90:
    set_handler_55         0
    ret_7
L1E9C:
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
    if_var_goto_21         L1F88, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1F88:
    if_var_goto_21         L2158, 0x5000, -1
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
    spawn_slot_22          0, L271C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2128, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2100, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2100:
    flag_goto_47           L2128, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2128:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2164
L2158:
    set_handler_55         0
    ret_7
L2164:
    op19                   1, 0
    op97
    if_var_goto_21         L219C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L219C:
    if_var_goto_21         L21C4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L21C4:
    op153                  0, 0
    if_var_goto_21         L2210, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2210:
    if_var_goto_21         L2270, 1, 0
    flag_goto_47           L2248, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2248:
    flag_goto_47           L2270, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2270:
    if_var_goto_21         L2298, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2298:
    if_var_goto_21         L22C0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L22C0:
    if_var_goto_21         L22E8, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L22E8:
    if_var_goto_21         L2310, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2310:
    if_var_goto_21         L2338, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2338:
    if_var_goto_21         L2360, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2360:
    if_var_goto_21         L2388, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2388:
    if_var_goto_21         L23B0, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L23B0:
    if_var_goto_21         L23D8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L23D8:
    if_var_goto_21         L2400, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2400:
    if_var_goto_21         L2428, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2428:
    if_var_goto_21         L2450, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2450:
    if_var_goto_21         L2478, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2478:
    if_var_goto_21         L24A0, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L24A0:
    if_var_goto_21         L24C8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L24C8:
    if_var_goto_21         L24F0, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L24F0:
    if_var_goto_21         L2518, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2518:
    if_var_goto_21         L2540, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2540:
    if_var_goto_21         L2568, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2568:
    if_var_goto_21         L2590, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2590:
    if_var_goto_21         L25B8, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L25B8:
    if_var_goto_21         L25E0, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L25E0:
    if_var_goto_21         L2608, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2608:
    if_var_goto_21         L2630, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2630:
    if_var_goto_21         L2658, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2658:
    ret_7
L265C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L269C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L26DC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L271C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L275C:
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
L2834:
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
L290C:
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
L29E4:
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
L2ABC:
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
L2B94:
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
L2C6C:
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
L2D44:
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
L2E1C:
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
L2EF4:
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
L2FCC:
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
L30A4:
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
L317C:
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
L3310:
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
L34A4:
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
    spawn_slot_22          0, L35A0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L35A0:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L35DC:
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
    spawn_slot_22          0, L36D8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L36D8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3714:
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
    spawn_slot_22          0, L397C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L397C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L39B8:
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
    spawn_slot_22          0, L3C20
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3C20:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3C5C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3C98:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3CD4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3D24:
    exit_0
.data
; data tables
    .word 0x1600384, 0x2590060, 0x9000C0, 0x2200258, 0x6A00A0, 0x600161, 0x1910069, 0x680068
    .word 0x780170, 0x1980067, 0x66007C, 0x740189, 0x1B00065, 0x640088, 0x9801D0, 0xB00000
    .word 0x100B8, 0x1080150, 0x1C00002, 0x30140, 0x700180, 0xFFFF, 0xD000A0, 0xC00080
    .word 0xB80090, 0xC800B0, 0x1400001, 0x1200120, 0x1300110, 0x1500108, 0x20118, 0x15801B0
    .word 0x1480190, 0x14001A0, 0x15001C0, 0x1800003, 0x1610060, 0x1400070, 0x1600060, 0x40050
    .word 0xA801D0, 0xA001C0, 0x9001E0, 0x9801F0
    .byte 0xFF, 0xFF
