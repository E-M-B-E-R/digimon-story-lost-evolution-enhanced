; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5C50, 0x5CAC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x21, 0, 0
    op41                   0x14
    op69                   L2BA8
    flag_goto_47           L0088, 0x68, 1
    flag_goto_47           L0088, 0x4B0, 1
    flag_goto_47           L0088, 0x4B8, 0
    call_6                 L23A4
L0088:
    flag_goto_47           L00C0, 0x44F, 1
    flag_goto_47           L00C0, 0x4B1, 1
    flag_goto_47           L00C0, 0x4B2, 0
    call_6                 L1FC0
L00C0:
    stage_trigger_99       -1, L2D80
    call_6                 L01F4
    call_6                 L00FC
    op54                   4, 0, 0
    call_6                 L2D4C
    goto_10                L2AE0
L00FC:
    flag_goto_47           L01AC, 0x44E, 1
    flag_goto_47           L01AC, 0x495, 0
    actor_spawn_53         0x67, 0, 0xB, 0x185, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 0xC, 0x186, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, 0, 0xD, 0x187, 1, 1, 7, 2, 0, 0, 0
L01AC:
    flag_goto_47           L01EC, 0x7D3, 0
    actor_spawn_53         0x258, L29A8, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L01EC:
    ret_7
L01F0:
    ret_7
L01F4:
    op52                   0, L2A88, 1, 0
    op52                   1, L2AB4, 1, 0
    op52                   2, L0234, 1, 0
    ret_7
L0234:
    flag_goto_47           L0260, 0x495, 0
    flag_goto_47           L0260, 0x44E, 1
    set_handler_55         L0264
    run_handler_56
L0260:
    exit_0
L0264:
    op41                   -1
    op41                   0x2D
    flag_set_45            0x495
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
    camera_set_72          0x160, 0x1E, 0x2000, 0
    wait_camera_73         0
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_set_pose_114     8, 1, 1, 0
    actor_spawn_53         0x64, 0, 9, 0x181, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x64, 0, 0xA, 0x182, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    actor_place_77         9, -1, 0x66, 0x1000, 0
    actor_place_77         0xA, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xB, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 1, 0
    say_93                 0xB, 0x185, 0x11C
    textbox_close_92
    actor_set_pose_114     0xB, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 3, 0
    say_93                 0xC, 0x186, 0x11D
    textbox_close_92
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x187, 0x11E
    textbox_close_92
    actor_set_pose_114     0xD, 1, 7, 0
    camera_set_72          0x160, 0x1E, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x11F
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x120
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    op81                   0xB, 0, 0
    op81                   0xC, 0, 0
    op81                   0xD, 0, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    op82                   0xC, 0
    op82                   0xD, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x186, 0x121
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x122
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x186, 0x123
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x124
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    op81                   0xB, 3, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x185, 0x125
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_pose_114     0xD, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x187, 0x126
    textbox_close_92
    actor_set_pose_114     0xD, 1, 7, 0
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x185, 0x127
    textbox_close_92
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 3, 0
    say_93                 0xC, 0x186, 0x128
    textbox_close_92
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x185, 0x129
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    op81                   0xC, 2, 0
    op81                   0xD, 2, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    op82                   0xD, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xD, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x186, 0x12A
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x12B
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 9, 8, 0xA, -1
    op103                  0x27
    op104                  0x12
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0C50, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x495
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0C50:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x496
    flag_set_45            0x44F
    flag_clear_46          0x44E
    wait_frames_11         0x1E
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x12C
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    op81                   0xB, 6, 0
    op81                   0xC, 6, 0
    op81                   0xD, 6, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    op82                   0xC, 0
    op82                   0xD, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x12D
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    op81                   0xC, 0, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x186, 0x12E
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x12F
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x130
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x131
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x132
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x135
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x136
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x137
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x138
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x139
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x13A
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x13B
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x13C
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x13D
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x13E
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x13F
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    sound_play_43          0x54
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x160, 0x1E, 0x8000, 0
    wait_camera_73         0
    sound_play_43          0x2764
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x185, 0x140
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_frame_79     0xC, 0x28, -1, 0
    sound_play_43          0x6E
    wait_frames_11         0x5A
    sound_wait_44          0x6E
    wait_frames_11         0xF
    actor_set_pose_114     0xC, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xD, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 3, 0
    say_93                 0xC, 0x186, 0x141
    textbox_close_92
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x187, 0x142
    textbox_close_92
    actor_set_pose_114     0xD, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x143
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x144
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x145
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    actor_set_pose_114     0xD, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x187, 0x146
    textbox_close_92
    actor_set_pose_114     0xD, 1, 7, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x185, 0x147
    textbox_close_92
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x187, 0x148
    textbox_close_92
    actor_set_pose_114     0xD, 1, 7, 0
    op81                   0xB, 3, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 3, 0
    say_93                 0xC, 0x186, 0x149
    textbox_close_92
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xD, 1, 3, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_place_77         0xD, -1, 0x6A, 0x2000, 0
    actor_place_77         0xB, -1, 0x6A, 0x2000, 0
    actor_place_77         0xC, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xC, -1, 0x6B, 0x2000, 0
    actor_place_77         0xC, -1, 0x6B, 0x2000, 0
    actor_place_77         0xB, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    op41                   -1
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0x150
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x151
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    op81                   8, 1, 0
    op81                   9, 1, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x152
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x195, 0x153
    textbox_close_92
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    actor_place_77         9, -1, 0x6F, 0x2000, 0
    actor_place_77         0xA, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x195, 0x154
    textbox_close_92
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
    warp_70                0x17, 0, 0
    ret_7
L1FC0:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6E, 0, 9, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6F, 0, 0xA, 0x181, 3, 0, 7, 2, 0, 0, 0
    flag_set_45            0x4B2
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x175
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x176
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x177
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x360, 1
    say_93                 0, 0, 0x178
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x179
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         9, -1, 0x64, 0x1000, 0
    actor_place_77         0xA, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    op83                   9, 0
    op83                   0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
    ret_7
L23A4:
    op88                   3, 0x1F
    op41                   -1
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6E, 0, 9, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6F, 0, 0xA, 0x181, 3, 0, 7, 2, 0, 0, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op19                   0, 0
    spawn_slot_22          0, L26D0
    sound_play_43          0x5A
    sound_wait_44          0x5A
    wait_frames_11         5
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op138
    op41                   0x14
    op19                   0, 1
    wait_frames_11         0x78
    op26                   0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x34, -1, 0
    op80                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x707
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x708
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_place_77         9, -1, 0x64, 0x1000, 0
    actor_place_77         0xA, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    op83                   9, 0
    op83                   0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    flag_clear_46          0x68
    op83                   8, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
    ret_7
L26D0:
    draw_68                0, 1, 0x12, 0xF
L26E4:
    op29                   0, 0
    if_var_goto_21         L2700, 0, 0
L2700:
    if_var_goto_21         L2994, 0, 1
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
L2994:
    wait_frames_11         0
    jump_1                 L26E4
L29A4:
    exit_0
L29A8:
    flag_goto_47           L29D8, 0x7D3, 0
    op115                  L29D8, 0, 7, 0
    set_handler_55         L29DC
    run_handler_56
L29D8:
    exit_0
L29DC:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xD, 3
    say_93                 0, 0, 0x7E8
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7D3
    flag_set_45            0x7D4
    op57
    ret_7
L2A88:
    set_handler_55         L2A94
    exit_0
L2A94:
    call_6                 L2D30
    obj_destroy_51         0
    warp_70                0x1C, 2, 0
L2AB4:
    set_handler_55         L2AC0
    exit_0
L2AC0:
    call_6                 L2D30
    obj_destroy_51         0
    warp_70                0x28, 0, 0
L2AE0:
    op158
    op153                  0, 0
    op176
    op57
L2AF8:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L2B98, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L2B78, 0, 0
    op175                  1
    branch5_5              L2B80
L2B78:
    op175                  0
L2B80:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L2B98:
    wait_frames_11         0
    jump_1                 L2AF8
L2BA8:
    set_handler_55         L2BB4
    exit_0
L2BB4:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L2BF8, 0x77, 1
    goto_10                L2C08
L2BF8:
    op57
    set_handler_55         0
    ret_7
L2C08:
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
    spawn_slot_22          0, L5BFC
    wait_frames_11         0x5A
    op26                   0
    call_6                 L2D30
    flag_goto_47           L2D08, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L2D08:
    flag_goto_47           L2D30, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L2D30:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2D4C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2D80:
    set_handler_55         L2D8C
    exit_0
L2D8C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L331C, 0x65, 1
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
    flag_goto_47           L3254, 0x577, 1
    flag_goto_47           L3254, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L3254:
    flag_goto_47           L32F4, 0x453, 0
    flag_goto_47           L328C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L328C:
    flag_goto_47           L32B4, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L32B4:
    flag_goto_47           L32DC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L32DC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L32F4:
    flag_goto_47           L331C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L331C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L3340:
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
    if_var_goto_21         L342C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L342C:
    if_var_goto_21         L3468, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3468:
    if_var_goto_21         L3560, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4584
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L408C
L3560:
    set_handler_55         0
    ret_7
L356C:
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
    if_var_goto_21         L3658, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3658:
    if_var_goto_21         L3828, 0x5000, -1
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
    spawn_slot_22          0, L45C4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L37F8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L37D0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L37D0:
    flag_goto_47           L37F8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L37F8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L408C
L3828:
    set_handler_55         0
    ret_7
L3834:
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
    if_var_goto_21         L3920, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3920:
    if_var_goto_21         L3AF0, 0x5000, -1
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
    spawn_slot_22          0, L4604
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3AC0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3A98, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3A98:
    flag_goto_47           L3AC0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3AC0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L408C
L3AF0:
    set_handler_55         0
    ret_7
L3AFC:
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
    if_var_goto_21         L3BE8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3BE8:
    if_var_goto_21         L3DB8, 0x5000, -1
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
    spawn_slot_22          0, L4644
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3D88, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3D60, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3D60:
    flag_goto_47           L3D88, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3D88:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L408C
L3DB8:
    set_handler_55         0
    ret_7
L3DC4:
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
    if_var_goto_21         L3EB0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3EB0:
    if_var_goto_21         L4080, 0x5000, -1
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
    spawn_slot_22          0, L4644
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4050, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4028, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4028:
    flag_goto_47           L4050, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4050:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L408C
L4080:
    set_handler_55         0
    ret_7
L408C:
    op19                   1, 0
    op97
    if_var_goto_21         L40C4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L40C4:
    if_var_goto_21         L40EC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L40EC:
    op153                  0, 0
    if_var_goto_21         L4138, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L4138:
    if_var_goto_21         L4198, 1, 0
    flag_goto_47           L4170, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4170:
    flag_goto_47           L4198, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4198:
    if_var_goto_21         L41C0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L41C0:
    if_var_goto_21         L41E8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L41E8:
    if_var_goto_21         L4210, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L4210:
    if_var_goto_21         L4238, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L4238:
    if_var_goto_21         L4260, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L4260:
    if_var_goto_21         L4288, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L4288:
    if_var_goto_21         L42B0, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L42B0:
    if_var_goto_21         L42D8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L42D8:
    if_var_goto_21         L4300, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L4300:
    if_var_goto_21         L4328, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L4328:
    if_var_goto_21         L4350, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L4350:
    if_var_goto_21         L4378, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L4378:
    if_var_goto_21         L43A0, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L43A0:
    if_var_goto_21         L43C8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L43C8:
    if_var_goto_21         L43F0, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L43F0:
    if_var_goto_21         L4418, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L4418:
    if_var_goto_21         L4440, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L4440:
    if_var_goto_21         L4468, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L4468:
    if_var_goto_21         L4490, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L4490:
    if_var_goto_21         L44B8, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L44B8:
    if_var_goto_21         L44E0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L44E0:
    if_var_goto_21         L4508, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L4508:
    if_var_goto_21         L4530, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L4530:
    if_var_goto_21         L4558, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L4558:
    if_var_goto_21         L4580, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L4580:
    ret_7
L4584:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L45C4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4604:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4644:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4684:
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
L475C:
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
L4834:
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
L490C:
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
L49E4:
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
L4ABC:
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
L4B94:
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
L4C6C:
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
L4D44:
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
L4E1C:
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
L4EF4:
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
L4FCC:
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
L50A4:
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
L5238:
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
L53CC:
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
    spawn_slot_22          0, L54C8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L54C8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5504:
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
    spawn_slot_22          0, L5600
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5600:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L563C:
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
    spawn_slot_22          0, L58A4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L58A4:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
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
    spawn_slot_22          0, L5B48
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5B48:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L5B84:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L5BC0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L5BFC:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5C4C:
    exit_0
.data
; data tables
    .word 0x1B00258, 0x6F0118, 0x8801D0, 0x1F0006E, 0x6D0098, 0xA801B0, 0x2B0006C, 0x6B0108
    .word 0xB80210, 0x240006A, 0x6500A0, 0xA00200, 0x1E00064, 0x660090, 0x8001C0, 0x2200069
    .word 0x680090, 0x7001E0, 0x2000067, 0x10080, 0x1B80250, 0x600000, 0xFFFF0190, 0x1D00002
    .word 0x1C000A8, 0x1A000B0, 0x1B000A0, 0x10098, 0x1D00240, 0x1E00221, 0x1D00200, 0x1C00220
    .word 0x500000, 0x310178, 0x100188, 0x300178, 0xFFFF0168
