; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x45D0, 0x463E, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xAA, 0, 0
    op41                   0x19
    op69                   L1528
    stage_trigger_99       -1, L1700
    call_6                 L0140
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L16CC
    goto_10                L1460
L008C:
    flag_goto_47           L00EC, 0x451, 1
    flag_goto_47           L00EC, 0x511, 1
    flag_goto_47           L00EC, 0x512, 0
    actor_spawn_53         0x6A, 0, 9, 0x216, 1, 0, 7, 2, 0, 0, 0
L00EC:
    flag_goto_47           L013C, 0x70B, 1
    flag_goto_47           L013C, 0x70C, 0
    actor_spawn_53         0x190, L45CC, 0x12, 0x1BB, 3, 0, 7, 2, 0, 0, 0
L013C:
    ret_7
L0140:
    op52                   0, L1178, 1, 0
    op52                   1, L11A4, 1, 0
    op52                   2, L10A8, 3, 0
    op52                   3, L1110, 3, 0
    op52                   5, L0B54, 1, 0
    op52                   6, L01D0, 1, 0
    op52                   0x320, L11D0, 1, 0
    ret_7
L01D0:
    flag_goto_47           L020C, 0x451, 1
    flag_goto_47           L020C, 0x511, 1
    flag_goto_47           L020C, 0x512, 0
    set_handler_55         L0210
    run_handler_56
L020C:
    exit_0
L0210:
    flag_set_45            0x512
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     9, 3, 1, 0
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
    actor_place_77         0, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x69, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x216, 0x486
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 9, 0
    op124                  4, 0x20000000
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x216, 0x487
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     8, 1, 1, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x216, 0x488
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x216, 0x489
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    op81                   9, 3, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    op124                  4, 0x20000000
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x216, 0x48A
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x216, 0x48B
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x14A, -1, -1
    op103                  0x26
    op104                  0xA
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L076C, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x512
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L076C:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x513
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x216, 0x48C
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x38, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x216, 0x48D
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x38, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    op81                   9, 2, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x216, 0x48E
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x216, 0x48F
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 9, 0
    op124                  4, 0x20000000
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x216, 0x490
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L0B20
    sound_play_43          0x65
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xA6, 0x6B, 0
    ret_7
L0B20:
    obj_create_128         0, 0x9E1, 0, 0x6A, 0xF, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L0B54:
    flag_goto_47           L0B80, 0x70B, 1
    flag_goto_47           L0B80, 0x70C, 0
    set_handler_55         L0B84
    run_handler_56
L0B80:
    exit_0
L0B84:
    flag_set_45            0x70C
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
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
    actor_set_pose_114     0, 1, 1, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB67
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    op81                   0x12, 4, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 7, 0
    op81                   0x12, 0, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB68
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    op81                   8, 3, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB69
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x66, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB6A
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 5, 0
    wait_frames_11         0xF
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x12, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xA6, 0x65, 0
    ret_7
L10A8:
    set_handler_55         L10B8
    run_handler_56
    exit_0
L10B8:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 2, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L31B4
    ret_7
L1110:
    set_handler_55         L1120
    run_handler_56
    exit_0
L1120:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L30DC
    ret_7
L1178:
    set_handler_55         L1184
    exit_0
L1184:
    call_6                 L16B0
    obj_destroy_51         0
    warp_70                0xA5, 0, 0
L11A4:
    set_handler_55         L11B0
    exit_0
L11B0:
    call_6                 L16B0
    obj_destroy_51         0
    warp_70                0xA7, 0, 0
L11D0:
    set_handler_55         L11DC
    exit_0
L11DC:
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
    actor_place_77         0, -1, 0x320, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op136                  5, 0
    if_var_goto_21         L13EC, 0x5000, -1
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 3, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    actor_place_77         0, -1, 0x321, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_frame_79     0, 0x21, -1, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74F
    textbox_close_92
    wait_frames_11         0xF
    spawn_slot_22          0, L4540
    op83                   0, 0
    op27                   0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op83                   0, 0
    obj_destroy_51         0
    warp_70                0xDD, 0, 0
L13EC:
    if_var_goto_21         L1454, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74E
    textbox_close_92
    actor_place_77         0, -1, 0x322, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1454:
    set_handler_55         0
    ret_7
L1460:
    op158
    op153                  0, 0
    op176
    op57
L1478:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1518, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L14F8, 0, 0
    op175                  1
    branch5_5              L1500
L14F8:
    op175                  0
L1500:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1518:
    wait_frames_11         0
    jump_1                 L1478
L1528:
    set_handler_55         L1534
    exit_0
L1534:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1578, 0x77, 1
    goto_10                L1588
L1578:
    op57
    set_handler_55         0
    ret_7
L1588:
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
    spawn_slot_22          0, L457C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L16B0
    flag_goto_47           L1688, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1688:
    flag_goto_47           L16B0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L16B0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L16CC:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1700:
    set_handler_55         L170C
    exit_0
L170C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1C9C, 0x65, 1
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
    flag_goto_47           L1BD4, 0x577, 1
    flag_goto_47           L1BD4, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1BD4:
    flag_goto_47           L1C74, 0x453, 0
    flag_goto_47           L1C0C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1C0C:
    flag_goto_47           L1C34, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1C34:
    flag_goto_47           L1C5C, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1C5C:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1C74:
    flag_goto_47           L1C9C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1C9C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1CC0:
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
    if_var_goto_21         L1DAC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1DAC:
    if_var_goto_21         L1DE8, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1DE8:
    if_var_goto_21         L1EE0, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2F04
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2A0C
L1EE0:
    set_handler_55         0
    ret_7
L1EEC:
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
    if_var_goto_21         L1FD8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1FD8:
    if_var_goto_21         L21A8, 0x5000, -1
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
    spawn_slot_22          0, L2F44
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2178, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2150, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2150:
    flag_goto_47           L2178, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2178:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2A0C
L21A8:
    set_handler_55         0
    ret_7
L21B4:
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
    if_var_goto_21         L22A0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L22A0:
    if_var_goto_21         L2470, 0x5000, -1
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
    spawn_slot_22          0, L2F84
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2440, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2418, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2418:
    flag_goto_47           L2440, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2440:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2A0C
L2470:
    set_handler_55         0
    ret_7
L247C:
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
    if_var_goto_21         L2568, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2568:
    if_var_goto_21         L2738, 0x5000, -1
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
    spawn_slot_22          0, L2FC4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2708, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L26E0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L26E0:
    flag_goto_47           L2708, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2708:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2A0C
L2738:
    set_handler_55         0
    ret_7
L2744:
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
    if_var_goto_21         L2830, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2830:
    if_var_goto_21         L2A00, 0x5000, -1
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
    spawn_slot_22          0, L2FC4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L29D0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L29A8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L29A8:
    flag_goto_47           L29D0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L29D0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2A0C
L2A00:
    set_handler_55         0
    ret_7
L2A0C:
    op19                   1, 0
    op97
    if_var_goto_21         L2A44, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2A44:
    if_var_goto_21         L2A6C, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2A6C:
    op153                  0, 0
    if_var_goto_21         L2AB8, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2AB8:
    if_var_goto_21         L2B18, 1, 0
    flag_goto_47           L2AF0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2AF0:
    flag_goto_47           L2B18, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2B18:
    if_var_goto_21         L2B40, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2B40:
    if_var_goto_21         L2B68, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2B68:
    if_var_goto_21         L2B90, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2B90:
    if_var_goto_21         L2BB8, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2BB8:
    if_var_goto_21         L2BE0, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2BE0:
    if_var_goto_21         L2C08, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2C08:
    if_var_goto_21         L2C30, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2C30:
    if_var_goto_21         L2C58, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2C58:
    if_var_goto_21         L2C80, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2C80:
    if_var_goto_21         L2CA8, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2CA8:
    if_var_goto_21         L2CD0, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2CD0:
    if_var_goto_21         L2CF8, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2CF8:
    if_var_goto_21         L2D20, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2D20:
    if_var_goto_21         L2D48, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2D48:
    if_var_goto_21         L2D70, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2D70:
    if_var_goto_21         L2D98, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2D98:
    if_var_goto_21         L2DC0, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2DC0:
    if_var_goto_21         L2DE8, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2DE8:
    if_var_goto_21         L2E10, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2E10:
    if_var_goto_21         L2E38, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2E38:
    if_var_goto_21         L2E60, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2E60:
    if_var_goto_21         L2E88, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2E88:
    if_var_goto_21         L2EB0, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2EB0:
    if_var_goto_21         L2ED8, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2ED8:
    if_var_goto_21         L2F00, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2F00:
    ret_7
L2F04:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2F44:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2F84:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2FC4:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3004:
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
L30DC:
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
L31B4:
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
L328C:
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
L3364:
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
L343C:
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
L3514:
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
L35EC:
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
L36C4:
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
L379C:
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
L3874:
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
L394C:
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
L3A24:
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
L3BB8:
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
L3D4C:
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
    spawn_slot_22          0, L3E48
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3E48:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3E84:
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
    spawn_slot_22          0, L3F80
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3F80:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3FBC:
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
    spawn_slot_22          0, L4224
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4224:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4260:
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
    spawn_slot_22          0, L44C8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L44C8:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4504:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4540:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L457C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L45CC:
    exit_0
.data
; data tables
    .word 0x1900322, 0x3210110, 0x12801C0, 0x1AC0320, 0x190011C, 0x800250, 0x190006B, 0x6A0050
    .word 0x4401A8, 0x1800069, 0x680058, 0xB00170, 0x1F00067, 0x660070, 0x900230, 0x2100065
    .word 0x640060, 0x7801E0, 0x2400000, 0x10138, 0x13800A0, 0x1500002, 0x300B8, 0x800140
    .word 0x1AC0004, 0x5011C, 0x1100190, 0x320FFFF, 0x11801C0, 0x12801A0, 0x1200190, 0x11001B0
    .word 0x2400000, 0x2210148, 0x2000158, 0x2200148, 0x10138, 0x14800A0, 0x1580081, 0x1480060
    .word 0x1380080, 0x1500002, 0x16000B0, 0x15000B8, 0x14000C0, 0x300B8, 0x780140, 0x800150
    .word 0x880140, 0x800130, 0x1C00004, 0x1A00118, 0x1900128, 0x1B00120, 0x50110, 0x7801C0
    .word 0x7001D0, 0x8001F0, 0x8801E0, 0x1600006, 0x1700058, 0x1900050, 0x1800060, 0xFFFF0068
