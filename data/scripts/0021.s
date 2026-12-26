; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5710, 0x577E, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x19, 0, 0
    op41                   0x14
    op69                   L2668
    stage_trigger_99       -1, L2840
    call_6                 L0274
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L280C
    goto_10                L25A0
L008C:
    flag_goto_47           L00F0, 0x44E, 1
    flag_goto_47           L00F0, 0x490, 0
    actor_spawn_53         0x66, 0, 0xA, 0x1A1, 7, 1, 7, 2, 0, 0, 0
    actor_set_frame_79     0xA, 0x28, -1, 0
L00F0:
    flag_goto_47           L0130, 0x5EC, 1
    actor_spawn_53         0x190, L1824, 0x12, 0x1B5, 3, 1, 7, 2, 0, 0, 0
L0130:
    flag_goto_47           L0170, 0x684, 1
    actor_spawn_53         0x191, L1B68, 0x13, 0x1D7, 5, 1, 7, 2, 0, 0, 0
L0170:
    flag_goto_47           L01B0, 0x6F1, 1
    actor_spawn_53         0x192, L1E20, 0x14, 0x1E8, 5, 1, 7, 2, 0, 0, 0
L01B0:
    flag_goto_47           L01F0, 0x737, 1
    actor_spawn_53         0x195, L204C, 0x17, 0x1F4, 7, 1, 7, 2, 0, 0, 0
L01F0:
    flag_goto_47           L0230, 0x768, 1
    actor_spawn_53         0x193, L2278, 0x15, 0x1BB, 5, 1, 7, 2, 0, 0, 0
L0230:
    flag_goto_47           L0270, 0x785, 1
    actor_spawn_53         0x194, L238C, 0x16, 0x214, 5, 1, 7, 2, 0, 0, 0
L0270:
    ret_7
L0274:
    op52                   0, L2574, 1, 0
    op52                   1, L24A0, 1, 0
    op52                   4, L02C8, 1, 0
    op52                   6, L0EE8, 1, 0
    ret_7
L02C8:
    flag_goto_47           L02F4, 0x490, 0
    flag_goto_47           L02F4, 0x44E, 1
    set_handler_55         L02F8
    run_handler_56
L02F4:
    exit_0
L02F8:
    flag_set_45            0x490
    op58
    op153                  3, 0
    op88                   1, 0x1F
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
    actor_place_77         0, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_set_pose_114     8, 1, 3, 0
    actor_spawn_53         0x64, 0, 9, 0x196, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 5, 0
    wait_frames_11         0xA
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    camera_look_at_74      0xA, 0, 0, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x196, 0xA2
    textbox_close_92
    actor_set_pose_114     9, 3, 3, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x196, 0xA3
    textbox_close_92
    actor_set_pose_114     9, 3, 3, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x196, 0xA4
    textbox_close_92
    actor_set_pose_114     9, 3, 3, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xA, 0x29, -1, 0
    op80                   0xA, 0
    wait_frames_11         0xF
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x1A1, 0xA5
    textbox_close_92
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x196, 0xA6
    textbox_close_92
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x1A1, 0xA7
    textbox_close_92
    actor_set_pose_114     0xA, 3, 7, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x196, 0xA8
    textbox_close_92
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x1A1, 0xA9
    textbox_close_92
    actor_set_pose_114     0xA, 3, 7, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x196, 0xAA
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A1, 0xAB
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x196, 0xAC
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A1, 0xAD
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x196, 0xAE
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A1, 0xAF
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x196, 0xB0
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    flag_set_45            0xCB
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 1
    op145
    op157                  0x64
    op144                  0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A1, 0xB2
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_set_pose_114     0xA, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x196, 0xB3
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x64, 0x1000, 0
    actor_place_77         0xA, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    op75                   9, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    op75                   0xA, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0x28
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op54                   4, 0x64, 0
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    goto_10                L25A0
L0EDC:
    set_handler_55         0
    ret_7
L0EE8:
    flag_goto_47           L0F24, 0x490, 0
    flag_goto_47           L0F24, 0x491, 0
    flag_goto_47           L0F24, 0x44E, 1
    set_handler_55         L0F64
    run_handler_56
L0F24:
    flag_goto_47           L0F60, 0x490, 0
    flag_goto_47           L0F60, 0x491, 1
    flag_goto_47           L0F60, 0x44E, 1
    set_handler_55         L1454
    run_handler_56
L0F60:
    exit_0
L0F64:
    flag_set_45            0x491
    op58
    op153                  3, 0
    op88                   1, 0x1F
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
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x68, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_spawn_53         0x68, 0, 9, 0x196, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xA
    actor_place_77         9, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    camera_look_at_74      9, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   9, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x196, 0xB4
    textbox_close_92
    actor_set_pose_114     9, 3, 1, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x196, 0xB5
    textbox_close_92
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   9, 0
    actor_set_pose_114     9, 3, 7, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x196, 0xB6
    textbox_close_92
    actor_set_pose_114     9, 3, 7, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     9, 0
    op71                   8, 0
    op75                   9, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 1, -1, 0
    op153                  0, 0
    op54                   4, 0x6B, 0
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    goto_10                L25A0
L1448:
    set_handler_55         0
    ret_7
L1454:
    op58
    op153                  3, 0
    op88                   1, 0x1F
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
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x68, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_spawn_53         0x68, 0, 9, 0x196, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xA
    actor_place_77         9, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_frame_79     9, 0x18, -1, 0
    camera_look_at_74      9, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   9, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x196, 0xB7
    textbox_close_92
    actor_set_pose_114     9, 3, 7, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     9, 0
    op71                   8, 0
    op75                   9, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op54                   4, 0x6B, 0
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    goto_10                L25A0
L1818:
    set_handler_55         0
    ret_7
L1824:
    flag_goto_47           L1840, 0xB78, 0
    set_handler_55         L1920
    run_handler_56
L1840:
    flag_goto_47           L186C, 0x44F, 1
    flag_goto_47           L186C, 0xB78, 1
    set_handler_55         L1988
    run_handler_56
L186C:
    flag_goto_47           L1898, 0x450, 1
    flag_goto_47           L1898, 0xB78, 1
    set_handler_55         L19E8
    run_handler_56
L1898:
    flag_goto_47           L18C4, 0x451, 1
    flag_goto_47           L18C4, 0xB78, 1
    set_handler_55         L1A48
    run_handler_56
L18C4:
    flag_goto_47           L18F0, 0x452, 1
    flag_goto_47           L18F0, 0xB78, 1
    set_handler_55         L1AA8
    run_handler_56
L18F0:
    flag_goto_47           L191C, 0x453, 1
    flag_goto_47           L191C, 0xB78, 1
    set_handler_55         L1B08
    run_handler_56
L191C:
    exit_0
L1920:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B5, 0xBEE
    textbox_close_92
    flag_set_45            0xB78
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1988:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B5, 0xBEF
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L19E8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B5, 0xC04
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1A48:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B5, 0xC79
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1AA8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B5, 0xE79
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1B08:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B5, 0xEEF
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1B68:
    flag_goto_47           L1B84, 0xB7C, 0
    set_handler_55         L1C38
    run_handler_56
L1B84:
    flag_goto_47           L1BB0, 0x450, 1
    flag_goto_47           L1BB0, 0xB7C, 1
    set_handler_55         L1CA0
    run_handler_56
L1BB0:
    flag_goto_47           L1BDC, 0x451, 1
    flag_goto_47           L1BDC, 0xB7C, 1
    set_handler_55         L1D00
    run_handler_56
L1BDC:
    flag_goto_47           L1C08, 0x452, 1
    flag_goto_47           L1C08, 0xB7C, 1
    set_handler_55         L1D60
    run_handler_56
L1C08:
    flag_goto_47           L1C34, 0x453, 1
    flag_goto_47           L1C34, 0xB7C, 1
    set_handler_55         L1DC0
    run_handler_56
L1C34:
    exit_0
L1C38:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1D7, 0xC05
    textbox_close_92
    flag_set_45            0xB7C
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1CA0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1D7, 0xC06
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1D00:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1D7, 0xC7A
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1D60:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1D7, 0xE7A
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1DC0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1D7, 0xEF0
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1E20:
    flag_goto_47           L1E3C, 0xB81, 0
    set_handler_55         L1EC4
    run_handler_56
L1E3C:
    flag_goto_47           L1E68, 0x451, 1
    flag_goto_47           L1E68, 0xB81, 1
    set_handler_55         L1F2C
    run_handler_56
L1E68:
    flag_goto_47           L1E94, 0x452, 1
    flag_goto_47           L1E94, 0xB81, 1
    set_handler_55         L1F8C
    run_handler_56
L1E94:
    flag_goto_47           L1EC0, 0x453, 1
    flag_goto_47           L1EC0, 0xB81, 1
    set_handler_55         L1FEC
    run_handler_56
L1EC0:
    exit_0
L1EC4:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E8, 0xC7B
    textbox_close_92
    flag_set_45            0xB81
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1F2C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E8, 0xC7C
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1F8C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E8, 0xE7B
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1FEC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E8, 0xEF1
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L204C:
    flag_goto_47           L2068, 0xB82, 0
    set_handler_55         L20F0
    run_handler_56
L2068:
    flag_goto_47           L2094, 0x451, 1
    flag_goto_47           L2094, 0xB82, 1
    set_handler_55         L2158
    run_handler_56
L2094:
    flag_goto_47           L20C0, 0x452, 1
    flag_goto_47           L20C0, 0xB82, 1
    set_handler_55         L21B8
    run_handler_56
L20C0:
    flag_goto_47           L20EC, 0x453, 1
    flag_goto_47           L20EC, 0xB82, 1
    set_handler_55         L2218
    run_handler_56
L20EC:
    exit_0
L20F0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x1F4, 0xC7D
    textbox_close_92
    flag_set_45            0xB82
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2158:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x1F4, 0xC7E
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L21B8:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x1F4, 0xE7C
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2218:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x1F4, 0xEF6
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2278:
    flag_goto_47           L2294, 0xB8C, 0
    set_handler_55         L22C4
    run_handler_56
L2294:
    flag_goto_47           L22C0, 0x453, 1
    flag_goto_47           L22C0, 0xB8C, 1
    set_handler_55         L232C
    run_handler_56
L22C0:
    exit_0
L22C4:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1BB, 0xEF2
    textbox_close_92
    flag_set_45            0xB8C
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L232C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1BB, 0xEF3
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L238C:
    flag_goto_47           L23A8, 0xB8D, 0
    set_handler_55         L23D8
    run_handler_56
L23A8:
    flag_goto_47           L23D4, 0x453, 1
    flag_goto_47           L23D4, 0xB8D, 1
    set_handler_55         L2440
    run_handler_56
L23D4:
    exit_0
L23D8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x214, 0xEF4
    textbox_close_92
    flag_set_45            0xB8D
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2440:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x214, 0xEF5
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L24A0:
    flag_goto_47           L24B8, 0x44E, 1
    set_handler_55         L2534
L24B8:
    flag_goto_47           L24D0, 0x44F, 1
    set_handler_55         L2554
L24D0:
    flag_goto_47           L24E8, 0x450, 1
    set_handler_55         L2554
L24E8:
    flag_goto_47           L2500, 0x451, 1
    set_handler_55         L2554
L2500:
    flag_goto_47           L2518, 0x452, 1
    set_handler_55         L2554
L2518:
    flag_goto_47           L2530, 0x453, 1
    set_handler_55         L2534
L2530:
    exit_0
L2534:
    call_6                 L27F0
    obj_destroy_51         0
    warp_70                0x14, 1, 0
L2554:
    call_6                 L27F0
    obj_destroy_51         0
    warp_70                0x17, 1, 0
L2574:
    set_handler_55         L2580
    exit_0
L2580:
    call_6                 L27F0
    obj_destroy_51         0
    warp_70                0x16, 0, 0
L25A0:
    op158
    op153                  0, 0
    op176
    op57
L25B8:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L2658, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L2638, 0, 0
    op175                  1
    branch5_5              L2640
L2638:
    op175                  0
L2640:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L2658:
    wait_frames_11         0
    jump_1                 L25B8
L2668:
    set_handler_55         L2674
    exit_0
L2674:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L26B8, 0x77, 1
    goto_10                L26C8
L26B8:
    op57
    set_handler_55         0
    ret_7
L26C8:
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
    spawn_slot_22          0, L56BC
    wait_frames_11         0x5A
    op26                   0
    call_6                 L27F0
    flag_goto_47           L27C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L27C8:
    flag_goto_47           L27F0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L27F0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L280C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2840:
    set_handler_55         L284C
    exit_0
L284C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L2DDC, 0x65, 1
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
    flag_goto_47           L2D14, 0x577, 1
    flag_goto_47           L2D14, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L2D14:
    flag_goto_47           L2DB4, 0x453, 0
    flag_goto_47           L2D4C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L2D4C:
    flag_goto_47           L2D74, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2D74:
    flag_goto_47           L2D9C, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L2D9C:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2DB4:
    flag_goto_47           L2DDC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2DDC:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L2E00:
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
    if_var_goto_21         L2EEC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2EEC:
    if_var_goto_21         L2F28, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2F28:
    if_var_goto_21         L3020, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4044
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L3B4C
L3020:
    set_handler_55         0
    ret_7
L302C:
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
    if_var_goto_21         L3118, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3118:
    if_var_goto_21         L32E8, 0x5000, -1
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
    spawn_slot_22          0, L4084
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L32B8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3290, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3290:
    flag_goto_47           L32B8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L32B8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3B4C
L32E8:
    set_handler_55         0
    ret_7
L32F4:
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
    if_var_goto_21         L33E0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L33E0:
    if_var_goto_21         L35B0, 0x5000, -1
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
    spawn_slot_22          0, L40C4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3580, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3558, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3558:
    flag_goto_47           L3580, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3580:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3B4C
L35B0:
    set_handler_55         0
    ret_7
L35BC:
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
    if_var_goto_21         L36A8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L36A8:
    if_var_goto_21         L3878, 0x5000, -1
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
    spawn_slot_22          0, L4104
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3848, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3820, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3820:
    flag_goto_47           L3848, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3848:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3B4C
L3878:
    set_handler_55         0
    ret_7
L3884:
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
    if_var_goto_21         L3970, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3970:
    if_var_goto_21         L3B40, 0x5000, -1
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
    spawn_slot_22          0, L4104
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3B10, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3AE8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3AE8:
    flag_goto_47           L3B10, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3B10:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3B4C
L3B40:
    set_handler_55         0
    ret_7
L3B4C:
    op19                   1, 0
    op97
    if_var_goto_21         L3B84, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3B84:
    if_var_goto_21         L3BAC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L3BAC:
    op153                  0, 0
    if_var_goto_21         L3BF8, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L3BF8:
    if_var_goto_21         L3C58, 1, 0
    flag_goto_47           L3C30, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3C30:
    flag_goto_47           L3C58, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3C58:
    if_var_goto_21         L3C80, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3C80:
    if_var_goto_21         L3CA8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L3CA8:
    if_var_goto_21         L3CD0, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L3CD0:
    if_var_goto_21         L3CF8, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L3CF8:
    if_var_goto_21         L3D20, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L3D20:
    if_var_goto_21         L3D48, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L3D48:
    if_var_goto_21         L3D70, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L3D70:
    if_var_goto_21         L3D98, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L3D98:
    if_var_goto_21         L3DC0, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L3DC0:
    if_var_goto_21         L3DE8, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L3DE8:
    if_var_goto_21         L3E10, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L3E10:
    if_var_goto_21         L3E38, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L3E38:
    if_var_goto_21         L3E60, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L3E60:
    if_var_goto_21         L3E88, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L3E88:
    if_var_goto_21         L3EB0, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L3EB0:
    if_var_goto_21         L3ED8, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L3ED8:
    if_var_goto_21         L3F00, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L3F00:
    if_var_goto_21         L3F28, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L3F28:
    if_var_goto_21         L3F50, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L3F50:
    if_var_goto_21         L3F78, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L3F78:
    if_var_goto_21         L3FA0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L3FA0:
    if_var_goto_21         L3FC8, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L3FC8:
    if_var_goto_21         L3FF0, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L3FF0:
    if_var_goto_21         L4018, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L4018:
    if_var_goto_21         L4040, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L4040:
    ret_7
L4044:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4084:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L40C4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4104:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4144:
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
L421C:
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
L42F4:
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
L43CC:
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
L44A4:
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
L457C:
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
L4654:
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
L472C:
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
L4804:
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
L48DC:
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
L49B4:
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
L4A8C:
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
L4B64:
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
L4CF8:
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
L4E8C:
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
    spawn_slot_22          0, L4F88
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4F88:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4FC4:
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
    spawn_slot_22          0, L50C0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L50C0:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L50FC:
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
    spawn_slot_22          0, L5364
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5364:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L53A0:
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
    spawn_slot_22          0, L5608
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5608:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L5644:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L5680:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L56BC:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L570C:
    exit_0
.data
; data tables
    .word 0x1500195, 0x1940188, 0xB00280, 0xF00193, 0x19200E8, 0x500140, 0x2900191, 0x1900148
    .word 0x880070, 0x120006D, 0x6C0150, 0x1380230, 0x130006B, 0x6A0148, 0x1580110, 0x1500068
    .word 0x690178, 0x1880170, 0x2300065, 0x640188, 0x1780250, 0x2800067, 0x660160, 0x1980250
    .word 0xB00001, 0x1A8, 0x5801B1, 0x6FFFF, 0x15800F0, 0x1480110, 0x15C0138, 0x16C0118
    .word 0x600005, 0x9000F0, 0xB000D8, 0x8000E8, 0x40100, 0x1400220, 0x1280250, 0x1380270
    .word 0x1500240, 0x1D00003, 0x1F000A8, 0x2180098, 0x1F800AC, 0x200BC, 0x6801B0, 0x780191
    .word 0x680170, 0x580190, 0xA00001, 0x8101C0, 0x6001D0, 0x8001C0, 0x1B0, 0x400200
    .word 0x5001E1, 0x4001C0, 0x3001E0
    .byte 0xFF, 0xFF
