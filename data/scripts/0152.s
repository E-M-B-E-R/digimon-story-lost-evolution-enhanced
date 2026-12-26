; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5F0C, 0x5F5C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x9C, 0, 0
    op41                   0xF
    op69                   L2E64
    call_6                 L0284
    call_6                 L0080
    op54                   4, 0, 0
    call_6                 L3008
    goto_10                L2D9C
L0080:
    flag_goto_47           L01C0, 0x451, 1
    flag_goto_47           L0140, 0x508, 1
    flag_goto_47           L0140, 0x509, 0
    actor_spawn_53         0x67, 0, 9, 0x240, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 0xA, 0x241, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, 0, 0xB, 0x242, 3, 0, 7, 2, 0, 0, 0
L0140:
    flag_goto_47           L01C0, 0x50A, 1
    flag_goto_47           L01C0, 0x50B, 0
    actor_spawn_53         0x6C, 0, 9, 0x187, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6D, 0, 0xA, 0x1D1, 5, 0, 7, 2, 0, 0, 0
L01C0:
    flag_goto_47           L0200, 0x50A, 1
    actor_spawn_53         0x67, L19A8, 0x12, 0x240, 3, 1, 7, 2, 0, 0, 0
L0200:
    flag_goto_47           L0240, 0x50A, 1
    actor_spawn_53         0x68, L2040, 0x13, 0x241, 3, 1, 7, 2, 0, 0, 0
L0240:
    flag_goto_47           L0280, 0x50A, 1
    actor_spawn_53         0x69, L26D8, 0x14, 0x242, 3, 1, 7, 2, 0, 0, 0
L0280:
    ret_7
L0284:
    op52                   0, L2D70, 1, 0
    op52                   1, L0FF0, 1, 0
    op52                   2, L02C4, 1, 0
    ret_7
L02C4:
    flag_goto_47           L0300, 0x451, 1
    flag_goto_47           L0300, 0x508, 1
    flag_goto_47           L0300, 0x509, 0
    set_handler_55         L0304
    run_handler_56
L0300:
    exit_0
L0304:
    flag_set_45            0x509
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     0xB, 3, -1, 0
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
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x240, 0x444
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x240, 0x445
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
L05BC:
    msg_setup_110          1, 0, 1, 0x447, 0x448, 0x447, 0x446
    if_var_goto_21         L05F4, 0, 0
    branch2_2              L0658
L05F4:
    if_var_goto_21         L0650, 0, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x240, 0x449
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L0650:
    jump_1                 L05BC
L0658:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x240, 0x44A
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x241, 0x44B
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x242, 0x44C
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_place_77         0xA, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 3, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x2000, 0
    actor_set_frame_79     8, 0xE, -1, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    spawn_slot_22          0, L0FB8
    actor_place_77         9, -1, 0, 0, 0
    actor_place_77         0xA, -1, 0, 0, 0
    actor_place_77         0xB, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    sound_play_43          0x75
    wait_frames_11         0x1E
    actor_spawn_53         0x67, 0, 0xC, 0x1FE, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 3, 0
    sound_wait_44          0x75
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1FE, 0x44D
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    op81                   8, 3, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1FE, 0x44E
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x77, -1, -1, -1
    op103                  0x26
    op104                  0x19
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0A8C, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x509
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0A8C:
    actor_place_77         9, -1, 0x67, 0, 0
    actor_place_77         0xA, -1, 0x68, 0, 0
    actor_place_77         0xB, -1, 0x69, 0, 0
    actor_place_77         0xC, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_set_frame_79     9, 0x28, -1, 0
    actor_set_frame_79     0xA, 0x28, -1, 0
    actor_set_frame_79     0xB, 0x28, -1, 0
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x50A
    wait_frames_11         0x5A
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x29, -1, 0
    actor_set_frame_79     0xA, 0x29, -1, 0
    actor_set_frame_79     0xB, 0x29, -1, 0
    wait_frames_11         0x5A
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    wait_frames_11         0xF
    op81                   9, 1, 0
    op81                   0xA, 1, 0
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x242, 0x44F
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x241, 0x450
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    op81                   9, 2, 0
    op81                   0xA, 2, 0
    op81                   0xB, 2, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x240, 0x451
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x241, 0x452
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x242, 0x453
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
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
    warp_70                0x98, 0x65, 0
    ret_7
L0FB8:
    obj_create_59          0, 0x9E4, 0, 0xD0, 0x190, 0xE, 0, 0xA, 2, 0
    wait_frames_11         0xB4
    exit_0
L0FF0:
    flag_goto_47           L102C, 0x451, 1
    flag_goto_47           L102C, 0x50A, 1
    flag_goto_47           L102C, 0x50B, 0
    set_handler_55         L1030
    run_handler_56
L102C:
    exit_0
L1030:
    flag_set_45            0x50B
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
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
    actor_place_77         0, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x6A, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x454
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x455
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x456
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x38, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x457
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x458
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 5, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x142, -1, 0x143, -1
    op103                  0x27
    op104                  0x19
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1510, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x50B
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1510:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x50C
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x459
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x45A
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x45B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x187, 0x45C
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
    give_item_121          0x3A0, 1
    say_93                 0, 0, 0x45D
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    actor_set_pose_114     8, 1, 1, 0
    spawn_slot_22          0, L1938
    spawn_slot_22          1, L1970
    sound_play_43          0x65
    actor_place_77         9, -1, 0, 0, 0
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    sound_wait_44          0x65
    wait_frames_11         0x3C
    op26                   0
    op26                   1
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x98, 0x6B, 0
    ret_7
L1938:
    obj_create_59          0, 0x9E1, 0, 0x208, 0xDC, 0xF, 0, 0x14, 2, 0
    wait_frames_11         0x5A
    exit_0
L1970:
    obj_create_59          0, 0x9E1, 0, 0x220, 0xE8, 0xF, 0, 0x14, 2, 0
    wait_frames_11         0x5A
    exit_0
L19A8:
    flag_goto_47           L19E4, 0x451, 1
    flag_goto_47           L19E4, 0xAF2, 0
    flag_goto_47           L19E4, 0x50C, 0
    set_handler_55         L1C10
    run_handler_56
L19E4:
    flag_goto_47           L1A20, 0x451, 1
    flag_goto_47           L1A20, 0xAF2, 0
    flag_goto_47           L1A20, 0x50C, 1
    set_handler_55         L1C70
    run_handler_56
L1A20:
    flag_goto_47           L1A6C, 0x451, 1
    flag_goto_47           L1A6C, 0x50C, 1
    flag_goto_47           L1A6C, 0xAF2, 1
    flag_goto_47           L1A6C, 0x461, 0
    set_handler_55         L1CD8
    run_handler_56
L1A6C:
    flag_goto_47           L1AA8, 0x451, 1
    flag_goto_47           L1AA8, 0x461, 1
    flag_goto_47           L1AA8, 0x462, 0
    set_handler_55         L1D38
    run_handler_56
L1AA8:
    flag_goto_47           L1AE4, 0x451, 1
    flag_goto_47           L1AE4, 0x462, 1
    flag_goto_47           L1AE4, 0x463, 0
    set_handler_55         L1D98
    run_handler_56
L1AE4:
    flag_goto_47           L1B20, 0x451, 1
    flag_goto_47           L1B20, 0x463, 1
    flag_goto_47           L1B20, 0x464, 0
    set_handler_55         L1DF8
    run_handler_56
L1B20:
    flag_goto_47           L1B4C, 0x451, 1
    flag_goto_47           L1B4C, 0x464, 1
    set_handler_55         L1E58
    run_handler_56
L1B4C:
    flag_goto_47           L1B68, 0x452, 1
    set_handler_55         L1EB8
    run_handler_56
L1B68:
    flag_goto_47           L1BA4, 0x453, 1
    flag_goto_47           L1BA4, 0x465, 0
    flag_goto_47           L1BA4, 0xB3D, 0
    set_handler_55         L1F18
    run_handler_56
L1BA4:
    flag_goto_47           L1BE0, 0x453, 1
    flag_goto_47           L1BE0, 0x465, 0
    flag_goto_47           L1BE0, 0xB3D, 1
    set_handler_55         L1F80
    run_handler_56
L1BE0:
    flag_goto_47           L1C0C, 0x453, 1
    flag_goto_47           L1C0C, 0x465, 1
    set_handler_55         L1FE0
    run_handler_56
L1C0C:
    exit_0
L1C10:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD70
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1C70:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD71
    textbox_close_92
    flag_set_45            0xAF2
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1CD8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD72
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1D38:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD73
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1D98:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD74
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1DF8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD75
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1E58:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xD76
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1EB8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xEAA
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1F18:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xF61
    textbox_close_92
    flag_set_45            0xB3D
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1F80:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xF62
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1FE0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x240, 0xF63
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2040:
    flag_goto_47           L207C, 0x451, 1
    flag_goto_47           L207C, 0xAF3, 0
    flag_goto_47           L207C, 0x50C, 0
    set_handler_55         L22A8
    run_handler_56
L207C:
    flag_goto_47           L20B8, 0x451, 1
    flag_goto_47           L20B8, 0xAF3, 0
    flag_goto_47           L20B8, 0x50C, 1
    set_handler_55         L2308
    run_handler_56
L20B8:
    flag_goto_47           L2104, 0x451, 1
    flag_goto_47           L2104, 0x50C, 1
    flag_goto_47           L2104, 0xAF3, 1
    flag_goto_47           L2104, 0x461, 0
    set_handler_55         L2370
    run_handler_56
L2104:
    flag_goto_47           L2140, 0x451, 1
    flag_goto_47           L2140, 0x461, 1
    flag_goto_47           L2140, 0x462, 0
    set_handler_55         L23D0
    run_handler_56
L2140:
    flag_goto_47           L217C, 0x451, 1
    flag_goto_47           L217C, 0x462, 1
    flag_goto_47           L217C, 0x463, 0
    set_handler_55         L2430
    run_handler_56
L217C:
    flag_goto_47           L21B8, 0x451, 1
    flag_goto_47           L21B8, 0x463, 1
    flag_goto_47           L21B8, 0x464, 0
    set_handler_55         L2490
    run_handler_56
L21B8:
    flag_goto_47           L21E4, 0x451, 1
    flag_goto_47           L21E4, 0x464, 1
    set_handler_55         L24F0
    run_handler_56
L21E4:
    flag_goto_47           L2200, 0x452, 1
    set_handler_55         L2550
    run_handler_56
L2200:
    flag_goto_47           L223C, 0x453, 1
    flag_goto_47           L223C, 0x465, 0
    flag_goto_47           L223C, 0xB3E, 0
    set_handler_55         L25B0
    run_handler_56
L223C:
    flag_goto_47           L2278, 0x453, 1
    flag_goto_47           L2278, 0x465, 0
    flag_goto_47           L2278, 0xB3E, 1
    set_handler_55         L2618
    run_handler_56
L2278:
    flag_goto_47           L22A4, 0x453, 1
    flag_goto_47           L22A4, 0x465, 1
    set_handler_55         L2678
    run_handler_56
L22A4:
    exit_0
L22A8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD77
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2308:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD78
    textbox_close_92
    flag_set_45            0xAF3
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2370:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD79
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L23D0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD7A
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2430:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD7B
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2490:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD7C
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L24F0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xD7D
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2550:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xEAB
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L25B0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xF64
    textbox_close_92
    flag_set_45            0xB3E
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2618:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xF65
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2678:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x241, 0xF66
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L26D8:
    flag_goto_47           L2714, 0x451, 1
    flag_goto_47           L2714, 0xAF4, 0
    flag_goto_47           L2714, 0x50C, 0
    set_handler_55         L2940
    run_handler_56
L2714:
    flag_goto_47           L2750, 0x451, 1
    flag_goto_47           L2750, 0xAF4, 0
    flag_goto_47           L2750, 0x50C, 1
    set_handler_55         L29A0
    run_handler_56
L2750:
    flag_goto_47           L279C, 0x451, 1
    flag_goto_47           L279C, 0x50C, 1
    flag_goto_47           L279C, 0xAF4, 1
    flag_goto_47           L279C, 0x461, 0
    set_handler_55         L2A08
    run_handler_56
L279C:
    flag_goto_47           L27D8, 0x451, 1
    flag_goto_47           L27D8, 0x461, 1
    flag_goto_47           L27D8, 0x462, 0
    set_handler_55         L2A68
    run_handler_56
L27D8:
    flag_goto_47           L2814, 0x451, 1
    flag_goto_47           L2814, 0x462, 1
    flag_goto_47           L2814, 0x463, 0
    set_handler_55         L2AC8
    run_handler_56
L2814:
    flag_goto_47           L2850, 0x451, 1
    flag_goto_47           L2850, 0x463, 1
    flag_goto_47           L2850, 0x464, 0
    set_handler_55         L2B28
    run_handler_56
L2850:
    flag_goto_47           L287C, 0x451, 1
    flag_goto_47           L287C, 0x464, 1
    set_handler_55         L2B88
    run_handler_56
L287C:
    flag_goto_47           L2898, 0x452, 1
    set_handler_55         L2BE8
    run_handler_56
L2898:
    flag_goto_47           L28D4, 0x453, 1
    flag_goto_47           L28D4, 0x465, 0
    flag_goto_47           L28D4, 0xB3F, 0
    set_handler_55         L2C48
    run_handler_56
L28D4:
    flag_goto_47           L2910, 0x453, 1
    flag_goto_47           L2910, 0x465, 0
    flag_goto_47           L2910, 0xB3F, 1
    set_handler_55         L2CB0
    run_handler_56
L2910:
    flag_goto_47           L293C, 0x453, 1
    flag_goto_47           L293C, 0x465, 1
    set_handler_55         L2D10
    run_handler_56
L293C:
    exit_0
L2940:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD7E
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L29A0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD7F
    textbox_close_92
    flag_set_45            0xAF4
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2A08:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD80
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2A68:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD81
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2AC8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD82
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2B28:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD83
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2B88:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xD84
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2BE8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xEAC
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2C48:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xF67
    textbox_close_92
    flag_set_45            0xB3F
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2CB0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xF68
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2D10:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x242, 0xF69
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2D70:
    set_handler_55         L2D7C
    exit_0
L2D7C:
    call_6                 L2FEC
    obj_destroy_51         0
    warp_70                0x9A, 1, 0
L2D9C:
    op158
    op153                  0, 0
    op176
    op57
L2DB4:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L2E54, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L2E34, 0, 0
    op175                  1
    branch5_5              L2E3C
L2E34:
    op175                  0
L2E3C:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L2E54:
    wait_frames_11         0
    jump_1                 L2DB4
L2E64:
    set_handler_55         L2E70
    exit_0
L2E70:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L2EB4, 0x77, 1
    goto_10                L2EC4
L2EB4:
    op57
    set_handler_55         0
    ret_7
L2EC4:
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
    spawn_slot_22          0, L5EB8
    wait_frames_11         0x5A
    op26                   0
    call_6                 L2FEC
    flag_goto_47           L2FC4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L2FC4:
    flag_goto_47           L2FEC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L2FEC:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L3008:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L303C:
    set_handler_55         L3048
    exit_0
L3048:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L35D8, 0x65, 1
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
    flag_goto_47           L3510, 0x577, 1
    flag_goto_47           L3510, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L3510:
    flag_goto_47           L35B0, 0x453, 0
    flag_goto_47           L3548, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L3548:
    flag_goto_47           L3570, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3570:
    flag_goto_47           L3598, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L3598:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L35B0:
    flag_goto_47           L35D8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L35D8:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L35FC:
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
    if_var_goto_21         L36E8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L36E8:
    if_var_goto_21         L3724, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3724:
    if_var_goto_21         L381C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4840
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L4348
L381C:
    set_handler_55         0
    ret_7
L3828:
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
    if_var_goto_21         L3914, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3914:
    if_var_goto_21         L3AE4, 0x5000, -1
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
    spawn_slot_22          0, L4880
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3AB4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3A8C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3A8C:
    flag_goto_47           L3AB4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3AB4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4348
L3AE4:
    set_handler_55         0
    ret_7
L3AF0:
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
    if_var_goto_21         L3BDC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3BDC:
    if_var_goto_21         L3DAC, 0x5000, -1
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
    spawn_slot_22          0, L48C0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3D7C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3D54, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3D54:
    flag_goto_47           L3D7C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3D7C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4348
L3DAC:
    set_handler_55         0
    ret_7
L3DB8:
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
    if_var_goto_21         L3EA4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3EA4:
    if_var_goto_21         L4074, 0x5000, -1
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
    spawn_slot_22          0, L4900
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4044, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L401C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L401C:
    flag_goto_47           L4044, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4044:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4348
L4074:
    set_handler_55         0
    ret_7
L4080:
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
    if_var_goto_21         L416C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L416C:
    if_var_goto_21         L433C, 0x5000, -1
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
    spawn_slot_22          0, L4900
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L430C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L42E4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L42E4:
    flag_goto_47           L430C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L430C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4348
L433C:
    set_handler_55         0
    ret_7
L4348:
    op19                   1, 0
    op97
    if_var_goto_21         L4380, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L4380:
    if_var_goto_21         L43A8, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L43A8:
    op153                  0, 0
    if_var_goto_21         L43F4, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L43F4:
    if_var_goto_21         L4454, 1, 0
    flag_goto_47           L442C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L442C:
    flag_goto_47           L4454, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4454:
    if_var_goto_21         L447C, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L447C:
    if_var_goto_21         L44A4, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L44A4:
    if_var_goto_21         L44CC, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L44CC:
    if_var_goto_21         L44F4, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L44F4:
    if_var_goto_21         L451C, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L451C:
    if_var_goto_21         L4544, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L4544:
    if_var_goto_21         L456C, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L456C:
    if_var_goto_21         L4594, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L4594:
    if_var_goto_21         L45BC, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L45BC:
    if_var_goto_21         L45E4, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L45E4:
    if_var_goto_21         L460C, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L460C:
    if_var_goto_21         L4634, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L4634:
    if_var_goto_21         L465C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L465C:
    if_var_goto_21         L4684, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L4684:
    if_var_goto_21         L46AC, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L46AC:
    if_var_goto_21         L46D4, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L46D4:
    if_var_goto_21         L46FC, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L46FC:
    if_var_goto_21         L4724, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L4724:
    if_var_goto_21         L474C, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L474C:
    if_var_goto_21         L4774, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L4774:
    if_var_goto_21         L479C, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L479C:
    if_var_goto_21         L47C4, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L47C4:
    if_var_goto_21         L47EC, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L47EC:
    if_var_goto_21         L4814, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L4814:
    if_var_goto_21         L483C, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L483C:
    ret_7
L4840:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4880:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L48C0:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4900:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4940:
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
L4A18:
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
L4AF0:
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
L4BC8:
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
L4CA0:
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
L4D78:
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
L4E50:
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
L4F28:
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
L5000:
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
L50D8:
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
L51B0:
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
L5288:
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
L5360:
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
L54F4:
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
L5688:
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
    spawn_slot_22          0, L5784
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5784:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L57C0:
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
    spawn_slot_22          0, L58BC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L58BC:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L58F8:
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
    spawn_slot_22          0, L5B60
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5B60:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L5B9C:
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
    spawn_slot_22          0, L5E04
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5E04:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L5E40:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L5E7C:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L5EB8:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5F08:
    exit_0
.data
; data tables
    .word 0x1F0006F, 0x6E00E8, 0xF40208, 0x220006D, 0x6C00E8, 0xDC0208, 0x1E0006B, 0x6A00F0
    .word 0x10001C0, 0xE00069, 0x680180, 0x19000C0, 0xD00067, 0x660188, 0x19000E0, 0xF00065
    .word 0x640198, 0x1B00120, 0x1900000, 0xFFFF02B8, 0x1600000, 0x18002C0, 0x16002D0, 0x14002E0
    .word 0x102D0, 0x10801D0, 0x11001C0, 0x10001A0, 0xF801B0, 0x1100002, 0x13001B8, 0x14001A8
    .word 0x12001B0, 0x301C0, 0x22801F0, 0x2180210, 0x2200220, 0x2300200, 0x2400004, 0x2300270
    .word 0x2100278, 0x2200268, 0xFFFF0260
