; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x36AC, 0x36EA, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x56, 0, 0
    op41                   0x17
    op69                   L0604
    stage_trigger_99       -1, L07DC
    call_6                 L0120
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L07A8
    goto_10                L053C
L008C:
    flag_goto_47           L00DC, 0x6A7, 1
    flag_goto_47           L00DC, 0x6A8, 0
    actor_spawn_53         0x190, L01B0, 0x12, 0x26B, 0, 3, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L011C, 0x7F1, 0
    actor_spawn_53         0x258, L0240, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L011C:
    ret_7
L0120:
    op52                   0, L04B8, 1, 0
    op52                   1, L04E4, 1, 0
    op52                   2, L0510, 1, 0
    op52                   3, L0318, 3, 0
    op52                   4, L0380, 3, 0
    op52                   5, L03E8, 3, 0
    op52                   6, L0450, 3, 0
    ret_7
L01B0:
    set_handler_55         L01C0
    run_handler_56
    exit_0
L01C0:
    op58
    op83                   0x12, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x32B, 1
    say_93                 0, 0, 0x9DE
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x6A8
    op57
    set_handler_55         0
    ret_7
L0240:
    flag_goto_47           L0270, 0x7F1, 0
    op115                  L0270, 0, 0xC1, 0
    set_handler_55         L0274
    run_handler_56
L0270:
    exit_0
L0274:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x381, 1
    say_93                 0, 0, 0x7F0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7F1
    op57
    ret_7
L0318:
    set_handler_55         L0328
    run_handler_56
    exit_0
L0328:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2950
    ret_7
L0380:
    set_handler_55         L0390
    run_handler_56
    exit_0
L0390:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2878
    ret_7
L03E8:
    set_handler_55         L03F8
    run_handler_56
    exit_0
L03F8:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2950
    ret_7
L0450:
    set_handler_55         L0460
    run_handler_56
    exit_0
L0460:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2878
    ret_7
L04B8:
    set_handler_55         L04C4
    exit_0
L04C4:
    call_6                 L078C
    obj_destroy_51         0
    warp_70                0x53, 2, 0
L04E4:
    set_handler_55         L04F0
    exit_0
L04F0:
    call_6                 L078C
    obj_destroy_51         0
    warp_70                0x53, 1, 0
L0510:
    set_handler_55         L051C
    exit_0
L051C:
    call_6                 L078C
    obj_destroy_51         0
    warp_70                0x51, 0, 0
L053C:
    op158
    op153                  0, 0
    op176
    op57
L0554:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L05F4, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L05D4, 0, 0
    op175                  1
    branch5_5              L05DC
L05D4:
    op175                  0
L05DC:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L05F4:
    wait_frames_11         0
    jump_1                 L0554
L0604:
    set_handler_55         L0610
    exit_0
L0610:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0654, 0x77, 1
    goto_10                L0664
L0654:
    op57
    set_handler_55         0
    ret_7
L0664:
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
    spawn_slot_22          0, L3658
    wait_frames_11         0x5A
    op26                   0
    call_6                 L078C
    flag_goto_47           L0764, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0764:
    flag_goto_47           L078C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L078C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L07A8:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L07DC:
    set_handler_55         L07E8
    exit_0
L07E8:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L0D78, 0x65, 1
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
    flag_goto_47           L0CB0, 0x577, 1
    flag_goto_47           L0CB0, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L0CB0:
    flag_goto_47           L0D50, 0x453, 0
    flag_goto_47           L0CE8, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L0CE8:
    flag_goto_47           L0D10, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0D10:
    flag_goto_47           L0D38, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L0D38:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0D50:
    flag_goto_47           L0D78, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0D78:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L0D9C:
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
    if_var_goto_21         L0E88, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0E88:
    if_var_goto_21         L0EC4, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0EC4:
    if_var_goto_21         L0FBC, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L1FE0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1AE8
L0FBC:
    set_handler_55         0
    ret_7
L0FC8:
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
    if_var_goto_21         L10B4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L10B4:
    if_var_goto_21         L1284, 0x5000, -1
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
    spawn_slot_22          0, L2020
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1254, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L122C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L122C:
    flag_goto_47           L1254, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1254:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1AE8
L1284:
    set_handler_55         0
    ret_7
L1290:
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
    if_var_goto_21         L137C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L137C:
    if_var_goto_21         L154C, 0x5000, -1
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
    spawn_slot_22          0, L2060
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L151C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L14F4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L14F4:
    flag_goto_47           L151C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L151C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1AE8
L154C:
    set_handler_55         0
    ret_7
L1558:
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
    if_var_goto_21         L1644, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1644:
    if_var_goto_21         L1814, 0x5000, -1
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
    spawn_slot_22          0, L20A0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L17E4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L17BC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L17BC:
    flag_goto_47           L17E4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L17E4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1AE8
L1814:
    set_handler_55         0
    ret_7
L1820:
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
    if_var_goto_21         L190C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L190C:
    if_var_goto_21         L1ADC, 0x5000, -1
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
    spawn_slot_22          0, L20A0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1AAC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1A84, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1A84:
    flag_goto_47           L1AAC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1AAC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1AE8
L1ADC:
    set_handler_55         0
    ret_7
L1AE8:
    op19                   1, 0
    op97
    if_var_goto_21         L1B20, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1B20:
    if_var_goto_21         L1B48, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1B48:
    op153                  0, 0
    if_var_goto_21         L1B94, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1B94:
    if_var_goto_21         L1BF4, 1, 0
    flag_goto_47           L1BCC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1BCC:
    flag_goto_47           L1BF4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1BF4:
    if_var_goto_21         L1C1C, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L1C1C:
    if_var_goto_21         L1C44, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L1C44:
    if_var_goto_21         L1C6C, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L1C6C:
    if_var_goto_21         L1C94, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L1C94:
    if_var_goto_21         L1CBC, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L1CBC:
    if_var_goto_21         L1CE4, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L1CE4:
    if_var_goto_21         L1D0C, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L1D0C:
    if_var_goto_21         L1D34, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L1D34:
    if_var_goto_21         L1D5C, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L1D5C:
    if_var_goto_21         L1D84, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L1D84:
    if_var_goto_21         L1DAC, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L1DAC:
    if_var_goto_21         L1DD4, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L1DD4:
    if_var_goto_21         L1DFC, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L1DFC:
    if_var_goto_21         L1E24, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L1E24:
    if_var_goto_21         L1E4C, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L1E4C:
    if_var_goto_21         L1E74, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L1E74:
    if_var_goto_21         L1E9C, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L1E9C:
    if_var_goto_21         L1EC4, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L1EC4:
    if_var_goto_21         L1EEC, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L1EEC:
    if_var_goto_21         L1F14, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L1F14:
    if_var_goto_21         L1F3C, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L1F3C:
    if_var_goto_21         L1F64, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L1F64:
    if_var_goto_21         L1F8C, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L1F8C:
    if_var_goto_21         L1FB4, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L1FB4:
    if_var_goto_21         L1FDC, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L1FDC:
    ret_7
L1FE0:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2020:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2060:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L20A0:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L20E0:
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
L21B8:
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
L2290:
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
L2368:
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
L2440:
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
L2518:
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
L25F0:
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
L26C8:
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
L27A0:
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
L2878:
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
L2950:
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
L2A28:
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
L2B00:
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
L2C94:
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
L2E28:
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
    spawn_slot_22          0, L2F24
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L2F24:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2F60:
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
    spawn_slot_22          0, L305C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L305C:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3098:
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
    spawn_slot_22          0, L3300
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3300:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L333C:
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
    spawn_slot_22          0, L35A4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L35A4:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L35E0:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L361C:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3658:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L36A8:
    exit_0
.data
; data tables
    .word 0x1100191, 0x19000B8, 0x600060, 0xB00258, 0x38, 0x8802B0, 0x2B00001, 0x20118
    .word 0x14000E0, 0x1600003, 0x40088, 0x500150, 0x1F00005, 0x60110, 0xD801E0, 0xFFFF
    .word 0xA00300, 0xB002E1, 0xA002C0, 0x9002E0, 0x3000001, 0x2E10130, 0x2C00140, 0x2E00130
    .word 0x20120, 0x15800D0, 0x16800B1, 0x1580090, 0x14800B0, 0x1600003, 0x1700080, 0x1600088
    .word 0x1500090, 0x40088, 0x480150, 0x500160, 0x580150, 0x500140, 0x1F00005, 0x2000108
    .word 0x1F00110, 0x1E00118, 0x60110, 0xD001E0, 0xD801F0, 0xE001E0, 0xD801D0
    .byte 0xFF, 0xFF
