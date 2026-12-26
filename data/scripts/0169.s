; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5EF4, 0x5F44, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xAD, 0, 0
    op41                   0xB
    op69                   L2E4C
    flag_goto_47           L0088, 0x451, 1
    flag_goto_47           L0088, 0x50D, 1
    flag_goto_47           L0088, 0x50E, 0
    call_6                 L027C
L0088:
    call_6                 L023C
    call_6                 L00B8
    op54                   4, 0, 0
    call_6                 L2FF0
    goto_10                L2D84
L00B8:
    flag_goto_47           L0118, 0x451, 1
    flag_goto_47           L0118, 0x50F, 1
    flag_goto_47           L0118, 0x517, 0
    actor_spawn_53         0x67, L0998, 0x12, 0x18F, 3, 1, 7, 2, 0, 0, 0
L0118:
    actor_spawn_53         0x68, L0A08, 0x13, 0x1EE, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, L0FDC, 0x14, 0x208, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, L15B0, 0x15, 0x1F9, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, L1B84, 0x16, 0x1CC, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, L2158, 0x17, 0x209, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6D, L272C, 0x18, 0x22C, 5, 1, 7, 2, 0, 0, 0
    ret_7
L023C:
    op52                   0, L2D00, 1, 0
    op52                   1, L2D2C, 1, 0
    op52                   2, L2D58, 1, 0
    ret_7
L027C:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 9, 0x18F, 3, 0, 7, 2, 0, 0, 0
    flag_set_45            0x50E
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   9, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x66, 0x2000, 0
    wait_actor_idle_78     9, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x467
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x468
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x38, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x469
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x38, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0x3C
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x46A
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x46B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x145, 0x144, -1, 0x146
    op103                  0x26
    op104                  0x1A
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L07C4, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x50E
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L07C4:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x50F
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x46C
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x46D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xA9, 0x65, 0
    ret_7
L0998:
    set_handler_55         L09A8
    run_handler_56
    exit_0
L09A8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x18F, 0xDB4
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0A08:
    flag_goto_47           L0A34, 0x451, 1
    flag_goto_47           L0A34, 0x517, 0
    set_handler_55         L0C14
    run_handler_56
L0A34:
    flag_goto_47           L0A70, 0x451, 1
    flag_goto_47           L0A70, 0x517, 1
    flag_goto_47           L0A70, 0x461, 0
    set_handler_55         L0C74
    run_handler_56
L0A70:
    flag_goto_47           L0AAC, 0x451, 1
    flag_goto_47           L0AAC, 0x461, 1
    flag_goto_47           L0AAC, 0x462, 0
    set_handler_55         L0CD4
    run_handler_56
L0AAC:
    flag_goto_47           L0AE8, 0x451, 1
    flag_goto_47           L0AE8, 0x462, 1
    flag_goto_47           L0AE8, 0x463, 0
    set_handler_55         L0D34
    run_handler_56
L0AE8:
    flag_goto_47           L0B24, 0x451, 1
    flag_goto_47           L0B24, 0x463, 1
    flag_goto_47           L0B24, 0x464, 0
    set_handler_55         L0D94
    run_handler_56
L0B24:
    flag_goto_47           L0B50, 0x451, 1
    flag_goto_47           L0B50, 0x464, 1
    set_handler_55         L0DF4
    run_handler_56
L0B50:
    flag_goto_47           L0B6C, 0x452, 1
    set_handler_55         L0E54
    run_handler_56
L0B6C:
    flag_goto_47           L0BA8, 0x453, 1
    flag_goto_47           L0BA8, 0x465, 0
    flag_goto_47           L0BA8, 0xB47, 0
    set_handler_55         L0EB4
    run_handler_56
L0BA8:
    flag_goto_47           L0BE4, 0x453, 1
    flag_goto_47           L0BE4, 0x465, 0
    flag_goto_47           L0BE4, 0xB47, 1
    set_handler_55         L0F1C
    run_handler_56
L0BE4:
    flag_goto_47           L0C10, 0x453, 1
    flag_goto_47           L0C10, 0x465, 1
    set_handler_55         L0F7C
    run_handler_56
L0C10:
    exit_0
L0C14:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xDB5
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0C74:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xDB6
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0CD4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xDB7
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0D34:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xDB8
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0D94:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xDB9
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0DF4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xDBA
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0E54:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xEB5
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0EB4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xF81
    textbox_close_92
    flag_set_45            0xB47
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0F1C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xF82
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0F7C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xF83
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0FDC:
    flag_goto_47           L1008, 0x451, 1
    flag_goto_47           L1008, 0x517, 0
    set_handler_55         L11E8
    run_handler_56
L1008:
    flag_goto_47           L1044, 0x451, 1
    flag_goto_47           L1044, 0x517, 1
    flag_goto_47           L1044, 0x461, 0
    set_handler_55         L1248
    run_handler_56
L1044:
    flag_goto_47           L1080, 0x451, 1
    flag_goto_47           L1080, 0x461, 1
    flag_goto_47           L1080, 0x462, 0
    set_handler_55         L12A8
    run_handler_56
L1080:
    flag_goto_47           L10BC, 0x451, 1
    flag_goto_47           L10BC, 0x462, 1
    flag_goto_47           L10BC, 0x463, 0
    set_handler_55         L1308
    run_handler_56
L10BC:
    flag_goto_47           L10F8, 0x451, 1
    flag_goto_47           L10F8, 0x463, 1
    flag_goto_47           L10F8, 0x464, 0
    set_handler_55         L1368
    run_handler_56
L10F8:
    flag_goto_47           L1124, 0x451, 1
    flag_goto_47           L1124, 0x464, 1
    set_handler_55         L13C8
    run_handler_56
L1124:
    flag_goto_47           L1140, 0x452, 1
    set_handler_55         L1428
    run_handler_56
L1140:
    flag_goto_47           L117C, 0x453, 1
    flag_goto_47           L117C, 0x465, 0
    flag_goto_47           L117C, 0xB48, 0
    set_handler_55         L1488
    run_handler_56
L117C:
    flag_goto_47           L11B8, 0x453, 1
    flag_goto_47           L11B8, 0x465, 0
    flag_goto_47           L11B8, 0xB48, 1
    set_handler_55         L14F0
    run_handler_56
L11B8:
    flag_goto_47           L11E4, 0x453, 1
    flag_goto_47           L11E4, 0x465, 1
    set_handler_55         L1550
    run_handler_56
L11E4:
    exit_0
L11E8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xDBB
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1248:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xDBC
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L12A8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xDBD
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1308:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xDBE
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1368:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xDBF
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L13C8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xDC0
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1428:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xEB6
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1488:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xF84
    textbox_close_92
    flag_set_45            0xB48
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L14F0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xF85
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1550:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xF86
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L15B0:
    flag_goto_47           L15DC, 0x451, 1
    flag_goto_47           L15DC, 0x517, 0
    set_handler_55         L17BC
    run_handler_56
L15DC:
    flag_goto_47           L1618, 0x451, 1
    flag_goto_47           L1618, 0x517, 1
    flag_goto_47           L1618, 0x461, 0
    set_handler_55         L181C
    run_handler_56
L1618:
    flag_goto_47           L1654, 0x451, 1
    flag_goto_47           L1654, 0x461, 1
    flag_goto_47           L1654, 0x462, 0
    set_handler_55         L187C
    run_handler_56
L1654:
    flag_goto_47           L1690, 0x451, 1
    flag_goto_47           L1690, 0x462, 1
    flag_goto_47           L1690, 0x463, 0
    set_handler_55         L18DC
    run_handler_56
L1690:
    flag_goto_47           L16CC, 0x451, 1
    flag_goto_47           L16CC, 0x463, 1
    flag_goto_47           L16CC, 0x464, 0
    set_handler_55         L193C
    run_handler_56
L16CC:
    flag_goto_47           L16F8, 0x451, 1
    flag_goto_47           L16F8, 0x464, 1
    set_handler_55         L199C
    run_handler_56
L16F8:
    flag_goto_47           L1714, 0x452, 1
    set_handler_55         L19FC
    run_handler_56
L1714:
    flag_goto_47           L1750, 0x453, 1
    flag_goto_47           L1750, 0x465, 0
    flag_goto_47           L1750, 0xB49, 0
    set_handler_55         L1A5C
    run_handler_56
L1750:
    flag_goto_47           L178C, 0x453, 1
    flag_goto_47           L178C, 0x465, 0
    flag_goto_47           L178C, 0xB49, 1
    set_handler_55         L1AC4
    run_handler_56
L178C:
    flag_goto_47           L17B8, 0x453, 1
    flag_goto_47           L17B8, 0x465, 1
    set_handler_55         L1B24
    run_handler_56
L17B8:
    exit_0
L17BC:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xDC1
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L181C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xDC2
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L187C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xDC3
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L18DC:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xDC4
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L193C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xDC5
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L199C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xDC6
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L19FC:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xEB7
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1A5C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xF87
    textbox_close_92
    flag_set_45            0xB49
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1AC4:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xF88
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1B24:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xF89
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1B84:
    flag_goto_47           L1BB0, 0x451, 1
    flag_goto_47           L1BB0, 0x517, 0
    set_handler_55         L1D90
    run_handler_56
L1BB0:
    flag_goto_47           L1BEC, 0x451, 1
    flag_goto_47           L1BEC, 0x517, 1
    flag_goto_47           L1BEC, 0x461, 0
    set_handler_55         L1DF0
    run_handler_56
L1BEC:
    flag_goto_47           L1C28, 0x451, 1
    flag_goto_47           L1C28, 0x461, 1
    flag_goto_47           L1C28, 0x462, 0
    set_handler_55         L1E50
    run_handler_56
L1C28:
    flag_goto_47           L1C64, 0x451, 1
    flag_goto_47           L1C64, 0x462, 1
    flag_goto_47           L1C64, 0x463, 0
    set_handler_55         L1EB0
    run_handler_56
L1C64:
    flag_goto_47           L1CA0, 0x451, 1
    flag_goto_47           L1CA0, 0x463, 1
    flag_goto_47           L1CA0, 0x464, 0
    set_handler_55         L1F10
    run_handler_56
L1CA0:
    flag_goto_47           L1CCC, 0x451, 1
    flag_goto_47           L1CCC, 0x464, 1
    set_handler_55         L1F70
    run_handler_56
L1CCC:
    flag_goto_47           L1CE8, 0x452, 1
    set_handler_55         L1FD0
    run_handler_56
L1CE8:
    flag_goto_47           L1D24, 0x453, 1
    flag_goto_47           L1D24, 0x465, 0
    flag_goto_47           L1D24, 0xB4A, 0
    set_handler_55         L2030
    run_handler_56
L1D24:
    flag_goto_47           L1D60, 0x453, 1
    flag_goto_47           L1D60, 0x465, 0
    flag_goto_47           L1D60, 0xB4A, 1
    set_handler_55         L2098
    run_handler_56
L1D60:
    flag_goto_47           L1D8C, 0x453, 1
    flag_goto_47           L1D8C, 0x465, 1
    set_handler_55         L20F8
    run_handler_56
L1D8C:
    exit_0
L1D90:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xDC7
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1DF0:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xDC8
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1E50:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xDC9
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1EB0:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xDCA
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1F10:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xDCB
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1F70:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xDCC
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1FD0:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xEB8
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2030:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xF8A
    textbox_close_92
    flag_set_45            0xB4A
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2098:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xF8B
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L20F8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xF8C
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2158:
    flag_goto_47           L2184, 0x451, 1
    flag_goto_47           L2184, 0x517, 0
    set_handler_55         L2364
    run_handler_56
L2184:
    flag_goto_47           L21C0, 0x451, 1
    flag_goto_47           L21C0, 0x517, 1
    flag_goto_47           L21C0, 0x461, 0
    set_handler_55         L23C4
    run_handler_56
L21C0:
    flag_goto_47           L21FC, 0x451, 1
    flag_goto_47           L21FC, 0x461, 1
    flag_goto_47           L21FC, 0x462, 0
    set_handler_55         L2424
    run_handler_56
L21FC:
    flag_goto_47           L2238, 0x451, 1
    flag_goto_47           L2238, 0x462, 1
    flag_goto_47           L2238, 0x463, 0
    set_handler_55         L2484
    run_handler_56
L2238:
    flag_goto_47           L2274, 0x451, 1
    flag_goto_47           L2274, 0x463, 1
    flag_goto_47           L2274, 0x464, 0
    set_handler_55         L24E4
    run_handler_56
L2274:
    flag_goto_47           L22A0, 0x451, 1
    flag_goto_47           L22A0, 0x464, 1
    set_handler_55         L2544
    run_handler_56
L22A0:
    flag_goto_47           L22BC, 0x452, 1
    set_handler_55         L25A4
    run_handler_56
L22BC:
    flag_goto_47           L22F8, 0x453, 1
    flag_goto_47           L22F8, 0x465, 0
    flag_goto_47           L22F8, 0xB4B, 0
    set_handler_55         L2604
    run_handler_56
L22F8:
    flag_goto_47           L2334, 0x453, 1
    flag_goto_47           L2334, 0x465, 0
    flag_goto_47           L2334, 0xB4B, 1
    set_handler_55         L266C
    run_handler_56
L2334:
    flag_goto_47           L2360, 0x453, 1
    flag_goto_47           L2360, 0x465, 1
    set_handler_55         L26CC
    run_handler_56
L2360:
    exit_0
L2364:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xDCD
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L23C4:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xDCE
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2424:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xDCF
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2484:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xDD0
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L24E4:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xDD1
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2544:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xDD2
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L25A4:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xEB9
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2604:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xF8D
    textbox_close_92
    flag_set_45            0xB4B
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L266C:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xF8E
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L26CC:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xF8F
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L272C:
    flag_goto_47           L2758, 0x451, 1
    flag_goto_47           L2758, 0x517, 0
    set_handler_55         L2938
    run_handler_56
L2758:
    flag_goto_47           L2794, 0x451, 1
    flag_goto_47           L2794, 0x517, 1
    flag_goto_47           L2794, 0x461, 0
    set_handler_55         L2998
    run_handler_56
L2794:
    flag_goto_47           L27D0, 0x451, 1
    flag_goto_47           L27D0, 0x461, 1
    flag_goto_47           L27D0, 0x462, 0
    set_handler_55         L29F8
    run_handler_56
L27D0:
    flag_goto_47           L280C, 0x451, 1
    flag_goto_47           L280C, 0x462, 1
    flag_goto_47           L280C, 0x463, 0
    set_handler_55         L2A58
    run_handler_56
L280C:
    flag_goto_47           L2848, 0x451, 1
    flag_goto_47           L2848, 0x463, 1
    flag_goto_47           L2848, 0x464, 0
    set_handler_55         L2AB8
    run_handler_56
L2848:
    flag_goto_47           L2874, 0x451, 1
    flag_goto_47           L2874, 0x464, 1
    set_handler_55         L2B18
    run_handler_56
L2874:
    flag_goto_47           L2890, 0x452, 1
    set_handler_55         L2B78
    run_handler_56
L2890:
    flag_goto_47           L28CC, 0x453, 1
    flag_goto_47           L28CC, 0x465, 0
    flag_goto_47           L28CC, 0xB4C, 0
    set_handler_55         L2BD8
    run_handler_56
L28CC:
    flag_goto_47           L2908, 0x453, 1
    flag_goto_47           L2908, 0x465, 0
    flag_goto_47           L2908, 0xB4C, 1
    set_handler_55         L2C40
    run_handler_56
L2908:
    flag_goto_47           L2934, 0x453, 1
    flag_goto_47           L2934, 0x465, 1
    set_handler_55         L2CA0
    run_handler_56
L2934:
    exit_0
L2938:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xDD3
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2998:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xDD4
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L29F8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xDD5
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2A58:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xDD6
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2AB8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xDD7
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2B18:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xDD8
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2B78:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xEBA
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2BD8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xF90
    textbox_close_92
    flag_set_45            0xB4C
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2C40:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xF91
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2CA0:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xF92
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2D00:
    set_handler_55         L2D0C
    exit_0
L2D0C:
    call_6                 L2FD4
    obj_destroy_51         0
    warp_70                0xAC, 0, 0
L2D2C:
    set_handler_55         L2D38
    exit_0
L2D38:
    call_6                 L2FD4
    obj_destroy_51         0
    warp_70                0xA0, 5, 0
L2D58:
    set_handler_55         L2D64
    exit_0
L2D64:
    call_6                 L2FD4
    obj_destroy_51         0
    warp_70                0xA8, 0, 0
L2D84:
    op158
    op153                  0, 0
    op176
    op57
L2D9C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L2E3C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L2E1C, 0, 0
    op175                  1
    branch5_5              L2E24
L2E1C:
    op175                  0
L2E24:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L2E3C:
    wait_frames_11         0
    jump_1                 L2D9C
L2E4C:
    set_handler_55         L2E58
    exit_0
L2E58:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L2E9C, 0x77, 1
    goto_10                L2EAC
L2E9C:
    op57
    set_handler_55         0
    ret_7
L2EAC:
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
    spawn_slot_22          0, L5EA0
    wait_frames_11         0x5A
    op26                   0
    call_6                 L2FD4
    flag_goto_47           L2FAC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L2FAC:
    flag_goto_47           L2FD4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L2FD4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2FF0:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3024:
    set_handler_55         L3030
    exit_0
L3030:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L35C0, 0x65, 1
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
    flag_goto_47           L34F8, 0x577, 1
    flag_goto_47           L34F8, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L34F8:
    flag_goto_47           L3598, 0x453, 0
    flag_goto_47           L3530, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L3530:
    flag_goto_47           L3558, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3558:
    flag_goto_47           L3580, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L3580:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L3598:
    flag_goto_47           L35C0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L35C0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L35E4:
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
    if_var_goto_21         L36D0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L36D0:
    if_var_goto_21         L370C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L370C:
    if_var_goto_21         L3804, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4828
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L4330
L3804:
    set_handler_55         0
    ret_7
L3810:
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
    if_var_goto_21         L38FC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L38FC:
    if_var_goto_21         L3ACC, 0x5000, -1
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
    spawn_slot_22          0, L4868
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3A9C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3A74, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3A74:
    flag_goto_47           L3A9C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3A9C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4330
L3ACC:
    set_handler_55         0
    ret_7
L3AD8:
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
    if_var_goto_21         L3BC4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3BC4:
    if_var_goto_21         L3D94, 0x5000, -1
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
    spawn_slot_22          0, L48A8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3D64, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3D3C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3D3C:
    flag_goto_47           L3D64, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3D64:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4330
L3D94:
    set_handler_55         0
    ret_7
L3DA0:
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
    if_var_goto_21         L3E8C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3E8C:
    if_var_goto_21         L405C, 0x5000, -1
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
    spawn_slot_22          0, L48E8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L402C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4004, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4004:
    flag_goto_47           L402C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L402C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4330
L405C:
    set_handler_55         0
    ret_7
L4068:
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
    if_var_goto_21         L4154, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4154:
    if_var_goto_21         L4324, 0x5000, -1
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
    spawn_slot_22          0, L48E8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L42F4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L42CC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L42CC:
    flag_goto_47           L42F4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L42F4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4330
L4324:
    set_handler_55         0
    ret_7
L4330:
    op19                   1, 0
    op97
    if_var_goto_21         L4368, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L4368:
    if_var_goto_21         L4390, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L4390:
    op153                  0, 0
    if_var_goto_21         L43DC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L43DC:
    if_var_goto_21         L443C, 1, 0
    flag_goto_47           L4414, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4414:
    flag_goto_47           L443C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L443C:
    if_var_goto_21         L4464, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L4464:
    if_var_goto_21         L448C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L448C:
    if_var_goto_21         L44B4, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L44B4:
    if_var_goto_21         L44DC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L44DC:
    if_var_goto_21         L4504, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L4504:
    if_var_goto_21         L452C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L452C:
    if_var_goto_21         L4554, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L4554:
    if_var_goto_21         L457C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L457C:
    if_var_goto_21         L45A4, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L45A4:
    if_var_goto_21         L45CC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L45CC:
    if_var_goto_21         L45F4, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L45F4:
    if_var_goto_21         L461C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L461C:
    if_var_goto_21         L4644, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L4644:
    if_var_goto_21         L466C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L466C:
    if_var_goto_21         L4694, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L4694:
    if_var_goto_21         L46BC, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L46BC:
    if_var_goto_21         L46E4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L46E4:
    if_var_goto_21         L470C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L470C:
    if_var_goto_21         L4734, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L4734:
    if_var_goto_21         L475C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L475C:
    if_var_goto_21         L4784, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L4784:
    if_var_goto_21         L47AC, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L47AC:
    if_var_goto_21         L47D4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L47D4:
    if_var_goto_21         L47FC, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L47FC:
    if_var_goto_21         L4824, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L4824:
    ret_7
L4828:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4868:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L48A8:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L48E8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4928:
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
L4A00:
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
L4AD8:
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
L4BB0:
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
L4C88:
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
L4D60:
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
L4E38:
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
L4F10:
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
L4FE8:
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
L50C0:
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
L5198:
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
L5270:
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
L5348:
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
L54DC:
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
L5670:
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
    spawn_slot_22          0, L576C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L576C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L57A8:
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
    spawn_slot_22          0, L58A4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L58A4:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L58E0:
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
    spawn_slot_22          0, L5B48
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5B48:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L5B84:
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
    spawn_slot_22          0, L5DEC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5DEC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L5E28:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L5E64:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L5EA0:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5EF0:
    exit_0
.data
; data tables
    .word 0x80006D, 0x6C0280, 0x1F00120, 0xF0006B, 0x6A0198, 0x19001C0, 0x1E00069, 0x680180
    .word 0xC00200, 0xF00067, 0x6600A8, 0xC000C0, 0xA00065, 0x6400D0, 0xF00060, 0x2800000
    .word 0x10060, 0x2B80270, 0x700002, 0xFFFF00E8, 0x2800000, 0x2A00040, 0x2E00030, 0x2C00050
    .word 0x10060, 0x2D80270, 0x2B802B0, 0x2C802D0, 0x2E80290, 0x100002, 0x3000F8, 0x7000E8
    .word 0x500108, 0xFFFF0118
