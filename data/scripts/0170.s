; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4BB0, 0x4C18, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xAE, 0, 0
    op41                   0xF
    op69                   L1B08
    call_6                 L01EC
    call_6                 L0080
    op54                   4, 0, 0
    call_6                 L1CAC
    goto_10                L1A40
L0080:
    flag_goto_47           L00E0, 0x451, 1
    flag_goto_47           L00E0, 0x513, 1
    flag_goto_47           L00E0, 0x514, 0
    actor_spawn_53         0x65, 0, 9, 0x230, 5, 0, 7, 2, 0, 0, 0
L00E0:
    flag_goto_47           L01E8, 0x451, 1
    flag_goto_47           L01E8, 0x515, 1
    flag_goto_47           L01E8, 0x516, 0
    actor_spawn_53         0x69, 0, 9, 0x18C, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xA, 0x216, 1, 0, 7, 2, 0, 0, 0
    flag_goto_47           L01B8, 0x97, 1
    actor_spawn_53         0x6B, 0, 0xB, 0x17D, 1, 0, 7, 2, 0, 0, 0
    branch5_5              L01E8
L01B8:
    actor_spawn_53         0x6B, 0, 0xB, 0x17C, 1, 0, 7, 2, 0, 0, 0
L01E8:
    ret_7
L01EC:
    op52                   0, L1A14, 1, 0
    op52                   1, L06AC, 1, 0
    op52                   3, L022C, 1, 0
    ret_7
L022C:
    flag_goto_47           L0268, 0x451, 1
    flag_goto_47           L0268, 0x513, 1
    flag_goto_47           L0268, 0x514, 0
    set_handler_55         L026C
    run_handler_56
L0268:
    exit_0
L026C:
    flag_set_45            0x514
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
    actor_place_77         0, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x66, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x230, 0x491
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  0x14B, -1, 0x14D, 0x14C, -1
    op103                  0x26
    op104                  0x1A
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0500, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x514
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0500:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x515
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x230, 0x492
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L0674
    sound_play_43          0x65
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    op26                   0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xAA, 0x66, 0
    ret_7
L0674:
    obj_create_59          0, 0x9E1, 0, 0x1D0, 0x208, 0xF, 0, 0x78, 2, 0
    wait_frames_11         0x5A
    exit_0
L06AC:
    flag_goto_47           L06E8, 0x451, 1
    flag_goto_47           L06E8, 0x515, 1
    flag_goto_47           L06E8, 0x516, 0
    set_handler_55         L06EC
    run_handler_56
L06E8:
    exit_0
L06EC:
    flag_set_45            0x516
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0xA, 3, 1, 0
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
    actor_spawn_53         0x68, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    flag_goto_47           L0920, 0x97, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x17D, 0x494
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    branch5_5              L096C
L0920:
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x17C, 0x493
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L096C:
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x216, 0x495
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18C, 0x496
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xA, 6, 0
    op81                   0xB, 6, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    wait_frames_11         0xF
    flag_goto_47           L0ADC, 0x97, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x17D, 0x498
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    branch5_5              L0B28
L0ADC:
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x17C, 0x497
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L0B28:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18C, 0x499
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xA, 3, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x216, 0x49A
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18C, 0x49B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x216, 0x49C
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18C, 0x49D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 3, 1, 0
    op81                   0xA, 3, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x216, 0x49E
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x216, 0x49F
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x14F, 0x14E, -1, 0x150
    op103                  0x27
    op104                  0x1A
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0F28, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x516
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0F28:
    draw_68                1, 0, 0x10, 0
    op98
    actor_set_pose_114     9, 1, 5, 0
    actor_place_77         8, -1, 0x6C, 0, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x517
    wait_frames_11         0x1E
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18C, 0x4A0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x216, 0x4A1
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18C, 0x4A2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x216, 0x4A3
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 3, 5, 0
    wait_frames_11         0xF
    op81                   0xB, 4, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    flag_goto_47           L11B8, 0x97, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x17D, 0x4A5
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    branch5_5              L1204
L11B8:
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x17C, 0x4A4
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L1204:
    op81                   9, 3, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0x3C
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18C, 0x4A6
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x216, 0x4A7
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     9, 1, 3, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18C, 0x4A8
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x216, 0x4A9
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    flag_goto_47           L1474, 0x97, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x17D, 0x4AB
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    branch5_5              L14C0
L1474:
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x17C, 0x4AA
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L14C0:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18C, 0x4AC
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
    give_item_121          0x3A1, 1
    say_93                 0, 0, 0x4AD
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18C, 0x4AE
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x216, 0x4AF
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         0xA, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_place_77         9, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x72, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0xB, 1, 3, 0
    flag_goto_47           L1840, 0x97, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x17D, 0x4B1
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    branch5_5              L188C
L1840:
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x17C, 0x4B0
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L188C:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_place_77         0xB, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x72, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0, 0, 0
    wait_actor_idle_78     0xB, 0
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
    warp_70                0xAA, 0x6C, 0
    ret_7
L1A14:
    set_handler_55         L1A20
    exit_0
L1A20:
    call_6                 L1C90
    obj_destroy_51         0
    warp_70                0xAC, 1, 0
L1A40:
    op158
    op153                  0, 0
    op176
    op57
L1A58:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1AF8, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1AD8, 0, 0
    op175                  1
    branch5_5              L1AE0
L1AD8:
    op175                  0
L1AE0:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1AF8:
    wait_frames_11         0
    jump_1                 L1A58
L1B08:
    set_handler_55         L1B14
    exit_0
L1B14:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1B58, 0x77, 1
    goto_10                L1B68
L1B58:
    op57
    set_handler_55         0
    ret_7
L1B68:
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
    spawn_slot_22          0, L4B5C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1C90
    flag_goto_47           L1C68, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1C68:
    flag_goto_47           L1C90, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1C90:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1CAC:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1CE0:
    set_handler_55         L1CEC
    exit_0
L1CEC:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L227C, 0x65, 1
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
    flag_goto_47           L21B4, 0x577, 1
    flag_goto_47           L21B4, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L21B4:
    flag_goto_47           L2254, 0x453, 0
    flag_goto_47           L21EC, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L21EC:
    flag_goto_47           L2214, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2214:
    flag_goto_47           L223C, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L223C:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2254:
    flag_goto_47           L227C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L227C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L22A0:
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
    if_var_goto_21         L238C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L238C:
    if_var_goto_21         L23C8, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L23C8:
    if_var_goto_21         L24C0, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L34E4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2FEC
L24C0:
    set_handler_55         0
    ret_7
L24CC:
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
    if_var_goto_21         L25B8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L25B8:
    if_var_goto_21         L2788, 0x5000, -1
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
    spawn_slot_22          0, L3524
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2758, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2730, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2730:
    flag_goto_47           L2758, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2758:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2FEC
L2788:
    set_handler_55         0
    ret_7
L2794:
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
    if_var_goto_21         L2880, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2880:
    if_var_goto_21         L2A50, 0x5000, -1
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
    spawn_slot_22          0, L3564
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2A20, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L29F8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L29F8:
    flag_goto_47           L2A20, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2A20:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2FEC
L2A50:
    set_handler_55         0
    ret_7
L2A5C:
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
    if_var_goto_21         L2B48, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2B48:
    if_var_goto_21         L2D18, 0x5000, -1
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
    spawn_slot_22          0, L35A4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2CE8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2CC0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2CC0:
    flag_goto_47           L2CE8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2CE8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2FEC
L2D18:
    set_handler_55         0
    ret_7
L2D24:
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
    if_var_goto_21         L2E10, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2E10:
    if_var_goto_21         L2FE0, 0x5000, -1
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
    spawn_slot_22          0, L35A4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2FB0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2F88, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2F88:
    flag_goto_47           L2FB0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2FB0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2FEC
L2FE0:
    set_handler_55         0
    ret_7
L2FEC:
    op19                   1, 0
    op97
    if_var_goto_21         L3024, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3024:
    if_var_goto_21         L304C, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L304C:
    op153                  0, 0
    if_var_goto_21         L3098, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L3098:
    if_var_goto_21         L30F8, 1, 0
    flag_goto_47           L30D0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L30D0:
    flag_goto_47           L30F8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L30F8:
    if_var_goto_21         L3120, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3120:
    if_var_goto_21         L3148, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L3148:
    if_var_goto_21         L3170, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L3170:
    if_var_goto_21         L3198, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L3198:
    if_var_goto_21         L31C0, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L31C0:
    if_var_goto_21         L31E8, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L31E8:
    if_var_goto_21         L3210, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L3210:
    if_var_goto_21         L3238, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L3238:
    if_var_goto_21         L3260, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L3260:
    if_var_goto_21         L3288, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L3288:
    if_var_goto_21         L32B0, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L32B0:
    if_var_goto_21         L32D8, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L32D8:
    if_var_goto_21         L3300, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L3300:
    if_var_goto_21         L3328, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L3328:
    if_var_goto_21         L3350, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L3350:
    if_var_goto_21         L3378, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L3378:
    if_var_goto_21         L33A0, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L33A0:
    if_var_goto_21         L33C8, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L33C8:
    if_var_goto_21         L33F0, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L33F0:
    if_var_goto_21         L3418, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L3418:
    if_var_goto_21         L3440, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L3440:
    if_var_goto_21         L3468, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L3468:
    if_var_goto_21         L3490, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L3490:
    if_var_goto_21         L34B8, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L34B8:
    if_var_goto_21         L34E0, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L34E0:
    ret_7
L34E4:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3524:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3564:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L35A4:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L35E4:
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
L36BC:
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
L3794:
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
L386C:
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
L3944:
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
L3A1C:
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
L3AF4:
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
L3BCC:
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
L3CA4:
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
L3D7C:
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
L3E54:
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
L3F2C:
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
L4004:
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
L4198:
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
L432C:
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
    spawn_slot_22          0, L4428
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4428:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4464:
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
    spawn_slot_22          0, L4560
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4560:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L459C:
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
    spawn_slot_22          0, L4804
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4804:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4840:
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
    spawn_slot_22          0, L4AA8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4AA8:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4AE4:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4B20:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4B5C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4BAC:
    exit_0
.data
; data tables
    .word 0x1200073, 0x720160, 0x1380170, 0x1900071, 0x700118, 0xF001C0, 0x1E0006F, 0x6E0100
    .word 0xE80210, 0x1F8006D, 0x6C00F4, 0xEC01E8, 0x1D8006B, 0x6A00E4, 0xF801D0, 0x2000069
    .word 0x6800E0, 0x10801B0, 0x1D00067, 0x660208, 0x21401B8, 0x1E00065, 0x640200, 0x2280190
    .word 0x700000, 0xFFFF02B8, 0x400000, 0x6002C0, 0x4002D0, 0x2002E0, 0x102D0, 0x11001C0
    .word 0x11801B0, 0x1080190, 0x10001A0, 0x1100002, 0x13001B8, 0x14001A8, 0x12001B0, 0x301C0
    .word 0x23001A0, 0x2380190, 0x2280170, 0x2200180, 0x1100004, 0x1000278, 0xE00280, 0xF00270
    .word 0xFFFF0268
