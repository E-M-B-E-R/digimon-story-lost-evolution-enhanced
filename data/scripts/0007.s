; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x59D0, 0x5A5C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xB, 0, 0
    flag_goto_47           L0058, 0x493, 1
    op41                   8
L0058:
    flag_goto_47           L0090, 0x453, 1
    flag_goto_47           L0090, 0x543, 1
    flag_goto_47           L0090, 0x544, 0
    op41                   -1
L0090:
    op69                   L2928
    flag_goto_47           L00C0, 0x493, 0
    flag_goto_47           L00C0, 0x44E, 1
    call_6                 L0338
L00C0:
    flag_goto_47           L0120, 0x453, 1
    flag_goto_47           L00F8, 0x541, 1
    flag_goto_47           L00F8, 0x542, 0
    call_6                 L08FC
L00F8:
    flag_goto_47           L0120, 0x543, 1
    flag_goto_47           L0120, 0x544, 0
    call_6                 L0D00
L0120:
    flag_goto_47           L0138, 0x68, 1
    call_6                 L0F40
L0138:
    flag_goto_47           L0150, 0x77, 1
    call_6                 L1588
L0150:
    call_6                 L02E4
    call_6                 L0180
    op54                   4, 0, 0
    call_6                 L2ACC
    goto_10                L2860
L0180:
    flag_goto_47           L01C0, 0x493, 1
    actor_spawn_53         0x65, L2064, 0x12, 0x1A2, 3, 1, 7, 2, 0, 0, 0
L01C0:
    flag_goto_47           L0210, 0x44E, 1
    flag_goto_47           L0210, 0x493, 1
    actor_spawn_53         0x6D, L59CC, 0x16, 0x268, 1, 1, 7, 2, 0, 0, 0
L0210:
    flag_goto_47           L0260, 0x44E, 1
    flag_goto_47           L0260, 0x493, 1
    actor_spawn_53         0x6B, L2354, 0x15, 0x1A4, 5, 1, 7, 2, 0, 0, 0
L0260:
    flag_goto_47           L02A0, 0x521, 1
    actor_spawn_53         0x6F, L2478, 0x13, 0x183, 1, 1, 7, 2, 0, 0, 0
L02A0:
    flag_goto_47           L02E0, 0x521, 1
    actor_spawn_53         0x70, L2640, 0x14, 0x184, 5, 1, 7, 2, 0, 0, 0
L02E0:
    ret_7
L02E4:
    op52                   0, L1BD0, 3, 0
    op52                   1, L2808, 1, 0
    op52                   2, L2834, 1, 0
    op52                   3, L1234, 3, 0
    ret_7
L0338:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x1A2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_spawn_53         0x66, 0, 0xA, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xA, 0x18, -1, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_spawn_53         0x6B, 0, 0xB, 0x1A4, 5, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xB, 0x16, -1, 0
    actor_set_pose_114     0xB, 3, 5, 0
    flag_set_45            0x493
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op19                   0, 0
    spawn_slot_22          0, L18F8
    sound_play_43          0x5A
    sound_wait_44          0x5A
    wait_frames_11         0x1E
    op41                   8
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op19                   0, 1
    wait_frames_11         0x78
    op26                   0
    actor_set_frame_79     8, 0x2F, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x195, 0xC6
    textbox_close_92
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x1A2, 0xC7
    textbox_close_92
    actor_set_pose_114     9, 3, 3, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         0xA, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x195, 0xC8
    textbox_close_92
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x195, 0xC9
    textbox_close_92
    actor_set_pose_114     0xA, 3, 1, 0
    op138
    actor_place_77         0xA, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    op83                   0xA, 0
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_frames_11         0xD2
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                6, 0x6E, 0
    ret_7
L08FC:
    op88                   3, 0x1F
    op58
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x6D, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x1A2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0x542
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_frames_11         0xF
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 3, 7, 0
    camera_set_72          0xC2, 0x96, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A2, 0x6AC
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A2, 0x6AD
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    wait_frames_11         0x64
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A2, 0x6AE
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_frames_11         0xD2
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                6, 0x8C, 0
    ret_7
L0D00:
    op88                   3, 0x1F
    op58
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6F, 0, 9, 0x183, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xA, 0x184, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 0xB, 0x1A2, 3, 1, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, -1, 0
    flag_set_45            0x544
    flag_set_45            0x16B
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op19                   0, 0
    spawn_slot_22          0, L18F8
    sound_play_43          0x5A
    sound_wait_44          0x5A
    wait_frames_11         5
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op19                   0, 1
    op41                   8
    wait_frames_11         0x78
    op26                   0
    op138
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                7, 0, 0
    ret_7
L0F40:
    op88                   3, 0x1F
    op41                   -1
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x1A2, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 1, 0
    flag_goto_47           L1068, 0x521, 1
    actor_spawn_53         0x6F, 0, 0xA, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xB, 0x184, 5, 0, 7, 2, 0, 0, 0
L1068:
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op19                   0, 0
    spawn_slot_22          0, L18F8
    sound_play_43          0x5A
    sound_wait_44          0x5A
    wait_frames_11         5
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op41                   8
    op19                   0, 1
    wait_frames_11         0x78
    op26                   0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x1A2, 0x709
    textbox_close_92
    actor_set_pose_114     9, 3, 1, 0
    op138
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    flag_clear_46          0x68
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
    ret_7
L1234:
    op115                  L1254, 0, 7, 0
    set_handler_55         L1258
    run_handler_56
L1254:
    exit_0
L1258:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    msg_setup_110          1, 1, 1, 0x70B, 0x70C, 0x70B, 0x70A
    if_var_goto_21         L1518, 1, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    op132                  0, 0, 0x17B, 4, 0, 7, 2
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x34, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op41                   -1
    op19                   0, 0
    spawn_slot_22          0, L18F8
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0x5A
    sound_play_43          0x5A
    sound_wait_44          0x5A
    wait_frames_11         5
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op19                   0, 1
    op41                   8
    wait_frames_11         0x64
    op26                   0
    wait_frames_11         0xF
    textbox_open_90        0, 0xC, 1, 0, 0x12
    op138
    say_93                 0, 0, 0x70D
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
L1518:
    if_var_goto_21         L155C, 1, 1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
L155C:
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L1588:
    op88                   3, 0x1F
    actor_spawn_53         0x68, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x1A2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_spawn_53         0x6F, 0, 0xA, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xB, 0x184, 5, 0, 7, 2, 0, 0, 0
    op58
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   9, 0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    actor_place_77         9, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x85, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A2, 0x7D9
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    flag_clear_46          0x77
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                7, 0x68, 0
    ret_7
L18F8:
    draw_68                0, 1, 0x12, 0xF
L190C:
    op29                   0, 0
    if_var_goto_21         L1928, 0, 0
L1928:
    if_var_goto_21         L1BBC, 0, 1
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 2, 0, 0xB
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 4, 0, 0xA
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 6, 0, 9
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 8, 0, 8
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0xA, 0, 7
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0xC, 0, 6
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0xE, 0, 5
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x10, 0, 4
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x12, 0, 3
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x14, 0, 2
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x16, 0, 1
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x18, 0, 0
    wait_frames_11         4
    draw_68                0, 1, -1, 0
L1BBC:
    wait_frames_11         0
    jump_1                 L190C
L1BCC:
    exit_0
L1BD0:
    op115                  L1C1C, 0, 0xC1, 0
    flag_goto_47           L1C00, 0x4C8, 1
    set_handler_55         L1C20
    run_handler_56
L1C00:
    flag_goto_47           L1C1C, 0x4C8, 0
    set_handler_55         L1E8C
    run_handler_56
L1C1C:
    exit_0
L1C20:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    msg_setup_110          1, 0, 1, 0x790, 0x791, 0x790, 0x78F
    if_var_goto_21         L1DA0, 0, 0
    op132                  0, 0, 0x17B, 7, 0, 7, 2
    actor_set_frame_79     0, 0x2B, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    op153                  3, 0
    spawn_task_140
    op41                   8
    op153                  0, 0
L1DA0:
    if_var_goto_21         L1E0C, 0, 1
    op132                  0, 0, 0x17B, 7, 0, 7, 2
    actor_set_frame_79     0, 0x39, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
L1E0C:
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L1E8C:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x792
    textbox_close_92
    op132                  0, 0, 0x17B, 7, 0, 7, 2
    actor_set_frame_79     0, 0x39, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L2064:
    flag_goto_47           L2090, 0x44E, 1
    flag_goto_47           L2090, 0xAA5, 0
    set_handler_55         L2164
    run_handler_56
L2090:
    flag_goto_47           L20BC, 0x44E, 1
    flag_goto_47           L20BC, 0xAA5, 1
    set_handler_55         L21CC
    run_handler_56
L20BC:
    flag_goto_47           L20F8, 0x453, 1
    flag_goto_47           L20F8, 0x465, 0
    flag_goto_47           L20F8, 0xB1B, 0
    set_handler_55         L222C
    run_handler_56
L20F8:
    flag_goto_47           L2134, 0x453, 1
    flag_goto_47           L2134, 0x465, 0
    flag_goto_47           L2134, 0xB1B, 1
    set_handler_55         L2294
    run_handler_56
L2134:
    flag_goto_47           L2160, 0x453, 1
    flag_goto_47           L2160, 0x465, 1
    set_handler_55         L22F4
    run_handler_56
L2160:
    exit_0
L2164:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBC5
    textbox_close_92
    flag_set_45            0xAA5
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L21CC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBC6
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L222C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xED8
    textbox_close_92
    flag_set_45            0xB1B
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2294:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xED9
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L22F4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xEDA
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2354:
    flag_goto_47           L2380, 0x44E, 1
    flag_goto_47           L2380, 0xAA6, 0
    set_handler_55         L23B0
    run_handler_56
L2380:
    flag_goto_47           L23AC, 0x44E, 1
    flag_goto_47           L23AC, 0xAA6, 1
    set_handler_55         L2418
    run_handler_56
L23AC:
    exit_0
L23B0:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1A4, 0xBC7
    textbox_close_92
    flag_set_45            0xAA6
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2418:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1A4, 0xBC8
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2478:
    flag_goto_47           L24B4, 0x453, 1
    flag_goto_47           L24B4, 0x546, 0
    flag_goto_47           L24B4, 0x465, 0
    set_handler_55         L2520
    run_handler_56
L24B4:
    flag_goto_47           L24F0, 0x453, 1
    flag_goto_47           L24F0, 0x546, 1
    flag_goto_47           L24F0, 0x465, 0
    set_handler_55         L2580
    run_handler_56
L24F0:
    flag_goto_47           L251C, 0x453, 1
    flag_goto_47           L251C, 0x465, 1
    set_handler_55         L25E0
    run_handler_56
L251C:
    exit_0
L2520:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xEDB
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L2580:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xEDC
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L25E0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xEDD
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L2640:
    flag_goto_47           L267C, 0x453, 1
    flag_goto_47           L267C, 0x546, 0
    flag_goto_47           L267C, 0x465, 0
    set_handler_55         L26E8
    run_handler_56
L267C:
    flag_goto_47           L26B8, 0x453, 1
    flag_goto_47           L26B8, 0x546, 1
    flag_goto_47           L26B8, 0x465, 0
    set_handler_55         L2748
    run_handler_56
L26B8:
    flag_goto_47           L26E4, 0x453, 1
    flag_goto_47           L26E4, 0x465, 1
    set_handler_55         L27A8
    run_handler_56
L26E4:
    exit_0
L26E8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xEDE
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2748:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xEDF
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L27A8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xEE0
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2808:
    set_handler_55         L2814
    exit_0
L2814:
    call_6                 L2AB0
    obj_destroy_51         0
    warp_70                6, 0, 0
L2834:
    set_handler_55         L2840
    exit_0
L2840:
    call_6                 L2AB0
    obj_destroy_51         0
    warp_70                0xC, 0, 0
L2860:
    op158
    op153                  0, 0
    op176
    op57
L2878:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L2918, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L28F8, 0, 0
    op175                  1
    branch5_5              L2900
L28F8:
    op175                  0
L2900:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L2918:
    wait_frames_11         0
    jump_1                 L2878
L2928:
    set_handler_55         L2934
    exit_0
L2934:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L2978, 0x77, 1
    goto_10                L2988
L2978:
    op57
    set_handler_55         0
    ret_7
L2988:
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
    spawn_slot_22          0, L597C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L2AB0
    flag_goto_47           L2A88, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L2A88:
    flag_goto_47           L2AB0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L2AB0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2ACC:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2B00:
    set_handler_55         L2B0C
    exit_0
L2B0C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L309C, 0x65, 1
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
    flag_goto_47           L2FD4, 0x577, 1
    flag_goto_47           L2FD4, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L2FD4:
    flag_goto_47           L3074, 0x453, 0
    flag_goto_47           L300C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L300C:
    flag_goto_47           L3034, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3034:
    flag_goto_47           L305C, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L305C:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L3074:
    flag_goto_47           L309C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L309C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L30C0:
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
    if_var_goto_21         L31AC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L31AC:
    if_var_goto_21         L31E8, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L31E8:
    if_var_goto_21         L32E0, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4304
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L3E0C
L32E0:
    set_handler_55         0
    ret_7
L32EC:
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
    if_var_goto_21         L33D8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L33D8:
    if_var_goto_21         L35A8, 0x5000, -1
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
    spawn_slot_22          0, L4344
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3578, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3550, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3550:
    flag_goto_47           L3578, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3578:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3E0C
L35A8:
    set_handler_55         0
    ret_7
L35B4:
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
    if_var_goto_21         L36A0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L36A0:
    if_var_goto_21         L3870, 0x5000, -1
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
    spawn_slot_22          0, L4384
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3840, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3818, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3818:
    flag_goto_47           L3840, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3840:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3E0C
L3870:
    set_handler_55         0
    ret_7
L387C:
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
    if_var_goto_21         L3968, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3968:
    if_var_goto_21         L3B38, 0x5000, -1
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
    spawn_slot_22          0, L43C4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3B08, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3AE0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3AE0:
    flag_goto_47           L3B08, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3B08:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3E0C
L3B38:
    set_handler_55         0
    ret_7
L3B44:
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
    if_var_goto_21         L3C30, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3C30:
    if_var_goto_21         L3E00, 0x5000, -1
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
    spawn_slot_22          0, L43C4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3DD0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3DA8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3DA8:
    flag_goto_47           L3DD0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3DD0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3E0C
L3E00:
    set_handler_55         0
    ret_7
L3E0C:
    op19                   1, 0
    op97
    if_var_goto_21         L3E44, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3E44:
    if_var_goto_21         L3E6C, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L3E6C:
    op153                  0, 0
    if_var_goto_21         L3EB8, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L3EB8:
    if_var_goto_21         L3F18, 1, 0
    flag_goto_47           L3EF0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3EF0:
    flag_goto_47           L3F18, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3F18:
    if_var_goto_21         L3F40, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3F40:
    if_var_goto_21         L3F68, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L3F68:
    if_var_goto_21         L3F90, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L3F90:
    if_var_goto_21         L3FB8, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L3FB8:
    if_var_goto_21         L3FE0, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L3FE0:
    if_var_goto_21         L4008, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L4008:
    if_var_goto_21         L4030, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L4030:
    if_var_goto_21         L4058, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L4058:
    if_var_goto_21         L4080, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L4080:
    if_var_goto_21         L40A8, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L40A8:
    if_var_goto_21         L40D0, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L40D0:
    if_var_goto_21         L40F8, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L40F8:
    if_var_goto_21         L4120, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L4120:
    if_var_goto_21         L4148, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L4148:
    if_var_goto_21         L4170, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L4170:
    if_var_goto_21         L4198, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L4198:
    if_var_goto_21         L41C0, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L41C0:
    if_var_goto_21         L41E8, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L41E8:
    if_var_goto_21         L4210, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L4210:
    if_var_goto_21         L4238, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L4238:
    if_var_goto_21         L4260, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L4260:
    if_var_goto_21         L4288, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L4288:
    if_var_goto_21         L42B0, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L42B0:
    if_var_goto_21         L42D8, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L42D8:
    if_var_goto_21         L4300, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L4300:
    ret_7
L4304:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4344:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4384:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L43C4:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4404:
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
L44DC:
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
L45B4:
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
L468C:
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
L4764:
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
L483C:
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
L4914:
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
L49EC:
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
L4AC4:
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
L4B9C:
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
L4C74:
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
L4D4C:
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
L4E24:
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
L4FB8:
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
L514C:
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
    spawn_slot_22          0, L5248
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5248:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5284:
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
    spawn_slot_22          0, L5380
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5380:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L53BC:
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
    spawn_slot_22          0, L5624
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5624:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L5660:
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
    spawn_slot_22          0, L58C8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L58C8:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L5904:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L5940:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L597C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L59CC:
    exit_0
.data
; data tables
    .word 0x1700085, 0x840108, 0xF80150, 0x1400083, 0x8200F0, 0xEC0138, 0x15000C9, 0xC800F8
    .word 0xEC0138, 0x2200071, 0x700160, 0xE00180, 0x168006F, 0x6E00EC, 0x1140148, 0x100006D
    .word 0x6C0150, 0xF401B8, 0x110006B, 0x6A0148, 0x1800260, 0x1800068, 0x690110, 0x1080190
    .word 0x1600067, 0x660120, 0x1100140, 0x1200065, 0x640100, 0xFC01A8, 0x1A00000, 0x100F8
    .word 0x1680230, 0x1100002, 0xFFFF0148, 0x1A00003, 0x1D000E0, 0x1C000F8, 0x1900100, 0xE8
    .word 0xF00120, 0xE00140, 0xE80150, 0xF80130, 0xE00002, 0x1000150, 0xE10160, 0xC00170
    .word 0x10160, 0x1700260, 0x1800280, 0x1900261, 0x1800240
    .byte 0xFF, 0xFF
