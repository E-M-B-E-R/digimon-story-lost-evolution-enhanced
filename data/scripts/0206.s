; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4950, 0x49C4, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xD2, 0, 0
    op41                   0x1F
    op69                   L18A8
    stage_trigger_99       -1, L1A80
    call_6                 L02C0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L1A4C
    goto_10                L17E0
L008C:
    flag_goto_47           L00DC, 0x6E3, 1
    flag_goto_47           L00DC, 0x6E4, 0
    actor_spawn_53         0x190, L1240, 0x12, 0x1E7, 5, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L012C, 0x6E6, 1
    flag_goto_47           L012C, 0x6E7, 0
    actor_spawn_53         0x190, L1240, 0x12, 0x1E7, 5, 1, 7, 2, 0, 0, 0
L012C:
    flag_goto_47           L01DC, 0x6E5, 1
    flag_goto_47           L01DC, 0x6E6, 0
    actor_spawn_53         0x191, L494C, 0x12, 0x1E7, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x192, L494C, 0x13, 0x1E6, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x193, L494C, 0x14, 0x1F1, 3, 0, 7, 2, 0, 0, 0
L01DC:
    flag_goto_47           L024C, 0x9CF, 0
    actor_spawn_53         0x1F5, L494C, 0x15, 0x26E, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L494C, 0x16, 0x271, 4, 3, 7, 2, 0, 0, 0
L024C:
    flag_goto_47           L02BC, 0x9CF, 1
    actor_spawn_53         0x1F5, L494C, 0x15, 0x270, 0, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L494C, 0x16, 0x271, 5, 3, 7, 2, 0, 0, 0
L02BC:
    ret_7
L02C0:
    op52                   0, L1788, 1, 0
    op52                   1, L17B4, 1, 0
    op52                   2, L13E0, 3, 0
    op52                   3, L0328, 1, 0
    op52                   4, L0CA0, 1, 0
    ret_7
L0328:
    flag_goto_47           L0354, 0x6E5, 1
    flag_goto_47           L0354, 0x6E6, 0
    set_handler_55         L0358
    run_handler_56
L0354:
    exit_0
L0358:
    flag_set_45            0x994
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 7, 0
    actor_set_pose_114     0x13, 3, 3, 0
    actor_set_pose_114     0x14, 3, 3, 0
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
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    camera_set_72          0x62, 0x10, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    op81                   0x13, 3, 0
    sound_play_43          0x6A
    op82                   0x13, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x1E6, 0xB4C
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    op81                   0x12, 2, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1E7, 0xB4D
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x66, 0x1000, 0
    actor_set_frame_79     0x12, 0x10, -1, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 7, 0
    actor_place_77         0x13, -1, 0x190, 0x2000, 0
    wait_actor_idle_78     0x13, 0
    actor_set_pose_114     0x13, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x1E6, 0xB4E
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    op81                   0x13, 3, 0
    sound_play_43          0x6A
    op82                   0x13, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x13, 3, 5, 0
    actor_place_77         0x13, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     0x13, 0
    actor_set_pose_114     0x13, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x1E6, 0xB4F
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x4A, -1, -1
    op103                  0x27
    op104                  0xF
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0908, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x994
    flag_goto_47           L08E0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L08E0:
    flag_goto_47           L0908, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0908:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x6E6
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x1E6, 0xB50
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    actor_place_77         0x12, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1E7, 0xB51
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    op81                   0x13, 4, 0
    sound_play_43          0x6A
    op82                   0x13, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x13, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1E7, 0xB52
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    op81                   0x13, 1, 0
    sound_play_43          0x6A
    op82                   0x13, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x13, 3, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x1E6, 0xB53
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    op81                   0x13, 5, 0
    sound_play_43          0x6A
    op82                   0x13, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L0C68
    sound_play_43          0x65
    actor_place_77         0x13, -1, 0, 0, 0
    wait_actor_idle_78     0x13, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    op81                   8, 2, 0
    op81                   0x12, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0x12, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x12, 0
    op83                   0x13, 0
    op83                   0x14, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xCE, 0x65, 0
    ret_7
L0C68:
    obj_create_59          0, 0x9E1, 0, 0xD0, 0x90, 0xF, 0, 0x78, 3, 0
    wait_frames_11         0x5A
    exit_0
L0CA0:
    flag_goto_47           L0CCC, 0x6E5, 1
    flag_goto_47           L0CCC, 0x6E6, 0
    set_handler_55         L0CD0
    run_handler_56
L0CCC:
    exit_0
L0CD0:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 7, 0
    actor_set_pose_114     0x13, 3, 3, 0
    actor_set_pose_114     0x14, 3, 3, 0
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
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x69, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      0x14, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0x14, 0
    op81                   0x14, 0, 0
    sound_play_43          0x6A
    op82                   0x14, 0
    wait_frames_11         0xF
    actor_place_77         0x14, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1F1, 0xB54
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    wait_frames_11         0x3C
    msg_setup_110          3, 0, 8, 0xB55, 0xB56, 0xB57, 0xB58
    if_var_goto_21         L0FD0, 0, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1F1, 0xB59
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
L0FD0:
    if_var_goto_21         L102C, 0, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1F1, 0xB5A
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
L102C:
    if_var_goto_21         L1088, 0, 2
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1F1, 0xB5B
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
L1088:
    if_var_goto_21         L10E4, 0, 3
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1F1, 0xB5C
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
L10E4:
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         0x14, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x193, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 3, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x12, 0
    op83                   0x13, 0
    op83                   0x14, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xCE, 0x6B, 0
    ret_7
L1240:
    flag_goto_47           L126C, 0x6E3, 1
    flag_goto_47           L126C, 0x6E4, 0
    set_handler_55         L12B8
    run_handler_56
L126C:
    flag_goto_47           L1288, 0x6E4, 1
    set_handler_55         L1320
    run_handler_56
L1288:
    flag_goto_47           L12B4, 0x6E6, 1
    flag_goto_47           L12B4, 0x6E7, 0
    set_handler_55         L1380
    run_handler_56
L12B4:
    exit_0
L12B8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1E7, 0xA17
    textbox_close_92
    flag_set_45            0x6E4
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1320:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1E7, 0xA18
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1380:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1E7, 0xA19
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L13E0:
    flag_goto_47           L13FC, 0x9CF, 0
    set_handler_55         L1400
    run_handler_56
L13FC:
    exit_0
L1400:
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
    op141                  L16E0, 0x38D, 1
    flag_set_45            0x9CF
    op118                  0x15
    actor_set_frame_79     0x16, 6, -1, 0
    sound_play_43          0x6C
    op80                   0x16, 0
    sound_wait_44          0x6C
    actor_set_frame_79     0x16, 5, -1, 0
    wait_frames_11         0xF
    camera_look_at_74      0x15, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     0x15, 2, -1, 0
    sound_play_43          0x61
    op80                   0x15, 0
    sound_wait_44          0x61
    actor_set_frame_79     0x15, 1, -1, 0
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
    call_6                 L1A30
    obj_destroy_51         0
    warp_70                0xCE, 0x1FF, 0
    branch5_5              L1784
L16E0:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x758
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L1784:
    ret_7
L1788:
    set_handler_55         L1794
    exit_0
L1794:
    call_6                 L1A30
    obj_destroy_51         0
    warp_70                0xCF, 0, 0
L17B4:
    set_handler_55         L17C0
    exit_0
L17C0:
    call_6                 L1A30
    obj_destroy_51         0
    warp_70                0xCD, 0, 0
L17E0:
    op158
    op153                  0, 0
    op176
    op57
L17F8:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1898, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1878, 0, 0
    op175                  1
    branch5_5              L1880
L1878:
    op175                  0
L1880:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1898:
    wait_frames_11         0
    jump_1                 L17F8
L18A8:
    set_handler_55         L18B4
    exit_0
L18B4:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L18F8, 0x77, 1
    goto_10                L1908
L18F8:
    op57
    set_handler_55         0
    ret_7
L1908:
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
    spawn_slot_22          0, L48FC
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1A30
    flag_goto_47           L1A08, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1A08:
    flag_goto_47           L1A30, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1A30:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1A4C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1A80:
    set_handler_55         L1A8C
    exit_0
L1A8C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L201C, 0x65, 1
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
    flag_goto_47           L1F54, 0x577, 1
    flag_goto_47           L1F54, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1F54:
    flag_goto_47           L1FF4, 0x453, 0
    flag_goto_47           L1F8C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1F8C:
    flag_goto_47           L1FB4, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1FB4:
    flag_goto_47           L1FDC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1FDC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1FF4:
    flag_goto_47           L201C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L201C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L2040:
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
    if_var_goto_21         L212C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L212C:
    if_var_goto_21         L2168, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2168:
    if_var_goto_21         L2260, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L3284
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2D8C
L2260:
    set_handler_55         0
    ret_7
L226C:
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
    if_var_goto_21         L2358, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2358:
    if_var_goto_21         L2528, 0x5000, -1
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
    spawn_slot_22          0, L32C4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L24F8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L24D0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L24D0:
    flag_goto_47           L24F8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L24F8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2D8C
L2528:
    set_handler_55         0
    ret_7
L2534:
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
    if_var_goto_21         L2620, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2620:
    if_var_goto_21         L27F0, 0x5000, -1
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
    spawn_slot_22          0, L3304
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L27C0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2798, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2798:
    flag_goto_47           L27C0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L27C0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2D8C
L27F0:
    set_handler_55         0
    ret_7
L27FC:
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
    if_var_goto_21         L28E8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L28E8:
    if_var_goto_21         L2AB8, 0x5000, -1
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
    spawn_slot_22          0, L3344
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2A88, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2A60, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2A60:
    flag_goto_47           L2A88, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2A88:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2D8C
L2AB8:
    set_handler_55         0
    ret_7
L2AC4:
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
    if_var_goto_21         L2BB0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2BB0:
    if_var_goto_21         L2D80, 0x5000, -1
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
    spawn_slot_22          0, L3344
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2D50, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2D28, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2D28:
    flag_goto_47           L2D50, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2D50:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2D8C
L2D80:
    set_handler_55         0
    ret_7
L2D8C:
    op19                   1, 0
    op97
    if_var_goto_21         L2DC4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2DC4:
    if_var_goto_21         L2DEC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2DEC:
    op153                  0, 0
    if_var_goto_21         L2E38, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2E38:
    if_var_goto_21         L2E98, 1, 0
    flag_goto_47           L2E70, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2E70:
    flag_goto_47           L2E98, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2E98:
    if_var_goto_21         L2EC0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2EC0:
    if_var_goto_21         L2EE8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2EE8:
    if_var_goto_21         L2F10, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2F10:
    if_var_goto_21         L2F38, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2F38:
    if_var_goto_21         L2F60, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2F60:
    if_var_goto_21         L2F88, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2F88:
    if_var_goto_21         L2FB0, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2FB0:
    if_var_goto_21         L2FD8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2FD8:
    if_var_goto_21         L3000, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L3000:
    if_var_goto_21         L3028, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L3028:
    if_var_goto_21         L3050, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L3050:
    if_var_goto_21         L3078, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L3078:
    if_var_goto_21         L30A0, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L30A0:
    if_var_goto_21         L30C8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L30C8:
    if_var_goto_21         L30F0, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L30F0:
    if_var_goto_21         L3118, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L3118:
    if_var_goto_21         L3140, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L3140:
    if_var_goto_21         L3168, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L3168:
    if_var_goto_21         L3190, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L3190:
    if_var_goto_21         L31B8, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L31B8:
    if_var_goto_21         L31E0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L31E0:
    if_var_goto_21         L3208, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L3208:
    if_var_goto_21         L3230, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L3230:
    if_var_goto_21         L3258, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L3258:
    if_var_goto_21         L3280, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L3280:
    ret_7
L3284:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L32C4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3304:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3344:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3384:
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
L345C:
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
L3534:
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
L360C:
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
L36E4:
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
L37BC:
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
L3894:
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
L396C:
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
L3A44:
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
L3B1C:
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
L3BF4:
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
L3CCC:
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
L3DA4:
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
L3F38:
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
L40CC:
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
    spawn_slot_22          0, L41C8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L41C8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4204:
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
    spawn_slot_22          0, L4300
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4300:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L433C:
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
    spawn_slot_22          0, L45A4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L45A4:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L45E0:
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
    spawn_slot_22          0, L4848
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4848:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4884:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L48C0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L48FC:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L494C:
    exit_0
.data
; data tables
    .word 0x22801FF, 0x1FE00FC, 0xF00210, 0x27001F5, 0x1F400C0, 0xE80200, 0x1800193, 0x19200D8
    .word 0x7800C0, 0xF00191, 0x1900090, 0x8800E0, 0x190006C, 0x6B00E0, 0x11801E0, 0x1A4006A
    .word 0x6900F4, 0x10801C0, 0xF00068, 0x6700A0, 0x9000D0, 0x1000066, 0x650098, 0xA000B0
    .word 0x900064, 0xB0, 0xB80280, 0x1000001, 0xFFFF0138, 0x2B00000, 0x29000B0, 0x2A000A0
    .word 0x2C00098, 0x100A8, 0x1580120, 0x1500110, 0x1400130, 0x1480140, 0x2100002, 0x2000100
    .word 0x22000F8, 0x23000E8, 0x300F0, 0xC00090, 0xB00070, 0xA80080, 0xB800A0, 0x1C00004
    .word 0x1B00118, 0x1D00110, 0x1E00100, 0xFFFF0108
