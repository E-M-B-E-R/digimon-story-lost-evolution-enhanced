; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x8748, 0x87FE, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xCA, 0, 0
    op41                   0x12
    op69                   L56A0
    call_6                 L03F4
    call_6                 L0080
    op54                   4, 0, 0
    call_6                 L5844
    goto_10                L55D8
L0080:
    flag_goto_47           L0248, 0x451, 1
    flag_goto_47           L0248, 0x522, 1
    flag_goto_47           L0248, 0x523, 0
    actor_spawn_53         0x78, 0, 9, 0x18F, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, 0, 0xA, 0x244, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, 0, 0xB, 0x245, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xC, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xD, 0x233, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x75, 0, 0xE, 0x234, 3, 0, 7, 2, 0, 0, 0
    flag_goto_47           L0218, 0x97, 1
    actor_spawn_53         0x77, 0, 0xF, 0x17D, 1, 0, 7, 2, 0, 0, 0
    branch5_5              L0248
L0218:
    actor_spawn_53         0x77, 0, 0xF, 0x17C, 1, 0, 7, 2, 0, 0, 0
L0248:
    flag_goto_47           L03F0, 0x523, 1
    actor_spawn_53         0x6A, L8744, 0x12, 0x244, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, L8744, 0x13, 0x245, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, L8744, 0x14, 0x1A7, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, L8744, 0x15, 0x233, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x75, L8744, 0x16, 0x234, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, L4410, 0x17, 0x18F, 5, 1, 7, 2, 0, 0, 0
    flag_goto_47           L03C0, 0x97, 1
    actor_spawn_53         0x77, L4F34, 0x19, 0x17D, 1, 1, 7, 2, 0, 0, 0
    branch5_5              L03F0
L03C0:
    actor_spawn_53         0x77, L4948, 0x18, 0x17C, 1, 1, 7, 2, 0, 0, 0
L03F0:
    ret_7
L03F4:
    op52                   0, L5520, 1, 0
    op52                   1, L554C, 1, 0
    op52                   2, L5578, 3, 0
    op52                   3, L55AC, 1, 0
    op52                   4, L4184, 3, 0
    op52                   5, L0DBC, 3, 0
    op52                   6, L33B0, 3, 0
    op52                   7, L2AB4, 1, 0
    op52                   8, L31FC, 1, 0
    op52                   9, L04C0, 1, 0
    ret_7
L04C0:
    flag_goto_47           L04FC, 0x451, 1
    flag_goto_47           L04FC, 0x522, 1
    flag_goto_47           L04FC, 0x523, 0
    set_handler_55         L051C
    run_handler_56
L04FC:
    flag_goto_47           L0518, 0x45F, 1
    set_handler_55         L0BC8
    run_handler_56
L0518:
    exit_0
L051C:
    flag_set_45            0x523
    flag_set_45            0x459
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
    actor_place_77         0, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x79, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x52E
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x52F
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x530
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    camera_look_at_74      0xA, 0, 0, 0x2800, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    say_93                 9, 0x18F, 0x531
    textbox_close_92
    camera_look_at_74      0xB, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    say_93                 9, 0x18F, 0x532
    textbox_close_92
    camera_look_at_74      0xC, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    say_93                 9, 0x18F, 0x533
    textbox_close_92
    camera_look_at_74      0xD, 0, 0, 0x3000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    say_93                 9, 0x18F, 0x534
    textbox_close_92
    camera_look_at_74      8, 0, 0, 0x3000, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x535
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x536
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         9, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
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
    warp_70                0xC6, 0x7B, 0
    ret_7
L0BC8:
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
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x558
    textbox_close_92
    actor_place_77         0, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    wait_frames_11         0xF
    camera_look_at_74      0x12, 0, 0, 0x3000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x559
    textbox_close_92
    camera_look_at_74      0, 0, 0, 0x3000, 0
    wait_camera_73         0
    op71                   0, 0
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x7C, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
    ret_7
L0DBC:
    op115                  L0E08, 0, 7, 0
    flag_goto_47           L0DEC, 0x45F, 0
    set_handler_55         L0E0C
    run_handler_56
L0DEC:
    flag_goto_47           L0E08, 0x45F, 1
    set_handler_55         L272C
    run_handler_56
L0E08:
    exit_0
L0E0C:
    op58
    flag_goto_47           L0E48, 0x453, 1
    flag_goto_47           L0E48, 0x546, 1
    flag_goto_47           L0E48, 0x465, 0
    flag_set_45            0x472
L0E48:
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    camera_look_at_74      0x12, 0, 0, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L0F78, 0x451, 1
    flag_goto_47           L0F78, 0x464, 0
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x537
    textbox_close_92
L0F78:
    flag_goto_47           L0FAC, 0x453, 1
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x537
    textbox_close_92
L0FAC:
    flag_goto_47           L0FF0, 0x453, 0
    flag_goto_47           L0FF0, 0x464, 1
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x538
    textbox_close_92
L0FF0:
    flag_goto_47           L13D4, 0x451, 1
    flag_goto_47           L13D4, 0x461, 0
    op133                  3, 0, -1
    if_var_goto_21         L12C4, 0x4000, 0x61A8
    msg_setup_110          1, 1, 1, 0x53A, 0x53B, 0x53A, 0x539
    if_var_goto_21         L119C, 1, 0
    flag_set_45            0x45F
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x550
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x551
    textbox_close_92
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L119C:
    if_var_goto_21         L12BC, 1, 1
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54F
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L12BC:
    branch5_5              L13D4
L12C4:
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54A
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L13D4:
    flag_goto_47           L17C8, 0x451, 1
    flag_goto_47           L17C8, 0x461, 1
    flag_goto_47           L17C8, 0x462, 0
    op133                  3, 0, -1
    if_var_goto_21         L16B8, 0x4000, 0x6B6C
    msg_setup_110          1, 1, 1, 0x53D, 0x53E, 0x53D, 0x53C
    if_var_goto_21         L1590, 1, 0
    flag_set_45            0x45F
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x550
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x551
    textbox_close_92
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L1590:
    if_var_goto_21         L16B0, 1, 1
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54F
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L16B0:
    branch5_5              L17C8
L16B8:
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54B
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L17C8:
    flag_goto_47           L1BBC, 0x451, 1
    flag_goto_47           L1BBC, 0x462, 1
    flag_goto_47           L1BBC, 0x463, 0
    op133                  3, 0, -1
    if_var_goto_21         L1AAC, 0x4000, 0x927C
    msg_setup_110          1, 1, 1, 0x540, 0x541, 0x540, 0x53F
    if_var_goto_21         L1984, 1, 0
    flag_set_45            0x45F
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x550
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x551
    textbox_close_92
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L1984:
    if_var_goto_21         L1AA4, 1, 1
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54F
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L1AA4:
    branch5_5              L1BBC
L1AAC:
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54C
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L1BBC:
    flag_goto_47           L1FB0, 0x451, 1
    flag_goto_47           L1FB0, 0x463, 1
    flag_goto_47           L1FB0, 0x464, 0
    op133                  3, 0, -1
    if_var_goto_21         L1EA0, 0x4000, 0xE09C
    msg_setup_110          1, 1, 1, 0x543, 0x544, 0x543, 0x542
    if_var_goto_21         L1D78, 1, 0
    flag_set_45            0x45F
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x550
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x551
    textbox_close_92
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L1D78:
    if_var_goto_21         L1E98, 1, 1
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54F
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L1E98:
    branch5_5              L1FB0
L1EA0:
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54D
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L1FB0:
    flag_goto_47           L20BC, 0x453, 0
    flag_goto_47           L20BC, 0x464, 1
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L20BC:
    flag_goto_47           L21EC, 0x453, 1
    flag_goto_47           L21EC, 0x546, 0
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x545
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L21EC:
    flag_goto_47           L25E0, 0x453, 1
    flag_goto_47           L25E0, 0x546, 1
    flag_goto_47           L25E0, 0x465, 0
    op133                  3, 0, -1
    if_var_goto_21         L24D0, 0x4000, 0x1F20C
    msg_setup_110          1, 1, 1, 0x547, 0x548, 0x547, 0x546
    if_var_goto_21         L23A8, 1, 0
    flag_set_45            0x45F
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x550
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x551
    textbox_close_92
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L23A8:
    if_var_goto_21         L24C8, 1, 1
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54F
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L24C8:
    branch5_5              L25E0
L24D0:
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54E
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L25E0:
    flag_goto_47           L2720, 0x453, 1
    flag_goto_47           L2720, 0x546, 1
    flag_goto_47           L2720, 0x465, 1
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x549
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L2720:
    party_actors_place_125
    op57
    ret_7
L272C:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    camera_look_at_74      0x12, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x552
    textbox_close_92
    msg_setup_110          1, 2, 1, 0x554, 0x555, 0x554, 0x553
    if_var_goto_21         L2988, 2, 0
    flag_clear_46          0x45F
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x557
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L2988:
    if_var_goto_21         L2AA8, 2, 1
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x556
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
L2AA8:
    party_actors_place_125
    op57
    ret_7
L2AB4:
    flag_goto_47           L2AD0, 0x45F, 0
    set_handler_55         L2AF0
    run_handler_56
L2AD0:
    flag_goto_47           L2AEC, 0x45F, 1
    set_handler_55         L2CC0
    run_handler_56
L2AEC:
    exit_0
L2AF0:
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
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, 0x17B, 3, 0, 7, 2
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x233, 0x55A
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    actor_set_frame_79     0, 0x29, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
    ret_7
L2CC0:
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
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, 0x17B, 3, 0, 7, 2
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x233, 0x55B
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    actor_set_frame_79     0, 0x29, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x233, 0x55C
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    msg_setup_110          1, 3, 1, 0x55E, 0x55F, 0x55E, 0x55D
    if_var_goto_21         L30D0, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x233, 0x561
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    actor_place_77         0x15, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     0x15, 0
    actor_set_pose_114     0x15, 1, 5, 0
    actor_place_77         0, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x233, 0x562
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L31C0
    op132                  0, 0, -1, 4, 0, 7, 2
    op83                   0, 0
    op27                   0
    wait_frames_11         0xF
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    obj_destroy_51         0
    warp_70                0xC8, 0x64, 0
L30D0:
    if_var_goto_21         L31BC, 3, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x233, 0x560
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    actor_set_frame_79     0, 0x29, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L31BC:
    ret_7
L31C0:
    obj_create_128         0, 0x9D5, 0, 0x6E, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L31FC:
    set_handler_55         L320C
    run_handler_56
    exit_0
L320C:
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
    actor_place_77         0, -1, 0x72, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, 0x17B, 7, 0, 7, 2
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x234, 0x563
    textbox_close_92
    actor_set_pose_114     0x16, 1, -1, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x74, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
    ret_7
L33B0:
    op115                  L33FC, 0, 7, 0
    flag_goto_47           L33E0, 0x461, 1
    set_handler_55         L3400
    run_handler_56
L33E0:
    flag_goto_47           L33FC, 0x461, 0
    set_handler_55         L3F78
    run_handler_56
L33FC:
    exit_0
L3400:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    camera_look_at_74      0x13, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x564
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    flags_all_goto_48      L35EC, 3, 0x461, 1, 0x462, 0, 0x467, 1
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x56B
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
L35EC:
    flags_all_goto_48      L3754, 2, 0x461, 1, 0x467, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x565
    textbox_close_92
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xB1, 1
    say_93                 0, 0, 0x56C
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x467
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x571
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
L3754:
    flags_all_goto_48      L37D0, 3, 0x462, 1, 0x463, 0, 0x468, 1
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x56B
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
L37D0:
    flags_all_goto_48      L3938, 2, 0x462, 1, 0x468, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x566
    textbox_close_92
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xBB, 1
    say_93                 0, 0, 0x56D
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x468
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x571
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
L3938:
    flags_all_goto_48      L39B4, 3, 0x463, 1, 0x464, 0, 0x469, 1
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x56B
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
L39B4:
    flags_all_goto_48      L3B1C, 2, 0x463, 1, 0x469, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x567
    textbox_close_92
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xA7, 1
    say_93                 0, 0, 0x56E
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x469
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x571
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
L3B1C:
    flags_all_goto_48      L3B98, 3, 0x464, 1, 0x465, 0, 0x46A, 1
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x56B
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
L3B98:
    flags_all_goto_48      L3D00, 2, 0x464, 1, 0x46A, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x568
    textbox_close_92
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xD9, 1
    say_93                 0, 0, 0x56F
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x46A
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x571
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
L3D00:
    flags_all_goto_48      L3D74, 2, 0x465, 1, 0x46B, 1
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x56A
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
L3D74:
    flags_all_goto_48      L3EDC, 2, 0x465, 1, 0x46B, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x569
    textbox_close_92
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x33, 1
    say_93                 0, 0, 0x570
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x46B
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x571
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
L3EDC:
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L3F78:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    camera_look_at_74      0x13, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x572
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L4184:
    op115                  L41A4, 0, 7, 0
    set_handler_55         L41A8
    run_handler_56
L41A4:
    exit_0
L41A8:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    camera_look_at_74      0x14, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 0x14, 0x1A7, 0x573
    textbox_close_92
    wait_frames_11         0xF
    op153                  3, 0
    spawn_task_120         0xA
    op41                   0x12
    op153                  0, 0
    textbox_open_90        0, 0, 0
    say_93                 0x14, 0x1A7, 0x574
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    op80                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   0, 0
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
    ret_7
L4410:
    flag_goto_47           L443C, 0x451, 1
    flag_goto_47           L443C, 0x461, 0
    set_handler_55         L45E0
    run_handler_56
L443C:
    flag_goto_47           L4478, 0x451, 1
    flag_goto_47           L4478, 0x461, 1
    flag_goto_47           L4478, 0x462, 0
    set_handler_55         L4640
    run_handler_56
L4478:
    flag_goto_47           L44B4, 0x451, 1
    flag_goto_47           L44B4, 0x462, 1
    flag_goto_47           L44B4, 0x463, 0
    set_handler_55         L46A0
    run_handler_56
L44B4:
    flag_goto_47           L44F0, 0x451, 1
    flag_goto_47           L44F0, 0x463, 1
    flag_goto_47           L44F0, 0x464, 0
    set_handler_55         L4700
    run_handler_56
L44F0:
    flag_goto_47           L451C, 0x451, 1
    flag_goto_47           L451C, 0x464, 1
    set_handler_55         L4760
    run_handler_56
L451C:
    flag_goto_47           L4538, 0x452, 1
    set_handler_55         L47C0
    run_handler_56
L4538:
    flag_goto_47           L4574, 0x453, 1
    flag_goto_47           L4574, 0x465, 0
    flag_goto_47           L4574, 0xB5A, 0
    set_handler_55         L4820
    run_handler_56
L4574:
    flag_goto_47           L45B0, 0x453, 1
    flag_goto_47           L45B0, 0x465, 0
    flag_goto_47           L45B0, 0xB5A, 1
    set_handler_55         L4888
    run_handler_56
L45B0:
    flag_goto_47           L45DC, 0x453, 1
    flag_goto_47           L45DC, 0x465, 1
    set_handler_55         L48E8
    run_handler_56
L45DC:
    exit_0
L45E0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xE30
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L4640:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xE31
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L46A0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xE32
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L4700:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xE33
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L4760:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xE34
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L47C0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xEC9
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L4820:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xFBB
    textbox_close_92
    flag_set_45            0xB5A
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L4888:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xFBC
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L48E8:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xFBD
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L4948:
    flag_goto_47           L4974, 0x451, 1
    flag_goto_47           L4974, 0x461, 0
    set_handler_55         L4B64
    run_handler_56
L4974:
    flag_goto_47           L49B0, 0x451, 1
    flag_goto_47           L49B0, 0x461, 1
    flag_goto_47           L49B0, 0x462, 0
    set_handler_55         L4BC4
    run_handler_56
L49B0:
    flag_goto_47           L49EC, 0x451, 1
    flag_goto_47           L49EC, 0x462, 1
    flag_goto_47           L49EC, 0x463, 0
    set_handler_55         L4C24
    run_handler_56
L49EC:
    flag_goto_47           L4A28, 0x451, 1
    flag_goto_47           L4A28, 0x463, 1
    flag_goto_47           L4A28, 0x464, 0
    set_handler_55         L4C84
    run_handler_56
L4A28:
    flag_goto_47           L4A64, 0x451, 1
    flag_goto_47           L4A64, 0x464, 1
    flag_goto_47           L4A64, 0xAF8, 0
    set_handler_55         L4CE4
    run_handler_56
L4A64:
    flag_goto_47           L4AA0, 0x451, 1
    flag_goto_47           L4AA0, 0x464, 1
    flag_goto_47           L4AA0, 0xAF8, 1
    set_handler_55         L4D4C
    run_handler_56
L4AA0:
    flag_goto_47           L4ABC, 0x452, 1
    set_handler_55         L4DAC
    run_handler_56
L4ABC:
    flag_goto_47           L4AF8, 0x453, 1
    flag_goto_47           L4AF8, 0x465, 0
    flag_goto_47           L4AF8, 0xB5B, 0
    set_handler_55         L4E0C
    run_handler_56
L4AF8:
    flag_goto_47           L4B34, 0x453, 1
    flag_goto_47           L4B34, 0x465, 0
    flag_goto_47           L4B34, 0xB5B, 1
    set_handler_55         L4E74
    run_handler_56
L4B34:
    flag_goto_47           L4B60, 0x453, 1
    flag_goto_47           L4B60, 0x465, 1
    set_handler_55         L4ED4
    run_handler_56
L4B60:
    exit_0
L4B64:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xE35
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L4BC4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xE36
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L4C24:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xE37
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L4C84:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xE38
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L4CE4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xE39
    textbox_close_92
    flag_set_45            0xAF8
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L4D4C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xE3A
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L4DAC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xECA
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L4E0C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xFBE
    textbox_close_92
    flag_set_45            0xB5B
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L4E74:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xFBF
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L4ED4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xFC0
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L4F34:
    flag_goto_47           L4F60, 0x451, 1
    flag_goto_47           L4F60, 0x461, 0
    set_handler_55         L5150
    run_handler_56
L4F60:
    flag_goto_47           L4F9C, 0x451, 1
    flag_goto_47           L4F9C, 0x461, 1
    flag_goto_47           L4F9C, 0x462, 0
    set_handler_55         L51B0
    run_handler_56
L4F9C:
    flag_goto_47           L4FD8, 0x451, 1
    flag_goto_47           L4FD8, 0x462, 1
    flag_goto_47           L4FD8, 0x463, 0
    set_handler_55         L5210
    run_handler_56
L4FD8:
    flag_goto_47           L5014, 0x451, 1
    flag_goto_47           L5014, 0x463, 1
    flag_goto_47           L5014, 0x464, 0
    set_handler_55         L5270
    run_handler_56
L5014:
    flag_goto_47           L5050, 0x451, 1
    flag_goto_47           L5050, 0x464, 1
    flag_goto_47           L5050, 0xAF9, 0
    set_handler_55         L52D0
    run_handler_56
L5050:
    flag_goto_47           L508C, 0x451, 1
    flag_goto_47           L508C, 0x464, 1
    flag_goto_47           L508C, 0xAF9, 1
    set_handler_55         L5338
    run_handler_56
L508C:
    flag_goto_47           L50A8, 0x452, 1
    set_handler_55         L5398
    run_handler_56
L50A8:
    flag_goto_47           L50E4, 0x453, 1
    flag_goto_47           L50E4, 0x465, 0
    flag_goto_47           L50E4, 0xB5C, 0
    set_handler_55         L53F8
    run_handler_56
L50E4:
    flag_goto_47           L5120, 0x453, 1
    flag_goto_47           L5120, 0x465, 0
    flag_goto_47           L5120, 0xB5C, 1
    set_handler_55         L5460
    run_handler_56
L5120:
    flag_goto_47           L514C, 0x453, 1
    flag_goto_47           L514C, 0x465, 1
    set_handler_55         L54C0
    run_handler_56
L514C:
    exit_0
L5150:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xE3B
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L51B0:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xE3C
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L5210:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xE3D
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L5270:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xE3E
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L52D0:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xE3F
    textbox_close_92
    flag_set_45            0xAF9
    actor_set_pose_114     0x19, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L5338:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xE40
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L5398:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xECB
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L53F8:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xFC1
    textbox_close_92
    flag_set_45            0xB5C
    actor_set_pose_114     0x19, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L5460:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xFC2
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L54C0:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xFC3
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L5520:
    set_handler_55         L552C
    exit_0
L552C:
    call_6                 L5828
    obj_destroy_51         0
    warp_70                0xC7, 1, 0
L554C:
    set_handler_55         L5558
    exit_0
L5558:
    call_6                 L5828
    obj_destroy_51         0
    warp_70                0xC7, 0, 0
L5578:
    set_handler_55         L5584
    exit_0
L5584:
    call_6                 L7EC4
    call_6                 L5828
    obj_destroy_51         0
    warp_70                0xC4, 7, 0
L55AC:
    set_handler_55         L55B8
    exit_0
L55B8:
    call_6                 L5828
    obj_destroy_51         0
    warp_70                0xC8, 1, 0
L55D8:
    op158
    op153                  0, 0
    op176
    op57
L55F0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L5690, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L5670, 0, 0
    op175                  1
    branch5_5              L5678
L5670:
    op175                  0
L5678:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L5690:
    wait_frames_11         0
    jump_1                 L55F0
L56A0:
    set_handler_55         L56AC
    exit_0
L56AC:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L56F0, 0x77, 1
    goto_10                L5700
L56F0:
    op57
    set_handler_55         0
    ret_7
L5700:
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
    spawn_slot_22          0, L86F4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L5828
    flag_goto_47           L5800, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L5800:
    flag_goto_47           L5828, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L5828:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L5844:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L5878:
    set_handler_55         L5884
    exit_0
L5884:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L5E14, 0x65, 1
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
    flag_goto_47           L5D4C, 0x577, 1
    flag_goto_47           L5D4C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L5D4C:
    flag_goto_47           L5DEC, 0x453, 0
    flag_goto_47           L5D84, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L5D84:
    flag_goto_47           L5DAC, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L5DAC:
    flag_goto_47           L5DD4, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L5DD4:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L5DEC:
    flag_goto_47           L5E14, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L5E14:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L5E38:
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
    if_var_goto_21         L5F24, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5F24:
    if_var_goto_21         L5F60, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5F60:
    if_var_goto_21         L6058, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L707C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L6B84
L6058:
    set_handler_55         0
    ret_7
L6064:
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
    if_var_goto_21         L6150, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L6150:
    if_var_goto_21         L6320, 0x5000, -1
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
    spawn_slot_22          0, L70BC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L62F0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L62C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L62C8:
    flag_goto_47           L62F0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L62F0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L6B84
L6320:
    set_handler_55         0
    ret_7
L632C:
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
    if_var_goto_21         L6418, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L6418:
    if_var_goto_21         L65E8, 0x5000, -1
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
    spawn_slot_22          0, L70FC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L65B8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L6590, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6590:
    flag_goto_47           L65B8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L65B8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L6B84
L65E8:
    set_handler_55         0
    ret_7
L65F4:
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
    if_var_goto_21         L66E0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L66E0:
    if_var_goto_21         L68B0, 0x5000, -1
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
    spawn_slot_22          0, L713C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L6880, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L6858, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6858:
    flag_goto_47           L6880, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L6880:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L6B84
L68B0:
    set_handler_55         0
    ret_7
L68BC:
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
    if_var_goto_21         L69A8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L69A8:
    if_var_goto_21         L6B78, 0x5000, -1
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
    spawn_slot_22          0, L713C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L6B48, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L6B20, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6B20:
    flag_goto_47           L6B48, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L6B48:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L6B84
L6B78:
    set_handler_55         0
    ret_7
L6B84:
    op19                   1, 0
    op97
    if_var_goto_21         L6BBC, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L6BBC:
    if_var_goto_21         L6BE4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L6BE4:
    op153                  0, 0
    if_var_goto_21         L6C30, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L6C30:
    if_var_goto_21         L6C90, 1, 0
    flag_goto_47           L6C68, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6C68:
    flag_goto_47           L6C90, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L6C90:
    if_var_goto_21         L6CB8, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L6CB8:
    if_var_goto_21         L6CE0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L6CE0:
    if_var_goto_21         L6D08, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L6D08:
    if_var_goto_21         L6D30, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L6D30:
    if_var_goto_21         L6D58, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L6D58:
    if_var_goto_21         L6D80, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L6D80:
    if_var_goto_21         L6DA8, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L6DA8:
    if_var_goto_21         L6DD0, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L6DD0:
    if_var_goto_21         L6DF8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L6DF8:
    if_var_goto_21         L6E20, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L6E20:
    if_var_goto_21         L6E48, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L6E48:
    if_var_goto_21         L6E70, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L6E70:
    if_var_goto_21         L6E98, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L6E98:
    if_var_goto_21         L6EC0, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L6EC0:
    if_var_goto_21         L6EE8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L6EE8:
    if_var_goto_21         L6F10, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L6F10:
    if_var_goto_21         L6F38, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L6F38:
    if_var_goto_21         L6F60, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L6F60:
    if_var_goto_21         L6F88, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L6F88:
    if_var_goto_21         L6FB0, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L6FB0:
    if_var_goto_21         L6FD8, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L6FD8:
    if_var_goto_21         L7000, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L7000:
    if_var_goto_21         L7028, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L7028:
    if_var_goto_21         L7050, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L7050:
    if_var_goto_21         L7078, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L7078:
    ret_7
L707C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L70BC:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L70FC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L713C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L717C:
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
L7254:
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
L732C:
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
L7404:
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
L74DC:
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
L75B4:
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
L768C:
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
L7764:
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
L783C:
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
L7914:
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
L79EC:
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
L7AC4:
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
L7B9C:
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
L7D30:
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
L7EC4:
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
    spawn_slot_22          0, L7FC0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L7FC0:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L7FFC:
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
    spawn_slot_22          0, L80F8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L80F8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L8134:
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
    spawn_slot_22          0, L839C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L839C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L83D8:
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
    spawn_slot_22          0, L8640
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L8640:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L867C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L86B8:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L86F4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L8744:
    exit_0
.data
; data tables
    .word 0x880384, 0x7C0170, 0x1000168, 0x128007B, 0x7A0120, 0x1280118, 0xF80079, 0x780138
    .word 0x1300148, 0x1180077, 0x7600E8, 0x7000C8, 0xA80075, 0x740080, 0x9800D8, 0x680073
    .word 0x720060, 0x8C00C0, 0x2780071, 0x700148, 0x1580258, 0x228006F, 0x6E0140, 0x1780298
    .word 0x240006D, 0x6C014C, 0xAC01B0, 0x210006B, 0x6A00DC, 0xC401E0, 0x1680069, 0x6800D0
    .word 0xC40180, 0x1C80067, 0x660100, 0xF401E0, 0x1980065, 0x6400E8, 0xDC01B0, 0xA80003
    .word 0x20160, 0x1440230, 0x2780001, 0xF8, 0x700168, 0x9FFFF, 0x14800F8, 0x13800D8
    .word 0x13000E8, 0x1400108, 0x980008, 0xC80098, 0xD80080, 0xA80088, 0x700A0, 0x1580218
    .word 0x1400248, 0x1480258, 0x1600228, 0x1E80006, 0x1C80100, 0x1D800F0, 0x1F800E8, 0x500F8
    .word 0xE801B8, 0xD80198, 0xD001A8, 0xE001C8, 0x1880004, 0x16800D0, 0x17800C0, 0x19800B8
    .word 0x300C8, 0x17802B8, 0x1880299, 0x1780278, 0x1680298, 0xA80002, 0x890170, 0x680180
    .word 0x880170, 0x10160, 0xF80298, 0xE80278, 0xE00288, 0xF002A8, 0x1880000, 0x1680070
    .word 0x1780060, 0x1980058, 0xFFFF0068
