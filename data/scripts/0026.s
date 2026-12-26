; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4DE4, 0x4E70, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x1E, 0, 0
    op41                   0xA
    op69                   L1D3C
    call_6                 L0274
    call_6                 L0080
    op54                   4, 0, 0
    call_6                 L1EE0
    goto_10                L1C74
L0080:
    flag_goto_47           L00E0, 0x450, 1
    flag_goto_47           L00E0, 0x4D9, 1
    flag_goto_47           L00E0, 0x4DA, 0
    actor_spawn_53         0x6B, 0, 9, 0x181, 3, 0, 7, 2, 0, 0, 0
L00E0:
    actor_spawn_53         0x1F5, L4DE0, 0x1A, 0x270, 0, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L4DE0, 0x19, 0x271, 5, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L0BF4, 0x14, 0x1A8, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L0D20, 0x15, 0x1A7, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L4DE0, 0x16, 0x1C5, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L4DE0, 0x17, 0x1C4, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x64, L0E54, 0x18, 0x1AB, 1, 1, 7, 2, 0, 0, 0
    flag_goto_47           L0270, 0x4DA, 1
    actor_spawn_53         0x190, L17F4, 0x1B, 0x250, 1, 1, 7, 2, 0, 0, 0
L0270:
    ret_7
L0274:
    op52                   0, L1BF0, 1, 0
    op52                   1, L1C1C, 1, 0
    op52                   2, L1C48, 1, 0
    op52                   4, L1034, 3, 0
    op52                   5, L15F4, 3, 0
    op52                   7, L02F0, 1, 0
    ret_7
L02F0:
    flag_goto_47           L032C, 0x450, 1
    flag_goto_47           L032C, 0x4D9, 1
    flag_goto_47           L032C, 0x4DA, 0
    set_handler_55         L0330
    run_handler_56
L032C:
    exit_0
L0330:
    flag_set_45            0x4DA
    flag_set_45            0x9BB
    op118                  7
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
    actor_place_77         0, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_spawn_53         0x6F, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   9, 0
    actor_place_77         8, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    op80                   9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x32E
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x2A, -1, 0
    op80                   9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x32F
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x2A, -1, 0
    op80                   9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x330
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x2A, -1, 0
    op80                   9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    op41                   -1
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x28, -1, 0
    op80                   9, 0
    actor_set_pose_114     9, 1, 5, 0
    op41                   0x2F
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x331
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         9, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     9, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x332
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x333
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x334
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    wait_frames_11         0xF
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x3A7, 1
    say_93                 0, 0, 0x335
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x336
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x1A, 0x6D, 0
    ret_7
L0BF4:
    flag_goto_47           L0C10, 0xACB, 0
    set_handler_55         L0C30
    run_handler_56
L0C10:
    flag_goto_47           L0C2C, 0xACB, 1
    set_handler_55         L0C98
    run_handler_56
L0C2C:
    exit_0
L0C30:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1A8, 0xC20
    textbox_close_92
    flag_set_45            0xACB
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0C98:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1A8, 0xC21
    textbox_close_92
    op153                  3, 0
    spawn_task_120         2
    op41                   0xA
    op153                  0, 0
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0D20:
    flag_goto_47           L0D3C, 0xACC, 0
    set_handler_55         L0D5C
    run_handler_56
L0D3C:
    flag_goto_47           L0D58, 0xACC, 1
    set_handler_55         L0DC4
    run_handler_56
L0D58:
    exit_0
L0D5C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1A7, 0xC22
    textbox_close_92
    flag_set_45            0xACC
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0DC4:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1A7, 0xC23
    textbox_close_92
    flag_clear_46          0x74
    op153                  3, 0
    spawn_task_120         1
    op41                   0xA
    op153                  0, 0
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0E54:
    flag_goto_47           L0E9C, 0x49D, 0
    flag_goto_47           L0E80, 0xACE, 0
    set_handler_55         L0EBC
    run_handler_56
L0E80:
    flag_goto_47           L0E9C, 0xACE, 1
    set_handler_55         L0F24
    run_handler_56
L0E9C:
    flag_goto_47           L0EB8, 0x49D, 1
    set_handler_55         L0FAC
    run_handler_56
L0EB8:
    exit_0
L0EBC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x1AB, 0xC26
    textbox_close_92
    flag_set_45            0xACE
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0F24:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x1AB, 0xC27
    textbox_close_92
    op153                  3, 0
    spawn_task_120         3
    op41                   0xA
    op153                  0, 0
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0FAC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x1AB, 0xC28
    textbox_close_92
    op153                  3, 0
    spawn_task_120         0xB
    op41                   0xA
    op153                  0, 0
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1034:
    op115                  L1054, 0, 0xC1, 0
    set_handler_55         L1058
    run_handler_56
L1054:
    exit_0
L1058:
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
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    camera_look_at_74      0x16, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0x16, 0
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7BA
    textbox_close_92
    op19                   0, 2
    op19                   1, 2
    op19                   2, 2
L119C:
    msg_setup_110          v0, 0, 4, 0x7BB, 0x7BC, 0x7BD, 0x7BB
    if_var_goto_21         L137C, 0, 0
L11CC:
    msg_setup_110          v1, 1, 4, 0x7BE, 0x7BF, 0x7C0, 0x7BE
    if_var_goto_21         L12A4, 1, 0
L11FC:
    msg_setup_110          v2, 2, 4, 0x7C4, 0x7C5, 0x7C6, 0x7C4
    if_var_goto_21         L1250, 2, 0
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D0
    textbox_close_92
L1250:
    if_var_goto_21         L1284, 2, 1
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D1
    textbox_close_92
L1284:
    if_var_goto_21         L129C, 2, 2
    branch2_2              L12A4
L129C:
    jump_1                 L11FC
L12A4:
    if_var_goto_21         L135C, 1, 1
L12B4:
    msg_setup_110          v2, 2, 4, 0x7C7, 0x7C8, 0x7C9, 0x7C7
    if_var_goto_21         L1308, 2, 0
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D2
    textbox_close_92
L1308:
    if_var_goto_21         L133C, 2, 1
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D3
    textbox_close_92
L133C:
    if_var_goto_21         L1354, 2, 2
    branch2_2              L135C
L1354:
    jump_1                 L12B4
L135C:
    if_var_goto_21         L1374, 1, 2
    branch2_2              L137C
L1374:
    jump_1                 L11CC
L137C:
    if_var_goto_21         L153C, 0, 1
L138C:
    msg_setup_110          v1, 1, 4, 0x7C1, 0x7C2, 0x7C3, 0x7C1
    if_var_goto_21         L1464, 1, 0
L13BC:
    msg_setup_110          v2, 2, 4, 0x7CA, 0x7CB, 0x7CC, 0x7CA
    if_var_goto_21         L1410, 2, 0
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D4
    textbox_close_92
L1410:
    if_var_goto_21         L1444, 2, 1
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D5
    textbox_close_92
L1444:
    if_var_goto_21         L145C, 2, 2
    branch2_2              L1464
L145C:
    jump_1                 L13BC
L1464:
    if_var_goto_21         L151C, 1, 1
L1474:
    msg_setup_110          v2, 2, 4, 0x7CD, 0x7CE, 0x7CF, 0x7CD
    if_var_goto_21         L14C8, 2, 0
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D6
    textbox_close_92
L14C8:
    if_var_goto_21         L14FC, 2, 1
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D7
    textbox_close_92
L14FC:
    if_var_goto_21         L1514, 2, 2
    branch2_2              L151C
L1514:
    jump_1                 L1474
L151C:
    if_var_goto_21         L1534, 1, 2
    branch2_2              L153C
L1534:
    jump_1                 L138C
L153C:
    if_var_goto_21         L1554, 0, 2
    branch2_2              L155C
L1554:
    jump_1                 L119C
L155C:
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    actor_place_77         0, -1, 0xCB, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L15F4:
    op115                  L1614, 0, 0xC1, 0
    set_handler_55         L1618
    run_handler_56
L1614:
    exit_0
L1618:
    op58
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
    actor_set_pose_114     0, 1, 7, 0
    msg_setup_110          1, 0, 1, 0x7B8, 0x7B9, 0x7B8, 0x7B7
    if_var_goto_21         L1744, 0, 0
    wait_frames_11         0xF
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op138
    op153                  3, 0
    op185
    op153                  0, 0
L1744:
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    actor_place_77         0, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0xF
    op132                  0, 0, -1, 3, 0, 7, 2
    if_var_goto_21         L17E4, 0, 1
    party_actors_place_125
L17E4:
    op57
    set_handler_55         0
    ret_7
L17F4:
    set_handler_55         L1804
    run_handler_56
    exit_0
L1804:
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 1, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op106                  0x1B, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x1B, 0x250, 0x87E
    textbox_close_92
    op19                   0, 2
    op19                   1, 2
    flag_goto_47           L18C0, 0x49D, 0
    op19                   2, 1
L18C0:
    flag_goto_47           L18DC, 0x49D, 1
    op19                   2, 2
L18DC:
    msg_setup_110          v0, 0, 4, 0x87F, 0x885, 0x88B, 0x87F
    if_var_goto_21         L1A6C, 0, 0
L190C:
    flag_goto_47           L193C, 0x49D, 0
    msg_setup_110          v2, 2, 2, 0x880, 0x882, 0x880, 0x880
L193C:
    flag_goto_47           L196C, 0x49D, 1
    msg_setup_110          v2, 2, 4, 0x880, 0x881, 0x882, 0x880
L196C:
    if_var_goto_21         L19C8, 2, 0
    draw_68                1, 0, 0x80, 8
    textbox_open_90        0, 7, 0
    say_93                 0x1B, 0x250, 0x883
    textbox_close_92
    draw_68                1, 0, -1, 0
L19C8:
    if_var_goto_21         L1A4C, 2, 1
    flag_goto_47           L19F0, 0x49D, 0
    branch2_2              L1A6C
L19F0:
    flag_goto_47           L1A4C, 0x49D, 1
    draw_68                1, 0, 0x79, 8
    textbox_open_90        0, 7, 0
    say_93                 0x1B, 0x250, 0x884
    textbox_close_92
    draw_68                1, 0, -1, 0
L1A4C:
    if_var_goto_21         L1A64, 2, 2
    branch2_2              L1A6C
L1A64:
    jump_1                 L190C
L1A6C:
    if_var_goto_21         L1B74, 0, 1
L1A7C:
    msg_setup_110          v1, 1, 4, 0x886, 0x887, 0x888, 0x886
    if_var_goto_21         L1AF8, 1, 0
    draw_68                1, 0, 0x7E, 8
    textbox_open_90        0, 7, 0
    say_93                 0x1B, 0x250, 0x889
    textbox_close_92
    draw_68                1, 0, -1, 0
L1AF8:
    if_var_goto_21         L1B54, 1, 1
    draw_68                1, 0, 0x7D, 8
    textbox_open_90        0, 7, 0
    say_93                 0x1B, 0x250, 0x88A
    textbox_close_92
    draw_68                1, 0, -1, 0
L1B54:
    if_var_goto_21         L1B6C, 1, 2
    branch2_2              L1B74
L1B6C:
    jump_1                 L1A7C
L1B74:
    if_var_goto_21         L1B8C, 0, 2
    branch2_2              L1B94
L1B8C:
    jump_1                 L18DC
L1B94:
    actor_set_pose_114     0x1B, 1, 1, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 1, -1, 0
    op153                  0, 0
    op57
    set_handler_55         0
    ret_7
L1BF0:
    set_handler_55         L1BFC
    exit_0
L1BFC:
    call_6                 L1EC4
    obj_destroy_51         0
    warp_70                0x18, 0, 0
L1C1C:
    set_handler_55         L1C28
    exit_0
L1C28:
    call_6                 L1EC4
    obj_destroy_51         0
    warp_70                0x51, 3, 0
L1C48:
    set_handler_55         L1C54
    exit_0
L1C54:
    call_6                 L1EC4
    obj_destroy_51         0
    warp_70                0x19, 0, 0
L1C74:
    op158
    op153                  0, 0
    op176
    op57
L1C8C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1D2C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1D0C, 0, 0
    op175                  1
    branch5_5              L1D14
L1D0C:
    op175                  0
L1D14:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1D2C:
    wait_frames_11         0
    jump_1                 L1C8C
L1D3C:
    set_handler_55         L1D48
    exit_0
L1D48:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1D8C, 0x77, 1
    goto_10                L1D9C
L1D8C:
    op57
    set_handler_55         0
    ret_7
L1D9C:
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
    spawn_slot_22          0, L4D90
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1EC4
    flag_goto_47           L1E9C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1E9C:
    flag_goto_47           L1EC4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1EC4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1EE0:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1F14:
    set_handler_55         L1F20
    exit_0
L1F20:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L24B0, 0x65, 1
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
    flag_goto_47           L23E8, 0x577, 1
    flag_goto_47           L23E8, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L23E8:
    flag_goto_47           L2488, 0x453, 0
    flag_goto_47           L2420, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L2420:
    flag_goto_47           L2448, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2448:
    flag_goto_47           L2470, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L2470:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2488:
    flag_goto_47           L24B0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L24B0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L24D4:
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
    if_var_goto_21         L25C0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L25C0:
    if_var_goto_21         L25FC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L25FC:
    if_var_goto_21         L26F4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L3718
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L3220
L26F4:
    set_handler_55         0
    ret_7
L2700:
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
    if_var_goto_21         L27EC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L27EC:
    if_var_goto_21         L29BC, 0x5000, -1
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
    spawn_slot_22          0, L3758
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L298C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2964, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2964:
    flag_goto_47           L298C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L298C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3220
L29BC:
    set_handler_55         0
    ret_7
L29C8:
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
    if_var_goto_21         L2AB4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2AB4:
    if_var_goto_21         L2C84, 0x5000, -1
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
    spawn_slot_22          0, L3798
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2C54, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2C2C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2C2C:
    flag_goto_47           L2C54, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2C54:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3220
L2C84:
    set_handler_55         0
    ret_7
L2C90:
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
    if_var_goto_21         L2D7C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2D7C:
    if_var_goto_21         L2F4C, 0x5000, -1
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
    spawn_slot_22          0, L37D8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2F1C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2EF4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2EF4:
    flag_goto_47           L2F1C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2F1C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3220
L2F4C:
    set_handler_55         0
    ret_7
L2F58:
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
    if_var_goto_21         L3044, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3044:
    if_var_goto_21         L3214, 0x5000, -1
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
    spawn_slot_22          0, L37D8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L31E4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L31BC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L31BC:
    flag_goto_47           L31E4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L31E4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3220
L3214:
    set_handler_55         0
    ret_7
L3220:
    op19                   1, 0
    op97
    if_var_goto_21         L3258, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3258:
    if_var_goto_21         L3280, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L3280:
    op153                  0, 0
    if_var_goto_21         L32CC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L32CC:
    if_var_goto_21         L332C, 1, 0
    flag_goto_47           L3304, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3304:
    flag_goto_47           L332C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L332C:
    if_var_goto_21         L3354, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3354:
    if_var_goto_21         L337C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L337C:
    if_var_goto_21         L33A4, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L33A4:
    if_var_goto_21         L33CC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L33CC:
    if_var_goto_21         L33F4, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L33F4:
    if_var_goto_21         L341C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L341C:
    if_var_goto_21         L3444, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L3444:
    if_var_goto_21         L346C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L346C:
    if_var_goto_21         L3494, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L3494:
    if_var_goto_21         L34BC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L34BC:
    if_var_goto_21         L34E4, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L34E4:
    if_var_goto_21         L350C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L350C:
    if_var_goto_21         L3534, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L3534:
    if_var_goto_21         L355C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L355C:
    if_var_goto_21         L3584, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L3584:
    if_var_goto_21         L35AC, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L35AC:
    if_var_goto_21         L35D4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L35D4:
    if_var_goto_21         L35FC, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L35FC:
    if_var_goto_21         L3624, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L3624:
    if_var_goto_21         L364C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L364C:
    if_var_goto_21         L3674, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L3674:
    if_var_goto_21         L369C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L369C:
    if_var_goto_21         L36C4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L36C4:
    if_var_goto_21         L36EC, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L36EC:
    if_var_goto_21         L3714, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L3714:
    ret_7
L3718:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3758:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3798:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L37D8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3818:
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
L38F0:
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
L39C8:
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
L3AA0:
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
L3B78:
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
L3C50:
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
L3D28:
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
L3E00:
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
L3ED8:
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
L3FB0:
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
L4088:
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
L4160:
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
L4238:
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
L43CC:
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
L4560:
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
    spawn_slot_22          0, L465C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L465C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4698:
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
    spawn_slot_22          0, L4794
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4794:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L47D0:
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
    spawn_slot_22          0, L4A38
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4A38:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4A74:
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
    spawn_slot_22          0, L4CDC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4CDC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4D18:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4D54:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4D90:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4DE0:
    exit_0
.data
; data tables
    .word 0x26001FE, 0x1F50260, 0x2580290, 0x25001F4, 0x1900258, 0x2780150, 0x17000CB, 0xCA0208
    .word 0x2000160, 0x14000C9, 0xC80220, 0x2180130, 0x1A0006F, 0x6E00B0, 0xE80210, 0x230006D
    .word 0x6C00D8, 0xD00240, 0x290006B, 0x6A00A8, 0x1400080, 0x600069, 0x680150, 0x1F80108
    .word 0x1380067, 0x6601E0, 0x20801B0, 0x1E00065, 0x640220, 0x2680130, 0x2A00000, 0x10250
    .word 0x2B80090, 0x600002, 0xFFFF00B0, 0x1A00007, 0x1C000A0, 0x19800B0, 0x17800C4, 0xB4
    .word 0x23802F0, 0x24802D1, 0x23802B0, 0x22802D0, 0xE00001, 0xC102D0, 0xA002E0, 0xC002D0
    .word 0x202C0, 0xC80050, 0xD80031, 0xC80010, 0xB80030, 0x1400003, 0x1200110, 0x1300100
    .word 0x15000F8, 0x40108, 0x2080150, 0x2000140, 0x1F00160, 0x1F80170, 0x1200005, 0x1100220
    .word 0x1300218, 0x1400208, 0x60210, 0x2700260, 0x2680250, 0x2580270, 0x2600280
    .byte 0xFF, 0xFF
