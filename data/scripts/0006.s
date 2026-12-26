; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0xC714, 0xC908, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xA, 0, 0
    op41                   8
    op69                   L966C
    flag_goto_47           L0078, 0x494, 0
    flag_goto_47           L0078, 0x44E, 1
    call_6                 L0318
L0078:
    flag_goto_47           L00B0, 0x452, 1
    flag_goto_47           L00B0, 0x538, 1
    flag_goto_47           L00B0, 0x539, 0
    call_6                 L59B8
L00B0:
    flag_goto_47           L00E8, 0x453, 1
    flag_goto_47           L00E8, 0x542, 1
    flag_goto_47           L00E8, 0x543, 0
    call_6                 L3CDC
L00E8:
    call_6                 L029C
    call_6                 L0118
    op54                   4, 0, 0
    call_6                 L9810
    goto_10                L95A4
L0118:
    flag_goto_47           L0158, 0x494, 1
    actor_spawn_53         0x7B, L7F10, 0x12, 0x195, 5, 1, 7, 2, 0, 0, 0
L0158:
    flag_goto_47           L0198, 0x494, 1
    actor_spawn_53         0x69, L8200, 0x13, 0x1A5, 1, 1, 7, 2, 0, 0, 0
L0198:
    flag_goto_47           L01D8, 0x494, 1
    actor_spawn_53         0x74, L8970, 0x14, 0x1AA, 5, 1, 7, 2, 0, 0, 0
L01D8:
    flag_goto_47           L0218, 0x4B9, 1
    actor_spawn_53         0x7E, L9124, 0x16, 0x1A7, 5, 1, 7, 2, 0, 0, 0
L0218:
    flag_goto_47           L0258, 0x4FA, 1
    actor_spawn_53         0x7C, L91BC, 0x17, 0x181, 5, 1, 7, 2, 0, 0, 0
L0258:
    flag_goto_47           L0298, 0x4FA, 1
    actor_spawn_53         0x80, L9384, 0x18, 0x182, 1, 1, 7, 2, 0, 0, 0
L0298:
    ret_7
L029C:
    op52                   0, L954C, 1, 0
    op52                   1, L75D8, 1, 0
    op52                   2, L7D94, 1, 0
    op52                   3, L9578, 1, 0
    op52                   4, L141C, 1, 0
    op52                   5, L2888, 1, 0
    ret_7
L0318:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x6E, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x181, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xA, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xB, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_spawn_53         0x68, 0, 0xD, 0x1AA, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_spawn_53         0x69, 0, 0xE, 0x1A5, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 1, 0
    flag_set_45            0x494
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    camera_set_72          0xA0, 0xDC, 0x2000, 0
    wait_camera_73         0
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    op81                   0xB, 4, 0
    op81                   0xD, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xD, 0
    actor_place_77         9, -1, 0x6C, 0x1000, 0
    actor_place_77         0xA, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0xCA
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xD, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0xCB
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x195, 0xCC
    textbox_close_92
    actor_set_pose_114     0xB, 3, 7, 0
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x1AA, 0xCD
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x1AA, 0xCE
    textbox_close_92
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    camera_look_at_74      0xE, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xE, 0
    actor_set_pose_114     0xE, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x1A5, 0xCF
    textbox_close_92
    actor_set_pose_114     0xE, 3, 3, 0
    camera_set_72          0xA0, 0xDC, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0xD0
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x1AA, 0xD1
    textbox_close_92
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0xD2
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x195, 0xD3
    textbox_close_92
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0xD4
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0xD5
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0xD6
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    camera_set_72          0xD2, 0x96, 0x2000, 0
    wait_camera_73         0
    actor_spawn_53         0x71, 0, 0xF, 0x1A1, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xF, 3, 5, 0
    actor_place_77         0xF, -1, 0x72, 0x1000, 0
    camera_set_72          0xA0, 0xDC, 0x2000, 0
    wait_actor_idle_78     0xF, 0
    actor_set_pose_114     0xF, 3, 5, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xF, 4, 5, 0
    say_93                 0xF, 0x1A1, 0xD7
    textbox_close_92
    actor_set_pose_114     0xF, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x195, 0xD8
    textbox_close_92
    actor_set_pose_114     0xB, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x1AA, 0xD9
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    camera_set_72          0x100, 0x11A, 0x2000, 0
    wait_camera_73         0
    actor_spawn_53         0x6D, 0, 0xC, 0x196, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 7, 0
    camera_set_72          0xA0, 0xDC, 0x2000, 0
    actor_place_77         0xC, -1, 0x6A, 0x1000, 0
    wait_camera_73         0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 3, 7, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_pose_114     0xE, 3, 3, 0
    actor_set_pose_114     0xF, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x196, 0xDA
    textbox_close_92
    actor_set_pose_114     0xC, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0xDB
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x1AA, 0xDC
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 3, 5, 0
    actor_place_77         9, -1, 0x73, 0x1000, 0
    actor_place_77         0xA, -1, 0x73, 0x1000, 0
    actor_place_77         0xC, -1, 0x73, 0x1000, 0
    actor_place_77         0xF, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xF, 0
    op75                   9, 0, -32, -32, 0, 0
    op75                   0xA, 0, -32, -32, 0, 0
    op75                   0xC, 0, -32, -32, 0, 0
    op75                   0xF, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xF, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x195, 0xDD
    textbox_close_92
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         0xD, -1, 0x7C, 0x1000, 0
    actor_place_77         0xB, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x74, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 5, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 5, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    op83                   0xF, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                6, 0x73, 0
    ret_7
L141C:
    flag_goto_47           L1458, 0x44E, 1
    flag_goto_47           L1458, 0x494, 1
    flag_goto_47           L1458, 0x4CB, 0
    set_handler_55         L145C
    run_handler_56
L1458:
    exit_0
L145C:
    flag_set_45            0x4CB
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, -1, 0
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
    actor_set_pose_114     0x14, 3, 5, 0
    wait_frames_11         0xF
    camera_set_72          0xE2, 0xEA, 0x2000, 0
    wait_camera_73         0
    op81                   0x14, 0, 0
    sound_play_43          0x6A
    op82                   0x14, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xDE
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_place_77         0, -1, 0x88, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x88, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         0x14, -1, 0x75, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 3, 0
    actor_place_77         8, -1, 0x77, 0x1000, 0
    wait_actor_idle_78     8, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xDF
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 1, 0
    say_93                 0x14, 0x1AA, 0xE0
    textbox_close_92
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0x14, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xE1
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xE2
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
L1930:
    msg_setup_110          2, 0, 4, 0xE3, 0xE4, 0xE5, 0xE3
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xE6
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    msg_setup_110          1, 1, 1, 0xE8, 0xE9, 0xE8, 0xE7
    if_var_goto_21         L1A68, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xEB
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    if_var_goto_21         L1A30, 0, 0
    op154                  0
L1A30:
    if_var_goto_21         L1A48, 0, 1
    op154                  1
L1A48:
    if_var_goto_21         L1A60, 0, 2
    op154                  8
L1A60:
    branch2_2              L1ACC
L1A68:
    if_var_goto_21         L1AC4, 1, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xEA
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
L1AC4:
    jump_1                 L1930
L1ACC:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    op155                  0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xEC
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         0x14, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x79, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    op75                   0x14, 1, -32, -32, 0, 0
    wait_actor_idle_78     0x14, 0
    wait_frames_11         0x3C
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0x3C
    actor_set_frame_79     8, 0x34, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0x3C
    op75                   0x14, 5, 0x1C0, 0x130, 0, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 5, 0
    actor_place_77         0x14, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0x14, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xED
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_place_77         8, -1, 0x78, 0x1000, 0
    wait_actor_idle_78     8, 0
    op81                   0x14, 0, 0
    sound_play_43          0x6A
    op82                   0x14, 0
    actor_place_77         0x14, -1, 0x77, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 1, 0
    say_93                 0x14, 0x1AA, 0xEE
    textbox_close_92
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1AA, 0xEF
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    camera_set_72          0x102, 0xC0, 0x1800, 0
    wait_camera_73         0
    if_var_goto_21         L200C, 0, 0
    actor_spawn_53         0xAB, 0, 9, 0x5A, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
L200C:
    if_var_goto_21         L2060, 0, 1
    actor_spawn_53         0xAB, 0, 9, 0x6D, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
L2060:
    if_var_goto_21         L20B4, 0, 2
    actor_spawn_53         0xAB, 0, 9, 0x55, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
L20B4:
    actor_place_77         9, -1, 0xAC, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    if_var_goto_21         L2174, 0, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A8, 0xF0
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xC8
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, 1
    op156
    op157                  0x64
L2174:
    if_var_goto_21         L21FC, 0, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x251, 0xF1
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xCA
    scan_rate_set_142      0x6D, 0x64
    give_digimon_143       0x6D, 1
    op156
    op157                  0x64
L21FC:
    if_var_goto_21         L2284, 0, 2
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x19A, 0xF2
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xCD
    scan_rate_set_142      0x55, 0x64
    give_digimon_143       0x55, 1
    op156
    op157                  0x64
L2284:
    op144                  0
    if_var_goto_21         L22E8, 0, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A8, 0xF3
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L22E8:
    if_var_goto_21         L2344, 0, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x251, 0xF4
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L2344:
    if_var_goto_21         L23A0, 0, 2
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x19A, 0xF5
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L23A0:
    actor_place_77         9, -1, 0xAB, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    op83                   9, 0
    wait_frames_11         0xF
    actor_spawn_53         0xAB, 0, 9, 0x50, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAC, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1C0, 0xF6
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xC9
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 1
    op156
    op157                  0x64
    op144                  0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1C0, 0xF7
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAB, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    op83                   9, 0
    wait_frames_11         0xF
    actor_spawn_53         0xAB, 0, 9, 0x65, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAC, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x252, 0xF8
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xCC
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, 1
    op156
    op157                  0x64
    op144                  0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x252, 0xF9
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAB, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    op83                   9, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 1, 0
    say_93                 0x14, 0x1AA, 0xFA
    textbox_close_92
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         8, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  3, 0
    op152                  0
    op83                   8, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                6, 2, 0
    ret_7
L2888:
    flag_goto_47           L28C4, 0x44E, 1
    flag_goto_47           L28C4, 0x494, 1
    flag_goto_47           L28C4, 0x4CB, 0
    set_handler_55         L28C8
    run_handler_56
L28C4:
    exit_0
L28C8:
    flag_set_45            0x4CB
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, -1, 0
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
    actor_set_pose_114     0x14, 3, 5, 0
    wait_frames_11         0xF
    camera_set_72          0xE2, 0xEA, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0x14, 3, 1, 0
    op81                   0x14, 0, 0
    sound_play_43          0x6A
    op82                   0x14, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xFD
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_place_77         0, -1, 0x87, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    actor_spawn_53         0x87, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         0x14, -1, 0x75, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 3, 0
    actor_place_77         8, -1, 0x77, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xFE
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 1, 0
    say_93                 0x14, 0x1AA, 0xFF
    textbox_close_92
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0x14, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x100
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x101
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
L2DC4:
    msg_setup_110          2, 0, 4, 0xE3, 0xE4, 0xE5, 0xE3
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x105
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    msg_setup_110          1, 1, 1, 0xE8, 0xE9, 0xE8, 0xE7
    if_var_goto_21         L2EFC, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x10A
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    if_var_goto_21         L2EC4, 0, 0
    op154                  0
L2EC4:
    if_var_goto_21         L2EDC, 0, 1
    op154                  1
L2EDC:
    if_var_goto_21         L2EF4, 0, 2
    op154                  8
L2EF4:
    branch2_2              L2F60
L2EFC:
    if_var_goto_21         L2F58, 1, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x109
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
L2F58:
    jump_1                 L2DC4
L2F60:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    op155                  0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x10B
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         0x14, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x79, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    op75                   0x14, 1, -32, -32, 0, 0
    wait_actor_idle_78     0x14, 0
    wait_frames_11         0x3C
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0x3C
    actor_set_frame_79     8, 0x34, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0x3C
    op75                   0x14, 5, 0x1C0, 0x130, 0, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 5, 0
    actor_place_77         0x14, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0x14, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x10C
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_place_77         8, -1, 0x78, 0x1000, 0
    wait_actor_idle_78     8, 0
    op81                   0x14, 0, 0
    sound_play_43          0x6A
    op82                   0x14, 0
    actor_place_77         0x14, -1, 0x77, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 1, 0
    say_93                 0x14, 0x1AA, 0x10D
    textbox_close_92
    actor_set_pose_114     0x14, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1AA, 0x10E
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    camera_set_72          0x102, 0xC0, 0x1800, 0
    wait_camera_73         0
    if_var_goto_21         L346C, 0, 0
    actor_spawn_53         0xAB, 0, 9, 0x5A, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
L346C:
    if_var_goto_21         L34C0, 0, 1
    actor_spawn_53         0xAB, 0, 9, 0x6D, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
L34C0:
    if_var_goto_21         L3514, 0, 2
    actor_spawn_53         0xAB, 0, 9, 0x55, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
L3514:
    actor_place_77         9, -1, 0xAC, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    if_var_goto_21         L35D4, 0, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A8, 0x10F
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xC8
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, 1
    op156
    op157                  0x64
L35D4:
    if_var_goto_21         L365C, 0, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x251, 0x110
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xCA
    scan_rate_set_142      0x6D, 0x64
    give_digimon_143       0x6D, 1
    op156
    op157                  0x64
L365C:
    if_var_goto_21         L36E4, 0, 2
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x19A, 0x111
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xCD
    scan_rate_set_142      0x55, 0x64
    give_digimon_143       0x55, 1
    op156
    op157                  0x64
L36E4:
    op144                  0
    if_var_goto_21         L3748, 0, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A8, 0x112
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L3748:
    if_var_goto_21         L37A4, 0, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x251, 0x113
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L37A4:
    if_var_goto_21         L3800, 0, 2
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x19A, 0x114
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L3800:
    actor_place_77         9, -1, 0xAB, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    op83                   9, 0
    wait_frames_11         0xF
    actor_spawn_53         0xAB, 0, 9, 0x50, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAC, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1C0, 0x115
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xC9
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 1
    op156
    op157                  0x64
    op144                  0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1C0, 0x116
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAB, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    op83                   9, 0
    wait_frames_11         0xF
    actor_spawn_53         0xAB, 0, 9, 0x65, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAC, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x252, 0x117
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xCC
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, 1
    op156
    op157                  0x64
    op144                  0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x252, 0x118
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAB, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    op83                   9, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 1, 0
    say_93                 0x14, 0x1AA, 0x119
    textbox_close_92
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         8, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  3, 0
    op152                  0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                6, 2, 0
    ret_7
L3CDC:
    op88                   3, 0x1F
    op58
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x8C, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x90, 0, 9, 0x181, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x91, 0, 0xA, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x92, 0, 0xB, 0x183, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x93, 0, 0xC, 0x184, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x94, 0, 0xD, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    actor_spawn_53         0x95, 0, 0xE, 0x1A5, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, -1, 0
    actor_spawn_53         0x96, 0, 0xF, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xF, 3, -1, 0
    flag_set_45            0x543
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    camera_set_72          0xA0, 0xE8, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6AF
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     0xB, 0x28, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xB, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x6B0
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         8, -1, 0x8E, 0xA000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_place_77         8, -1, 0x8F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6B1
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x6B2
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6B3
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1A5, 0x6B4
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1AA, 0x6B5
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6B6
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6B7
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6B8
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     0xB, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xB, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x6B9
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6BA
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x6BB
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x6BC
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    op81                   0xB, 3, 0
    sound_play_43          0x6A
    actor_set_frame_79     9, 0x2C, -1, 0
    actor_set_frame_79     8, 0x30, -1, 0
    actor_set_frame_79     0xA, 0x29, -1, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    actor_set_frame_79     0xD, 0x33, -1, 0
    actor_set_frame_79     0xE, 0x29, -1, 0
    actor_set_frame_79     0xF, 0x29, -1, 0
    wait_frames_11         0x78
    actor_spawn_53         0x97, 0, 0x10, 0x1A6, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0x10, 3, -1, 0
    camera_look_at_74      0x10, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0x10, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_pose_114     0xE, 3, 3, 0
    actor_set_pose_114     0xF, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x10, 4, -1, 0
    say_93                 0x10, 0x1A6, 0x6BD
    textbox_close_92
    actor_set_pose_114     0x10, 3, -1, 0
    actor_place_77         0x10, -1, 0x98, 0x1000, 0
    wait_actor_idle_78     0x10, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x10, 4, -1, 0
    say_93                 0x10, 0x1A6, 0x6BE
    textbox_close_92
    actor_set_pose_114     0x10, 3, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xF, 3, 5, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    actor_set_pose_114     0xE, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6BF
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x6C0
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    op81                   0xD, 1, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     0xE, 3, 7, 0
    actor_set_pose_114     0xF, 3, 7, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6C1
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6C2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6C3
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x10, 4, -1, 0
    say_93                 0x10, 0x1A6, 0x6C4
    textbox_close_92
    actor_set_pose_114     0x10, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x6C5
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    op81                   0xD, 1, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6C6
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xE, 3, 1, 0
    actor_set_pose_114     0xF, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6C7
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x6C8
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    op81                   0xD, 4, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6C9
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xE, 3, 7, 0
    actor_set_pose_114     0xF, 3, 7, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6CA
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_place_77         8, -1, 0x9D, 0x1000, 0
    actor_place_77         9, -1, 0x99, 0x1000, 0
    actor_place_77         0xB, -1, 0x9B, 0x1000, 0
    actor_place_77         0xD, -1, 0x8F, 0x1000, 0
    actor_place_77         0x10, -1, 0x94, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     0xD, 0
    wait_actor_idle_78     0x10, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     0x10, 3, 7, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         9, -1, 0x9A, 0x1000, 0
    actor_place_77         0xB, -1, 0x9C, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6CB
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x1C, 1
    say_93                 0, 0, 0x6CC
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6CD
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6CE
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x6CF
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6D0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x6D1
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1A5, 0x6D2
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1AA, 0x6D3
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x10, 4, -1, 0
    say_93                 0x10, 0x1A6, 0x6D4
    textbox_close_92
    actor_set_pose_114     0x10, 3, -1, 0
    sound_play_43          0x44
    sound_wait_44          0x44
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6D5
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6D6
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x34, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x6D7
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x6D8
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6D9
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2C, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6DA
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0x3C
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6DB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6DC
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   0xA, 3, 0
    sound_play_43          0x6A
    actor_set_frame_79     9, 0x2C, -1, 0
    actor_set_frame_79     8, 0x30, -1, 0
    actor_set_frame_79     0xB, 0x2B, -1, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    actor_set_frame_79     0xD, 0x33, -1, 0
    actor_set_frame_79     0xE, 0x29, -1, 0
    actor_set_frame_79     0xF, 0x29, -1, 0
    actor_set_frame_79     0x10, 0x28, -1, 0
    wait_frames_11         0x78
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    op83                   0xF, 0
    op83                   0x10, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                7, 0, 0
    ret_7
L59B8:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0xB6, 0, 0xA, 0x182, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0xC0, 0, 0xD, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xD, 0x28, -1, 0
    actor_spawn_53         0xC1, 0, 0xE, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xE, 0x30, -1, 0
    actor_spawn_53         0xC2, 0, 0xF, 0x1A5, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xF, 0x28, -1, 0
    flag_set_45            0x539
    camera_look_at_74      0xA, 0, 0, 0, 0
    wait_camera_73         0
    op71                   0xA, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_set_frame_79     0xA, 0x2C, -1, 0
    op80                   0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x65D
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xA, 1, 7, 0
    camera_look_at_74      0xE, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xE, 0
    textbox_open_90        0, 7, 0
    say_93                 0xA, 0x182, 0x65E
    textbox_close_92
    actor_set_pose_114     0xA, 1, 3, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xA, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x65F
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    camera_set_72          0x104, 0x134, 0x2000, 0
    wait_camera_73         0
    actor_spawn_53         0xB4, 0, 9, 0x181, 7, 0, 7, 2, 0, 0, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x660
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xA, 0
    op81                   0xA, 3, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    actor_place_77         9, -1, 0xB5, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x661
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x662
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x663
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xA, 3, 0
    op81                   9, 2, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   9, 0
    camera_set_72          0, 0x80, 0x2000, 0
    wait_camera_73         0
    actor_spawn_53         0xBB, 0, 0xB, 0x183, 3, 0, 7, 2, 0, 0, 0
    actor_place_77         0xB, -1, 0xB9, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x664
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xA, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x665
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x666
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   0xA, 3, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x667
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0, 0x80, 0x2000, 0
    wait_camera_73         0
    op81                   0xB, 2, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    actor_spawn_53         0xBB, 0, 0xC, 0x184, 3, 0, 7, 2, 0, 0, 0
    actor_place_77         0xC, -1, 0xBA, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x668
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x669
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x66A
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         0xC, -1, 0xBB, 0x2000, 0
    actor_place_77         0xB, -1, 0xBB, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    op83                   0xC, 0
    wait_actor_idle_78     0xB, 0
    op83                   0xB, 0
    actor_place_77         0xA, -1, 0xB7, 0x2000, 0
    actor_place_77         9, -1, 0xB7, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0xB8, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0xB8, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0xBA, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0xB9, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   9, 0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x66B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x66C
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x66D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x66E
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x66F
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0xBB, 0x2000, 0
    actor_place_77         9, -1, 0xBB, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    op83                   0xA, 0
    wait_actor_idle_78     9, 0
    op83                   9, 0
    camera_set_72          0x62, 0x4A, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0x78
    sound_play_43          0x77
    camera_set_72          0x6A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x5A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x6A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x5A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x6A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x5A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x6A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x5A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x6A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x5A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x62, 0x4A, 0x8000, 0
    wait_camera_73         0
    sound_wait_44          0x77
    op81                   0xD, 1, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0xF
    op81                   0xE, 1, 0
    sound_play_43          0x6A
    op82                   0xE, 0
    wait_frames_11         0xF
    op81                   0xF, 1, 0
    sound_play_43          0x6A
    op82                   0xF, 0
    wait_frames_11         0x3C
    sound_play_43          0x5C
    wait_frames_11         0xB4
    sound_play_43          0x276C
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    wait_frames_11         0x3C
    wait_frames_11         0xF
    op81                   0xD, 0, 0
    op81                   0xE, 0, 0
    op81                   0xF, 0, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    op82                   0xE, 0
    op82                   0xF, 0
    wait_frames_11         0xF
    sound_play_43          0x5C
    wait_frames_11         0xB4
    sound_play_43          0x276C
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    wait_frames_11         0x3C
    actor_set_frame_79     0xD, 0x2A, -1, 0
    actor_set_frame_79     0xE, 0x31, -1, 0
    actor_set_frame_79     0xF, 0x2A, -1, 0
    op80                   0xD, 0
    op80                   0xE, 0
    op80                   0xF, 0
    wait_frames_11         0xF
    sound_play_43          0x5C
    wait_frames_11         0xB4
    sound_play_43          0x276C
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    wait_frames_11         0x3C
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_pose_114     0xE, 3, 1, 0
    actor_set_pose_114     0xF, 3, 3, 0
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    op81                   0xF, 1, 0
    sound_play_43          0x6A
    op82                   0xF, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x670
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x671
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x672
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    op81                   0xF, 0, 0
    sound_play_43          0x6A
    op82                   0xF, 0
    actor_set_pose_114     0xF, 3, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1A5, 0x673
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0x5C
    wait_frames_11         0xB4
    sound_play_43          0x276C
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    wait_frames_11         0x3C
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x674
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x675
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x676
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    op81                   0xD, 2, 0
    op81                   0xF, 2, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    op82                   0xF, 0
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    wait_frames_11         0x1E
    actor_spawn_53         0xB5, 0, 0x10, 0x1A6, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0x10, 3, -1, 0
    camera_look_at_74      0x10, 0, 0, 0x3000, 0
    wait_camera_73         0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_pose_114     0xE, 3, 3, 0
    actor_set_pose_114     0xF, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x10, 4, -1, 0
    say_93                 0x10, 0x1A6, 0x677
    textbox_close_92
    actor_set_pose_114     0x10, 3, -1, 0
    actor_place_77         0x10, -1, 0xB4, 0x2000, 0
    wait_actor_idle_78     0x10, 0
    camera_look_at_74      0xE, 0, 0, 0x3000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x678
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x679
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   0xE, 0, 0
    sound_play_43          0x6A
    op82                   0xE, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xE, 3, 7, 0
    actor_set_pose_114     0xF, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x67A
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    op81                   0xD, 1, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xE, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1A5, 0x67B
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    actor_place_77         0xD, -1, 0xBF, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0xBE, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0xBD, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0xBC, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0xB9, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0xB8, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0xB7, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xE, 3, 7, 0
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x67C
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_place_77         0xE, -1, 0xBF, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0xBE, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0xBD, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0xBC, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0xB9, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0xB8, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0xB7, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    op81                   0xF, 2, 0
    sound_play_43          0x6A
    op82                   0xF, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   0xD, 0
    op83                   0xE, 0
    op83                   0xF, 0
    op83                   0x10, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                0x15E, 0, 0
    ret_7
L75D8:
    flag_goto_47           L7620, 0x44E, 1
    flag_goto_47           L7604, 0x479, 0
    set_handler_55         L7640
    run_handler_56
L7604:
    flag_goto_47           L7620, 0x479, 1
    set_handler_55         L7970
    run_handler_56
L7620:
    flag_goto_47           L763C, 0x44E, 0
    set_handler_55         L7C28
    run_handler_56
L763C:
    exit_0
L7640:
    op58
    flag_set_45            0x479
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    wait_frames_11         0xF
    actor_place_77         0, -1, 0xA5, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x1A6, 0x7A4
    textbox_close_92
    actor_place_77         0, -1, 0xA7, 0x1000, 0
    actor_set_frame_79     0, 0xA, -1, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    actor_spawn_53         0xA6, 0, 9, 0x1A6, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 5, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0xA5, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x7A5
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   0, 6, 0
    sound_play_43          0x6A
    op82                   0, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x7A6
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     9, 3, 1, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0xA6, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    wait_frames_11         0xF
    op83                   9, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L7970:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    wait_frames_11         0xF
    actor_place_77         0, -1, 0xA5, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x1A6, 0x7A8
    textbox_close_92
    actor_place_77         0, -1, 0xA7, 0x1000, 0
    actor_set_frame_79     0, 0xA, -1, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    actor_spawn_53         0xA6, 0, 9, 0x1A6, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 5, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0xA5, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x7A9
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     9, 3, 1, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0xA6, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    wait_frames_11         0xF
    op83                   9, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L7C28:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    wait_frames_11         0xF
    actor_place_77         0, -1, 0xA6, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    op153                  3, 0
    op151                  0
    op41                   8
    screen_fade_86         0, 0, 0x1E
    wait_fade_87           0
    op153                  0, 0
    actor_place_77         0, -1, 0xA7, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L7D94:
    set_handler_55         L7DA4
    run_handler_56
    exit_0
L7DA4:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    wait_frames_11         0xF
    actor_place_77         0, -1, 0xAB, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    op153                  3, 0
    op152                  0
    op41                   8
    screen_fade_86         0, 0, 0x1E
    wait_fade_87           0
    op153                  0, 0
    actor_place_77         0, -1, 0xAC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L7F10:
    flag_goto_47           L7F3C, 0x44E, 1
    flag_goto_47           L7F3C, 0xAA1, 0
    set_handler_55         L8010
    run_handler_56
L7F3C:
    flag_goto_47           L7F68, 0x44E, 1
    flag_goto_47           L7F68, 0xAA1, 1
    set_handler_55         L8078
    run_handler_56
L7F68:
    flag_goto_47           L7FA4, 0x453, 1
    flag_goto_47           L7FA4, 0x546, 0
    flag_goto_47           L7FA4, 0x465, 0
    set_handler_55         L80E0
    run_handler_56
L7FA4:
    flag_goto_47           L7FE0, 0x453, 1
    flag_goto_47           L7FE0, 0x546, 1
    flag_goto_47           L7FE0, 0x465, 0
    set_handler_55         L8140
    run_handler_56
L7FE0:
    flag_goto_47           L800C, 0x453, 1
    flag_goto_47           L800C, 0x465, 1
    set_handler_55         L81A0
    run_handler_56
L800C:
    exit_0
L8010:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x195, 0xBBF
    textbox_close_92
    flag_set_45            0xAA1
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L8078:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x195, 0xBC0
    textbox_close_92
    flag_clear_46          0xAA1
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L80E0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x195, 0xECC
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L8140:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x195, 0xECD
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L81A0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x195, 0xECE
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L8200:
    set_handler_55         L8210
    run_handler_56
    exit_0
L8210:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x7F4
    textbox_close_92
    op19                   0, 3
    op19                   1, 2
    op19                   2, 3
    op19                   3, 3
    op19                   4, 2
    op19                   5, 3
L8294:
    msg_setup_110          v0, 0, 8, 0x7F5, 0x7F6, 0x7F7, 0x7F8
    if_var_goto_21         L84DC, 0, 0
L82C4:
    msg_setup_110          v1, 1, 4, 0x7F9, 0x7FA, 0x7FB, 0x7F9
    if_var_goto_21         L83D0, 1, 0
L82F4:
    msg_setup_110          v2, 2, 8, 0x7FC, 0x7FD, 0x7FE, 0x7FF
    if_var_goto_21         L8348, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x804
    textbox_close_92
L8348:
    if_var_goto_21         L837C, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x805
    textbox_close_92
L837C:
    if_var_goto_21         L83B0, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x806
    textbox_close_92
L83B0:
    if_var_goto_21         L83C8, 2, 3
    branch2_2              L83D0
L83C8:
    jump_1                 L82F4
L83D0:
    if_var_goto_21         L84BC, 1, 1
L83E0:
    msg_setup_110          v2, 2, 8, 0x800, 0x801, 0x802, 0x803
    if_var_goto_21         L8434, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x807
    textbox_close_92
L8434:
    if_var_goto_21         L8468, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x808
    textbox_close_92
L8468:
    if_var_goto_21         L849C, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x809
    textbox_close_92
L849C:
    if_var_goto_21         L84B4, 2, 3
    branch2_2              L84BC
L84B4:
    jump_1                 L83E0
L84BC:
    if_var_goto_21         L84D4, 1, 2
    branch2_2              L84DC
L84D4:
    jump_1                 L82C4
L84DC:
    if_var_goto_21         L8840, 0, 1
L84EC:
    msg_setup_110          v1, 1, 4, 0x80A, 0x80B, 0x80C, 0x80A
    if_var_goto_21         L8734, 1, 0
L851C:
    msg_setup_110          v4, 4, 4, 0x80D, 0x80E, 0x80F, 0x80D
    if_var_goto_21         L8628, 4, 0
L854C:
    msg_setup_110          v3, 3, 8, 0x814, 0x815, 0x816, 0x817
    if_var_goto_21         L85A0, 3, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81F
    textbox_close_92
L85A0:
    if_var_goto_21         L85D4, 3, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x820
    textbox_close_92
L85D4:
    if_var_goto_21         L8608, 3, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x821
    textbox_close_92
L8608:
    if_var_goto_21         L8620, 3, 3
    branch2_2              L8628
L8620:
    jump_1                 L854C
L8628:
    if_var_goto_21         L8714, 4, 1
L8638:
    msg_setup_110          v3, 3, 8, 0x818, 0x819, 0x81A, 0x81B
    if_var_goto_21         L868C, 3, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x822
    textbox_close_92
L868C:
    if_var_goto_21         L86C0, 3, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x823
    textbox_close_92
L86C0:
    if_var_goto_21         L86F4, 3, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x824
    textbox_close_92
L86F4:
    if_var_goto_21         L870C, 3, 3
    branch2_2              L8714
L870C:
    jump_1                 L8638
L8714:
    if_var_goto_21         L872C, 4, 2
    branch2_2              L8734
L872C:
    jump_1                 L851C
L8734:
    if_var_goto_21         L8820, 1, 1
L8744:
    msg_setup_110          v2, 2, 8, 0x810, 0x811, 0x812, 0x813
    if_var_goto_21         L8798, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81C
    textbox_close_92
L8798:
    if_var_goto_21         L87CC, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81D
    textbox_close_92
L87CC:
    if_var_goto_21         L8800, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81E
    textbox_close_92
L8800:
    if_var_goto_21         L8818, 2, 3
    branch2_2              L8820
L8818:
    jump_1                 L8744
L8820:
    if_var_goto_21         L8838, 1, 2
    branch2_2              L8840
L8838:
    jump_1                 L84EC
L8840:
    if_var_goto_21         L892C, 0, 2
L8850:
    msg_setup_110          v5, 5, 8, 0x825, 0x826, 0x827, 0x828
    if_var_goto_21         L88A4, 5, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x829
    textbox_close_92
L88A4:
    if_var_goto_21         L88D8, 5, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x82A
    textbox_close_92
L88D8:
    if_var_goto_21         L890C, 5, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x82B
    textbox_close_92
L890C:
    if_var_goto_21         L8924, 5, 3
    branch2_2              L892C
L8924:
    jump_1                 L8850
L892C:
    if_var_goto_21         L8944, 0, 3
    branch2_2              L894C
L8944:
    jump_1                 L8294
L894C:
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L8970:
    flag_goto_47           L89B8, 0x44E, 1
    flag_goto_47           L899C, 0x4CB, 0
    set_handler_55         L89D8
    run_handler_56
L899C:
    flag_goto_47           L89B8, 0x4CB, 1
    set_handler_55         L8A38
    run_handler_56
L89B8:
    flag_goto_47           L89D4, 0x44E, 0
    set_handler_55         L8A98
    run_handler_56
L89D4:
    exit_0
L89D8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0xBC3
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L8A38:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0xBC4
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L8A98:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 3, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x862
    textbox_close_92
    op19                   0, 3
    op19                   1, 2
    op19                   2, 3
    flag_goto_47           L8B60, 0x49D, 0
    op19                   3, 2
L8B60:
    flag_goto_47           L8B7C, 0x49D, 1
    op19                   3, 3
L8B7C:
    msg_setup_110          v0, 0, 8, 0x863, 0x869, 0x87C, 0x87B
    if_var_goto_21         L8CA4, 0, 0
L8BAC:
    msg_setup_110          v1, 1, 4, 0x864, 0x865, 0x866, 0x864
    if_var_goto_21         L8C28, 1, 0
    draw_68                1, 0, 0x7C, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x867
    textbox_close_92
    draw_68                1, 0, -1, 0
L8C28:
    if_var_goto_21         L8C84, 1, 1
    draw_68                1, 0, 0x7B, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x868
    textbox_close_92
    draw_68                1, 0, -1, 0
L8C84:
    if_var_goto_21         L8C9C, 1, 2
    branch2_2              L8CA4
L8C9C:
    jump_1                 L8BAC
L8CA4:
    if_var_goto_21         L9024, 0, 1
L8CB4:
    msg_setup_110          v1, 1, 4, 0x86A, 0x86B, 0x86C, 0x86A
    if_var_goto_21         L8EA0, 1, 0
L8CE4:
    flag_goto_47           L8D14, 0x49D, 0
    msg_setup_110          v3, 3, 4, 0x86D, 0x86E, 0x870, 0x86D
L8D14:
    flag_goto_47           L8D44, 0x49D, 1
    msg_setup_110          v3, 3, 8, 0x86D, 0x86E, 0x86F, 0x870
L8D44:
    if_var_goto_21         L8DA0, 3, 0
    draw_68                1, 0, 0x7A, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x875
    textbox_close_92
    draw_68                1, 0, -1, 0
L8DA0:
    if_var_goto_21         L8DFC, 3, 1
    draw_68                1, 0, 0x80, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x876
    textbox_close_92
    draw_68                1, 0, -1, 0
L8DFC:
    if_var_goto_21         L8E80, 3, 2
    flag_goto_47           L8E24, 0x49D, 0
    branch2_2              L8EA0
L8E24:
    flag_goto_47           L8E80, 0x49D, 1
    draw_68                1, 0, 0x79, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x877
    textbox_close_92
    draw_68                1, 0, -1, 0
L8E80:
    if_var_goto_21         L8E98, 3, 3
    branch2_2              L8EA0
L8E98:
    jump_1                 L8CE4
L8EA0:
    if_var_goto_21         L9004, 1, 1
L8EB0:
    msg_setup_110          v2, 2, 8, 0x871, 0x872, 0x873, 0x874
    if_var_goto_21         L8F2C, 2, 0
    draw_68                1, 0, 0x7E, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x878
    textbox_close_92
    draw_68                1, 0, -1, 0
L8F2C:
    if_var_goto_21         L8F88, 2, 1
    draw_68                1, 0, 0x7F, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x879
    textbox_close_92
    draw_68                1, 0, -1, 0
L8F88:
    if_var_goto_21         L8FE4, 2, 2
    draw_68                1, 0, 0x7D, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x87A
    textbox_close_92
    draw_68                1, 0, -1, 0
L8FE4:
    if_var_goto_21         L8FFC, 2, 3
    branch2_2              L9004
L8FFC:
    jump_1                 L8EB0
L9004:
    if_var_goto_21         L901C, 1, 2
    branch2_2              L9024
L901C:
    jump_1                 L8CB4
L9024:
    if_var_goto_21         L90A8, 0, 2
    draw_68                1, 1, 0x83, 8
    draw_68                1, 0, 0x84, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x87D
    textbox_close_92
    draw_68                1, 0, -1, 0
    draw_68                1, 1, -1, 0
L90A8:
    if_var_goto_21         L90C0, 0, 3
    branch2_2              L90C8
L90C0:
    jump_1                 L8B7C
L90C8:
    actor_set_pose_114     0x14, 1, 5, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 3, -1, 0
    op153                  0, 0
    op57
    set_handler_55         0
    ret_7
L9124:
    set_handler_55         L9134
    run_handler_56
    exit_0
L9134:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x1A7, 0xBDB
    textbox_close_92
    op153                  3, 0
    spawn_task_120         0
    op41                   8
    op153                  0, 0
    op57
    actor_set_pose_114     0x16, 1, 5, 0
    set_handler_55         0
    ret_7
L91BC:
    flag_goto_47           L91F8, 0x453, 1
    flag_goto_47           L91F8, 0x546, 0
    flag_goto_47           L91F8, 0x465, 0
    set_handler_55         L9264
    run_handler_56
L91F8:
    flag_goto_47           L9234, 0x453, 1
    flag_goto_47           L9234, 0x546, 1
    flag_goto_47           L9234, 0x465, 0
    set_handler_55         L92C4
    run_handler_56
L9234:
    flag_goto_47           L9260, 0x453, 1
    flag_goto_47           L9260, 0x465, 1
    set_handler_55         L9324
    run_handler_56
L9260:
    exit_0
L9264:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xED2
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L92C4:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xED3
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L9324:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xED4
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L9384:
    flag_goto_47           L93C0, 0x453, 1
    flag_goto_47           L93C0, 0x546, 0
    flag_goto_47           L93C0, 0x465, 0
    set_handler_55         L942C
    run_handler_56
L93C0:
    flag_goto_47           L93FC, 0x453, 1
    flag_goto_47           L93FC, 0x546, 1
    flag_goto_47           L93FC, 0x465, 0
    set_handler_55         L948C
    run_handler_56
L93FC:
    flag_goto_47           L9428, 0x453, 1
    flag_goto_47           L9428, 0x465, 1
    set_handler_55         L94EC
    run_handler_56
L9428:
    exit_0
L942C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xED5
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L948C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xED6
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L94EC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xED7
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L954C:
    set_handler_55         L9558
    exit_0
L9558:
    call_6                 L97F4
    obj_destroy_51         0
    warp_70                7, 1, 0
L9578:
    set_handler_55         L9584
    exit_0
L9584:
    call_6                 L97F4
    obj_destroy_51         0
    warp_70                8, 1, 0
L95A4:
    op158
    op153                  0, 0
    op176
    op57
L95BC:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L965C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L963C, 0, 0
    op175                  1
    branch5_5              L9644
L963C:
    op175                  0
L9644:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L965C:
    wait_frames_11         0
    jump_1                 L95BC
L966C:
    set_handler_55         L9678
    exit_0
L9678:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L96BC, 0x77, 1
    goto_10                L96CC
L96BC:
    op57
    set_handler_55         0
    ret_7
L96CC:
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
    spawn_slot_22          0, LC6C0
    wait_frames_11         0x5A
    op26                   0
    call_6                 L97F4
    flag_goto_47           L97CC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L97CC:
    flag_goto_47           L97F4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L97F4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L9810:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L9844:
    set_handler_55         L9850
    exit_0
L9850:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L9DE0, 0x65, 1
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
    flag_goto_47           L9D18, 0x577, 1
    flag_goto_47           L9D18, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L9D18:
    flag_goto_47           L9DB8, 0x453, 0
    flag_goto_47           L9D50, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L9D50:
    flag_goto_47           L9D78, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L9D78:
    flag_goto_47           L9DA0, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L9DA0:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L9DB8:
    flag_goto_47           L9DE0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L9DE0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L9E04:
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
    if_var_goto_21         L9EF0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L9EF0:
    if_var_goto_21         L9F2C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L9F2C:
    if_var_goto_21         LA024, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, LB048
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 LAB50
LA024:
    set_handler_55         0
    ret_7
LA030:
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
    if_var_goto_21         LA11C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LA11C:
    if_var_goto_21         LA2EC, 0x5000, -1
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
    spawn_slot_22          0, LB088
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LA2BC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LA294, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LA294:
    flag_goto_47           LA2BC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LA2BC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LAB50
LA2EC:
    set_handler_55         0
    ret_7
LA2F8:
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
    if_var_goto_21         LA3E4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LA3E4:
    if_var_goto_21         LA5B4, 0x5000, -1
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
    spawn_slot_22          0, LB0C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LA584, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LA55C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LA55C:
    flag_goto_47           LA584, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LA584:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LAB50
LA5B4:
    set_handler_55         0
    ret_7
LA5C0:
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
    if_var_goto_21         LA6AC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LA6AC:
    if_var_goto_21         LA87C, 0x5000, -1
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
    spawn_slot_22          0, LB108
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LA84C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LA824, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LA824:
    flag_goto_47           LA84C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LA84C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LAB50
LA87C:
    set_handler_55         0
    ret_7
LA888:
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
    if_var_goto_21         LA974, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LA974:
    if_var_goto_21         LAB44, 0x5000, -1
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
    spawn_slot_22          0, LB108
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LAB14, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LAAEC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LAAEC:
    flag_goto_47           LAB14, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LAB14:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LAB50
LAB44:
    set_handler_55         0
    ret_7
LAB50:
    op19                   1, 0
    op97
    if_var_goto_21         LAB88, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
LAB88:
    if_var_goto_21         LABB0, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
LABB0:
    op153                  0, 0
    if_var_goto_21         LABFC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
LABFC:
    if_var_goto_21         LAC5C, 1, 0
    flag_goto_47           LAC34, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LAC34:
    flag_goto_47           LAC5C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LAC5C:
    if_var_goto_21         LAC84, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
LAC84:
    if_var_goto_21         LACAC, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
LACAC:
    if_var_goto_21         LACD4, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
LACD4:
    if_var_goto_21         LACFC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
LACFC:
    if_var_goto_21         LAD24, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
LAD24:
    if_var_goto_21         LAD4C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
LAD4C:
    if_var_goto_21         LAD74, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
LAD74:
    if_var_goto_21         LAD9C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
LAD9C:
    if_var_goto_21         LADC4, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
LADC4:
    if_var_goto_21         LADEC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
LADEC:
    if_var_goto_21         LAE14, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
LAE14:
    if_var_goto_21         LAE3C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
LAE3C:
    if_var_goto_21         LAE64, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
LAE64:
    if_var_goto_21         LAE8C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
LAE8C:
    if_var_goto_21         LAEB4, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
LAEB4:
    if_var_goto_21         LAEDC, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
LAEDC:
    if_var_goto_21         LAF04, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
LAF04:
    if_var_goto_21         LAF2C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
LAF2C:
    if_var_goto_21         LAF54, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
LAF54:
    if_var_goto_21         LAF7C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
LAF7C:
    if_var_goto_21         LAFA4, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
LAFA4:
    if_var_goto_21         LAFCC, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
LAFCC:
    if_var_goto_21         LAFF4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
LAFF4:
    if_var_goto_21         LB01C, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
LB01C:
    if_var_goto_21         LB044, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
LB044:
    ret_7
LB048:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LB088:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LB0C8:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LB108:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LB148:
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
LB220:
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
LB2F8:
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
LB3D0:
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
LB4A8:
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
LB580:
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
LB658:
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
LB730:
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
LB808:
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
LB8E0:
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
LB9B8:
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
LBA90:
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
LBB68:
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
LBCFC:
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
LBE90:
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
    spawn_slot_22          0, LBF8C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
LBF8C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LBFC8:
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
    spawn_slot_22          0, LC0C4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
LC0C4:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LC100:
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
    spawn_slot_22          0, LC368
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
LC368:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
LC3A4:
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
    spawn_slot_22          0, LC60C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
LC60C:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
LC648:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
LC684:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
LC6C0:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LC710:
    exit_0
.data
; data tables
    .word 0xB00190, 0xC40168, 0x12000C0, 0x8000C3, 0xC200E8, 0xB800F0, 0xE000C1, 0xC000B0
    .word 0xA800D0, 0xC000BF, 0xBE00A0, 0xA800B0, 0xA000BD, 0xBC00B0, 0xD00080, 0x4000BB
    .word 0xBA00D0, 0xD80050, 0x6000B9, 0xB800E0, 0xE80070, 0x9000B7, 0xB60108, 0x1500120
    .word 0x13000B5, 0xB40158, 0x1A001C0, 0x1B000AC, 0xAB0138, 0x12801D0, 0x1C000AA, 0xA70130
    .word 0x1080150, 0x17000A6, 0xA500F8, 0x1000160, 0x110009D, 0x9C0147, 0x1600100, 0xF0009B
    .word 0x9A0159, 0x13F0140, 0x1300099, 0x980138, 0x15F0140, 0x1C00097, 0x9601A0, 0x14F0140
    .word 0x1200095, 0x94015F, 0x1570130, 0x1100093, 0x920158, 0x1500100, 0x1300091, 0x900147
    .word 0x13F0120, 0x120008F, 0x8E014F, 0x1070090, 0x70008D, 0x8C00E7, 0xD00040, 0x1900088
    .word 0x870188, 0x14001A0, 0x1000086, 0x850150, 0x1580110, 0x1200084, 0x830160, 0x1400120
    .word 0x1300082, 0x810148, 0x16800B0, 0xC00080, 0x7F00A0, 0xA800D0, 0xE0007E, 0x7D0100
    .word 0x1580150, 0x140007C, 0x7B0130, 0x1100100, 0xF0007A, 0x790118, 0x13001C0, 0x1600078
    .word 0x770160, 0x1680150, 0x1400076, 0x750150, 0x1580130, 0x1600074, 0x730140, 0x1500120
    .word 0x1100072, 0x710128, 0x1080150, 0x900070, 0x6F0108, 0xE80070, 0x50006E, 0x6D00D8
    .word 0x19001A0, 0xF0006C, 0x6B0158, 0x1680110, 0x140006A, 0x690160, 0xB000E0, 0x1300068
    .word 0x670138, 0x1480150, 0xE00066, 0x650180, 0x16C00C0, 0x1000064, 0x140, 0xD80050
    .word 0x1500001, 0x20108, 0x13801B0, 0x1A00003, 0xFFFF0190, 0x1900005, 0x1A00138, 0x1C00130
    .word 0x1B00140, 0x40148, 0x1980170, 0x17801B0, 0x18001BF, 0x1A00180, 0x1900003, 0x1CF01A8
    .word 0x1F00188, 0x1B00198, 0x201B8, 0x12801F0, 0x13801D1, 0x12801B0, 0x11801D0, 0x1900001
    .word 0x17100F8, 0x1500108, 0x17000F8, 0xE8, 0xCC0018, 0xBC0038, 0xC80050, 0xD80030
    .byte 0xFF, 0xFF
