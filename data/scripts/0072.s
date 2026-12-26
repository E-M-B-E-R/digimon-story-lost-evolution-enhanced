; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5B80, 0x5C9C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x4C, 0, 0
    op41                   0x1B
    op69                   L2AD8
    stage_trigger_99       -1, L2CB0
    call_6                 L0270
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L2C7C
    goto_10                L2A10
L008C:
    flag_goto_47           L014C, 0x450, 1
    flag_goto_47           L014C, 0x4D4, 1
    flag_goto_47           L014C, 0x4D5, 0
    actor_spawn_53         0x7E, 0, 9, 0x182, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7D, 0, 0xA, 0x1B9, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x80, 0, 0xB, 0x1B9, 1, 0, 7, 2, 0, 0, 0
L014C:
    flag_goto_47           L01BC, 0x9C1, 0
    actor_spawn_53         0x1F5, L5B7C, 0x12, 0x26F, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L5B7C, 0x13, 0x271, 4, 3, 7, 2, 0, 0, 0
L01BC:
    flag_goto_47           L022C, 0x9C1, 1
    actor_spawn_53         0x1F5, L5B7C, 0x12, 0x270, 1, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L5B7C, 0x13, 0x271, 5, 3, 7, 2, 0, 0, 0
L022C:
    flag_goto_47           L026C, 0x7E8, 0
    actor_spawn_53         0x258, L2250, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L026C:
    ret_7
L0270:
    op52                   0, L26D0, 1, 0
    op52                   1, L26FC, 1, 0
    op52                   2, L2728, 1, 0
    op52                   3, L2754, 1, 0
    op52                   4, L2328, 3, 0
    op52                   6, L0314, 1, 0
    op52                   7, L1490, 1, 0
    op52                   0x320, L2780, 1, 0
    ret_7
L0314:
    flag_goto_47           L0350, 0x450, 1
    flag_goto_47           L0350, 0x4D2, 1
    flag_goto_47           L0350, 0x4D3, 0
    set_handler_55         L0354
    run_handler_56
L0350:
    exit_0
L0354:
    flag_set_45            0x4D3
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
    actor_move_rel_76      0, -1, 0x10, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x65, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_spawn_53         0x65, 0, 9, 0x182, 3, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2E4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x195, 0x2E5
    textbox_close_92
    camera_set_72          0x32, 0x96, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    say_93                 0, 0x195, 0x2E6
    textbox_close_92
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2E7
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x195, 0x2E8
    textbox_close_92
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2E9
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x195, 0x2EA
    textbox_close_92
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 3, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2EB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2C, -1, 0
    op80                   8, 0
    wait_frames_11         0xF
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    actor_spawn_53         0x6E, 0, 0xA, 0x1B9, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x83, 0, 0xB, 0x1B9, 7, 0, 7, 2, 0, 0, 0
    actor_place_77         0xA, -1, 0x6B, 0x2000, 0
    actor_place_77         0xB, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_place_77         0xA, -1, 0x6C, 0x2000, 0
    actor_place_77         0xB, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xB, 3, 7, 0
    op81                   8, 4, 0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x6A, 0x1000, 0
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x2EC
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2ED
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1B9, 0x2EE
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2EF
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    op81                   0xA, 6, 0
    op81                   0xB, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x2F0
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    op81                   8, 6, 0
    op81                   9, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2F1
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1B9, 0x2F2
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x16, -1, 0x17, -1
    op103                  0x26
    op104                  7
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0E64, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4D3
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0E64:
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4D4
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x2F3
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_place_77         0xA, -1, 0x6E, 0x2000, 0
    actor_place_77         0xB, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2F4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         9, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0x3C
    actor_place_77         0xA, -1, 0x71, 0, 0
    wait_actor_idle_78     0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 5, 0
    textbox_open_90        0, 9, 0
    op124                  4, 0x20000000
    say_93                 9, 0x182, 0x2F5
    textbox_close_92
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op41                   0x2D
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x84, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    camera_set_72          0x14A, 0xD4, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x2F6
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         0xA, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x73, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x74, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x75, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x76, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op41                   -1
    obj_destroy_51         0
    warp_70                0x48, 0x84, 0
    ret_7
L1490:
    flag_goto_47           L14CC, 0x450, 1
    flag_goto_47           L14CC, 0x4D4, 1
    flag_goto_47           L14CC, 0x4D5, 0
    set_handler_55         L14D0
    run_handler_56
L14CC:
    exit_0
L14D0:
    flag_set_45            0x4D5
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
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
    actor_place_77         0, -1, 0x82, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x78, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x78, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_set_72          0x1C0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2F7
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x2F8
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1B9, 0x2F9
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2FA
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1B9, 0x2FB
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x2FC
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2FD
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         9, 5, 0x7F, 0x1000, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x2B, -1, 0
    wait_frames_11         0xF
    op81                   9, 3, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_spawn_53         0x81, 0, 0xC, 0x1D5, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 7, 0
    textbox_open_90        0, 9, 0
    say_93                 9, 0x1D5, 0x2FE
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x7C, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x2FF
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B9, 0x300
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         8, -1, 0x79, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x7A, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    op81                   0xB, 0, 0
    op81                   0xC, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    actor_place_77         9, -1, 0x7E, 0x2000, 0
    wait_actor_idle_78     9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x301
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xC, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x302
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x303
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x304
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    wait_frames_11         0x3C
L1D64:
    msg_setup_110          1, 0, 1, 0x306, 0x307, 0x306, 0x305
    if_var_goto_21         L1DE0, 0, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x308
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
L1DE0:
    if_var_goto_21         L1DF8, 0, 1
    branch2_2              L1E00
L1DF8:
    jump_1                 L1D64
L1E00:
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x309
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    sound_play_43          0xA
    op97
    op105
    op101                  0x19, -1, 0x18, -1, 0x1A
    op103                  0x26
    op104                  7
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1EDC, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4D5
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1EDC:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4D6
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1D5, 0x30A
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    spawn_slot_22          0, L2170
    spawn_slot_22          1, L21A8
    spawn_slot_22          2, L21E0
    spawn_slot_22          3, L2218
    sound_play_43          0x65
    actor_place_77         9, -1, 1, 0, 0
    actor_place_77         0xA, -1, 1, 0, 0
    actor_place_77         0xB, -1, 1, 0, 0
    actor_place_77         0xC, -1, 1, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_place_77         8, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2F, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x48, 0x7D, 0
    ret_7
L2170:
    obj_create_59          0, 0x9E1, 0, 0x258, 0x64, 0xF, 0, 0x5A, 2, 0
    wait_frames_11         0x5A
    exit_0
L21A8:
    obj_create_59          0, 0x9E1, 0, 0x240, 0x70, 0xF, 0, 0x5A, 2, 0
    wait_frames_11         0x5A
    exit_0
L21E0:
    obj_create_59          0, 0x9E1, 0, 0x228, 0x64, 0xF, 0, 0x5A, 2, 0
    wait_frames_11         0x5A
    exit_0
L2218:
    obj_create_59          0, 0x9E1, 0, 0x228, 0x7C, 0xF, 0, 0x5A, 2, 0
    wait_frames_11         0x5A
    exit_0
L2250:
    flag_goto_47           L2280, 0x7E8, 0
    op115                  L2280, 0, 7, 0
    set_handler_55         L2284
    run_handler_56
L2280:
    exit_0
L2284:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x37F, 1
    say_93                 0, 0, 0x7F0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7E8
    op57
    ret_7
L2328:
    flag_goto_47           L2344, 0x9C1, 0
    set_handler_55         L2348
    run_handler_56
L2344:
    exit_0
L2348:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 4, 0, 7, 2
    wait_frames_11         0x1E
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    actor_place_77         0, -1, 0x1FE, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    op141                  L2628, 0x37F, 1
    flag_set_45            0x9C1
    op118                  6
    actor_set_frame_79     0x13, 6, -1, 0
    sound_play_43          0x6C
    op80                   0x13, 0
    sound_wait_44          0x6C
    actor_set_frame_79     0x13, 5, -1, 0
    wait_frames_11         0xF
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     0x12, 2, -1, 0
    sound_play_43          0x61
    op80                   0x12, 0
    sound_wait_44          0x61
    actor_set_frame_79     0x12, 1, -1, 0
    wait_frames_11         0x1E
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    say_93                 0, 0, 0x759
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    call_6                 L2C60
    obj_destroy_51         0
    warp_70                0x48, 0x1FF, 0
    branch5_5              L26CC
L2628:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x758
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L26CC:
    ret_7
L26D0:
    set_handler_55         L26DC
    exit_0
L26DC:
    call_6                 L2C60
    obj_destroy_51         0
    warp_70                0x4D, 1, 0
L26FC:
    set_handler_55         L2708
    exit_0
L2708:
    call_6                 L2C60
    obj_destroy_51         0
    warp_70                0x4D, 0, 0
L2728:
    set_handler_55         L2734
    exit_0
L2734:
    call_6                 L2C60
    obj_destroy_51         0
    warp_70                0x49, 0, 0
L2754:
    set_handler_55         L2760
    exit_0
L2760:
    call_6                 L2C60
    obj_destroy_51         0
    warp_70                0x47, 0, 0
L2780:
    set_handler_55         L278C
    exit_0
L278C:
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
    actor_set_pose_114     0, 1, 5, 0
    op136                  4, 0
    if_var_goto_21         L299C, 0x5000, -1
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 5, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    actor_place_77         0, -1, 0x321, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_frame_79     0, 0x21, -1, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74B
    textbox_close_92
    wait_frames_11         0xF
    spawn_slot_22          0, L5AB4
    op83                   0, 0
    op27                   0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op83                   0, 0
    obj_destroy_51         0
    warp_70                0x40, 0, 0
L299C:
    if_var_goto_21         L2A04, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74A
    textbox_close_92
    actor_place_77         0, -1, 0x322, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2A04:
    set_handler_55         0
    ret_7
L2A10:
    op158
    op153                  0, 0
    op176
    op57
L2A28:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L2AC8, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L2AA8, 0, 0
    op175                  1
    branch5_5              L2AB0
L2AA8:
    op175                  0
L2AB0:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L2AC8:
    wait_frames_11         0
    jump_1                 L2A28
L2AD8:
    set_handler_55         L2AE4
    exit_0
L2AE4:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L2B28, 0x77, 1
    goto_10                L2B38
L2B28:
    op57
    set_handler_55         0
    ret_7
L2B38:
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
    spawn_slot_22          0, L5B2C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L2C60
    flag_goto_47           L2C38, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L2C38:
    flag_goto_47           L2C60, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L2C60:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2C7C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2CB0:
    set_handler_55         L2CBC
    exit_0
L2CBC:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L324C, 0x65, 1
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
    flag_goto_47           L3184, 0x577, 1
    flag_goto_47           L3184, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L3184:
    flag_goto_47           L3224, 0x453, 0
    flag_goto_47           L31BC, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L31BC:
    flag_goto_47           L31E4, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L31E4:
    flag_goto_47           L320C, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L320C:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L3224:
    flag_goto_47           L324C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L324C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L3270:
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
    if_var_goto_21         L335C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L335C:
    if_var_goto_21         L3398, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3398:
    if_var_goto_21         L3490, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L44B4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L3FBC
L3490:
    set_handler_55         0
    ret_7
L349C:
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
    if_var_goto_21         L3588, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3588:
    if_var_goto_21         L3758, 0x5000, -1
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
    spawn_slot_22          0, L44F4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3728, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3700, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3700:
    flag_goto_47           L3728, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3728:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3FBC
L3758:
    set_handler_55         0
    ret_7
L3764:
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
    if_var_goto_21         L3850, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3850:
    if_var_goto_21         L3A20, 0x5000, -1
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
    spawn_slot_22          0, L4534
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L39F0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L39C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L39C8:
    flag_goto_47           L39F0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L39F0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3FBC
L3A20:
    set_handler_55         0
    ret_7
L3A2C:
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
    if_var_goto_21         L3B18, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3B18:
    if_var_goto_21         L3CE8, 0x5000, -1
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
    spawn_slot_22          0, L4574
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3CB8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3C90, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3C90:
    flag_goto_47           L3CB8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3CB8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3FBC
L3CE8:
    set_handler_55         0
    ret_7
L3CF4:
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
    if_var_goto_21         L3DE0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3DE0:
    if_var_goto_21         L3FB0, 0x5000, -1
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
    spawn_slot_22          0, L4574
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3F80, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3F58, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3F58:
    flag_goto_47           L3F80, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3F80:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3FBC
L3FB0:
    set_handler_55         0
    ret_7
L3FBC:
    op19                   1, 0
    op97
    if_var_goto_21         L3FF4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3FF4:
    if_var_goto_21         L401C, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L401C:
    op153                  0, 0
    if_var_goto_21         L4068, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L4068:
    if_var_goto_21         L40C8, 1, 0
    flag_goto_47           L40A0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L40A0:
    flag_goto_47           L40C8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L40C8:
    if_var_goto_21         L40F0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L40F0:
    if_var_goto_21         L4118, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L4118:
    if_var_goto_21         L4140, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L4140:
    if_var_goto_21         L4168, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L4168:
    if_var_goto_21         L4190, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L4190:
    if_var_goto_21         L41B8, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L41B8:
    if_var_goto_21         L41E0, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L41E0:
    if_var_goto_21         L4208, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L4208:
    if_var_goto_21         L4230, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L4230:
    if_var_goto_21         L4258, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L4258:
    if_var_goto_21         L4280, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L4280:
    if_var_goto_21         L42A8, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L42A8:
    if_var_goto_21         L42D0, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L42D0:
    if_var_goto_21         L42F8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L42F8:
    if_var_goto_21         L4320, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L4320:
    if_var_goto_21         L4348, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L4348:
    if_var_goto_21         L4370, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L4370:
    if_var_goto_21         L4398, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L4398:
    if_var_goto_21         L43C0, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L43C0:
    if_var_goto_21         L43E8, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L43E8:
    if_var_goto_21         L4410, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L4410:
    if_var_goto_21         L4438, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L4438:
    if_var_goto_21         L4460, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L4460:
    if_var_goto_21         L4488, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L4488:
    if_var_goto_21         L44B0, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L44B0:
    ret_7
L44B4:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L44F4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4534:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4574:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L45B4:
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
L468C:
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
L4764:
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
L483C:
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
L4914:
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
L49EC:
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
L4AC4:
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
L4B9C:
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
L4C74:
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
L4D4C:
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
L4E24:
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
L4EFC:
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
L4FD4:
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
L5168:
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
L52FC:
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
    spawn_slot_22          0, L53F8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L53F8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5434:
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
    spawn_slot_22          0, L5530
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5530:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L556C:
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
    spawn_slot_22          0, L57D4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L57D4:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L5810:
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
    spawn_slot_22          0, L5A78
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5A78:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L5AB4:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L5AF0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L5B2C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5B7C:
    exit_0
.data
; data tables
    .word 0x700322, 0x3210048, 0x600040, 0x580320, 0x2580054, 0x5001A0, 0x7801FF, 0x1FE010C
    .word 0x1000060, 0x9001F5, 0x1F400D8, 0xF80050, 0x1A00084, 0x830150, 0x1140198, 0x1E00082
    .word 0x8100C0, 0xD80290, 0x2280080, 0x7F0064, 0x5C0268, 0x258007E, 0x7D0064, 0x700240
    .word 0x228007C, 0x7B007C, 0x840218, 0x200007A, 0x790090, 0x980210, 0x1D00078, 0x7700B8
    .word 0x13C01C8, 0x1F00076, 0x7500C8, 0xD80210, 0x1E00074, 0x7300F0, 0x1080210, 0x1E00072
    .word 0x710120, 0x12801F0, 0x1C00070, 0x6F0160, 0x1300160, 0x178006E, 0x6D0124, 0xF00120
    .word 0x134006C, 0x6B0104, 0x1140158, 0x130006A, 0x6900E8, 0xF40154, 0x1780068, 0x670104
    .word 0xF800B0, 0x1000066, 0x6500D0, 0xC800F0, 0x700064, 0x88, 0x10002A0, 0x2A00001
    .word 0x201A0, 0x1B80190, 0x600003, 0x400C0, 0x540058, 0x700005, 0xFFFF0048, 0x400320
    .word 0x500050, 0x700048, 0x600058, 0x70060, 0xD001E0, 0xC801D0, 0xB801F0, 0xC00200
    .word 0x500006, 0x1000088, 0x1200030, 0x700040, 0x50098, 0x600060, 0x500040, 0x480050
    .word 0x580070, 0x2F00000, 0x2D10118, 0x2B00128, 0x2D00118, 0x10108, 0x1B802F0, 0x1C802D1
    .word 0x1B802B0, 0x1A802D0, 0x1800002, 0x16101D0, 0x14001E0, 0x16001D0, 0x301C0, 0xA80050
    .word 0xB80031, 0xA80010, 0x980030, 0x600004, 0x500110, 0x700108, 0x8000F8, 0xFFFF0100
