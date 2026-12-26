; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6348, 0x6392, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xAC, 0, 0
    op41                   0xB
    op69                   L32A0
    flag_goto_47           L0088, 0x451, 1
    flag_goto_47           L0088, 0x50C, 1
    flag_goto_47           L0088, 0x50D, 0
    call_6                 L024C
L0088:
    call_6                 L020C
    call_6                 L00B8
    op54                   4, 0, 0
    call_6                 L3444
    goto_10                L31D8
L00B8:
    actor_spawn_53         0x66, L0888, 0x12, 0x207, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L0E5C, 0x13, 0x228, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L1430, 0x14, 0x205, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, L1A04, 0x15, 0x229, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, L1FD8, 0x16, 0x206, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, L25AC, 0x17, 0x204, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, L2B80, 0x18, 0x22A, 3, 1, 7, 2, 0, 0, 0
    ret_7
L020C:
    op52                   0, L3154, 1, 0
    op52                   1, L3180, 1, 0
    op52                   2, L31AC, 1, 0
    ret_7
L024C:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 9, 0x207, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_spawn_53         0x67, 0, 0xA, 0x228, 5, 0, 7, 2, 0, 0, 0
    flag_set_45            0x50D
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x207, 0x45E
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x228, 0x45F
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x228, 0x460
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x207, 0x461
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x207, 0x462
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x228, 0x463
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x207, 0x464
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x228, 0x465
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x207, 0x466
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xA8, 0x65, 0
    ret_7
L0888:
    flag_goto_47           L08B4, 0x451, 1
    flag_goto_47           L08B4, 0x517, 0
    set_handler_55         L0A94
    run_handler_56
L08B4:
    flag_goto_47           L08F0, 0x451, 1
    flag_goto_47           L08F0, 0x517, 1
    flag_goto_47           L08F0, 0x461, 0
    set_handler_55         L0AF4
    run_handler_56
L08F0:
    flag_goto_47           L092C, 0x451, 1
    flag_goto_47           L092C, 0x461, 1
    flag_goto_47           L092C, 0x462, 0
    set_handler_55         L0B54
    run_handler_56
L092C:
    flag_goto_47           L0968, 0x451, 1
    flag_goto_47           L0968, 0x462, 1
    flag_goto_47           L0968, 0x463, 0
    set_handler_55         L0BB4
    run_handler_56
L0968:
    flag_goto_47           L09A4, 0x451, 1
    flag_goto_47           L09A4, 0x463, 1
    flag_goto_47           L09A4, 0x464, 0
    set_handler_55         L0C14
    run_handler_56
L09A4:
    flag_goto_47           L09D0, 0x451, 1
    flag_goto_47           L09D0, 0x464, 1
    set_handler_55         L0C74
    run_handler_56
L09D0:
    flag_goto_47           L09EC, 0x452, 1
    set_handler_55         L0CD4
    run_handler_56
L09EC:
    flag_goto_47           L0A28, 0x453, 1
    flag_goto_47           L0A28, 0x465, 0
    flag_goto_47           L0A28, 0xB40, 0
    set_handler_55         L0D34
    run_handler_56
L0A28:
    flag_goto_47           L0A64, 0x453, 1
    flag_goto_47           L0A64, 0x465, 0
    flag_goto_47           L0A64, 0xB40, 1
    set_handler_55         L0D9C
    run_handler_56
L0A64:
    flag_goto_47           L0A90, 0x453, 1
    flag_goto_47           L0A90, 0x465, 1
    set_handler_55         L0DFC
    run_handler_56
L0A90:
    exit_0
L0A94:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xD8A
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0AF4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xD8B
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0B54:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xD8C
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0BB4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xD8D
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0C14:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xD8E
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0C74:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xD8F
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0CD4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xEAE
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0D34:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xF6C
    textbox_close_92
    flag_set_45            0xB40
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0D9C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xF6D
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0DFC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xF6E
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0E5C:
    flag_goto_47           L0E88, 0x451, 1
    flag_goto_47           L0E88, 0x517, 0
    set_handler_55         L1068
    run_handler_56
L0E88:
    flag_goto_47           L0EC4, 0x451, 1
    flag_goto_47           L0EC4, 0x517, 1
    flag_goto_47           L0EC4, 0x461, 0
    set_handler_55         L10C8
    run_handler_56
L0EC4:
    flag_goto_47           L0F00, 0x451, 1
    flag_goto_47           L0F00, 0x461, 1
    flag_goto_47           L0F00, 0x462, 0
    set_handler_55         L1128
    run_handler_56
L0F00:
    flag_goto_47           L0F3C, 0x451, 1
    flag_goto_47           L0F3C, 0x462, 1
    flag_goto_47           L0F3C, 0x463, 0
    set_handler_55         L1188
    run_handler_56
L0F3C:
    flag_goto_47           L0F78, 0x451, 1
    flag_goto_47           L0F78, 0x463, 1
    flag_goto_47           L0F78, 0x464, 0
    set_handler_55         L11E8
    run_handler_56
L0F78:
    flag_goto_47           L0FA4, 0x451, 1
    flag_goto_47           L0FA4, 0x464, 1
    set_handler_55         L1248
    run_handler_56
L0FA4:
    flag_goto_47           L0FC0, 0x452, 1
    set_handler_55         L12A8
    run_handler_56
L0FC0:
    flag_goto_47           L0FFC, 0x453, 1
    flag_goto_47           L0FFC, 0x465, 0
    flag_goto_47           L0FFC, 0xB41, 0
    set_handler_55         L1308
    run_handler_56
L0FFC:
    flag_goto_47           L1038, 0x453, 1
    flag_goto_47           L1038, 0x465, 0
    flag_goto_47           L1038, 0xB41, 1
    set_handler_55         L1370
    run_handler_56
L1038:
    flag_goto_47           L1064, 0x453, 1
    flag_goto_47           L1064, 0x465, 1
    set_handler_55         L13D0
    run_handler_56
L1064:
    exit_0
L1068:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xD90
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L10C8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xD91
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1128:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xD92
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1188:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xD93
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L11E8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xD94
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1248:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xD95
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L12A8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xEAF
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1308:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xF6F
    textbox_close_92
    flag_set_45            0xB41
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1370:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xF70
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L13D0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xF71
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1430:
    flag_goto_47           L145C, 0x451, 1
    flag_goto_47           L145C, 0x517, 0
    set_handler_55         L163C
    run_handler_56
L145C:
    flag_goto_47           L1498, 0x451, 1
    flag_goto_47           L1498, 0x517, 1
    flag_goto_47           L1498, 0x461, 0
    set_handler_55         L169C
    run_handler_56
L1498:
    flag_goto_47           L14D4, 0x451, 1
    flag_goto_47           L14D4, 0x461, 1
    flag_goto_47           L14D4, 0x462, 0
    set_handler_55         L16FC
    run_handler_56
L14D4:
    flag_goto_47           L1510, 0x451, 1
    flag_goto_47           L1510, 0x462, 1
    flag_goto_47           L1510, 0x463, 0
    set_handler_55         L175C
    run_handler_56
L1510:
    flag_goto_47           L154C, 0x451, 1
    flag_goto_47           L154C, 0x463, 1
    flag_goto_47           L154C, 0x464, 0
    set_handler_55         L17BC
    run_handler_56
L154C:
    flag_goto_47           L1578, 0x451, 1
    flag_goto_47           L1578, 0x464, 1
    set_handler_55         L181C
    run_handler_56
L1578:
    flag_goto_47           L1594, 0x452, 1
    set_handler_55         L187C
    run_handler_56
L1594:
    flag_goto_47           L15D0, 0x453, 1
    flag_goto_47           L15D0, 0x465, 0
    flag_goto_47           L15D0, 0xB42, 0
    set_handler_55         L18DC
    run_handler_56
L15D0:
    flag_goto_47           L160C, 0x453, 1
    flag_goto_47           L160C, 0x465, 0
    flag_goto_47           L160C, 0xB42, 1
    set_handler_55         L1944
    run_handler_56
L160C:
    flag_goto_47           L1638, 0x453, 1
    flag_goto_47           L1638, 0x465, 1
    set_handler_55         L19A4
    run_handler_56
L1638:
    exit_0
L163C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xD96
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L169C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xD97
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L16FC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xD98
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L175C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xD99
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L17BC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xD9A
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L181C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xD9B
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L187C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xEB0
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L18DC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xF72
    textbox_close_92
    flag_set_45            0xB42
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1944:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xF73
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L19A4:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xF74
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1A04:
    flag_goto_47           L1A30, 0x451, 1
    flag_goto_47           L1A30, 0x517, 0
    set_handler_55         L1C10
    run_handler_56
L1A30:
    flag_goto_47           L1A6C, 0x451, 1
    flag_goto_47           L1A6C, 0x517, 1
    flag_goto_47           L1A6C, 0x461, 0
    set_handler_55         L1C70
    run_handler_56
L1A6C:
    flag_goto_47           L1AA8, 0x451, 1
    flag_goto_47           L1AA8, 0x461, 1
    flag_goto_47           L1AA8, 0x462, 0
    set_handler_55         L1CD0
    run_handler_56
L1AA8:
    flag_goto_47           L1AE4, 0x451, 1
    flag_goto_47           L1AE4, 0x462, 1
    flag_goto_47           L1AE4, 0x463, 0
    set_handler_55         L1D30
    run_handler_56
L1AE4:
    flag_goto_47           L1B20, 0x451, 1
    flag_goto_47           L1B20, 0x463, 1
    flag_goto_47           L1B20, 0x464, 0
    set_handler_55         L1D90
    run_handler_56
L1B20:
    flag_goto_47           L1B4C, 0x451, 1
    flag_goto_47           L1B4C, 0x464, 1
    set_handler_55         L1DF0
    run_handler_56
L1B4C:
    flag_goto_47           L1B68, 0x452, 1
    set_handler_55         L1E50
    run_handler_56
L1B68:
    flag_goto_47           L1BA4, 0x453, 1
    flag_goto_47           L1BA4, 0x465, 0
    flag_goto_47           L1BA4, 0xB43, 0
    set_handler_55         L1EB0
    run_handler_56
L1BA4:
    flag_goto_47           L1BE0, 0x453, 1
    flag_goto_47           L1BE0, 0x465, 0
    flag_goto_47           L1BE0, 0xB43, 1
    set_handler_55         L1F18
    run_handler_56
L1BE0:
    flag_goto_47           L1C0C, 0x453, 1
    flag_goto_47           L1C0C, 0x465, 1
    set_handler_55         L1F78
    run_handler_56
L1C0C:
    exit_0
L1C10:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xD9C
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1C70:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xD9D
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1CD0:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xD9E
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1D30:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xD9F
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1D90:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xDA0
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1DF0:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xDA1
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1E50:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xEB1
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1EB0:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xF75
    textbox_close_92
    flag_set_45            0xB43
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1F18:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xF76
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1F78:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xF77
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1FD8:
    flag_goto_47           L2004, 0x451, 1
    flag_goto_47           L2004, 0x517, 0
    set_handler_55         L21E4
    run_handler_56
L2004:
    flag_goto_47           L2040, 0x451, 1
    flag_goto_47           L2040, 0x517, 1
    flag_goto_47           L2040, 0x461, 0
    set_handler_55         L2244
    run_handler_56
L2040:
    flag_goto_47           L207C, 0x451, 1
    flag_goto_47           L207C, 0x461, 1
    flag_goto_47           L207C, 0x462, 0
    set_handler_55         L22A4
    run_handler_56
L207C:
    flag_goto_47           L20B8, 0x451, 1
    flag_goto_47           L20B8, 0x462, 1
    flag_goto_47           L20B8, 0x463, 0
    set_handler_55         L2304
    run_handler_56
L20B8:
    flag_goto_47           L20F4, 0x451, 1
    flag_goto_47           L20F4, 0x463, 1
    flag_goto_47           L20F4, 0x464, 0
    set_handler_55         L2364
    run_handler_56
L20F4:
    flag_goto_47           L2120, 0x451, 1
    flag_goto_47           L2120, 0x464, 1
    set_handler_55         L23C4
    run_handler_56
L2120:
    flag_goto_47           L213C, 0x452, 1
    set_handler_55         L2424
    run_handler_56
L213C:
    flag_goto_47           L2178, 0x453, 1
    flag_goto_47           L2178, 0x465, 0
    flag_goto_47           L2178, 0xB44, 0
    set_handler_55         L2484
    run_handler_56
L2178:
    flag_goto_47           L21B4, 0x453, 1
    flag_goto_47           L21B4, 0x465, 0
    flag_goto_47           L21B4, 0xB44, 1
    set_handler_55         L24EC
    run_handler_56
L21B4:
    flag_goto_47           L21E0, 0x453, 1
    flag_goto_47           L21E0, 0x465, 1
    set_handler_55         L254C
    run_handler_56
L21E0:
    exit_0
L21E4:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xDA2
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2244:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xDA3
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L22A4:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xDA4
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2304:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xDA5
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2364:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xDA6
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L23C4:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xDA7
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2424:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xEB2
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2484:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xF78
    textbox_close_92
    flag_set_45            0xB44
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L24EC:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xF79
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L254C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xF7A
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L25AC:
    flag_goto_47           L25D8, 0x451, 1
    flag_goto_47           L25D8, 0x517, 0
    set_handler_55         L27B8
    run_handler_56
L25D8:
    flag_goto_47           L2614, 0x451, 1
    flag_goto_47           L2614, 0x517, 1
    flag_goto_47           L2614, 0x461, 0
    set_handler_55         L2818
    run_handler_56
L2614:
    flag_goto_47           L2650, 0x451, 1
    flag_goto_47           L2650, 0x461, 1
    flag_goto_47           L2650, 0x462, 0
    set_handler_55         L2878
    run_handler_56
L2650:
    flag_goto_47           L268C, 0x451, 1
    flag_goto_47           L268C, 0x462, 1
    flag_goto_47           L268C, 0x463, 0
    set_handler_55         L28D8
    run_handler_56
L268C:
    flag_goto_47           L26C8, 0x451, 1
    flag_goto_47           L26C8, 0x463, 1
    flag_goto_47           L26C8, 0x464, 0
    set_handler_55         L2938
    run_handler_56
L26C8:
    flag_goto_47           L26F4, 0x451, 1
    flag_goto_47           L26F4, 0x464, 1
    set_handler_55         L2998
    run_handler_56
L26F4:
    flag_goto_47           L2710, 0x452, 1
    set_handler_55         L29F8
    run_handler_56
L2710:
    flag_goto_47           L274C, 0x453, 1
    flag_goto_47           L274C, 0x465, 0
    flag_goto_47           L274C, 0xB45, 0
    set_handler_55         L2A58
    run_handler_56
L274C:
    flag_goto_47           L2788, 0x453, 1
    flag_goto_47           L2788, 0x465, 0
    flag_goto_47           L2788, 0xB45, 1
    set_handler_55         L2AC0
    run_handler_56
L2788:
    flag_goto_47           L27B4, 0x453, 1
    flag_goto_47           L27B4, 0x465, 1
    set_handler_55         L2B20
    run_handler_56
L27B4:
    exit_0
L27B8:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xDA8
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2818:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xDA9
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2878:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xDAA
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L28D8:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xDAB
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2938:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xDAC
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2998:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xDAD
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L29F8:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xEB3
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2A58:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xF7B
    textbox_close_92
    flag_set_45            0xB45
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2AC0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xF7C
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2B20:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xF7D
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2B80:
    flag_goto_47           L2BAC, 0x451, 1
    flag_goto_47           L2BAC, 0x517, 0
    set_handler_55         L2D8C
    run_handler_56
L2BAC:
    flag_goto_47           L2BE8, 0x451, 1
    flag_goto_47           L2BE8, 0x517, 1
    flag_goto_47           L2BE8, 0x461, 0
    set_handler_55         L2DEC
    run_handler_56
L2BE8:
    flag_goto_47           L2C24, 0x451, 1
    flag_goto_47           L2C24, 0x461, 1
    flag_goto_47           L2C24, 0x462, 0
    set_handler_55         L2E4C
    run_handler_56
L2C24:
    flag_goto_47           L2C60, 0x451, 1
    flag_goto_47           L2C60, 0x462, 1
    flag_goto_47           L2C60, 0x463, 0
    set_handler_55         L2EAC
    run_handler_56
L2C60:
    flag_goto_47           L2C9C, 0x451, 1
    flag_goto_47           L2C9C, 0x463, 1
    flag_goto_47           L2C9C, 0x464, 0
    set_handler_55         L2F0C
    run_handler_56
L2C9C:
    flag_goto_47           L2CC8, 0x451, 1
    flag_goto_47           L2CC8, 0x464, 1
    set_handler_55         L2F6C
    run_handler_56
L2CC8:
    flag_goto_47           L2CE4, 0x452, 1
    set_handler_55         L2FCC
    run_handler_56
L2CE4:
    flag_goto_47           L2D20, 0x453, 1
    flag_goto_47           L2D20, 0x465, 0
    flag_goto_47           L2D20, 0xB46, 0
    set_handler_55         L302C
    run_handler_56
L2D20:
    flag_goto_47           L2D5C, 0x453, 1
    flag_goto_47           L2D5C, 0x465, 0
    flag_goto_47           L2D5C, 0xB46, 1
    set_handler_55         L3094
    run_handler_56
L2D5C:
    flag_goto_47           L2D88, 0x453, 1
    flag_goto_47           L2D88, 0x465, 1
    set_handler_55         L30F4
    run_handler_56
L2D88:
    exit_0
L2D8C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xDAE
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2DEC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xDAF
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2E4C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xDB0
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2EAC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xDB1
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2F0C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xDB2
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2F6C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xDB3
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2FCC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xEB4
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L302C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xF7E
    textbox_close_92
    flag_set_45            0xB46
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3094:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xF7F
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L30F4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xF80
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3154:
    set_handler_55         L3160
    exit_0
L3160:
    call_6                 L3428
    obj_destroy_51         0
    warp_70                0xA9, 2, 0
L3180:
    set_handler_55         L318C
    exit_0
L318C:
    call_6                 L3428
    obj_destroy_51         0
    warp_70                0x9F, 4, 0
L31AC:
    set_handler_55         L31B8
    exit_0
L31B8:
    call_6                 L3428
    obj_destroy_51         0
    warp_70                0xAD, 0, 0
L31D8:
    op158
    op153                  0, 0
    op176
    op57
L31F0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L3290, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L3270, 0, 0
    op175                  1
    branch5_5              L3278
L3270:
    op175                  0
L3278:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L3290:
    wait_frames_11         0
    jump_1                 L31F0
L32A0:
    set_handler_55         L32AC
    exit_0
L32AC:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L32F0, 0x77, 1
    goto_10                L3300
L32F0:
    op57
    set_handler_55         0
    ret_7
L3300:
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
    spawn_slot_22          0, L62F4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L3428
    flag_goto_47           L3400, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L3400:
    flag_goto_47           L3428, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L3428:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L3444:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3478:
    set_handler_55         L3484
    exit_0
L3484:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L3A14, 0x65, 1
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
    flag_goto_47           L394C, 0x577, 1
    flag_goto_47           L394C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L394C:
    flag_goto_47           L39EC, 0x453, 0
    flag_goto_47           L3984, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L3984:
    flag_goto_47           L39AC, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L39AC:
    flag_goto_47           L39D4, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L39D4:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L39EC:
    flag_goto_47           L3A14, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3A14:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L3A38:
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
    if_var_goto_21         L3B24, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3B24:
    if_var_goto_21         L3B60, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3B60:
    if_var_goto_21         L3C58, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4C7C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L4784
L3C58:
    set_handler_55         0
    ret_7
L3C64:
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
    if_var_goto_21         L3D50, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3D50:
    if_var_goto_21         L3F20, 0x5000, -1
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
    spawn_slot_22          0, L4CBC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3EF0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3EC8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3EC8:
    flag_goto_47           L3EF0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3EF0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4784
L3F20:
    set_handler_55         0
    ret_7
L3F2C:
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
    if_var_goto_21         L4018, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4018:
    if_var_goto_21         L41E8, 0x5000, -1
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
    spawn_slot_22          0, L4CFC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L41B8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4190, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4190:
    flag_goto_47           L41B8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L41B8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4784
L41E8:
    set_handler_55         0
    ret_7
L41F4:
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
    if_var_goto_21         L42E0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L42E0:
    if_var_goto_21         L44B0, 0x5000, -1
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
    spawn_slot_22          0, L4D3C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4480, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4458, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4458:
    flag_goto_47           L4480, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4480:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4784
L44B0:
    set_handler_55         0
    ret_7
L44BC:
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
    if_var_goto_21         L45A8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L45A8:
    if_var_goto_21         L4778, 0x5000, -1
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
    spawn_slot_22          0, L4D3C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4748, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4720, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4720:
    flag_goto_47           L4748, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4748:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4784
L4778:
    set_handler_55         0
    ret_7
L4784:
    op19                   1, 0
    op97
    if_var_goto_21         L47BC, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L47BC:
    if_var_goto_21         L47E4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L47E4:
    op153                  0, 0
    if_var_goto_21         L4830, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L4830:
    if_var_goto_21         L4890, 1, 0
    flag_goto_47           L4868, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4868:
    flag_goto_47           L4890, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4890:
    if_var_goto_21         L48B8, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L48B8:
    if_var_goto_21         L48E0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L48E0:
    if_var_goto_21         L4908, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L4908:
    if_var_goto_21         L4930, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L4930:
    if_var_goto_21         L4958, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L4958:
    if_var_goto_21         L4980, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L4980:
    if_var_goto_21         L49A8, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L49A8:
    if_var_goto_21         L49D0, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L49D0:
    if_var_goto_21         L49F8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L49F8:
    if_var_goto_21         L4A20, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L4A20:
    if_var_goto_21         L4A48, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L4A48:
    if_var_goto_21         L4A70, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L4A70:
    if_var_goto_21         L4A98, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L4A98:
    if_var_goto_21         L4AC0, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L4AC0:
    if_var_goto_21         L4AE8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L4AE8:
    if_var_goto_21         L4B10, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L4B10:
    if_var_goto_21         L4B38, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L4B38:
    if_var_goto_21         L4B60, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L4B60:
    if_var_goto_21         L4B88, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L4B88:
    if_var_goto_21         L4BB0, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L4BB0:
    if_var_goto_21         L4BD8, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L4BD8:
    if_var_goto_21         L4C00, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L4C00:
    if_var_goto_21         L4C28, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L4C28:
    if_var_goto_21         L4C50, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L4C50:
    if_var_goto_21         L4C78, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L4C78:
    ret_7
L4C7C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4CBC:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4CFC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4D3C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4D7C:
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
L4E54:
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
L4F2C:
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
L5004:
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
L50DC:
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
L51B4:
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
L528C:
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
L5364:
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
L543C:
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
L5514:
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
L55EC:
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
L56C4:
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
L579C:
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
L5930:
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
L5AC4:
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
    spawn_slot_22          0, L5BC0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5BC0:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5BFC:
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
    spawn_slot_22          0, L5CF8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5CF8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5D34:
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
    spawn_slot_22          0, L5F9C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5F9C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L5FD8:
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
    spawn_slot_22          0, L6240
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L6240:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L627C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L62B8:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L62F4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6344:
    exit_0
.data
; data tables
    .word 0x190006C, 0x6B00C8, 0x11001C0, 0x140006A, 0x690130, 0x1D00200, 0x1800068, 0x6701D0
    .word 0x23800F0, 0xD00066, 0x650248, 0x2500100, 0x1E00064, 0x2C0, 0x880290, 0x1D00001
    .word 0x202B8, 0x1A80210, 0xFFFF, 0x680290, 0x5802B0, 0x7802F0, 0x8802D0, 0x1D00001
    .word 0x21002D8, 0x23002B8, 0x1F002C8, 0x202E8, 0x1800220, 0x1700240, 0x1900280, 0x1A00260
    .byte 0xFF, 0xFF
