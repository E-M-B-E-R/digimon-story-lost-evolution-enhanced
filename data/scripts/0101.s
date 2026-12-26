; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6160, 0x61CE, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x69, 0, 0
    op41                   0xF
    op69                   L30B8
    stage_trigger_99       -1, L3290
    call_6                 L01F0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L325C
    goto_10                L2FF0
L008C:
    flag_goto_47           L00EC, 0x450, 1
    flag_goto_47           L00EC, 0x4E5, 1
    flag_goto_47           L00EC, 0x4E6, 0
    actor_spawn_53         0x67, 0, 0xA, 0x188, 7, 0, 7, 2, 0, 0, 0
L00EC:
    flag_goto_47           L019C, 0x783, 1
    flag_goto_47           L019C, 0x784, 0
    actor_spawn_53         0x67, L615C, 0x12, 0x214, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x73, L615C, 0x13, 0x217, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L615C, 0x14, 0x218, 3, 0, 7, 2, 0, 0, 0
L019C:
    flag_goto_47           L01EC, 0x784, 1
    flag_goto_47           L01EC, 0x785, 0
    actor_spawn_53         0x6B, L2F3C, 0x12, 0x214, 3, 1, 7, 2, 0, 0, 0
L01EC:
    ret_7
L01F0:
    op52                   0, L2FBC, 3, 0
    op52                   1, L021C, 1, 0
    ret_7
L021C:
    flag_goto_47           L0258, 0x450, 1
    flag_goto_47           L0258, 0x4E5, 1
    flag_goto_47           L0258, 0x4E6, 0
    set_handler_55         L0288
    run_handler_56
L0258:
    flag_goto_47           L0284, 0x783, 1
    flag_goto_47           L0284, 0x784, 0
    set_handler_55         L23D0
    run_handler_56
L0284:
    exit_0
L0288:
    flag_set_45            0x4E6
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    op19                   0, 0
    op19                   1, 0
    op19                   2, 0
    op19                   3, 0
    op19                   4, 0
    op19                   5, 0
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
    actor_move_rel_76      0, -1, -16, -8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         0xF
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    camera_set_72          0x10, 0x10, 0x1000, 0
    wait_camera_73         0
    actor_spawn_53         0x65, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 1, 3, 0
    wait_frames_11         0x2D
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x393
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x394
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x395
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   8, 1, 0
    op81                   9, 3, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x396
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x397
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x398
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x399
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op41                   -1
    op150                  0
    sound_play_43          0x6F
    op150                  5
    wait_frames_11         0xA
    op150                  0xA
    wait_frames_11         0xA
    op150                  0xF
    wait_frames_11         0xA
    op150                  0x14
    wait_frames_11         0xA
    op150                  0x19
    wait_frames_11         0xA
    op150                  0x1E
    wait_frames_11         0xA
    op150                  0x23
    wait_frames_11         0xA
    op150                  0x28
    wait_frames_11         0xA
    op150                  0x2D
    wait_frames_11         0xA
    op150                  0x32
    wait_frames_11         0xA
    op150                  0x37
    wait_frames_11         0xA
    op150                  0x3C
    wait_frames_11         0xA
    op150                  0x41
    wait_frames_11         0xA
    op150                  0x46
    wait_frames_11         0xA
    op150                  0x4B
    wait_frames_11         0xA
    op150                  0x50
    wait_frames_11         0xA
    op150                  0x55
    wait_frames_11         0xA
    op150                  0x5A
    wait_frames_11         0xA
    op150                  0x64
    wait_frames_11         0xF
    op81                   8, 0, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x39A
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_place_77         0xA, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    camera_set_72          0x50, 0x38, 0x2000, 0
    wait_camera_73         0
    sound_play_43          0x277F
    op150                  -1
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    draw_68                1, 3, 0xF, 0
    op41                   0x33
    spawn_slot_22          2, L1BFC
    spawn_slot_22          1, L1A4C
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    spawn_slot_22          0, L199C
    sound_play_43          0x6B
    wait_frames_11         0x168
    sound_play_43          0x277B
    actor_spawn_53         0x72, 0, 0xB, 0x189, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x72, 0, 0xC, 0x189, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x72, 0, 0xD, 0x189, 4, 0, 7, 2, 0, 0, 0
    actor_show_134         0, 0xB, 0
    actor_show_134         0, 0xC, 0
    actor_show_134         0, 0xD, 0
    spawn_slot_22          3, L1D1C
    spawn_slot_22          4, L1EDC
    spawn_slot_22          5, L209C
    actor_set_frame_79     0xB, 0x2B, -1, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    actor_set_frame_79     0xD, 0x2B, -1, 0
    wait_frames_11         0x1A4
    actor_place_77         0xB, 4, 0x6A, 0x3000, 0
    actor_set_frame_79     0xB, 0x2B, -1, 0
    wait_actor_idle_78     0xB, 0
    actor_set_frame_79     0xB, 0x2A, -1, 0
    sound_play_43          0x72
    op80                   0xB, 0
    actor_show_134         0, 0xB, 1
    actor_place_77         0xB, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 7, 0
    wait_frames_11         0x3C
    actor_place_77         0xC, 4, 0x6A, 0x3000, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    wait_actor_idle_78     0xC, 0
    actor_set_frame_79     0xC, 0x2A, -1, 0
    sound_play_43          0x72
    op80                   0xC, 0
    actor_show_134         0, 0xC, 1
    actor_place_77         0xC, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 7, 0
    wait_frames_11         0x3C
    actor_place_77         0xD, 4, 0x6A, 0x3000, 0
    actor_set_frame_79     0xD, 0x2B, -1, 0
    wait_actor_idle_78     0xD, 0
    actor_set_frame_79     0xD, 0x2A, -1, 0
    sound_play_43          0x72
    op80                   0xD, 0
    actor_show_134         0, 0xD, 1
    actor_set_pose_114     0xD, 1, 7, 0
    op19                   2, 3
    op19                   1, 3
    wait_frames_11         0x78
    op19                   0, 2
    sound_play_43          0x6B
    wait_frames_11         0x3C
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 3, -1, 0
    sound_play_43          0x277B
    op26                   0
    op26                   1
    op26                   3
    op26                   4
    op26                   5
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    wait_frames_11         0x3C
    camera_set_72          0x40, 0x28, 0x1000, 0
    wait_camera_73         0
    actor_place_77         0xB, -1, 0x6D, 0x1000, 0
    actor_place_77         0xC, -1, 0x6F, 0x1000, 0
    actor_place_77         0xD, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x29, 0x28, 0x2A, -1
    op103                  0x27
    op104                  0x16
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1024, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4E6
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1024:
    draw_68                1, 0, 0x10, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4E7
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x189, 0x39B
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x39C
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x39D
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L2248
    spawn_slot_22          1, L2280
    spawn_slot_22          2, L22B8
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    sound_play_43          0x75
    wait_frames_11         0x1E
    actor_spawn_53         0x6D, 0, 0xB, 0x18A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, -1, 0
    actor_spawn_53         0x6F, 0, 0xC, 0x18A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, -1, 0
    actor_spawn_53         0x6B, 0, 0xD, 0x18A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    sound_wait_44          0x75
    op27                   0
    op27                   1
    op27                   2
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x39E
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  0x2B, 0x2C, -1, -1, 0x2D
    op103                  0x27
    op104                  0x16
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L13A4, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4E6
    flag_clear_46          0x4E7
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L13A4:
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4E8
    wait_frames_11         0x1E
    spawn_slot_22          0, L22F0
    spawn_slot_22          1, L2328
    spawn_slot_22          2, L2360
    sound_play_43          0x65
    actor_place_77         0xB, -1, 0, 0, 0
    actor_place_77         0xC, -1, 0, 0, 0
    actor_place_77         0xD, -1, 0, 0, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xD, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    op41                   0x2F
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x39F
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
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
    give_item_121          0x3A4, 1
    say_93                 0, 0, 0x3A0
    textbox_close_92
    wait_frames_11         0xF
    textbox_open_90        0, 0xC, 1, 0, 0x12
    give_item_121          0x39E, 1
    say_93                 0, 0, 0x3A1
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x3A2
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3A3
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x3A4
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   8, 1, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x3A5
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L2398
    sound_play_43          0x65
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    sound_wait_44          0x65
    op41                   -1
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3A6
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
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
    warp_70                9, 0x7D, 0
    ret_7
L199C:
    obj_create_59          0, 0x9D9, 1, 0xD0, 0xA0, 0xF, 0, 0x64, 3, 0
L19C8:
    op29                   0, 0
    if_var_goto_21         L1A04, 0, 0
    wait_frames_11         0x3C
    op60                   0, 0
    op28                   0, 1
L1A04:
    if_var_goto_21         L1A14, 0, 1
L1A14:
    if_var_goto_21         L1A38, 0, 2
    op60                   2, 1
    op61
    op100
L1A38:
    wait_frames_11         0
    jump_1                 L19C8
L1A48:
    ret_7
L1A4C:
    obj_create_59          1, 0x9E5, 0, 0x80, -96, 0xC, 0, 5, 0, 1
L1A78:
    op29                   1, 1
    if_var_goto_21         L1AB4, 1, 0
    op63                   0x80, 0x60, 0x800
    op65
    op28                   1, 1
L1AB4:
    if_var_goto_21         L1B24, 1, 1
    op60                   1, 1
    sound_play_43          0x70
    op61
    op60                   2, 1
    op28                   1, 2
    op28                   2, 2
    op28                   3, 2
    op28                   4, 1
    op28                   5, 1
L1B24:
    if_var_goto_21         L1B6C, 1, 2
    op63                   0x80, 0x68, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x60, 0x333
    op65
    wait_frames_11         1
L1B6C:
    if_var_goto_21         L1BB8, 1, 3
    op60                   3, 1
    sound_play_43          0x70
    op61
    op60                   0, 1
    op28                   1, 4
    op28                   2, 4
L1BB8:
    if_var_goto_21         L1BE8, 1, 4
    op63                   0x80, -96, 0x800
    op65
    op100
    branch2_2              L1BF8
L1BE8:
    wait_frames_11         0
    jump_1                 L1A78
L1BF8:
    exit_0
L1BFC:
    draw_68                1, 1, 0xE, 1
    op131                  1, 1, 0, -192
L1C24:
    op29                   2, 2
    if_var_goto_21         L1C64, 2, 0
    op130                  1, 1, 0, 0, 0x800
    op28                   2, 1
L1C64:
    if_var_goto_21         L1C74, 2, 1
L1C74:
    if_var_goto_21         L1CB4, 2, 2
    op130                  1, 1, 0, 8, 0x333
    op130                  1, 1, 0, 0, 0x333
L1CB4:
    if_var_goto_21         L1CC4, 2, 3
L1CC4:
    if_var_goto_21         L1D08, 2, 4
    op130                  1, 1, 0, -64, 0x800
    draw_68                1, 1, -1, 0
    branch2_2              L1D18
L1D08:
    wait_frames_11         0
    jump_1                 L1C24
L1D18:
    exit_0
L1D1C:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0xA, 1, 1
L1D48:
    op29                   3, 3
    if_var_goto_21         L1D64, 3, 0
L1D64:
    if_var_goto_21         L1DAC, 3, 1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
L1DAC:
    if_var_goto_21         L1E0C, 3, 2
    op60                   1, 0
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op28                   3, 4
L1E0C:
    if_var_goto_21         L1E6C, 3, 3
    op60                   1, 0
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op28                   3, 4
L1E6C:
    if_var_goto_21         L1EC8, 3, 4
    op60                   2, 1
    sound_play_43          0x71
    op61
    op63                   0x80, 0xF0, 0x3000
    wait_frames_11         0x1E
    op28                   4, 2
    op65
    op100
    branch2_2              L1ED8
L1EC8:
    wait_frames_11         0
    jump_1                 L1D48
L1ED8:
    exit_0
L1EDC:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0x14, 1, 1
L1F08:
    op29                   4, 4
    if_var_goto_21         L1F24, 4, 0
L1F24:
    if_var_goto_21         L1F6C, 4, 1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
L1F6C:
    if_var_goto_21         L1FCC, 4, 2
    op60                   1, 0
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op28                   4, 4
L1FCC:
    if_var_goto_21         L202C, 4, 3
    op60                   1, 0
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op28                   4, 4
L202C:
    if_var_goto_21         L2088, 4, 4
    op60                   2, 1
    sound_play_43          0x71
    op61
    op63                   0x80, 0xF0, 0x3000
    wait_frames_11         0x1E
    op28                   5, 2
    op65
    op100
    branch2_2              L2098
L2088:
    wait_frames_11         0
    jump_1                 L1F08
L2098:
    exit_0
L209C:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0x1E, 1, 1
L20C8:
    op29                   5, 5
    if_var_goto_21         L20E4, 5, 0
L20E4:
    if_var_goto_21         L212C, 5, 1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
L212C:
    if_var_goto_21         L218C, 5, 2
    op60                   1, 0
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op28                   5, 4
L218C:
    if_var_goto_21         L21EC, 5, 3
    op60                   1, 0
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op28                   5, 4
L21EC:
    if_var_goto_21         L2234, 5, 4
    op60                   2, 1
    sound_play_43          0x71
    op61
    op63                   0x80, 0xF0, 0x3000
    op65
    op100
    branch2_2              L2244
L2234:
    wait_frames_11         0
    jump_1                 L20C8
L2244:
    exit_0
L2248:
    obj_create_59          0, 0x9E4, 0, 0xB0, 0xA0, 0xE, 0, 0xA, 2, 0
    wait_frames_11         0x5A
    exit_0
L2280:
    obj_create_59          0, 0x9E4, 0, 0xD0, 0x90, 0xE, 0, 0x1E, 2, 0
    wait_frames_11         0x5A
    exit_0
L22B8:
    obj_create_59          0, 0x9E4, 0, 0xC0, 0x98, 0xE, 0, 0x14, 2, 0
    wait_frames_11         0x5A
    exit_0
L22F0:
    obj_create_59          0, 0x9E1, 0, 0xB0, 0xA0, 0xD, 0, 0xA, 2, 0
    wait_frames_11         0x5A
    exit_0
L2328:
    obj_create_59          0, 0x9E1, 0, 0xD0, 0x90, 0xD, 0, 0x1E, 2, 0
    wait_frames_11         0x5A
    exit_0
L2360:
    obj_create_59          0, 0x9E1, 0, 0xC0, 0x98, 0xD, 0, 0x14, 2, 0
    wait_frames_11         0x5A
    exit_0
L2398:
    obj_create_59          0, 0x9E1, 0, 0x90, 0x80, 0xD, 0, 0x78, 3, 0
    wait_frames_11         0x5A
    exit_0
L23D0:
    flag_set_45            0x9A4
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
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
    actor_move_rel_76      0, -1, -16, -8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         0x12, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x214, 0xB9A
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x214, 0xB9B
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_frames_11         0xF
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         0x13, -1, 0x6E, 0x1000, 0
    actor_place_77         0x14, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     0x13, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x13, 3, 3, 0
    actor_set_pose_114     0x14, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x217, 0xB9C
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x218, 0xB9D
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x214, 0xB9E
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     8, 0x32, -1, 0
    wait_frames_11         0x2D
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x7F, -1, 0x80, -1
    op103                  0x27
    op104                  0x16
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L29B4, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x9A4
    flag_goto_47           L298C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L298C:
    flag_goto_47           L29B4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L29B4:
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     8, 1, 7, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x784
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x214, 0xB9F
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x218, 0xBA0
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x217, 0xBA1
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x13, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x217, 0xBA2
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x218, 0xBA3
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     0x14, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x218, 0xBA4
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L2ECC
    sound_play_43          0x65
    actor_place_77         0x14, -1, 0, 0, 0
    wait_actor_idle_78     0x14, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    actor_set_pose_114     0x13, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x217, 0xBA5
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2F04
    sound_play_43          0x65
    actor_place_77         0x13, -1, 0, 0, 0
    wait_actor_idle_78     0x13, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    actor_place_77         0x12, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_frames_11         0xF
    op81                   0x12, 5, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x214, 0xBA6
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     8, 0, -1, 0
    wait_frames_11         0x3C
    actor_set_pose_114     8, 1, 4, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x12, 0
    op83                   0x13, 0
    op83                   0x14, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x65, 0x64, 0
    ret_7
L2ECC:
    obj_create_59          0, 0x9E1, 0, 0xC0, 0xA8, 0xD, 0, 0x78, 3, 0
    wait_frames_11         0x5A
    exit_0
L2F04:
    obj_create_59          0, 0x9E1, 0, 0xE0, 0x98, 0xD, 0, 0x78, 3, 0
    wait_frames_11         0x5A
    exit_0
L2F3C:
    flag_goto_47           L2F58, 0x784, 1
    set_handler_55         L2F5C
    run_handler_56
L2F58:
    exit_0
L2F5C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x214, 0xAD8
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2FBC:
    set_handler_55         L2FC8
    exit_0
L2FC8:
    call_6                 L58DC
    call_6                 L3240
    obj_destroy_51         0
    warp_70                0x64, 3, 0
L2FF0:
    op158
    op153                  0, 0
    op176
    op57
L3008:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L30A8, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L3088, 0, 0
    op175                  1
    branch5_5              L3090
L3088:
    op175                  0
L3090:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L30A8:
    wait_frames_11         0
    jump_1                 L3008
L30B8:
    set_handler_55         L30C4
    exit_0
L30C4:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L3108, 0x77, 1
    goto_10                L3118
L3108:
    op57
    set_handler_55         0
    ret_7
L3118:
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
    spawn_slot_22          0, L610C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L3240
    flag_goto_47           L3218, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L3218:
    flag_goto_47           L3240, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L3240:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L325C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3290:
    set_handler_55         L329C
    exit_0
L329C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L382C, 0x65, 1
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
    flag_goto_47           L3764, 0x577, 1
    flag_goto_47           L3764, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L3764:
    flag_goto_47           L3804, 0x453, 0
    flag_goto_47           L379C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L379C:
    flag_goto_47           L37C4, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L37C4:
    flag_goto_47           L37EC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L37EC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L3804:
    flag_goto_47           L382C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L382C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L3850:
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
    if_var_goto_21         L393C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L393C:
    if_var_goto_21         L3978, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3978:
    if_var_goto_21         L3A70, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4A94
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L459C
L3A70:
    set_handler_55         0
    ret_7
L3A7C:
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
    if_var_goto_21         L3B68, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3B68:
    if_var_goto_21         L3D38, 0x5000, -1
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
    spawn_slot_22          0, L4AD4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3D08, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3CE0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3CE0:
    flag_goto_47           L3D08, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3D08:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L459C
L3D38:
    set_handler_55         0
    ret_7
L3D44:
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
    if_var_goto_21         L3E30, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3E30:
    if_var_goto_21         L4000, 0x5000, -1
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
    spawn_slot_22          0, L4B14
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3FD0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3FA8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3FA8:
    flag_goto_47           L3FD0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3FD0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L459C
L4000:
    set_handler_55         0
    ret_7
L400C:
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
    if_var_goto_21         L40F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L40F8:
    if_var_goto_21         L42C8, 0x5000, -1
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
    spawn_slot_22          0, L4B54
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4298, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4270, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4270:
    flag_goto_47           L4298, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4298:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L459C
L42C8:
    set_handler_55         0
    ret_7
L42D4:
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
    if_var_goto_21         L43C0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L43C0:
    if_var_goto_21         L4590, 0x5000, -1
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
    spawn_slot_22          0, L4B54
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4560, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4538, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4538:
    flag_goto_47           L4560, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4560:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L459C
L4590:
    set_handler_55         0
    ret_7
L459C:
    op19                   1, 0
    op97
    if_var_goto_21         L45D4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L45D4:
    if_var_goto_21         L45FC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L45FC:
    op153                  0, 0
    if_var_goto_21         L4648, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L4648:
    if_var_goto_21         L46A8, 1, 0
    flag_goto_47           L4680, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4680:
    flag_goto_47           L46A8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L46A8:
    if_var_goto_21         L46D0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L46D0:
    if_var_goto_21         L46F8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L46F8:
    if_var_goto_21         L4720, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L4720:
    if_var_goto_21         L4748, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L4748:
    if_var_goto_21         L4770, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L4770:
    if_var_goto_21         L4798, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L4798:
    if_var_goto_21         L47C0, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L47C0:
    if_var_goto_21         L47E8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L47E8:
    if_var_goto_21         L4810, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L4810:
    if_var_goto_21         L4838, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L4838:
    if_var_goto_21         L4860, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L4860:
    if_var_goto_21         L4888, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L4888:
    if_var_goto_21         L48B0, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L48B0:
    if_var_goto_21         L48D8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L48D8:
    if_var_goto_21         L4900, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L4900:
    if_var_goto_21         L4928, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L4928:
    if_var_goto_21         L4950, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L4950:
    if_var_goto_21         L4978, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L4978:
    if_var_goto_21         L49A0, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L49A0:
    if_var_goto_21         L49C8, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L49C8:
    if_var_goto_21         L49F0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L49F0:
    if_var_goto_21         L4A18, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L4A18:
    if_var_goto_21         L4A40, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L4A40:
    if_var_goto_21         L4A68, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L4A68:
    if_var_goto_21         L4A90, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L4A90:
    ret_7
L4A94:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4AD4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4B14:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4B54:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4B94:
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
L4C6C:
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
L4D44:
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
L4E1C:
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
L4EF4:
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
L4FCC:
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
L50A4:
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
L517C:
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
L5254:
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
L532C:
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
L5404:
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
L54DC:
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
L55B4:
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
L5748:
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
L58DC:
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
    spawn_slot_22          0, L59D8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L59D8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5A14:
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
    spawn_slot_22          0, L5B10
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5B10:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5B4C:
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
    spawn_slot_22          0, L5DB4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5DB4:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L5DF0:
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
    spawn_slot_22          0, L6058
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L6058:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L6094:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L60D0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L610C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L615C:
    exit_0
.data
; data tables
    .word 0x2700384, 0x730070, 0x8000B0, 0xD00072, 0x710010, 0xD00070, 0x900070, 0x6F0080
    .word 0x9000D0, 0xE0006E, 0x6D0098, 0xA000B0, 0xC0006C, 0x6B00A8, 0x9800C0, 0xD0006A
    .word 0x6900A0, 0x700130, 0xB00068, 0x670090, 0x780080, 0x900066, 0x650090, 0x8800A0
    .word 0xF00064, 0xB0, 0x800250, 0x1FFFF, 0xD800A0, 0x880140, 0x900150, 0xE000B0
    .word 0x2900000, 0x2710070, 0x2500080, 0x2700070, 0xFFFF0060
