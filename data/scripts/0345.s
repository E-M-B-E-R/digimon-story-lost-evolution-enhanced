; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4C04, 0x4C36, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xFF, 0, 0
    op41                   0xD
    flag_goto_47           L0070, 0x577, 1
    flag_goto_47           L0070, 0x578, 0
    call_6                 L0240
L0070:
    call_6                 L0214
    call_6                 L00A0
    op54                   4, 0, 0
    call_6                 L1D00
    goto_10                L1A94
L00A0:
    flag_goto_47           L0210, 0x578, 1
    flag_goto_47           L0120, 0x57C, 0
    actor_spawn_53         0x67, 0, 9, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xA, 0x1A4, 3, 0, 7, 2, 0, 0, 0
L0120:
    flag_goto_47           L0210, 0x57C, 1
    flag_goto_47           L01A0, 0x57A, 0
    actor_spawn_53         0x67, 0, 9, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xA, 0x1A4, 3, 0, 7, 2, 0, 0, 0
L01A0:
    flag_goto_47           L0210, 0x57A, 1
    actor_spawn_53         0x67, 0, 9, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xA, 0x1A4, 3, 0, 7, 2, 0, 0, 0
L0210:
    ret_7
L0214:
    op52                   0, L1A68, 1, 0
    op52                   1, L0C7C, 1, 0
    ret_7
L0240:
    op88                   3, 0x1F
    actor_spawn_53         0, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 9, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0x578
    op58
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     9, 0x2F, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     9, 3, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x894
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x895
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    op81                   8, 4, 0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 3, 7, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L0C40
    actor_spawn_53         0x65, 0, 0xA, 0x1A4, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xA, 3, -1, 0
    wait_frames_11         0x5A
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x896
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         0xA, -1, 0x66, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x897
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x898
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x899
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x89A
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x89B
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x89C
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x89D
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0x1E
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0x1E
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x2F, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     9, 3, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x89E
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x89F
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8A0
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x8A1
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0x1E
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x159, 0x69, 0
    ret_7
L0C40:
    obj_create_128         0, 0x9D5, 0, 0x65, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L0C7C:
    flag_goto_47           L0CF0, 0x578, 1
    flag_goto_47           L0CA8, 0x57C, 0
    set_handler_55         L0CF4
    run_handler_56
L0CA8:
    flag_goto_47           L0CF0, 0x57C, 1
    flag_goto_47           L0CD4, 0x57A, 0
    set_handler_55         L1078
    run_handler_56
L0CD4:
    flag_goto_47           L0CF0, 0x57A, 1
    set_handler_55         L175C
    run_handler_56
L0CF0:
    exit_0
L0CF4:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     0xA, 3, -1, 0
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
    actor_set_pose_114     0, 1, 7, 0
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8A2
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   0, 1, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8A3
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x8A4
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0x1E
    actor_place_77         0, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_set_pose_114     9, 3, 7, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, -1, 0
    op57
    set_handler_55         0
    ret_7
L1078:
    flag_set_45            0x57A
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     0xA, 3, -1, 0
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
    actor_set_pose_114     0, 1, 7, 0
    op132                  0, 0, 0x17B, 7, 0, 7, 2
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8A5
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x8A6
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     9, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8A7
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   0, 6, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8A8
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x8A9
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     9, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8AA
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x8AB
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8AC
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8AD
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x8AE
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     0, 0x31, 3, 0
    op80                   0, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8AF
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x8B0
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_set_pose_114     9, 3, 7, 0
    wait_frames_11         0x1E
    actor_place_77         0, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    op83                   0xA, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x159, 0x69, 0
    set_handler_55         0
    ret_7
L175C:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     0xA, 3, -1, 0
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
    actor_set_pose_114     0, 1, 7, 0
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8B1
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A4, 0x8B2
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0x1E
    actor_place_77         0, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_set_pose_114     9, 3, 7, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, -1, 0
    op57
    set_handler_55         0
    ret_7
L1A68:
    set_handler_55         L1A74
    exit_0
L1A74:
    call_6                 L1CE4
    obj_destroy_51         0
    warp_70                0x15A, 3, 0
L1A94:
    op158
    op153                  0, 0
    op176
    op57
L1AAC:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1B4C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1B2C, 0, 0
    op175                  1
    branch5_5              L1B34
L1B2C:
    op175                  0
L1B34:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1B4C:
    wait_frames_11         0
    jump_1                 L1AAC
L1B5C:
    set_handler_55         L1B68
    exit_0
L1B68:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1BAC, 0x77, 1
    goto_10                L1BBC
L1BAC:
    op57
    set_handler_55         0
    ret_7
L1BBC:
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
    spawn_slot_22          0, L4BB0
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1CE4
    flag_goto_47           L1CBC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1CBC:
    flag_goto_47           L1CE4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1CE4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1D00:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1D34:
    set_handler_55         L1D40
    exit_0
L1D40:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L22D0, 0x65, 1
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
    flag_goto_47           L2208, 0x577, 1
    flag_goto_47           L2208, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L2208:
    flag_goto_47           L22A8, 0x453, 0
    flag_goto_47           L2240, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L2240:
    flag_goto_47           L2268, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2268:
    flag_goto_47           L2290, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L2290:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L22A8:
    flag_goto_47           L22D0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L22D0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L22F4:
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
    if_var_goto_21         L23E0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L23E0:
    if_var_goto_21         L241C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L241C:
    if_var_goto_21         L2514, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L3538
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L3040
L2514:
    set_handler_55         0
    ret_7
L2520:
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
    if_var_goto_21         L260C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L260C:
    if_var_goto_21         L27DC, 0x5000, -1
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
    spawn_slot_22          0, L3578
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L27AC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2784, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2784:
    flag_goto_47           L27AC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L27AC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3040
L27DC:
    set_handler_55         0
    ret_7
L27E8:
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
    if_var_goto_21         L28D4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L28D4:
    if_var_goto_21         L2AA4, 0x5000, -1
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
    spawn_slot_22          0, L35B8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2A74, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2A4C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2A4C:
    flag_goto_47           L2A74, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2A74:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3040
L2AA4:
    set_handler_55         0
    ret_7
L2AB0:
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
    if_var_goto_21         L2B9C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2B9C:
    if_var_goto_21         L2D6C, 0x5000, -1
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
    spawn_slot_22          0, L35F8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2D3C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2D14, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2D14:
    flag_goto_47           L2D3C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2D3C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3040
L2D6C:
    set_handler_55         0
    ret_7
L2D78:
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
    if_var_goto_21         L2E64, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2E64:
    if_var_goto_21         L3034, 0x5000, -1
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
    spawn_slot_22          0, L35F8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3004, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2FDC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2FDC:
    flag_goto_47           L3004, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3004:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3040
L3034:
    set_handler_55         0
    ret_7
L3040:
    op19                   1, 0
    op97
    if_var_goto_21         L3078, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3078:
    if_var_goto_21         L30A0, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L30A0:
    op153                  0, 0
    if_var_goto_21         L30EC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L30EC:
    if_var_goto_21         L314C, 1, 0
    flag_goto_47           L3124, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3124:
    flag_goto_47           L314C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L314C:
    if_var_goto_21         L3174, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3174:
    if_var_goto_21         L319C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L319C:
    if_var_goto_21         L31C4, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L31C4:
    if_var_goto_21         L31EC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L31EC:
    if_var_goto_21         L3214, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L3214:
    if_var_goto_21         L323C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L323C:
    if_var_goto_21         L3264, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L3264:
    if_var_goto_21         L328C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L328C:
    if_var_goto_21         L32B4, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L32B4:
    if_var_goto_21         L32DC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L32DC:
    if_var_goto_21         L3304, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L3304:
    if_var_goto_21         L332C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L332C:
    if_var_goto_21         L3354, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L3354:
    if_var_goto_21         L337C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L337C:
    if_var_goto_21         L33A4, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L33A4:
    if_var_goto_21         L33CC, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L33CC:
    if_var_goto_21         L33F4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L33F4:
    if_var_goto_21         L341C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L341C:
    if_var_goto_21         L3444, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L3444:
    if_var_goto_21         L346C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L346C:
    if_var_goto_21         L3494, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L3494:
    if_var_goto_21         L34BC, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L34BC:
    if_var_goto_21         L34E4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L34E4:
    if_var_goto_21         L350C, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L350C:
    if_var_goto_21         L3534, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L3534:
    ret_7
L3538:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3578:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L35B8:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L35F8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3638:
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
L3710:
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
L37E8:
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
L38C0:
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
L3998:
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
L3A70:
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
L3B48:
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
L3C20:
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
L3CF8:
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
L3DD0:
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
L3EA8:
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
L3F80:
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
L4058:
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
L41EC:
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
L4380:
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
    spawn_slot_22          0, L447C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L447C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L44B8:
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
    spawn_slot_22          0, L45B4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L45B4:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L45F0:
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
    spawn_slot_22          0, L4858
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4858:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4894:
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
    spawn_slot_22          0, L4AFC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4AFC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4B38:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4B74:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4BB0:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4C00:
    exit_0
.data
; data tables
    .word 0xE00069, 0x680090, 0x8000C0, 0xB00067, 0x660078, 0x7000A0, 0x900065, 0x640068
    .word 0xF801B0, 0xF00001, 0x98, 0xB80130, 0x2FFFF, 0x980150, 0x880130, 0x800140
    .word 0x900160, 0xC00001, 0xB00090, 0xD00088, 0xE00078, 0x80, 0xD80150, 0xD00140
    .word 0xC00160, 0xC80170
    .byte 0xFF, 0xFF
