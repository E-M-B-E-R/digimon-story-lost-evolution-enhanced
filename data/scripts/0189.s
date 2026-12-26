; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x7BD4, 0x7C72, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xC1, 0, 0
    op41                   0xF
    op69                   L4B2C
    call_6                 L0590
    call_6                 L0080
    op54                   4, 0, 0
    call_6                 L4CD0
    goto_10                L4A64
L0080:
    flag_goto_47           L046C, 0x451, 1
    flag_goto_47           L00E0, 0x517, 1
    flag_goto_47           L00E0, 0x518, 0
    actor_spawn_53         0x66, 0, 9, 0x192, 5, 0, 7, 2, 0, 0, 0
L00E0:
    flag_goto_47           L0160, 0x519, 1
    flag_goto_47           L0160, 0x51A, 0
    actor_spawn_53         0x6A, 0, 9, 0x231, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xA, 0x23A, 5, 0, 7, 2, 0, 0, 0
L0160:
    flag_goto_47           L0224, 0x51B, 1
    flag_goto_47           L0224, 0x51C, 0
    actor_spawn_53         0x71, 0, 9, 0x184, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x72, 0, 0xA, 0x1D5, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xB, 0x183, 3, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xB, 0x2C, -1, 0
L0224:
    flag_goto_47           L0348, 0x51D, 1
    flag_goto_47           L0348, 0x51F, 0
    actor_spawn_53         0x71, 0, 9, 0x184, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x72, 0, 0xA, 0x1D5, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xB, 0x183, 3, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xB, 0x2C, -1, 0
    actor_spawn_53         0x77, 0, 0xC, 0x231, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 0xD, 0x23A, 3, 0, 7, 2, 0, 0, 0
L0348:
    flag_goto_47           L046C, 0x51F, 1
    flag_goto_47           L046C, 0x520, 0
    actor_spawn_53         0x71, 0, 9, 0x184, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x72, 0, 0xA, 0x1D5, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xB, 0x183, 3, 0, 0xC, 2, 0, 0, 0
    actor_set_frame_79     0xB, 0x2C, -1, 0
    actor_spawn_53         0x77, 0, 0xC, 0x231, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 0xD, 0x23A, 3, 0, 7, 2, 0, 0, 0
L046C:
    flag_goto_47           L04BC, 0x51B, 1
    flag_goto_47           L04BC, 0x51D, 0
    actor_spawn_53         0x6B, L3D80, 0x12, 0x231, 1, 1, 7, 2, 0, 0, 0
L04BC:
    flag_goto_47           L050C, 0x51B, 1
    flag_goto_47           L050C, 0x51D, 0
    actor_spawn_53         0x6D, L3EA4, 0x13, 0x23A, 5, 1, 7, 2, 0, 0, 0
L050C:
    flag_goto_47           L054C, 0x520, 1
    actor_spawn_53         0x72, L3FC8, 0x16, 0x23A, 3, 1, 7, 2, 0, 0, 0
L054C:
    flag_goto_47           L058C, 0x520, 1
    actor_spawn_53         0x71, L4500, 0x17, 0x231, 3, 1, 7, 2, 0, 0, 0
L058C:
    ret_7
L0590:
    op52                   0, L4A38, 1, 0
    op52                   1, L170C, 1, 0
    op52                   2, L0D64, 1, 0
    op52                   4, L05E4, 1, 0
    ret_7
L05E4:
    flag_goto_47           L0620, 0x451, 1
    flag_goto_47           L0620, 0x517, 1
    flag_goto_47           L0620, 0x518, 0
    set_handler_55         L0624
    run_handler_56
L0620:
    exit_0
L0624:
    flag_set_45            0x518
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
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
    actor_spawn_53         0x64, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x38, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B3
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0x1E
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0x1E
    actor_set_frame_79     8, 0x38, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    op81                   9, 3, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B5
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x152, 0x151, 0x153, -1
    op103                  0x26
    op104                  0x1B
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0AC0, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x518
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0AC0:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x519
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B6
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B7
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B8
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L0D2C
    sound_play_43          0x65
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xBD, 0x65, 0
    ret_7
L0D2C:
    obj_create_59          0, 0x9E1, 0, 0x170, 0x228, 0xF, 0, 0x78, 2, 0
    wait_frames_11         0x5A
    exit_0
L0D64:
    flag_goto_47           L0DA0, 0x451, 1
    flag_goto_47           L0DA0, 0x519, 1
    flag_goto_47           L0DA0, 0x51A, 0
    set_handler_55         L0DA4
    run_handler_56
L0DA0:
    exit_0
L0DA4:
    flag_set_45            0x51A
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0xA, 3, 5, 0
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
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x69, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x6B, 0x2000, 0
    actor_place_77         0xA, -1, 0x6D, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4B9
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4BA
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x39, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4BB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  0x155, 0x154, -1, 0x156, -1
    op103                  0x26
    op104                  0x1B
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1204, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x51A
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1204:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x51B
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4BC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x39, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4BD
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4BE
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0x1E
    actor_set_frame_79     8, 0x39, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4BF
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
L1418:
    msg_setup_110          1, 0, 1, 0x4C1, 0x4C2, 0x4C1, 0x4C0
    if_var_goto_21         L1450, 0, 0
    branch2_2              L14B4
L1450:
    if_var_goto_21         L14AC, 0, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4C3
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L14AC:
    jump_1                 L1418
L14B4:
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4C4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    op81                   9, 1, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4C5
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4C6
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xBD, 0x69, 0
    ret_7
L170C:
    flag_goto_47           L17A0, 0x451, 1
    flag_goto_47           L1748, 0x51B, 1
    flag_goto_47           L1748, 0x51C, 0
    set_handler_55         L17A4
    run_handler_56
L1748:
    flag_goto_47           L1774, 0x51D, 1
    flag_goto_47           L1774, 0x51F, 0
    set_handler_55         L25E0
    run_handler_56
L1774:
    flag_goto_47           L17A0, 0x51F, 1
    flag_goto_47           L17A0, 0x520, 0
    set_handler_55         L2B1C
    run_handler_56
L17A0:
    exit_0
L17A4:
    flag_set_45            0x51C
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    op83                   0x12, 0
    op83                   0x13, 0
    actor_set_pose_114     0xA, 3, 3, 0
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
    actor_place_77         0, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x6E, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4C7
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4C8
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1D5, 0x4C9
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4CA
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4CB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4CC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  0x159, -1, 0x157, -1, 0x158
    op103                  0x27
    op104                  0x1B
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1D08, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x51C
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1D08:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x51D
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4CD
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0x3C
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 3, 7, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4CE
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4CF
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_spawn_53         0x73, 0, 0xC, 0x231, 7, 0, 7, 2, 0, 0, 0
    textbox_open_90        0, 9, 0
    say_93                 0xC, 0x231, 0x4D0
    textbox_close_92
    op81                   8, 0, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    actor_set_pose_114     8, 1, 3, 0
    camera_look_at_74      0xC, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xC, 0
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x74, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x75, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_spawn_53         0x76, 0, 0xD, 0x23A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_place_77         0xD, -1, 0x78, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4D1
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4D2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4D3
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4D4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4D5
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4D6
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4D7
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4D8
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4D9
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4DA
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_place_77         0xC, -1, 0x77, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x75, 0x1000, 0
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xBD, 0x75, 0
    ret_7
L25E0:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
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
    actor_place_77         0, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x6E, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_set_72          0xB2, 0x52, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4DB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0x1E
    actor_set_frame_79     8, 0x39, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4DC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4DD
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4DE
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4DF
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4E0
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4E1
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x75, 0x1000, 0
    wait_frames_11         0x1E
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xBD, 0x75, 0
    ret_7
L2B1C:
    flag_set_45            0x520
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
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
    actor_place_77         0, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x6E, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    op81                   0xC, 4, 0
    op81                   0xD, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xC, 0
    op82                   0xD, 0
    camera_set_72          0xB2, 0x52, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4EB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4EC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         0xC, -1, 0x7A, 0x1000, 0
    actor_place_77         0xD, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4ED
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_place_77         8, -1, 0x7C, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L3D44
    wait_frames_11         0x14
    actor_place_77         8, -1, 0x79, 0x1000, 0
    actor_set_frame_79     8, 0x10, -1, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    op41                   -1
    wait_frames_11         0xB4
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4EE
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4EF
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0x3C
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4F0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0x3C
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    op81                   9, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    op81                   0xC, 0, 0
    op81                   0xD, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xC, 0
    op82                   0xD, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xB, 0x2D, -1, 0
    wait_frames_11         0x3C
    actor_set_frame_79     0xB, 0x2E, -1, 0
    op80                   0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    wait_frames_11         0xF
    op41                   0x2F
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4F1
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0, -1, 0
    actor_set_frame_79     9, 0, -1, 0
    actor_set_frame_79     0xA, 0, -1, 0
    actor_set_frame_79     0xC, 0, -1, 0
    actor_set_frame_79     0xD, 0, -1, 0
    wait_frames_11         0x78
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    op81                   0xB, 6, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4F2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x4F3
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4F4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op95                   0x3C
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x4F5
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    op81                   8, 4, 0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0x3C
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4F6
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x4F7
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    op95                   -1
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4F8
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4F9
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x4FA
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4FB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_set_pose_114     0xD, 3, 5, 0
    wait_frames_11         0xF
    op81                   8, 6, 0
    op81                   0xA, 6, 0
    op81                   0xC, 6, 0
    op81                   0xD, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    op82                   0xC, 0
    op82                   0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4FC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    op81                   0xA, 2, 0
    op81                   0xC, 2, 0
    op81                   0xD, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    op82                   0xC, 0
    op82                   0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4FD
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1D5, 0x4FE
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4FF
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x2C, -1, 0
    wait_frames_11         0x3C
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x500
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x501
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x502
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x503
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x504
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                9, 0x73, 0
    ret_7
L3D44:
    obj_create_128         0, 0x9E7, 0, 0x70, 0xD, 0, 0x46, 2, 0
    sound_play_43          0x80
    wait_frames_11         0x5A
    exit_0
L3D80:
    flag_goto_47           L3DAC, 0x451, 1
    flag_goto_47           L3DAC, 0xAF6, 0
    set_handler_55         L3DDC
    run_handler_56
L3DAC:
    flag_goto_47           L3DD8, 0x451, 1
    flag_goto_47           L3DD8, 0xAF6, 1
    set_handler_55         L3E44
    run_handler_56
L3DD8:
    exit_0
L3DDC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x231, 0xE20
    textbox_close_92
    flag_set_45            0xAF6
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L3E44:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x231, 0xE21
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L3EA4:
    flag_goto_47           L3ED0, 0x451, 1
    flag_goto_47           L3ED0, 0xAF7, 0
    set_handler_55         L3F00
    run_handler_56
L3ED0:
    flag_goto_47           L3EFC, 0x451, 1
    flag_goto_47           L3EFC, 0xAF7, 1
    set_handler_55         L3F68
    run_handler_56
L3EFC:
    exit_0
L3F00:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x23A, 0xE22
    textbox_close_92
    flag_set_45            0xAF7
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3F68:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x23A, 0xE23
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3FC8:
    flag_goto_47           L3FF4, 0x451, 1
    flag_goto_47           L3FF4, 0x461, 0
    set_handler_55         L4198
    run_handler_56
L3FF4:
    flag_goto_47           L4030, 0x451, 1
    flag_goto_47           L4030, 0x461, 1
    flag_goto_47           L4030, 0x462, 0
    set_handler_55         L41F8
    run_handler_56
L4030:
    flag_goto_47           L406C, 0x451, 1
    flag_goto_47           L406C, 0x462, 1
    flag_goto_47           L406C, 0x463, 0
    set_handler_55         L4258
    run_handler_56
L406C:
    flag_goto_47           L40A8, 0x451, 1
    flag_goto_47           L40A8, 0x463, 1
    flag_goto_47           L40A8, 0x464, 0
    set_handler_55         L42B8
    run_handler_56
L40A8:
    flag_goto_47           L40D4, 0x451, 1
    flag_goto_47           L40D4, 0x464, 1
    set_handler_55         L4318
    run_handler_56
L40D4:
    flag_goto_47           L40F0, 0x452, 1
    set_handler_55         L4378
    run_handler_56
L40F0:
    flag_goto_47           L412C, 0x453, 1
    flag_goto_47           L412C, 0x465, 0
    flag_goto_47           L412C, 0xB58, 0
    set_handler_55         L43D8
    run_handler_56
L412C:
    flag_goto_47           L4168, 0x453, 1
    flag_goto_47           L4168, 0x465, 0
    flag_goto_47           L4168, 0xB58, 1
    set_handler_55         L4440
    run_handler_56
L4168:
    flag_goto_47           L4194, 0x453, 1
    flag_goto_47           L4194, 0x465, 1
    set_handler_55         L44A0
    run_handler_56
L4194:
    exit_0
L4198:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xE24
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L41F8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xE25
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4258:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xE26
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L42B8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xE27
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4318:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xE28
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4378:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xEC7
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L43D8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xFB5
    textbox_close_92
    flag_set_45            0xB58
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4440:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xFB6
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L44A0:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xFB7
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4500:
    flag_goto_47           L452C, 0x451, 1
    flag_goto_47           L452C, 0x461, 0
    set_handler_55         L46D0
    run_handler_56
L452C:
    flag_goto_47           L4568, 0x451, 1
    flag_goto_47           L4568, 0x461, 1
    flag_goto_47           L4568, 0x462, 0
    set_handler_55         L4730
    run_handler_56
L4568:
    flag_goto_47           L45A4, 0x451, 1
    flag_goto_47           L45A4, 0x462, 1
    flag_goto_47           L45A4, 0x463, 0
    set_handler_55         L4790
    run_handler_56
L45A4:
    flag_goto_47           L45E0, 0x451, 1
    flag_goto_47           L45E0, 0x463, 1
    flag_goto_47           L45E0, 0x464, 0
    set_handler_55         L47F0
    run_handler_56
L45E0:
    flag_goto_47           L460C, 0x451, 1
    flag_goto_47           L460C, 0x464, 1
    set_handler_55         L4850
    run_handler_56
L460C:
    flag_goto_47           L4628, 0x452, 1
    set_handler_55         L48B0
    run_handler_56
L4628:
    flag_goto_47           L4664, 0x453, 1
    flag_goto_47           L4664, 0x465, 0
    flag_goto_47           L4664, 0xB59, 0
    set_handler_55         L4910
    run_handler_56
L4664:
    flag_goto_47           L46A0, 0x453, 1
    flag_goto_47           L46A0, 0x465, 0
    flag_goto_47           L46A0, 0xB59, 1
    set_handler_55         L4978
    run_handler_56
L46A0:
    flag_goto_47           L46CC, 0x453, 1
    flag_goto_47           L46CC, 0x465, 1
    set_handler_55         L49D8
    run_handler_56
L46CC:
    exit_0
L46D0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xE29
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4730:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xE2A
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4790:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xE2B
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L47F0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xE2C
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4850:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xE2D
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L48B0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xEC8
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4910:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xFB8
    textbox_close_92
    flag_set_45            0xB59
    actor_set_pose_114     0x17, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4978:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xFB9
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L49D8:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xFBA
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4A38:
    set_handler_55         L4A44
    exit_0
L4A44:
    call_6                 L4CB4
    obj_destroy_51         0
    warp_70                0xBF, 1, 0
L4A64:
    op158
    op153                  0, 0
    op176
    op57
L4A7C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L4B1C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L4AFC, 0, 0
    op175                  1
    branch5_5              L4B04
L4AFC:
    op175                  0
L4B04:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L4B1C:
    wait_frames_11         0
    jump_1                 L4A7C
L4B2C:
    set_handler_55         L4B38
    exit_0
L4B38:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L4B7C, 0x77, 1
    goto_10                L4B8C
L4B7C:
    op57
    set_handler_55         0
    ret_7
L4B8C:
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
    spawn_slot_22          0, L7B80
    wait_frames_11         0x5A
    op26                   0
    call_6                 L4CB4
    flag_goto_47           L4C8C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L4C8C:
    flag_goto_47           L4CB4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L4CB4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L4CD0:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L4D04:
    set_handler_55         L4D10
    exit_0
L4D10:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L52A0, 0x65, 1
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
    flag_goto_47           L51D8, 0x577, 1
    flag_goto_47           L51D8, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L51D8:
    flag_goto_47           L5278, 0x453, 0
    flag_goto_47           L5210, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L5210:
    flag_goto_47           L5238, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L5238:
    flag_goto_47           L5260, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L5260:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L5278:
    flag_goto_47           L52A0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L52A0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L52C4:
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
    if_var_goto_21         L53B0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L53B0:
    if_var_goto_21         L53EC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L53EC:
    if_var_goto_21         L54E4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L6508
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L6010
L54E4:
    set_handler_55         0
    ret_7
L54F0:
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
    if_var_goto_21         L55DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L55DC:
    if_var_goto_21         L57AC, 0x5000, -1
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
    spawn_slot_22          0, L6548
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L577C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5754, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5754:
    flag_goto_47           L577C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L577C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L6010
L57AC:
    set_handler_55         0
    ret_7
L57B8:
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
    if_var_goto_21         L58A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L58A4:
    if_var_goto_21         L5A74, 0x5000, -1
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
    spawn_slot_22          0, L6588
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5A44, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5A1C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5A1C:
    flag_goto_47           L5A44, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5A44:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L6010
L5A74:
    set_handler_55         0
    ret_7
L5A80:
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
    if_var_goto_21         L5B6C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5B6C:
    if_var_goto_21         L5D3C, 0x5000, -1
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
    spawn_slot_22          0, L65C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5D0C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5CE4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5CE4:
    flag_goto_47           L5D0C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5D0C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L6010
L5D3C:
    set_handler_55         0
    ret_7
L5D48:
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
    if_var_goto_21         L5E34, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5E34:
    if_var_goto_21         L6004, 0x5000, -1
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
    spawn_slot_22          0, L65C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5FD4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5FAC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5FAC:
    flag_goto_47           L5FD4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5FD4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L6010
L6004:
    set_handler_55         0
    ret_7
L6010:
    op19                   1, 0
    op97
    if_var_goto_21         L6048, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L6048:
    if_var_goto_21         L6070, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L6070:
    op153                  0, 0
    if_var_goto_21         L60BC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L60BC:
    if_var_goto_21         L611C, 1, 0
    flag_goto_47           L60F4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L60F4:
    flag_goto_47           L611C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L611C:
    if_var_goto_21         L6144, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L6144:
    if_var_goto_21         L616C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L616C:
    if_var_goto_21         L6194, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L6194:
    if_var_goto_21         L61BC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L61BC:
    if_var_goto_21         L61E4, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L61E4:
    if_var_goto_21         L620C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L620C:
    if_var_goto_21         L6234, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L6234:
    if_var_goto_21         L625C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L625C:
    if_var_goto_21         L6284, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L6284:
    if_var_goto_21         L62AC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L62AC:
    if_var_goto_21         L62D4, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L62D4:
    if_var_goto_21         L62FC, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L62FC:
    if_var_goto_21         L6324, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L6324:
    if_var_goto_21         L634C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L634C:
    if_var_goto_21         L6374, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L6374:
    if_var_goto_21         L639C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L639C:
    if_var_goto_21         L63C4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L63C4:
    if_var_goto_21         L63EC, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L63EC:
    if_var_goto_21         L6414, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L6414:
    if_var_goto_21         L643C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L643C:
    if_var_goto_21         L6464, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L6464:
    if_var_goto_21         L648C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L648C:
    if_var_goto_21         L64B4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L64B4:
    if_var_goto_21         L64DC, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L64DC:
    if_var_goto_21         L6504, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L6504:
    ret_7
L6508:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6548:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6588:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L65C8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6608:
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
L66E0:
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
L67B8:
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
L6890:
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
L6968:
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
L6A40:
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
L6B18:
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
L6BF0:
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
L6CC8:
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
L6DA0:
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
L6E78:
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
L6F50:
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
L7028:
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
L71BC:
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
L7350:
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
    spawn_slot_22          0, L744C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L744C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L7488:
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
    spawn_slot_22          0, L7584
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L7584:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L75C0:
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
    spawn_slot_22          0, L7828
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L7828:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L7864:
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
    spawn_slot_22          0, L7ACC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L7ACC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L7B08:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L7B44:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L7B80:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L7BD0:
    exit_0
.data
; data tables
    .word 0x108007C, 0x7B00A4, 0xB00140, 0x120007A, 0x7900C0, 0xAC0118, 0x1580078, 0x7700BC
    .word 0xCC0138, 0x1480076, 0x7500C4, 0xE00180, 0x1A00074, 0x730100, 0x11801D0, 0x1280072
    .word 0x7100A4, 0xB40108, 0x1000070, 0x6F00A0, 0xB80130, 0x160006E, 0x6D00D0, 0x1340228
    .word 0x210006C, 0x6B0128, 0x1460208, 0x1F0006A, 0x690138, 0x1480230, 0x2400068, 0x670150
    .word 0x2280170, 0x1800066, 0x650220, 0x2340158, 0x1300064, 0x248, 0x2B00060, 0xFFFF
    .word 0x2B80030, 0x2C80050, 0x2D80030, 0x2C80010, 0x1500001, 0x17000D8, 0x18000C8, 0x16000D0
    .word 0x200E0, 0x1580230, 0x1480250, 0x1500260, 0x1600240, 0x1F00003, 0x1E001F8, 0x1C00200
    .word 0x1D001F0, 0x401E8, 0x2500140, 0x2580130, 0x2480110, 0x2400120, 0xB00005, 0xA00298
    .word 0x8002A0, 0x900290, 0xFFFF0288
