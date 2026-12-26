; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6A24, 0x6B4C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x18, 0, 0
    op41                   0x14
    op69                   L397C
    flag_goto_47           L0078, 0x492, 0
    flag_goto_47           L0078, 0x44E, 1
    call_6                 L05E8
L0078:
    flag_goto_47           L00A0, 0x453, 1
    flag_goto_47           L00A0, 0x486, 1
    call_6                 L17C0
L00A0:
    stage_trigger_99       -1, L3B54
    call_6                 L0580
    call_6                 L00DC
    op54                   4, 0, 0
    call_6                 L3B20
    goto_10                L38B4
L00DC:
    flag_goto_47           L0174, 0xB9C, 1
    flag_goto_47           L0174, 0xB9D, 0
    flag_goto_47           L0144, 0x97, 1
    actor_spawn_53         0x86, L2588, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    branch5_5              L0174
L0144:
    actor_spawn_53         0x86, L19B4, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L0174:
    flag_goto_47           L020C, 0xBA3, 1
    flag_goto_47           L020C, 0xBA4, 0
    flag_goto_47           L01DC, 0x97, 1
    actor_spawn_53         0x86, L2588, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    branch5_5              L020C
L01DC:
    actor_spawn_53         0x86, L19B4, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L020C:
    flag_goto_47           L02A4, 0xBAA, 1
    flag_goto_47           L02A4, 0xBAB, 0
    flag_goto_47           L0274, 0x97, 1
    actor_spawn_53         0x86, L2588, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    branch5_5              L02A4
L0274:
    actor_spawn_53         0x86, L19B4, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L02A4:
    flag_goto_47           L033C, 0xBB1, 1
    flag_goto_47           L033C, 0xBB2, 0
    flag_goto_47           L030C, 0x97, 1
    actor_spawn_53         0x86, L2588, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    branch5_5              L033C
L030C:
    actor_spawn_53         0x86, L19B4, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L033C:
    flag_goto_47           L038C, 0x44E, 1
    flag_goto_47           L038C, 0x494, 1
    actor_spawn_53         0x76, L315C, 0x12, 0x1AD, 5, 1, 7, 2, 0, 0, 0
L038C:
    flag_goto_47           L03DC, 0x44E, 1
    flag_goto_47           L03DC, 0x494, 1
    actor_spawn_53         0x74, L3280, 0x13, 0x1AE, 1, 1, 7, 2, 0, 0, 0
L03DC:
    flag_goto_47           L042C, 0x44E, 1
    flag_goto_47           L042C, 0x494, 1
    actor_spawn_53         0x77, L33A4, 0x14, 0x1AF, 5, 1, 7, 2, 0, 0, 0
L042C:
    flag_goto_47           L047C, 0x44E, 1
    flag_goto_47           L047C, 0x494, 1
    actor_spawn_53         0x73, L6A20, 0x15, 0x268, 1, 1, 7, 2, 0, 0, 0
L047C:
    flag_goto_47           L04BC, 0x5E1, 1
    actor_spawn_53         0x191, L6A20, 0x16, 0x1B4, 3, 1, 7, 2, 0, 0, 0
L04BC:
    flag_goto_47           L04FC, 0x679, 1
    actor_spawn_53         0x190, L34C8, 0x17, 0x1CB, 5, 1, 7, 2, 0, 0, 0
L04FC:
    flag_goto_47           L053C, 0x742, 1
    actor_spawn_53         0x192, L35DC, 0x18, 0x1D8, 7, 1, 7, 2, 0, 0, 0
L053C:
    flag_goto_47           L057C, 0x749, 1
    actor_spawn_53         0x193, L36F0, 0x19, 0x1F5, 3, 1, 7, 2, 0, 0, 0
L057C:
    ret_7
L0580:
    op52                   0, L3830, 1, 0
    op52                   1, L3804, 1, 0
    op52                   2, L385C, 1, 0
    op52                   3, L3888, 1, 0
    op52                   4, L1458, 1, 0
    ret_7
L05E8:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         1, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, 0, 0xD, 0x195, 3, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xD, 0x14, -1, 0
    flag_set_45            0x492
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_spawn_53         0x64, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x64, 0, 0xA, 0x182, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x64, 0, 0xB, 0x196, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_spawn_53         0x64, 0, 0xC, 0x1A1, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 5, 0
    actor_place_77         9, -1, 0x66, 0x1000, 0
    actor_place_77         0xA, -1, 0x65, 0x1000, 0
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    actor_place_77         0xC, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xC, 3, 5, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    camera_look_at_74      0xD, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xD, 0
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xD, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xD, 3, 3, 0
    actor_place_77         0xD, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xD, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0x1E
    actor_set_pose_114     0xD, 3, 1, 0
    wait_frames_11         0x1E
    op81                   0xD, 0, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_place_77         0xD, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 1, 0
    camera_set_72          0x182, 0x8E, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x195, 0xB8
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x196, 0xB9
    textbox_close_92
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x1A1, 0xBA
    textbox_close_92
    actor_set_pose_114     0xC, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x195, 0xBB
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    actor_place_77         0xB, -1, 0x6D, 0x1000, 0
    actor_place_77         0xC, -1, 0x6E, 0x1000, 0
    actor_place_77         0xD, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xB, 3, 1, 0
    actor_set_pose_114     0xC, 3, 1, 0
    wait_actor_idle_78     0xD, 0
    camera_set_72          0x190, 0x8C, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, 1, 0
    say_93                 0xB, 0x196, 0xBC
    textbox_close_92
    actor_set_pose_114     0xB, 3, 1, 0
    actor_set_frame_79     0xD, 0x2E, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x195, 0xBD
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0xBE
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, 3, 0
    say_93                 0xA, 0x182, 0xBF
    textbox_close_92
    actor_set_pose_114     0xA, 1, 3, 0
    op81                   9, 2, 0
    sound_play_43          0x6A
    op82                   9, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, 5, 0
    say_93                 0xA, 0x182, 0xC0
    textbox_close_92
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0xC1
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     0xC, 3, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x195, 0xC2
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0xC3
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     0xB, 3, 1, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x195, 0xC4
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xD, 3, 7, 0
    camera_set_72          0x40, 0x20, 0x2000, 0
    wait_camera_73         0
    actor_place_77         0xD, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x70, 0x6000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x71, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x195, 0xC5
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0xF
    op75                   0xD, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xD, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_place_77         9, -1, 0x64, 0x1000, 0
    actor_place_77         0xA, -1, 0x64, 0x1000, 0
    actor_place_77         0xB, -1, 0x65, 0x1000, 0
    actor_place_77         0xC, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    op75                   9, 0, -32, -32, 0, 0
    op75                   0xA, 0, -32, -32, 0, 0
    actor_place_77         0xB, -1, 0x64, 0x1000, 0
    actor_place_77         0xC, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    op75                   0xB, 0, -32, -32, 0, 0
    op75                   0xC, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    wait_frames_11         0x1E
    actor_place_77         8, -1, 0x69, 0x1000, 0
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
    op41                   -1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
    ret_7
L1458:
    flag_goto_47           L1484, 0x453, 1
    flag_goto_47           L1484, 0x486, 0
    set_handler_55         L1488
    run_handler_56
L1484:
    exit_0
L1488:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x16, 3, 3, 0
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
    actor_place_77         0, -1, 0x8C, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x1B4, 0x7E0
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    msg_setup_110          1, 0, 1, 0x7E2, 0x7E3, 0x7E2, 0x7E1
    if_var_goto_21         L16AC, 0, 0
    flag_set_45            0x486
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x1B4, 0x7E5
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                0x15E, 0, 0
L16AC:
    if_var_goto_21         L1708, 0, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x1B4, 0x7E4
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
L1708:
    actor_place_77         0, -1, 0x8D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    actor_set_pose_114     0x16, 1, 3, 0
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L17C0:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x8C, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x191, 0, 9, 0x1B4, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 3, 0
    flag_clear_46          0x486
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1B4, 0x7E6
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         8, -1, 0x8D, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x14, 0x8D, 0
    ret_7
L19B4:
    flag_goto_47           L19E0, 0xB9C, 1
    flag_goto_47           L19E0, 0xB9D, 0
    set_handler_55         L1AD8
    run_handler_56
L19E0:
    flag_goto_47           L19FC, 0xB9D, 1
    set_handler_55         L1D24
    run_handler_56
L19FC:
    flag_goto_47           L1A28, 0xBA3, 1
    flag_goto_47           L1A28, 0xBA4, 0
    set_handler_55         L1D84
    run_handler_56
L1A28:
    flag_goto_47           L1A44, 0xBA4, 1
    set_handler_55         L1FD0
    run_handler_56
L1A44:
    flag_goto_47           L1A70, 0xBAA, 1
    flag_goto_47           L1A70, 0xBAB, 0
    set_handler_55         L2030
    run_handler_56
L1A70:
    flag_goto_47           L1A8C, 0xBAB, 1
    set_handler_55         L227C
    run_handler_56
L1A8C:
    flag_goto_47           L1AB8, 0xBB1, 1
    flag_goto_47           L1AB8, 0xBB2, 0
    set_handler_55         L22DC
    run_handler_56
L1AB8:
    flag_goto_47           L1AD4, 0xBB2, 1
    set_handler_55         L2528
    run_handler_56
L1AD4:
    exit_0
L1AD8:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB1D
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L1B68, 0x4EA, 0
    op101                  0x180, -1, -1, 0x184, -1
L1B68:
    flag_goto_47           L1BA0, 0x4EA, 1
    flag_goto_47           L1BA0, 0x517, 0
    op101                  0x181, -1, -1, 0x185, -1
L1BA0:
    flag_goto_47           L1BD8, 0x517, 1
    flag_goto_47           L1BD8, 0x52A, 0
    op101                  0x182, -1, -1, 0x186, -1
L1BD8:
    flag_goto_47           L1C00, 0x52A, 1
    op101                  0x183, -1, -1, 0x187, -1
L1C00:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1C98, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L1C70, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1C70:
    flag_goto_47           L1C98, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1C98:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB1E
    textbox_close_92
    flag_set_45            0xB9D
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1D24:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB1F
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1D84:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB29
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L1E14, 0x4EA, 0
    op101                  -1, 0x18C, 0x188, 0x190, -1
L1E14:
    flag_goto_47           L1E4C, 0x4EA, 1
    flag_goto_47           L1E4C, 0x517, 0
    op101                  -1, 0x18D, 0x189, 0x191, -1
L1E4C:
    flag_goto_47           L1E84, 0x517, 1
    flag_goto_47           L1E84, 0x52A, 0
    op101                  -1, 0x18E, 0x18A, 0x192, -1
L1E84:
    flag_goto_47           L1EAC, 0x52A, 1
    op101                  -1, 0x18F, 0x18B, 0x193, -1
L1EAC:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1F44, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L1F1C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1F1C:
    flag_goto_47           L1F44, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1F44:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB2A
    textbox_close_92
    flag_set_45            0xBA4
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1FD0:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB2B
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2030:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB35
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L20C0, 0x4EA, 0
    op101                  0x198, -1, 0x194, -1, 0x19C
L20C0:
    flag_goto_47           L20F8, 0x4EA, 1
    flag_goto_47           L20F8, 0x517, 0
    op101                  0x199, -1, 0x195, -1, 0x19D
L20F8:
    flag_goto_47           L2130, 0x517, 1
    flag_goto_47           L2130, 0x52A, 0
    op101                  0x19A, -1, 0x196, -1, 0x19E
L2130:
    flag_goto_47           L2158, 0x52A, 1
    op101                  0x19B, -1, 0x197, -1, 0x19F
L2158:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L21F0, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L21C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L21C8:
    flag_goto_47           L21F0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L21F0:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB36
    textbox_close_92
    flag_set_45            0xBAB
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L227C:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB37
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L22DC:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB41
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L236C, 0x4EA, 0
    op101                  -1, 0x1A4, 0x1A0, -1, 0x1A8
L236C:
    flag_goto_47           L23A4, 0x4EA, 1
    flag_goto_47           L23A4, 0x517, 0
    op101                  -1, 0x1A5, 0x1A1, -1, 0x1A9
L23A4:
    flag_goto_47           L23DC, 0x517, 1
    flag_goto_47           L23DC, 0x52A, 0
    op101                  -1, 0x1A6, 0x1A2, -1, 0x1AA
L23DC:
    flag_goto_47           L2404, 0x52A, 1
    op101                  -1, 0x1A7, 0x1A3, -1, 0x1AB
L2404:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L249C, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L2474, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2474:
    flag_goto_47           L249C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L249C:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB42
    textbox_close_92
    flag_set_45            0xBB2
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2528:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB43
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2588:
    flag_goto_47           L25B4, 0xB9C, 1
    flag_goto_47           L25B4, 0xB9D, 0
    set_handler_55         L26AC
    run_handler_56
L25B4:
    flag_goto_47           L25D0, 0xB9D, 1
    set_handler_55         L28F8
    run_handler_56
L25D0:
    flag_goto_47           L25FC, 0xBA3, 1
    flag_goto_47           L25FC, 0xBA4, 0
    set_handler_55         L2958
    run_handler_56
L25FC:
    flag_goto_47           L2618, 0xBA4, 1
    set_handler_55         L2BA4
    run_handler_56
L2618:
    flag_goto_47           L2644, 0xBAA, 1
    flag_goto_47           L2644, 0xBAB, 0
    set_handler_55         L2C04
    run_handler_56
L2644:
    flag_goto_47           L2660, 0xBAB, 1
    set_handler_55         L2E50
    run_handler_56
L2660:
    flag_goto_47           L268C, 0xBB1, 1
    flag_goto_47           L268C, 0xBB2, 0
    set_handler_55         L2EB0
    run_handler_56
L268C:
    flag_goto_47           L26A8, 0xBB2, 1
    set_handler_55         L30FC
    run_handler_56
L26A8:
    exit_0
L26AC:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB20
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L273C, 0x4EA, 0
    op101                  0x180, -1, -1, 0x184, -1
L273C:
    flag_goto_47           L2774, 0x4EA, 1
    flag_goto_47           L2774, 0x517, 0
    op101                  0x181, -1, -1, 0x185, -1
L2774:
    flag_goto_47           L27AC, 0x517, 1
    flag_goto_47           L27AC, 0x52A, 0
    op101                  0x182, -1, -1, 0x186, -1
L27AC:
    flag_goto_47           L27D4, 0x52A, 1
    op101                  0x183, -1, -1, 0x187, -1
L27D4:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L286C, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L2844, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2844:
    flag_goto_47           L286C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L286C:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB21
    textbox_close_92
    flag_set_45            0xB9D
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L28F8:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB22
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2958:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB2C
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L29E8, 0x4EA, 0
    op101                  -1, 0x18C, 0x188, 0x190, -1
L29E8:
    flag_goto_47           L2A20, 0x4EA, 1
    flag_goto_47           L2A20, 0x517, 0
    op101                  -1, 0x18D, 0x189, 0x191, -1
L2A20:
    flag_goto_47           L2A58, 0x517, 1
    flag_goto_47           L2A58, 0x52A, 0
    op101                  -1, 0x18E, 0x18A, 0x192, -1
L2A58:
    flag_goto_47           L2A80, 0x52A, 1
    op101                  -1, 0x18F, 0x18B, 0x193, -1
L2A80:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L2B18, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L2AF0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2AF0:
    flag_goto_47           L2B18, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2B18:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB2D
    textbox_close_92
    flag_set_45            0xBA4
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2BA4:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB2E
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2C04:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB38
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L2C94, 0x4EA, 0
    op101                  0x198, -1, 0x194, -1, 0x19C
L2C94:
    flag_goto_47           L2CCC, 0x4EA, 1
    flag_goto_47           L2CCC, 0x517, 0
    op101                  0x199, -1, 0x195, -1, 0x19D
L2CCC:
    flag_goto_47           L2D04, 0x517, 1
    flag_goto_47           L2D04, 0x52A, 0
    op101                  0x19A, -1, 0x196, -1, 0x19E
L2D04:
    flag_goto_47           L2D2C, 0x52A, 1
    op101                  0x19B, -1, 0x197, -1, 0x19F
L2D2C:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L2DC4, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L2D9C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2D9C:
    flag_goto_47           L2DC4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2DC4:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB39
    textbox_close_92
    flag_set_45            0xBAB
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2E50:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB3A
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2EB0:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB44
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L2F40, 0x4EA, 0
    op101                  -1, 0x1A4, 0x1A0, -1, 0x1A8
L2F40:
    flag_goto_47           L2F78, 0x4EA, 1
    flag_goto_47           L2F78, 0x517, 0
    op101                  -1, 0x1A5, 0x1A1, -1, 0x1A9
L2F78:
    flag_goto_47           L2FB0, 0x517, 1
    flag_goto_47           L2FB0, 0x52A, 0
    op101                  -1, 0x1A6, 0x1A2, -1, 0x1AA
L2FB0:
    flag_goto_47           L2FD8, 0x52A, 1
    op101                  -1, 0x1A7, 0x1A3, -1, 0x1AB
L2FD8:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L3070, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L3048, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L3048:
    flag_goto_47           L3070, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3070:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB45
    textbox_close_92
    flag_set_45            0xBB2
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L30FC:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB46
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L315C:
    flag_goto_47           L3188, 0x44E, 1
    flag_goto_47           L3188, 0xAA8, 0
    set_handler_55         L31B8
    run_handler_56
L3188:
    flag_goto_47           L31B4, 0x44E, 1
    flag_goto_47           L31B4, 0xAA8, 1
    set_handler_55         L3220
    run_handler_56
L31B4:
    exit_0
L31B8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1AD, 0xBC9
    textbox_close_92
    flag_set_45            0xAA8
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3220:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1AD, 0xBCA
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3280:
    flag_goto_47           L32AC, 0x44E, 1
    flag_goto_47           L32AC, 0xAA9, 0
    set_handler_55         L32DC
    run_handler_56
L32AC:
    flag_goto_47           L32D8, 0x44E, 1
    flag_goto_47           L32D8, 0xAA9, 1
    set_handler_55         L3344
    run_handler_56
L32D8:
    exit_0
L32DC:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1AE, 0xBCB
    textbox_close_92
    flag_set_45            0xAA9
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L3344:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1AE, 0xBCC
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L33A4:
    flag_goto_47           L33D0, 0x44E, 1
    flag_goto_47           L33D0, 0xAAA, 0
    set_handler_55         L3400
    run_handler_56
L33D0:
    flag_goto_47           L33FC, 0x44E, 1
    flag_goto_47           L33FC, 0xAAA, 1
    set_handler_55         L3468
    run_handler_56
L33FC:
    exit_0
L3400:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1AF, 0xBCD
    textbox_close_92
    flag_set_45            0xAAA
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3468:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1AF, 0xBCE
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L34C8:
    flag_goto_47           L34E4, 0xB89, 0
    set_handler_55         L3514
    run_handler_56
L34E4:
    flag_goto_47           L3510, 0x453, 1
    flag_goto_47           L3510, 0xB89, 1
    set_handler_55         L357C
    run_handler_56
L3510:
    exit_0
L3514:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x1CB, 0xEE9
    textbox_close_92
    flag_set_45            0xB89
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L357C:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x1CB, 0xEEA
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L35DC:
    flag_goto_47           L35F8, 0xB8A, 0
    set_handler_55         L3628
    run_handler_56
L35F8:
    flag_goto_47           L3624, 0x453, 1
    flag_goto_47           L3624, 0xB8A, 1
    set_handler_55         L3690
    run_handler_56
L3624:
    exit_0
L3628:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x1D8, 0xEEB
    textbox_close_92
    flag_set_45            0xB8A
    actor_set_pose_114     0x18, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L3690:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x1D8, 0xEEC
    textbox_close_92
    actor_set_pose_114     0x18, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L36F0:
    flag_goto_47           L370C, 0xB8B, 0
    set_handler_55         L373C
    run_handler_56
L370C:
    flag_goto_47           L3738, 0x453, 1
    flag_goto_47           L3738, 0xB8B, 1
    set_handler_55         L37A4
    run_handler_56
L3738:
    exit_0
L373C:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x19, 0x1F5, 0xEED
    textbox_close_92
    flag_set_45            0xB8B
    actor_set_pose_114     0x19, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L37A4:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x19, 0x1F5, 0xEEE
    textbox_close_92
    actor_set_pose_114     0x19, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3804:
    set_handler_55         L3810
    exit_0
L3810:
    call_6                 L3B04
    obj_destroy_51         0
    warp_70                0x15, 1, 0
L3830:
    set_handler_55         L383C
    exit_0
L383C:
    call_6                 L3B04
    obj_destroy_51         0
    warp_70                8, 0, 0
L385C:
    set_handler_55         L3868
    exit_0
L3868:
    call_6                 L3B04
    obj_destroy_51         0
    warp_70                0x1B, 0, 0
L3888:
    set_handler_55         L3894
    exit_0
L3894:
    call_6                 L3B04
    obj_destroy_51         0
    warp_70                0x1F, 0, 0
L38B4:
    op158
    op153                  0, 0
    op176
    op57
L38CC:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L396C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L394C, 0, 0
    op175                  1
    branch5_5              L3954
L394C:
    op175                  0
L3954:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L396C:
    wait_frames_11         0
    jump_1                 L38CC
L397C:
    set_handler_55         L3988
    exit_0
L3988:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L39CC, 0x77, 1
    goto_10                L39DC
L39CC:
    op57
    set_handler_55         0
    ret_7
L39DC:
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
    spawn_slot_22          0, L69D0
    wait_frames_11         0x5A
    op26                   0
    call_6                 L3B04
    flag_goto_47           L3ADC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L3ADC:
    flag_goto_47           L3B04, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L3B04:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L3B20:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3B54:
    set_handler_55         L3B60
    exit_0
L3B60:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L40F0, 0x65, 1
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
    flag_goto_47           L4028, 0x577, 1
    flag_goto_47           L4028, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L4028:
    flag_goto_47           L40C8, 0x453, 0
    flag_goto_47           L4060, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L4060:
    flag_goto_47           L4088, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L4088:
    flag_goto_47           L40B0, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L40B0:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L40C8:
    flag_goto_47           L40F0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L40F0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L4114:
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
    if_var_goto_21         L4200, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4200:
    if_var_goto_21         L423C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L423C:
    if_var_goto_21         L4334, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L5358
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L4E60
L4334:
    set_handler_55         0
    ret_7
L4340:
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
    if_var_goto_21         L442C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L442C:
    if_var_goto_21         L45FC, 0x5000, -1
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
    spawn_slot_22          0, L5398
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L45CC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L45A4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L45A4:
    flag_goto_47           L45CC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L45CC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4E60
L45FC:
    set_handler_55         0
    ret_7
L4608:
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
    if_var_goto_21         L46F4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L46F4:
    if_var_goto_21         L48C4, 0x5000, -1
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
    spawn_slot_22          0, L53D8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4894, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L486C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L486C:
    flag_goto_47           L4894, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4894:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4E60
L48C4:
    set_handler_55         0
    ret_7
L48D0:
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
    if_var_goto_21         L49BC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L49BC:
    if_var_goto_21         L4B8C, 0x5000, -1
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
    spawn_slot_22          0, L5418
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4B5C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4B34, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4B34:
    flag_goto_47           L4B5C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4B5C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4E60
L4B8C:
    set_handler_55         0
    ret_7
L4B98:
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
    if_var_goto_21         L4C84, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4C84:
    if_var_goto_21         L4E54, 0x5000, -1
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
    spawn_slot_22          0, L5418
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4E24, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4DFC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4DFC:
    flag_goto_47           L4E24, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4E24:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4E60
L4E54:
    set_handler_55         0
    ret_7
L4E60:
    op19                   1, 0
    op97
    if_var_goto_21         L4E98, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L4E98:
    if_var_goto_21         L4EC0, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L4EC0:
    op153                  0, 0
    if_var_goto_21         L4F0C, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L4F0C:
    if_var_goto_21         L4F6C, 1, 0
    flag_goto_47           L4F44, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4F44:
    flag_goto_47           L4F6C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4F6C:
    if_var_goto_21         L4F94, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L4F94:
    if_var_goto_21         L4FBC, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L4FBC:
    if_var_goto_21         L4FE4, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L4FE4:
    if_var_goto_21         L500C, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L500C:
    if_var_goto_21         L5034, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L5034:
    if_var_goto_21         L505C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L505C:
    if_var_goto_21         L5084, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L5084:
    if_var_goto_21         L50AC, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L50AC:
    if_var_goto_21         L50D4, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L50D4:
    if_var_goto_21         L50FC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L50FC:
    if_var_goto_21         L5124, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L5124:
    if_var_goto_21         L514C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L514C:
    if_var_goto_21         L5174, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L5174:
    if_var_goto_21         L519C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L519C:
    if_var_goto_21         L51C4, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L51C4:
    if_var_goto_21         L51EC, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L51EC:
    if_var_goto_21         L5214, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L5214:
    if_var_goto_21         L523C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L523C:
    if_var_goto_21         L5264, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L5264:
    if_var_goto_21         L528C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L528C:
    if_var_goto_21         L52B4, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L52B4:
    if_var_goto_21         L52DC, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L52DC:
    if_var_goto_21         L5304, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L5304:
    if_var_goto_21         L532C, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L532C:
    if_var_goto_21         L5354, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L5354:
    ret_7
L5358:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5398:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L53D8:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5418:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5458:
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
L5530:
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
L5608:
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
L56E0:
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
L57B8:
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
L5890:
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
L5968:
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
L5A40:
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
L5B18:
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
L5BF0:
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
L5CC8:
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
L5DA0:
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
L5E78:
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
L600C:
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
L61A0:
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
    spawn_slot_22          0, L629C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L629C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L62D8:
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
    spawn_slot_22          0, L63D4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L63D4:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6410:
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
    spawn_slot_22          0, L6678
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L6678:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L66B4:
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
    spawn_slot_22          0, L691C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L691C:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L6958:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L6994:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L69D0:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6A20:
    exit_0
.data
; data tables
    .word 0x1B00193, 0x1920098, 0x1A00180, 0x700191, 0x1900138, 0x1000280, 0xA0008D, 0x8C0150
    .word 0x1400080, 0x180008B, 0x890130, 0xC000E0, 0x120008A, 0x880100, 0xA800B0, 0x1C00087
    .word 0x860130, 0x13801B0, 0x1A00085, 0x840140, 0x1500200, 0x2900083, 0x8201A8, 0x16001E0
    .word 0x1A00081, 0x8000B0, 0x1280090, 0xF00075, 0x7A0188, 0x1600160, 0x1400079, 0x780150
    .word 0x1580150, 0x190007F, 0x7C0128, 0x1480170, 0x180007D, 0x7E0140, 0x1380190, 0xD00073
    .word 0x770198, 0x1900100, 0xE00076, 0x740180, 0x19000E0, 0x200006F, 0x6E0100, 0x1100220
    .word 0x1E0006D, 0x6C00F0, 0x11001E0, 0xC00072, 0x7100A0, 0xB800F0, 0x1300070, 0x6B00F8
    .word 0x15801F0, 0x150006A, 0x680108, 0x1080210, 0x1F00067, 0x6500F8, 0xE00200, 0x2400066
    .word 0x640100, 0xF00220, 0x1A00069, 0x130, 0xB000E0, 0x2800001, 0x200C0, 0x1A00280
    .word 0xB00003, 0xFFFF01A8, 0x600004, 0xA00150, 0xB00130, 0x700138, 0x30158, 0x1B800B0
    .word 0x1C80091, 0x1B80070, 0x1A80090, 0x2D00002, 0x2B101B8, 0x29001C8, 0x2B001B8, 0x101A8
    .word 0xA802CF, 0xB802B0, 0xA8028F, 0x9802AF, 0x8F0000, 0xCE00A8, 0xEF0088, 0xAF0098
    .word 0xFFFF00B8
