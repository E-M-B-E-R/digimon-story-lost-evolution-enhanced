; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x77B8, 0x7868, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x89, 0, 0
    op41                   0xF
    op69                   L4710
    call_6                 L0424
    call_6                 L0080
    op54                   4, 0, 0
    call_6                 L48B4
    goto_10                L4648
L0080:
    flag_goto_47           L00D0, 0x451, 1
    flag_goto_47           L00D0, 0x4F2, 0
    actor_spawn_53         0x65, 0, 9, 0x191, 5, 0, 7, 2, 0, 0, 0
L00D0:
    flag_goto_47           L0160, 0x451, 1
    flag_goto_47           L0160, 0x4F3, 1
    flag_goto_47           L0160, 0x4F4, 0
    actor_spawn_53         0x6A, 0, 9, 0x193, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, 0, 0xA, 0x1EF, 3, 0, 7, 2, 0, 0, 0
L0160:
    flag_goto_47           L0250, 0x451, 1
    flag_goto_47           L0250, 0x4F6, 1
    flag_goto_47           L0250, 0x4F7, 0
    actor_spawn_53         0x77, 0, 9, 0x193, 0x28, 2, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 0xA, 0x1FA, 0x28, 2, 7, 2, 0, 0, 0
    actor_spawn_53         0x79, 0, 0xB, 0x253, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7C, 0, 0xC, 0x1D2, 3, 0, 7, 2, 0, 0, 0
L0250:
    flag_goto_47           L0340, 0x451, 1
    flag_goto_47           L0340, 0x4F7, 1
    flag_goto_47           L0340, 0x4F8, 0
    actor_spawn_53         0x77, 0, 9, 0x193, 0x28, 2, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 0xA, 0x1FA, 0x28, 2, 7, 2, 0, 0, 0
    actor_spawn_53         0x79, 0, 0xB, 0x253, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7C, 0, 0xC, 0x1D2, 3, 0, 7, 2, 0, 0, 0
L0340:
    flag_goto_47           L03A0, 0x451, 1
    flag_goto_47           L03A0, 0x4F3, 1
    flag_goto_47           L03A0, 0x4FA, 0
    actor_spawn_53         0x65, L3920, 0x12, 0x191, 5, 1, 7, 2, 0, 0, 0
L03A0:
    flag_goto_47           L03E0, 0x4F9, 1
    actor_spawn_53         0x7E, L3A44, 0x13, 0x193, 3, 1, 7, 2, 0, 0, 0
L03E0:
    flag_goto_47           L0420, 0x4F9, 1
    actor_spawn_53         0x7A, L4030, 0x14, 0x1FA, 3, 1, 7, 2, 0, 0, 0
L0420:
    ret_7
L0424:
    op52                   0, L461C, 1, 0
    op52                   1, L216C, 1, 0
    op52                   2, L1AF4, 1, 0
    op52                   3, L0AE4, 1, 0
    op52                   5, L048C, 1, 0
    ret_7
L048C:
    flag_goto_47           L04B8, 0x451, 1
    flag_goto_47           L04B8, 0x4F2, 0
    set_handler_55         L04BC
    run_handler_56
L04B8:
    exit_0
L04BC:
    flag_set_45            0x4F2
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
    actor_place_77         0, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x66, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x191, 0x3B9
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x191, 0x3BA
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  0x5F, -1, 0x5D, -1, 0x5E
    op103                  0x26
    op104                  0x18
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L07E4, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4F2
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L07E4:
    draw_68                1, 0, 0x10, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4F3
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x191, 0x3BB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x191, 0x3BC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x191, 0x3BD
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x191, 0x3BE
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x85, 0x67, 0
    ret_7
L0AE4:
    flag_goto_47           L0B20, 0x451, 1
    flag_goto_47           L0B20, 0x4F3, 1
    flag_goto_47           L0B20, 0x4F4, 0
    set_handler_55         L0B24
    run_handler_56
L0B20:
    exit_0
L0B24:
    flag_set_45            0x4F4
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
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
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x69, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_set_pose_114     8, 1, 1, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    op81                   0xA, 3, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1EF, 0x3BF
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3C0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1EF, 0x3C1
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_place_77         9, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3C2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    op81                   0xA, 3, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1EF, 0x3C3
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3C4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xA, 3, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1EF, 0x3C5
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x60, -1, -1, 0x61
    op103                  0x26
    op104                  0x18
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1170, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4F4
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1170:
    draw_68                1, 0, 0x10, 0
    camera_set_72          0x70, 0x134, 0, 0
    wait_camera_73         0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4F5
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3C6
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1EF, 0x3C7
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    spawn_slot_22          0, L1ABC
    sound_play_43          0x65
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3C8
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 3, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_spawn_53         0x70, 0, 0xB, 0x1FA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 7, 0
    textbox_open_90        0, 9, 0
    say_93                 0xB, 0x1FA, 0x3C9
    textbox_close_92
    op81                   8, 4, 0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xB, 0
    actor_place_77         0xB, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 7, 0
    camera_set_72          0x70, 0x134, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1FA, 0x3CA
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3CB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1FA, 0x3CC
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3CD
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1FA, 0x3CE
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_place_77         0xB, -1, 0x72, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1FA, 0x3CF
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x62, -1, 0x63, -1
    op103                  0x26
    op104                  0x18
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L17B4, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4F4
    flag_clear_46          0x4F5
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L17B4:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4F6
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3D0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1FA, 0x3D1
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3D2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1FA, 0x3D3
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3D4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x74, 0x2000, 0
    actor_place_77         0xB, -1, 0x74, 0x2000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xB, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x85, 0x69, 0
    ret_7
L1ABC:
    obj_create_59          0, 0x9E1, 0, 0xF0, 0x198, 0xF, 0, 0x64, 2, 0
    wait_frames_11         0x5A
    exit_0
L1AF4:
    flag_goto_47           L1B30, 0x451, 1
    flag_goto_47           L1B30, 0x4F6, 1
    flag_goto_47           L1B30, 0x4F7, 0
    set_handler_55         L1B34
    run_handler_56
L1B30:
    exit_0
L1B34:
    flag_set_45            0x4F7
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0xC, 3, 3, 0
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
    actor_place_77         0, -1, 0x74, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x74, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    sound_play_43          0x56
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x140, 0xC8, 0x8000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    camera_set_72          0xA0, 0x34, 0x3000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3D5
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x3000, 0
    wait_camera_73         0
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
    warp_70                0x85, 0x74, 0
    ret_7
L216C:
    flag_goto_47           L21A8, 0x451, 1
    flag_goto_47           L21A8, 0x4F7, 1
    flag_goto_47           L21A8, 0x4F8, 0
    set_handler_55         L21AC
    run_handler_56
L21A8:
    exit_0
L21AC:
    flag_set_45            0x4F8
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0xC, 3, 3, 0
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
    actor_place_77         0, -1, 0x75, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x75, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_set_72          0xA0, 0x34, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     9, 0x29, -1, 0
    actor_set_frame_79     0xA, 0x29, -1, 0
    op80                   9, 0
    op80                   0xA, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3D6
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3D7
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3D8
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         8, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_frame_79     8, 0x32, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3D9
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    sound_play_43          0xA
    op97
    op105
    op101                  0x65, -1, -1, 0x64, -1
    op103                  0x27
    op104                  0x18
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L2594, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4F8
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2594:
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 3, 7, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4F9
    flag_set_45            0x91B
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3DA
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     0xC, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3DB
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    op81                   0xC, 1, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3DC
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0x1E
    spawn_slot_22          0, L38B4
    sound_play_43          0x65
    actor_place_77         0xC, -1, 0, 0, 0
    wait_actor_idle_78     0xC, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3DD
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x39F, 1
    say_93                 0, 0, 0x3DE
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3DF
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_spawn_53         0x79, 0, 0xD, 0x182, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op83                   0xB, 0
    op81                   0xD, 1, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0xF
    op81                   0xD, 4, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xD, 0x2C, -1, 0
    op80                   0xD, 0
    actor_set_pose_114     0xD, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3E0
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    op81                   8, 0, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3E1
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         0xA, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3E2
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    wait_frames_11         0xF
    op81                   0xD, 6, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3E3
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_place_77         8, -1, 0x7C, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         9, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3E4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xD, 4, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3E5
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3E6
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3E7
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3E8
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3E9
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    op81                   0xD, 1, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0xF
    op81                   0xD, 1, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3EA
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3EB
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xD, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    op124                  4, 0x20000000
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3EC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 6, 0
    op81                   0xA, 6, 0
    op81                   0xD, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    op82                   0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3ED
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3EE
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3EF
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3F0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3F1
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    op81                   8, 2, 0
    op81                   0xD, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xD, 0
    wait_frames_11         0xF
    actor_place_77         0xD, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 1, 7, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_place_77         0xA, -1, 0x7E, 0x1000, 0
    actor_place_77         9, -1, 0x7E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0x1E
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3F6
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3F7
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         0xA, -1, 0x7F, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    wait_frames_11         0x2D
    actor_place_77         0xA, -1, 0x7A, 0x1000, 0
    actor_set_frame_79     0xA, 0xC, -1, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3F8
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3F9
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3FA
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3FB
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     0xD, 1, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3FC
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L38EC
    sound_play_43          0x65
    op83                   0xD, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3FD
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xC, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                0x87, 0x6E, 0
    ret_7
L38B4:
    obj_create_59          0, 0x9E1, 0, 0x120, 0xA0, 0xF, 0, 0x64, 2, 0
    wait_frames_11         0x5A
    exit_0
L38EC:
    obj_create_128         0, 0x9E1, 0, 0x7B, 0xF, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L3920:
    flag_goto_47           L394C, 0x451, 1
    flag_goto_47           L394C, 0xAE5, 0
    set_handler_55         L397C
    run_handler_56
L394C:
    flag_goto_47           L3978, 0x451, 1
    flag_goto_47           L3978, 0xAE5, 1
    set_handler_55         L39E4
    run_handler_56
L3978:
    exit_0
L397C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x191, 0xD01
    textbox_close_92
    flag_set_45            0xAE5
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L39E4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x191, 0xD02
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3A44:
    flag_goto_47           L3A80, 0x451, 1
    flag_goto_47           L3A80, 0x4FA, 1
    flag_goto_47           L3A80, 0x461, 0
    set_handler_55         L3C60
    run_handler_56
L3A80:
    flag_goto_47           L3ABC, 0x451, 1
    flag_goto_47           L3ABC, 0x461, 1
    flag_goto_47           L3ABC, 0x462, 0
    set_handler_55         L3CC0
    run_handler_56
L3ABC:
    flag_goto_47           L3AF8, 0x451, 1
    flag_goto_47           L3AF8, 0x462, 1
    flag_goto_47           L3AF8, 0x463, 0
    set_handler_55         L3D20
    run_handler_56
L3AF8:
    flag_goto_47           L3B34, 0x451, 1
    flag_goto_47           L3B34, 0x463, 1
    flag_goto_47           L3B34, 0x464, 0
    set_handler_55         L3D80
    run_handler_56
L3B34:
    flag_goto_47           L3B70, 0x451, 1
    flag_goto_47           L3B70, 0x464, 1
    flag_goto_47           L3B70, 0xAE7, 0
    set_handler_55         L3DE0
    run_handler_56
L3B70:
    flag_goto_47           L3B9C, 0x451, 1
    flag_goto_47           L3B9C, 0xAE7, 1
    set_handler_55         L3E48
    run_handler_56
L3B9C:
    flag_goto_47           L3BB8, 0x452, 1
    set_handler_55         L3EA8
    run_handler_56
L3BB8:
    flag_goto_47           L3BF4, 0x453, 1
    flag_goto_47           L3BF4, 0x465, 0
    flag_goto_47           L3BF4, 0xB2E, 0
    set_handler_55         L3F08
    run_handler_56
L3BF4:
    flag_goto_47           L3C30, 0x453, 1
    flag_goto_47           L3C30, 0x465, 0
    flag_goto_47           L3C30, 0xB2E, 1
    set_handler_55         L3F70
    run_handler_56
L3C30:
    flag_goto_47           L3C5C, 0x453, 1
    flag_goto_47           L3C5C, 0x465, 1
    set_handler_55         L3FD0
    run_handler_56
L3C5C:
    exit_0
L3C60:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xD05
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3CC0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xD06
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3D20:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xD07
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3D80:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xD08
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3DE0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xD09
    textbox_close_92
    flag_set_45            0xAE7
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3E48:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xD0A
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3EA8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xE9A
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3F08:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xF35
    textbox_close_92
    flag_set_45            0xB2E
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3F70:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xF36
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3FD0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xF37
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4030:
    flag_goto_47           L406C, 0x451, 1
    flag_goto_47           L406C, 0x4FA, 1
    flag_goto_47           L406C, 0x461, 0
    set_handler_55         L424C
    run_handler_56
L406C:
    flag_goto_47           L40A8, 0x451, 1
    flag_goto_47           L40A8, 0x461, 1
    flag_goto_47           L40A8, 0x462, 0
    set_handler_55         L42AC
    run_handler_56
L40A8:
    flag_goto_47           L40E4, 0x451, 1
    flag_goto_47           L40E4, 0x462, 1
    flag_goto_47           L40E4, 0x463, 0
    set_handler_55         L430C
    run_handler_56
L40E4:
    flag_goto_47           L4120, 0x451, 1
    flag_goto_47           L4120, 0x463, 1
    flag_goto_47           L4120, 0x464, 0
    set_handler_55         L436C
    run_handler_56
L4120:
    flag_goto_47           L415C, 0x451, 1
    flag_goto_47           L415C, 0x464, 1
    flag_goto_47           L415C, 0xAE9, 0
    set_handler_55         L43CC
    run_handler_56
L415C:
    flag_goto_47           L4188, 0x451, 1
    flag_goto_47           L4188, 0xAE9, 1
    set_handler_55         L4434
    run_handler_56
L4188:
    flag_goto_47           L41A4, 0x452, 1
    set_handler_55         L4494
    run_handler_56
L41A4:
    flag_goto_47           L41E0, 0x453, 1
    flag_goto_47           L41E0, 0x465, 0
    flag_goto_47           L41E0, 0xB2F, 0
    set_handler_55         L44F4
    run_handler_56
L41E0:
    flag_goto_47           L421C, 0x453, 1
    flag_goto_47           L421C, 0x465, 0
    flag_goto_47           L421C, 0xB2F, 1
    set_handler_55         L455C
    run_handler_56
L421C:
    flag_goto_47           L4248, 0x453, 1
    flag_goto_47           L4248, 0x465, 1
    set_handler_55         L45BC
    run_handler_56
L4248:
    exit_0
L424C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xD0D
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L42AC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xD0E
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L430C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xD0F
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L436C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xD10
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L43CC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xD11
    textbox_close_92
    flag_set_45            0xAE9
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4434:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xD12
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L4494:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xE9B
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L44F4:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xF38
    textbox_close_92
    flag_set_45            0xB2F
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L455C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xF39
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L45BC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xF3A
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L461C:
    set_handler_55         L4628
    exit_0
L4628:
    call_6                 L4898
    obj_destroy_51         0
    warp_70                0x87, 1, 0
L4648:
    op158
    op153                  0, 0
    op176
    op57
L4660:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L4700, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L46E0, 0, 0
    op175                  1
    branch5_5              L46E8
L46E0:
    op175                  0
L46E8:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L4700:
    wait_frames_11         0
    jump_1                 L4660
L4710:
    set_handler_55         L471C
    exit_0
L471C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L4760, 0x77, 1
    goto_10                L4770
L4760:
    op57
    set_handler_55         0
    ret_7
L4770:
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
    spawn_slot_22          0, L7764
    wait_frames_11         0x5A
    op26                   0
    call_6                 L4898
    flag_goto_47           L4870, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L4870:
    flag_goto_47           L4898, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L4898:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L48B4:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L48E8:
    set_handler_55         L48F4
    exit_0
L48F4:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L4E84, 0x65, 1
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
    flag_goto_47           L4DBC, 0x577, 1
    flag_goto_47           L4DBC, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L4DBC:
    flag_goto_47           L4E5C, 0x453, 0
    flag_goto_47           L4DF4, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L4DF4:
    flag_goto_47           L4E1C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L4E1C:
    flag_goto_47           L4E44, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L4E44:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L4E5C:
    flag_goto_47           L4E84, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L4E84:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L4EA8:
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
    if_var_goto_21         L4F94, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4F94:
    if_var_goto_21         L4FD0, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4FD0:
    if_var_goto_21         L50C8, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L60EC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L5BF4
L50C8:
    set_handler_55         0
    ret_7
L50D4:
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
    if_var_goto_21         L51C0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L51C0:
    if_var_goto_21         L5390, 0x5000, -1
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
    spawn_slot_22          0, L612C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5360, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5338, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5338:
    flag_goto_47           L5360, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5360:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L5BF4
L5390:
    set_handler_55         0
    ret_7
L539C:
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
    if_var_goto_21         L5488, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5488:
    if_var_goto_21         L5658, 0x5000, -1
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
    spawn_slot_22          0, L616C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5628, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5600, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5600:
    flag_goto_47           L5628, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5628:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L5BF4
L5658:
    set_handler_55         0
    ret_7
L5664:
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
    if_var_goto_21         L5750, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5750:
    if_var_goto_21         L5920, 0x5000, -1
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
    spawn_slot_22          0, L61AC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L58F0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L58C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L58C8:
    flag_goto_47           L58F0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L58F0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L5BF4
L5920:
    set_handler_55         0
    ret_7
L592C:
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
    if_var_goto_21         L5A18, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5A18:
    if_var_goto_21         L5BE8, 0x5000, -1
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
    spawn_slot_22          0, L61AC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5BB8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5B90, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5B90:
    flag_goto_47           L5BB8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5BB8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L5BF4
L5BE8:
    set_handler_55         0
    ret_7
L5BF4:
    op19                   1, 0
    op97
    if_var_goto_21         L5C2C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L5C2C:
    if_var_goto_21         L5C54, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L5C54:
    op153                  0, 0
    if_var_goto_21         L5CA0, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L5CA0:
    if_var_goto_21         L5D00, 1, 0
    flag_goto_47           L5CD8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5CD8:
    flag_goto_47           L5D00, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5D00:
    if_var_goto_21         L5D28, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L5D28:
    if_var_goto_21         L5D50, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L5D50:
    if_var_goto_21         L5D78, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L5D78:
    if_var_goto_21         L5DA0, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L5DA0:
    if_var_goto_21         L5DC8, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L5DC8:
    if_var_goto_21         L5DF0, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L5DF0:
    if_var_goto_21         L5E18, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L5E18:
    if_var_goto_21         L5E40, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L5E40:
    if_var_goto_21         L5E68, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L5E68:
    if_var_goto_21         L5E90, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L5E90:
    if_var_goto_21         L5EB8, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L5EB8:
    if_var_goto_21         L5EE0, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L5EE0:
    if_var_goto_21         L5F08, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L5F08:
    if_var_goto_21         L5F30, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L5F30:
    if_var_goto_21         L5F58, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L5F58:
    if_var_goto_21         L5F80, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L5F80:
    if_var_goto_21         L5FA8, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L5FA8:
    if_var_goto_21         L5FD0, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L5FD0:
    if_var_goto_21         L5FF8, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L5FF8:
    if_var_goto_21         L6020, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L6020:
    if_var_goto_21         L6048, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L6048:
    if_var_goto_21         L6070, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L6070:
    if_var_goto_21         L6098, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L6098:
    if_var_goto_21         L60C0, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L60C0:
    if_var_goto_21         L60E8, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L60E8:
    ret_7
L60EC:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L612C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L616C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L61AC:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L61EC:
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
L62C4:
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
L639C:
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
L6474:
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
L654C:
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
L6624:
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
L66FC:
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
L67D4:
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
L68AC:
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
L6984:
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
L6A5C:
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
L6B34:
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
L6C0C:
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
L6DA0:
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
L6F34:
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
    spawn_slot_22          0, L7030
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L7030:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L706C:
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
    spawn_slot_22          0, L7168
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L7168:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L71A4:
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
    spawn_slot_22          0, L740C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L740C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L7448:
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
    spawn_slot_22          0, L76B0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L76B0:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L76EC:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L7728:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L7764:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L77B4:
    exit_0
.data
; data tables
    .word 0x108007F, 0x7E00A4, 0x900120, 0x130007D, 0x7C0098, 0xA00120, 0x110007B, 0x7A00A8
    .word 0xA00100, 0x1080079, 0x780094, 0xA40148, 0x1280077, 0x7600B4, 0xAC0138, 0x1600075
    .word 0x7400C0, 0x13001C0, 0x1200073, 0x720198, 0x1A40108, 0xF80071, 0x7001AC, 0x1F00180
    .word 0xF0006F, 0x6E0198, 0x19000E0, 0xF8006D, 0x6C0184, 0x18C0108, 0x108006B, 0x6A017C
    .word 0x1840118, 0xE00069, 0x6801A0, 0x1C00120, 0x2300067, 0x660248, 0x2600260, 0x2700065
    .word 0x640258, 0x2780230, 0x1B00000, 0xFFFF02B8, 0x1800000, 0x1A002C0, 0x18002D0, 0x16002E0
    .word 0x102D0, 0xC80150, 0xB80170, 0xC00180, 0xD00160, 0x1D00002, 0x1C00138, 0x1A00140
    .word 0x1B00130, 0x30128, 0x1C80110, 0x1B80130, 0x1C00140, 0x1D00120, 0x1D00004, 0x1F00228
    .word 0x2000218, 0x1E00220, 0x50230, 0x2800240, 0x2880230, 0x2780210, 0x2700220
    .byte 0xFF, 0xFF
