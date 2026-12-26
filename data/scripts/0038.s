; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4B60, 0x4BEC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x2A, 0, 0
    op41                   0x15
    op69                   L1AB8
    stage_trigger_99       -1, L1C90
    call_6                 L0210
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L1C5C
    goto_10                L19F0
L008C:
    flag_goto_47           L017C, 0x44F, 1
    flag_goto_47           L017C, 0x4C5, 1
    flag_goto_47           L017C, 0x4C6, 0
    actor_spawn_53         0x70, 0, 0xA, 0x185, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6F, 0, 0xB, 0x186, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x71, 0, 0xC, 0x187, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, 0, 0xD, 0x1B3, 5, 0, 7, 2, 0, 0, 0
L017C:
    flag_goto_47           L01CC, 0x5E9, 1
    flag_goto_47           L01CC, 0x5EB, 0
    actor_spawn_53         0x190, L1594, 0x12, 0x1B6, 5, 1, 7, 2, 0, 0, 0
L01CC:
    flag_goto_47           L020C, 0x450, 1
    actor_spawn_53         0x190, L1594, 0x12, 0x1B6, 5, 1, 7, 2, 0, 0, 0
L020C:
    ret_7
L0210:
    op52                   0, L1734, 1, 0
    op52                   2, L0250, 1, 0
    op52                   0x320, L1760, 1, 0
    ret_7
L0250:
    flag_goto_47           L028C, 0x44F, 1
    flag_goto_47           L028C, 0x4C5, 1
    flag_goto_47           L028C, 0x4C6, 0
    set_handler_55         L0290
    run_handler_56
L028C:
    exit_0
L0290:
    flag_set_45            0x4C6
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0xD, 3, 5, 0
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
    actor_place_77         0, -1, 0x72, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    op124                  4, 0x20000000
    say_93                 0xD, 0x1B3, 0x28A
    textbox_close_92
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_spawn_53         0x68, 0, 9, 0x182, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x28B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2D, -1, 0
    op80                   8, 0
    wait_frames_11         0xF
    camera_look_at_74      0xD, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1B3, 0x28C
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   8, 1, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x28D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xD, 0, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    actor_set_pose_114     0xD, 3, 1, 0
    camera_look_at_74      0xD, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1B3, 0x28E
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   0xA, 4, 0
    op81                   0xB, 4, 0
    op81                   0xC, 4, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6D, 0x1000, 0
    actor_place_77         0xB, -1, 0x6C, 0x1000, 0
    actor_place_77         0xC, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x28F
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x290
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    spawn_slot_22          0, L14B4
    spawn_slot_22          1, L14EC
    spawn_slot_22          2, L1524
    sound_play_43          0x65
    actor_place_77         0xA, -1, 0, 0, 0
    actor_place_77         0xB, -1, 0, 0, 0
    actor_place_77         0xC, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    sound_wait_44          0x65
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x291
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1B3, 0x292
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x293
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1B3, 0x294
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_place_77         0xD, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x295
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x15, 0x14, -1, -1
    op103                  0x27
    op104                  1
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0BE8, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4C6
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0BE8:
    draw_68                1, 0, 0x10, 0
    op98
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_place_77         0xD, -1, 0x6B, 0, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 1, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4C7
    wait_frames_11         0x1E
    op81                   0xD, 1, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1B3, 0x296
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x297
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1B3, 0x298
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x299
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1B3, 0x29A
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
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
    give_item_121          0x225, 1
    say_93                 0, 0, 0x29B
    textbox_close_92
    textbox_open_90        0, 0xC, 1, 0, 0x12
    give_item_121          0x22A, 1
    say_93                 0, 0, 0x29C
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x29D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1B3, 0x29E
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   8, 6, 0
    op81                   9, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x29F
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1B3, 0x2A0
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2A1
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1B3, 0x2A2
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1B3, 0x2A3
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   8, 4, 0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2A4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1B3, 0x2A5
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    op81                   8, 2, 0
    op81                   9, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    spawn_slot_22          3, L155C
    sound_play_43          0x65
    actor_place_77         0xD, -1, 0, 0, 0
    wait_actor_idle_78     0xD, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2A6
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                9, 0x6D, 0
    ret_7
L14B4:
    obj_create_59          0, 0x9E1, 0, 0x100, 0x120, 0xF, 0, 0x46, 2, 0
    wait_frames_11         0x5A
    exit_0
L14EC:
    obj_create_59          0, 0x9E1, 0, 0x110, 0x129, 0xF, 0, 0x3C, 2, 0
    wait_frames_11         0x5A
    exit_0
L1524:
    obj_create_59          0, 0x9E1, 0, 0x120, 0x130, 0xF, 0, 0x32, 2, 0
    wait_frames_11         0x5A
    exit_0
L155C:
    obj_create_59          0, 0x9E1, 0, 0x120, 0x120, 0xF, 0, 0x46, 2, 0
    wait_frames_11         0x5A
    exit_0
L1594:
    flag_goto_47           L15C0, 0x5E9, 1
    flag_goto_47           L15C0, 0x5EA, 0
    set_handler_55         L160C
    run_handler_56
L15C0:
    flag_goto_47           L15EC, 0x5EA, 1
    flag_goto_47           L15EC, 0x5EB, 0
    set_handler_55         L1674
    run_handler_56
L15EC:
    flag_goto_47           L1608, 0x450, 1
    set_handler_55         L16D4
    run_handler_56
L1608:
    exit_0
L160C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B6, 0x915
    textbox_close_92
    flag_set_45            0x5EA
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1674:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B6, 0x916
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L16D4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B6, 0xC2F
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1734:
    set_handler_55         L1740
    exit_0
L1740:
    call_6                 L1C40
    obj_destroy_51         0
    warp_70                0x27, 1, 0
L1760:
    set_handler_55         L176C
    exit_0
L176C:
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
    actor_place_77         0, -1, 0x320, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op136                  4, 0
    if_var_goto_21         L197C, 0x5000, -1
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 5, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    actor_place_77         0, -1, 0x321, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_frame_79     0, 0x21, -1, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74B
    textbox_close_92
    wait_frames_11         0xF
    spawn_slot_22          0, L4A94
    op83                   0, 0
    op27                   0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op83                   0, 0
    obj_destroy_51         0
    warp_70                0x3C, 0, 0
L197C:
    if_var_goto_21         L19E4, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74A
    textbox_close_92
    actor_place_77         0, -1, 0x322, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L19E4:
    set_handler_55         0
    ret_7
L19F0:
    op158
    op153                  0, 0
    op176
    op57
L1A08:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1AA8, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1A88, 0, 0
    op175                  1
    branch5_5              L1A90
L1A88:
    op175                  0
L1A90:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1AA8:
    wait_frames_11         0
    jump_1                 L1A08
L1AB8:
    set_handler_55         L1AC4
    exit_0
L1AC4:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1B08, 0x77, 1
    goto_10                L1B18
L1B08:
    op57
    set_handler_55         0
    ret_7
L1B18:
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
    spawn_slot_22          0, L4B0C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1C40
    flag_goto_47           L1C18, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1C18:
    flag_goto_47           L1C40, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1C40:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1C5C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1C90:
    set_handler_55         L1C9C
    exit_0
L1C9C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L222C, 0x65, 1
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
    flag_goto_47           L2164, 0x577, 1
    flag_goto_47           L2164, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L2164:
    flag_goto_47           L2204, 0x453, 0
    flag_goto_47           L219C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L219C:
    flag_goto_47           L21C4, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L21C4:
    flag_goto_47           L21EC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L21EC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2204:
    flag_goto_47           L222C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L222C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L2250:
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
    if_var_goto_21         L233C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L233C:
    if_var_goto_21         L2378, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2378:
    if_var_goto_21         L2470, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L3494
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2F9C
L2470:
    set_handler_55         0
    ret_7
L247C:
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
    if_var_goto_21         L2568, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2568:
    if_var_goto_21         L2738, 0x5000, -1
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
    spawn_slot_22          0, L34D4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2708, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L26E0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L26E0:
    flag_goto_47           L2708, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2708:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2F9C
L2738:
    set_handler_55         0
    ret_7
L2744:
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
    if_var_goto_21         L2830, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2830:
    if_var_goto_21         L2A00, 0x5000, -1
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
    spawn_slot_22          0, L3514
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L29D0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L29A8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L29A8:
    flag_goto_47           L29D0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L29D0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2F9C
L2A00:
    set_handler_55         0
    ret_7
L2A0C:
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
    if_var_goto_21         L2AF8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2AF8:
    if_var_goto_21         L2CC8, 0x5000, -1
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
    spawn_slot_22          0, L3554
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2C98, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2C70, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2C70:
    flag_goto_47           L2C98, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2C98:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2F9C
L2CC8:
    set_handler_55         0
    ret_7
L2CD4:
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
    if_var_goto_21         L2DC0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2DC0:
    if_var_goto_21         L2F90, 0x5000, -1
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
    spawn_slot_22          0, L3554
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2F60, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2F38, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2F38:
    flag_goto_47           L2F60, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2F60:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2F9C
L2F90:
    set_handler_55         0
    ret_7
L2F9C:
    op19                   1, 0
    op97
    if_var_goto_21         L2FD4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2FD4:
    if_var_goto_21         L2FFC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2FFC:
    op153                  0, 0
    if_var_goto_21         L3048, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L3048:
    if_var_goto_21         L30A8, 1, 0
    flag_goto_47           L3080, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3080:
    flag_goto_47           L30A8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L30A8:
    if_var_goto_21         L30D0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L30D0:
    if_var_goto_21         L30F8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L30F8:
    if_var_goto_21         L3120, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L3120:
    if_var_goto_21         L3148, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L3148:
    if_var_goto_21         L3170, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L3170:
    if_var_goto_21         L3198, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L3198:
    if_var_goto_21         L31C0, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L31C0:
    if_var_goto_21         L31E8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L31E8:
    if_var_goto_21         L3210, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L3210:
    if_var_goto_21         L3238, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L3238:
    if_var_goto_21         L3260, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L3260:
    if_var_goto_21         L3288, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L3288:
    if_var_goto_21         L32B0, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L32B0:
    if_var_goto_21         L32D8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L32D8:
    if_var_goto_21         L3300, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L3300:
    if_var_goto_21         L3328, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L3328:
    if_var_goto_21         L3350, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L3350:
    if_var_goto_21         L3378, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L3378:
    if_var_goto_21         L33A0, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L33A0:
    if_var_goto_21         L33C8, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L33C8:
    if_var_goto_21         L33F0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L33F0:
    if_var_goto_21         L3418, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L3418:
    if_var_goto_21         L3440, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L3440:
    if_var_goto_21         L3468, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L3468:
    if_var_goto_21         L3490, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L3490:
    ret_7
L3494:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L34D4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3514:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3554:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3594:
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
L366C:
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
L3744:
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
L381C:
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
L38F4:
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
L39CC:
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
L3AA4:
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
L3B7C:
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
L3C54:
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
L3D2C:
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
L3E04:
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
L3EDC:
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
L3FB4:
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
L4148:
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
L42DC:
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
    spawn_slot_22          0, L43D8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L43D8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4414:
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
    spawn_slot_22          0, L4510
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4510:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L454C:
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
    spawn_slot_22          0, L47B4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L47B4:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L47F0:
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
    spawn_slot_22          0, L4A58
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4A58:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4A94:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4AD0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4B0C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4B5C:
    exit_0
.data
; data tables
    .word 0xA00322, 0x3210150, 0x1680070, 0x880320, 0x191015C, 0xA001C0, 0x2200190, 0x7201A0
    .word 0x1680230, 0x1100071, 0x700138, 0x1300100, 0xF0006F, 0x6E0128, 0x1300120, 0x110006D
    .word 0x6C0129, 0x1200100, 0x120006B, 0x6A0120, 0x1180130, 0x1500069, 0x680118, 0x1100140
    .word 0x1600067, 0x660110, 0x1080150, 0x1600065, 0x640100, 0x1600220, 0xA00002, 0x10150
    .word 0x15C0088, 0x2A00000, 0xFFFF0070, 0x700320, 0x800158, 0xA00150, 0x900160, 0x20168
    .word 0x1700220, 0x1600240, 0x1680250, 0x1780230, 0x700001, 0x800158, 0xA00150, 0x900160
    .word 0x168, 0x5802F0, 0x6802D1, 0x5802B0, 0x4802D0
    .byte 0xFF, 0xFF
