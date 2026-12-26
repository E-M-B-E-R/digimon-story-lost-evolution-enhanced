; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6408, 0x644C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x1D, 0, 0
    op41                   0xA
    op69                   L3360
    call_6                 L02B4
    call_6                 L0080
    op54                   4, 0, 0
    call_6                 L3504
    goto_10                L3298
L0080:
    flag_goto_47           L0128, 0x450, 1
    flag_goto_47           L0128, 0x4D8, 1
    flag_goto_47           L0128, 0x4D9, 0
    flag_goto_47           L00F8, 0x97, 1
    actor_spawn_53         0x66, 0, 9, 0x17D, 1, 0, 7, 2, 0, 0, 0
    branch5_5              L0128
L00F8:
    actor_spawn_53         0x66, 0, 9, 0x17C, 1, 0, 7, 2, 0, 0, 0
L0128:
    flag_goto_47           L01C0, 0x450, 1
    flag_goto_47           L01C0, 0x4D9, 1
    flag_goto_47           L0190, 0x97, 1
    actor_spawn_53         0x66, L0DA4, 0x13, 0x17D, 1, 1, 7, 2, 0, 0, 0
    branch5_5              L01C0
L0190:
    actor_spawn_53         0x66, L0BD4, 0x12, 0x17C, 1, 1, 7, 2, 0, 0, 0
L01C0:
    actor_spawn_53         0x6A, L0F74, 0x14, 0x1E2, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L1714, 0x15, 0x18D, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L1EB4, 0x16, 0x1A9, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, L21FC, 0x17, 0x1AC, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, L2CD4, 0x18, 0x246, 3, 1, 7, 2, 0, 0, 0
    ret_7
L02B4:
    op52                   0, L3240, 1, 0
    op52                   1, L326C, 1, 0
    op52                   3, L02F4, 1, 0
    ret_7
L02F4:
    flag_goto_47           L0330, 0x450, 1
    flag_goto_47           L0330, 0x4D8, 1
    flag_goto_47           L0330, 0x4D9, 0
    set_handler_55         L0334
    run_handler_56
L0330:
    exit_0
L0334:
    flag_set_45            0x4D9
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
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x65, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_set_72          0x62, 0x1EE, 0x1000, 0
    wait_camera_73         0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 3, 0
    flag_goto_47           L0828, 0x97, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x322
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x324
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x326
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x328
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x32A
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x32C
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    branch5_5              L0B4C
L0828:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x323
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x325
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x327
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x329
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x32B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x32D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L0B4C:
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x19, 0x65, 0
    ret_7
L0BD4:
    flag_goto_47           L0C10, 0x450, 1
    flag_goto_47           L0C10, 0x4DA, 0
    flag_goto_47           L0C10, 0xAC7, 0
    set_handler_55         L0C7C
    run_handler_56
L0C10:
    flag_goto_47           L0C4C, 0x450, 1
    flag_goto_47           L0C4C, 0x4DA, 0
    flag_goto_47           L0C4C, 0xAC7, 1
    set_handler_55         L0CE4
    run_handler_56
L0C4C:
    flag_goto_47           L0C78, 0x450, 1
    flag_goto_47           L0C78, 0x4DA, 1
    set_handler_55         L0D44
    run_handler_56
L0C78:
    exit_0
L0C7C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x17C, 0xC0E
    textbox_close_92
    flag_set_45            0xAC7
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0CE4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x17C, 0xC0F
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0D44:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x17C, 0xC10
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0DA4:
    flag_goto_47           L0DE0, 0x450, 1
    flag_goto_47           L0DE0, 0x4DA, 0
    flag_goto_47           L0DE0, 0xAC8, 0
    set_handler_55         L0E4C
    run_handler_56
L0DE0:
    flag_goto_47           L0E1C, 0x450, 1
    flag_goto_47           L0E1C, 0x4DA, 0
    flag_goto_47           L0E1C, 0xAC8, 1
    set_handler_55         L0EB4
    run_handler_56
L0E1C:
    flag_goto_47           L0E48, 0x450, 1
    flag_goto_47           L0E48, 0x4DA, 1
    set_handler_55         L0F14
    run_handler_56
L0E48:
    exit_0
L0E4C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x17D, 0xC11
    textbox_close_92
    flag_set_45            0xAC8
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0EB4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x17D, 0xC12
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0F14:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x17D, 0xC13
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0F74:
    flag_goto_47           L0FB0, 0x450, 1
    flag_goto_47           L0FB0, 0x4DA, 0
    flag_goto_47           L0FB0, 0xAC9, 0
    set_handler_55         L1224
    run_handler_56
L0FB0:
    flag_goto_47           L0FEC, 0x450, 1
    flag_goto_47           L0FEC, 0x4DA, 0
    flag_goto_47           L0FEC, 0xAC9, 1
    set_handler_55         L128C
    run_handler_56
L0FEC:
    flag_goto_47           L1018, 0x450, 1
    flag_goto_47           L1018, 0x4DA, 1
    set_handler_55         L12EC
    run_handler_56
L1018:
    flag_goto_47           L1044, 0x451, 1
    flag_goto_47           L1044, 0x522, 0
    set_handler_55         L134C
    run_handler_56
L1044:
    flag_goto_47           L1080, 0x451, 1
    flag_goto_47           L1080, 0x522, 1
    flag_goto_47           L1080, 0x461, 0
    set_handler_55         L13AC
    run_handler_56
L1080:
    flag_goto_47           L10BC, 0x451, 1
    flag_goto_47           L10BC, 0x461, 1
    flag_goto_47           L10BC, 0x462, 0
    set_handler_55         L140C
    run_handler_56
L10BC:
    flag_goto_47           L10F8, 0x451, 1
    flag_goto_47           L10F8, 0x462, 1
    flag_goto_47           L10F8, 0x463, 0
    set_handler_55         L146C
    run_handler_56
L10F8:
    flag_goto_47           L1134, 0x451, 1
    flag_goto_47           L1134, 0x463, 1
    flag_goto_47           L1134, 0x464, 0
    set_handler_55         L14CC
    run_handler_56
L1134:
    flag_goto_47           L1160, 0x451, 1
    flag_goto_47           L1160, 0x464, 1
    set_handler_55         L152C
    run_handler_56
L1160:
    flag_goto_47           L117C, 0x452, 1
    set_handler_55         L158C
    run_handler_56
L117C:
    flag_goto_47           L11B8, 0x453, 1
    flag_goto_47           L11B8, 0x465, 0
    flag_goto_47           L11B8, 0xB1E, 0
    set_handler_55         L15EC
    run_handler_56
L11B8:
    flag_goto_47           L11F4, 0x453, 1
    flag_goto_47           L11F4, 0x465, 0
    flag_goto_47           L11F4, 0xB1E, 1
    set_handler_55         L1654
    run_handler_56
L11F4:
    flag_goto_47           L1220, 0x453, 1
    flag_goto_47           L1220, 0x465, 1
    set_handler_55         L16B4
    run_handler_56
L1220:
    exit_0
L1224:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC14
    textbox_close_92
    flag_set_45            0xAC9
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L128C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC15
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L12EC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC16
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L134C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC87
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L13AC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC88
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L140C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC89
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L146C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC8A
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L14CC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC8B
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L152C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC8C
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L158C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xE83
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L15EC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xEF9
    textbox_close_92
    flag_set_45            0xB1E
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1654:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xEFA
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L16B4:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xEFB
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1714:
    flag_goto_47           L1750, 0x450, 1
    flag_goto_47           L1750, 0x4DA, 0
    flag_goto_47           L1750, 0xACA, 0
    set_handler_55         L19C4
    run_handler_56
L1750:
    flag_goto_47           L178C, 0x450, 1
    flag_goto_47           L178C, 0x4DA, 0
    flag_goto_47           L178C, 0xACA, 1
    set_handler_55         L1A2C
    run_handler_56
L178C:
    flag_goto_47           L17B8, 0x450, 1
    flag_goto_47           L17B8, 0x4DA, 1
    set_handler_55         L1A8C
    run_handler_56
L17B8:
    flag_goto_47           L17E4, 0x451, 1
    flag_goto_47           L17E4, 0x522, 0
    set_handler_55         L1AEC
    run_handler_56
L17E4:
    flag_goto_47           L1820, 0x451, 1
    flag_goto_47           L1820, 0x522, 1
    flag_goto_47           L1820, 0x461, 0
    set_handler_55         L1B4C
    run_handler_56
L1820:
    flag_goto_47           L185C, 0x451, 1
    flag_goto_47           L185C, 0x461, 1
    flag_goto_47           L185C, 0x462, 0
    set_handler_55         L1BAC
    run_handler_56
L185C:
    flag_goto_47           L1898, 0x451, 1
    flag_goto_47           L1898, 0x462, 1
    flag_goto_47           L1898, 0x463, 0
    set_handler_55         L1C0C
    run_handler_56
L1898:
    flag_goto_47           L18D4, 0x451, 1
    flag_goto_47           L18D4, 0x463, 1
    flag_goto_47           L18D4, 0x464, 0
    set_handler_55         L1C6C
    run_handler_56
L18D4:
    flag_goto_47           L1900, 0x451, 1
    flag_goto_47           L1900, 0x464, 1
    set_handler_55         L1CCC
    run_handler_56
L1900:
    flag_goto_47           L191C, 0x452, 1
    set_handler_55         L1D2C
    run_handler_56
L191C:
    flag_goto_47           L1958, 0x453, 1
    flag_goto_47           L1958, 0x465, 0
    flag_goto_47           L1958, 0xB1F, 0
    set_handler_55         L1D8C
    run_handler_56
L1958:
    flag_goto_47           L1994, 0x453, 1
    flag_goto_47           L1994, 0x465, 0
    flag_goto_47           L1994, 0xB1F, 1
    set_handler_55         L1DF4
    run_handler_56
L1994:
    flag_goto_47           L19C0, 0x453, 1
    flag_goto_47           L19C0, 0x465, 1
    set_handler_55         L1E54
    run_handler_56
L19C0:
    exit_0
L19C4:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC17
    textbox_close_92
    flag_set_45            0xACA
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1A2C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC18
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1A8C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC19
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1AEC:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC8D
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1B4C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC8E
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1BAC:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC8F
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1C0C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC90
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1C6C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC91
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1CCC:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC92
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1D2C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xE84
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1D8C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xEFC
    textbox_close_92
    flag_set_45            0xB1F
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1DF4:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xEFD
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1E54:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xEFE
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1EB4:
    set_handler_55         L1EC4
    run_handler_56
    exit_0
L1EC4:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 0, 0
    say_93                 0x16, 0x1A9, 0x714
    textbox_close_92
    msg_setup_110          1, 0, 2, 0x715, 0x716, 0x715, 0x715
    if_var_goto_21         L2168, 0, 0
    op133                  4, 1, -1
    if_var_goto_21         L2134, 0x4001, 0x12C
    wait_frames_11         0xA
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 4, 0, 7, 2
    actor_place_77         0, -1, 0x6C, 0x1000, 0
    actor_set_pose_114     0x16, 1, 5, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1A9, 0x719
    textbox_close_92
    spawn_slot_22          0, L21C0
    wait_frames_11         0x5A
    op26                   0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    op138
    say_93                 0, 0, 0x71A
    textbox_close_92
    op122                  -300
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1A9, 0x725
    textbox_close_92
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         5
    op132                  0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    branch5_5              L2168
L2134:
    textbox_open_90        0, 0, 0
    say_93                 0x16, 0x1A9, 0x717
    say_93                 0x16, 0x1A9, 0x718
    textbox_close_92
L2168:
    if_var_goto_21         L219C, 0, 1
    textbox_open_90        0, 0, 0
    say_93                 0x16, 0x1A9, 0x718
    textbox_close_92
L219C:
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L21C0:
    obj_create_128         0, 0x9E7, 0, 0x6C, 0xE, 0, 0xA, 2, 0
    sound_play_43          0x80
    wait_frames_11         0x5A
    exit_0
L21FC:
    set_handler_55         L220C
    run_handler_56
    exit_0
L220C:
    op58
    op106                  0x17, 0, 4, 0
    flag_goto_47           L2C74, 0xA8D, 1
    flag_goto_47           L2268, 0xA97, 1
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x78E
    textbox_close_92
L2268:
    flag_goto_47           L2C74, 0xA97, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x76D
    textbox_close_92
    sound_play_43          7
    sound_wait_44          7
    op139
    name_slot_137          L22E8, 0x3E8, 0, 1
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x76E
    textbox_close_92
L22E8:
    name_slot_137          L2328, 5, 0, 1
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x771
    textbox_close_92
    branch5_5              L23BC
L2328:
    flag_goto_47           L23BC, 0xA8E, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x76F
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          4, 1
    say_93                 0, 0, 0x770
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0xA8E
L23BC:
    name_slot_137          L241C, 0x14, 0, 1
    flag_goto_47           L2414, 0xA8E, 1
    flag_goto_47           L2414, 0xA8F, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x774
    textbox_close_92
L2414:
    branch5_5              L24B0
L241C:
    flag_goto_47           L24B0, 0xA8F, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x772
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xDA, 1
    say_93                 0, 0, 0x773
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0xA8F
L24B0:
    name_slot_137          L2510, 0x28, 0, 1
    flag_goto_47           L2508, 0xA8F, 1
    flag_goto_47           L2508, 0xA90, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x777
    textbox_close_92
L2508:
    branch5_5              L25A4
L2510:
    flag_goto_47           L25A4, 0xA90, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x775
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x1D, 1
    say_93                 0, 0, 0x776
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0xA90
L25A4:
    name_slot_137          L2604, 0x3C, 0, 1
    flag_goto_47           L25FC, 0xA90, 1
    flag_goto_47           L25FC, 0xA91, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x77A
    textbox_close_92
L25FC:
    branch5_5              L2698
L2604:
    flag_goto_47           L2698, 0xA91, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x778
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xDB, 1
    say_93                 0, 0, 0x779
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0xA91
L2698:
    name_slot_137          L26F8, 0x50, 0, 1
    flag_goto_47           L26F0, 0xA91, 1
    flag_goto_47           L26F0, 0xA92, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x77D
    textbox_close_92
L26F0:
    branch5_5              L278C
L26F8:
    flag_goto_47           L278C, 0xA92, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x77B
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xDC, 1
    say_93                 0, 0, 0x77C
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0xA92
L278C:
    name_slot_137          L27EC, 0x64, 0, 1
    flag_goto_47           L27E4, 0xA92, 1
    flag_goto_47           L27E4, 0xA93, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x780
    textbox_close_92
L27E4:
    branch5_5              L2880
L27EC:
    flag_goto_47           L2880, 0xA93, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x77E
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xDD, 1
    say_93                 0, 0, 0x77F
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0xA93
L2880:
    name_slot_137          L28E0, 0xFA, 0, 1
    flag_goto_47           L28D8, 0xA93, 1
    flag_goto_47           L28D8, 0xA94, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x783
    textbox_close_92
L28D8:
    branch5_5              L2974
L28E0:
    flag_goto_47           L2974, 0xA94, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x781
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x1E, 1
    say_93                 0, 0, 0x782
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0xA94
L2974:
    name_slot_137          L29D4, 0x190, 0, 1
    flag_goto_47           L29CC, 0xA94, 1
    flag_goto_47           L29CC, 0xA95, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x786
    textbox_close_92
L29CC:
    branch5_5              L2A68
L29D4:
    flag_goto_47           L2A68, 0xA95, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x784
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x1F, 1
    say_93                 0, 0, 0x785
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0xA95
L2A68:
    name_slot_137          L2AC8, 0x226, 0, 1
    flag_goto_47           L2AC0, 0xA95, 1
    flag_goto_47           L2AC0, 0xA96, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x789
    textbox_close_92
L2AC0:
    branch5_5              L2B5C
L2AC8:
    flag_goto_47           L2B5C, 0xA96, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x787
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xA1, 1
    say_93                 0, 0, 0x788
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0xA96
L2B5C:
    name_slot_137          L2BBC, 0x2BC, 0, 1
    flag_goto_47           L2BB4, 0xA96, 1
    flag_goto_47           L2BB4, 0xA97, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x78D
    textbox_close_92
L2BB4:
    branch5_5              L2C74
L2BBC:
    flag_goto_47           L2C74, 0xA97, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x78A
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x20, 1
    say_93                 0, 0, 0x78B
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x78C
    textbox_close_92
    flag_set_45            0xA97
L2C74:
    flag_goto_47           L2CB0, 0xA8D, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x76C
    textbox_close_92
    flag_set_45            0xA8D
L2CB0:
    actor_set_pose_114     0x17, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2CD4:
    set_handler_55         L2CE4
    run_handler_56
    exit_0
L2CE4:
    op58
    op106                  0x18, 0, 4, 0
    flags_all_goto_48      L2D4C, 4, 0x474, 1, 0x475, 1, 0x476, 1, 0x477, 1
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x793
    textbox_close_92
L2D4C:
    flags_any_goto_49      L321C, 4, 0x474, 0, 0x475, 0, 0x476, 0, 0x477, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x794
    textbox_close_92
    msg_setup_110          1, 0, 1, 0x796, 0x797, 0x796, 0x795
    if_var_goto_21         L321C, 0, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x798
    textbox_close_92
    op181                  1
    if_var_goto_21         L2E2C, 1, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A1
    textbox_close_92
L2E2C:
    if_var_goto_21         L2F28, 1, 1
    flag_goto_47           L2E70, 0x474, 1
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A3
    textbox_close_92
L2E70:
    flag_goto_47           L2F28, 0x474, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x799
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x3AE, 1
    say_93                 0, 0, 0x79A
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x474
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A2
    textbox_close_92
L2F28:
    if_var_goto_21         L3024, 1, 2
    flag_goto_47           L2F6C, 0x475, 1
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A3
    textbox_close_92
L2F6C:
    flag_goto_47           L3024, 0x475, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x79B
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x3AF, 1
    say_93                 0, 0, 0x79C
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x475
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A2
    textbox_close_92
L3024:
    if_var_goto_21         L3120, 1, 3
    flag_goto_47           L3068, 0x476, 1
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A3
    textbox_close_92
L3068:
    flag_goto_47           L3120, 0x476, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x79D
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x3B0, 1
    say_93                 0, 0, 0x79E
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x476
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A2
    textbox_close_92
L3120:
    if_var_goto_21         L321C, 1, 4
    flag_goto_47           L3164, 0x477, 1
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A3
    textbox_close_92
L3164:
    flag_goto_47           L321C, 0x477, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x79F
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x3B1, 1
    say_93                 0, 0, 0x7A0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x477
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A2
    textbox_close_92
L321C:
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3240:
    set_handler_55         L324C
    exit_0
L324C:
    call_6                 L34E8
    obj_destroy_51         0
    warp_70                0x1A, 2, 0
L326C:
    set_handler_55         L3278
    exit_0
L3278:
    call_6                 L34E8
    obj_destroy_51         0
    warp_70                0x4E, 2, 0
L3298:
    op158
    op153                  0, 0
    op176
    op57
L32B0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L3350, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L3330, 0, 0
    op175                  1
    branch5_5              L3338
L3330:
    op175                  0
L3338:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L3350:
    wait_frames_11         0
    jump_1                 L32B0
L3360:
    set_handler_55         L336C
    exit_0
L336C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L33B0, 0x77, 1
    goto_10                L33C0
L33B0:
    op57
    set_handler_55         0
    ret_7
L33C0:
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
    spawn_slot_22          0, L63B4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L34E8
    flag_goto_47           L34C0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L34C0:
    flag_goto_47           L34E8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L34E8:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L3504:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3538:
    set_handler_55         L3544
    exit_0
L3544:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L3AD4, 0x65, 1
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
    flag_goto_47           L3A0C, 0x577, 1
    flag_goto_47           L3A0C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L3A0C:
    flag_goto_47           L3AAC, 0x453, 0
    flag_goto_47           L3A44, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L3A44:
    flag_goto_47           L3A6C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3A6C:
    flag_goto_47           L3A94, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L3A94:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L3AAC:
    flag_goto_47           L3AD4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3AD4:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L3AF8:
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
    if_var_goto_21         L3BE4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3BE4:
    if_var_goto_21         L3C20, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3C20:
    if_var_goto_21         L3D18, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4D3C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L4844
L3D18:
    set_handler_55         0
    ret_7
L3D24:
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
    if_var_goto_21         L3E10, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3E10:
    if_var_goto_21         L3FE0, 0x5000, -1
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
    spawn_slot_22          0, L4D7C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3FB0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3F88, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3F88:
    flag_goto_47           L3FB0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3FB0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4844
L3FE0:
    set_handler_55         0
    ret_7
L3FEC:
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
    if_var_goto_21         L40D8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L40D8:
    if_var_goto_21         L42A8, 0x5000, -1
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
    spawn_slot_22          0, L4DBC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4278, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4250, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4250:
    flag_goto_47           L4278, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4278:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4844
L42A8:
    set_handler_55         0
    ret_7
L42B4:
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
    if_var_goto_21         L43A0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L43A0:
    if_var_goto_21         L4570, 0x5000, -1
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
    spawn_slot_22          0, L4DFC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4540, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4518, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4518:
    flag_goto_47           L4540, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4540:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4844
L4570:
    set_handler_55         0
    ret_7
L457C:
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
    if_var_goto_21         L4668, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4668:
    if_var_goto_21         L4838, 0x5000, -1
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
    spawn_slot_22          0, L4DFC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4808, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L47E0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L47E0:
    flag_goto_47           L4808, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4808:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4844
L4838:
    set_handler_55         0
    ret_7
L4844:
    op19                   1, 0
    op97
    if_var_goto_21         L487C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L487C:
    if_var_goto_21         L48A4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L48A4:
    op153                  0, 0
    if_var_goto_21         L48F0, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L48F0:
    if_var_goto_21         L4950, 1, 0
    flag_goto_47           L4928, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4928:
    flag_goto_47           L4950, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4950:
    if_var_goto_21         L4978, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L4978:
    if_var_goto_21         L49A0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L49A0:
    if_var_goto_21         L49C8, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L49C8:
    if_var_goto_21         L49F0, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L49F0:
    if_var_goto_21         L4A18, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L4A18:
    if_var_goto_21         L4A40, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L4A40:
    if_var_goto_21         L4A68, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L4A68:
    if_var_goto_21         L4A90, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L4A90:
    if_var_goto_21         L4AB8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L4AB8:
    if_var_goto_21         L4AE0, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L4AE0:
    if_var_goto_21         L4B08, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L4B08:
    if_var_goto_21         L4B30, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L4B30:
    if_var_goto_21         L4B58, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L4B58:
    if_var_goto_21         L4B80, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L4B80:
    if_var_goto_21         L4BA8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L4BA8:
    if_var_goto_21         L4BD0, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L4BD0:
    if_var_goto_21         L4BF8, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L4BF8:
    if_var_goto_21         L4C20, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L4C20:
    if_var_goto_21         L4C48, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L4C48:
    if_var_goto_21         L4C70, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L4C70:
    if_var_goto_21         L4C98, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L4C98:
    if_var_goto_21         L4CC0, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L4CC0:
    if_var_goto_21         L4CE8, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L4CE8:
    if_var_goto_21         L4D10, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L4D10:
    if_var_goto_21         L4D38, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L4D38:
    ret_7
L4D3C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4D7C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4DBC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4DFC:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4E3C:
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
L4F14:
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
L4FEC:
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
L50C4:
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
L519C:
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
L5274:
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
L534C:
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
L5424:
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
L54FC:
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
L55D4:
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
L56AC:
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
L5784:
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
L585C:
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
L59F0:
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
    actor_place_77         0, -1, 0x384, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L5C80
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5C80:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5CBC:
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
    spawn_slot_22          0, L5DB8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5DB8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5DF4:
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
    spawn_slot_22          0, L605C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L605C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L6098:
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
    spawn_slot_22          0, L6300
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L6300:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L633C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L6378:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L63B4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6404:
    exit_0
.data
; data tables
    .word 0x160006C, 0x6B0190, 0xC00100, 0x1A0006A, 0x6900C0, 0x1000080, 0x1800068, 0x670180
    .word 0x2200100, 0xD00066, 0x650258, 0x26800F0, 0xD00064, 0x278, 0x9001A0, 0x600001
    .word 0xFFFF02C0, 0x1F00000, 0x1D10078, 0x1B00088, 0x1D00078, 0x10068, 0x2D80050, 0x2E80031
    .word 0x2D80010, 0x2C80030, 0x1400002, 0x13000F0, 0x11000F8, 0x12000E8, 0x300E0, 0x28000E0
    .word 0x28800D0, 0x27800B0, 0x27000C0
    .byte 0xFF, 0xFF
