; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4474, 0x44E2, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x5D, 0, 0
    op41                   0x1D
    op69                   L13CC
    stage_trigger_99       -1, L15A4
    call_6                 L0200
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L1570
    goto_10                L1304
L008C:
    flag_goto_47           L01AC, 0x450, 1
    flag_goto_47           L01AC, 0x4DD, 1
    flag_goto_47           L01AC, 0x4DE, 0
    actor_spawn_53         0x65, 0, 0xA, 0x185, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xB, 0x1D3, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, 0, 0xC, 0x189, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, 0, 0xD, 0x189, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6D, 0, 0xE, 0x189, 7, 0, 7, 2, 0, 0, 0
L01AC:
    flag_goto_47           L01FC, 0x6BB, 1
    flag_goto_47           L01FC, 0x6BC, 0
    actor_spawn_53         0x190, L107C, 0x12, 0x26B, 0, 3, 7, 2, 0, 0, 0
L01FC:
    ret_7
L0200:
    op52                   0, L12AC, 1, 0
    op52                   1, L12D8, 1, 0
    op52                   2, L110C, 3, 0
    op52                   3, L1174, 3, 0
    op52                   4, L11DC, 3, 0
    op52                   5, L1244, 3, 0
    op52                   6, L0290, 1, 0
    ret_7
L0290:
    flag_goto_47           L02CC, 0x450, 1
    flag_goto_47           L02CC, 0x4DD, 1
    flag_goto_47           L02CC, 0x4DE, 0
    set_handler_55         L02D0
    run_handler_56
L02CC:
    exit_0
L02D0:
    flag_set_45            0x4DE
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    op41                   -1
    actor_set_pose_114     0xB, 3, 3, 0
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
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_frames_11         0xF
    camera_set_72          0x30, 0, 0x2000, 0
    wait_camera_73         0
    op41                   0x2D
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x35A
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x35B
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x189, 0x35C
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x189, 0x35D
    textbox_close_92
    actor_set_pose_114     0xE, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x35E
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_frame_79     0xB, 0x28, -1, 0
    wait_frames_11         0x3C
    actor_set_frame_79     0xB, 0x29, -1, 0
    sound_play_43          0x75
    sound_wait_44          0x75
    actor_set_frame_79     0xB, 0x28, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0x79
    spawn_slot_22          0, L0F64
    spawn_slot_22          1, L0F9C
    spawn_slot_22          2, L0FD4
    actor_place_77         0xC, -1, 0, 0, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xD, -1, 0, 0, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xE, -1, 0, 0, 0
    wait_actor_idle_78     0xE, 0
    op27                   0
    op27                   1
    op27                   2
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_spawn_53         0x69, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x35F
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_place_77         0xA, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x360
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x20, -1, -1, 0x21
    op103                  0x27
    op104                  4
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0A28, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4DE
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0A28:
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4DF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x361
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x362
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x363
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x364
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x365
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x366
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x367
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    spawn_slot_22          3, L100C
    spawn_slot_22          4, L1044
    sound_play_43          0x65
    actor_place_77         0xA, -1, 0, 0, 0
    actor_place_77         0xB, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x368
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x369
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 7, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x59, 0x69, 0
    ret_7
L0F64:
    obj_create_59          0, 0x9E3, 0, 0xC0, 0x78, 0xF, 0, 0x28, 1, 0
    wait_frames_11         0x5A
    exit_0
L0F9C:
    obj_create_59          0, 0x9E3, 0, 0xB0, 0x80, 0xF, 0, 0x14, 1, 0
    wait_frames_11         0x5A
    exit_0
L0FD4:
    obj_create_59          0, 0x9E3, 0, 0xD0, 0x70, 0xF, 0, 0x3C, 1, 0
    wait_frames_11         0x5A
    exit_0
L100C:
    obj_create_59          0, 0x9E1, 0, 0x80, 0x78, 0xE, 0, 0xE, 1, 0
    wait_frames_11         0x5A
    exit_0
L1044:
    obj_create_59          0, 0x9E1, 0, 0xA0, 0x68, 0xE, 0, 0xE, 1, 0
    wait_frames_11         0x5A
    exit_0
L107C:
    set_handler_55         L108C
    run_handler_56
    exit_0
L108C:
    op58
    op83                   0x12, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x32E, 1
    say_93                 0, 0, 0x9F5
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x6BC
    op57
    set_handler_55         0
    ret_7
L110C:
    set_handler_55         L111C
    run_handler_56
    exit_0
L111C:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 2, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3058
    ret_7
L1174:
    set_handler_55         L1184
    run_handler_56
    exit_0
L1184:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2F80
    ret_7
L11DC:
    set_handler_55         L11EC
    run_handler_56
    exit_0
L11EC:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3058
    ret_7
L1244:
    set_handler_55         L1254
    run_handler_56
    exit_0
L1254:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2F80
    ret_7
L12AC:
    set_handler_55         L12B8
    exit_0
L12B8:
    call_6                 L1554
    obj_destroy_51         0
    warp_70                0x58, 0, 0
L12D8:
    set_handler_55         L12E4
    exit_0
L12E4:
    call_6                 L1554
    obj_destroy_51         0
    warp_70                0x5A, 1, 0
L1304:
    op158
    op153                  0, 0
    op176
    op57
L131C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L13BC, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L139C, 0, 0
    op175                  1
    branch5_5              L13A4
L139C:
    op175                  0
L13A4:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L13BC:
    wait_frames_11         0
    jump_1                 L131C
L13CC:
    set_handler_55         L13D8
    exit_0
L13D8:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L141C, 0x77, 1
    goto_10                L142C
L141C:
    op57
    set_handler_55         0
    ret_7
L142C:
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
    spawn_slot_22          0, L4420
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1554
    flag_goto_47           L152C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L152C:
    flag_goto_47           L1554, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1554:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1570:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L15A4:
    set_handler_55         L15B0
    exit_0
L15B0:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1B40, 0x65, 1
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
    flag_goto_47           L1A78, 0x577, 1
    flag_goto_47           L1A78, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1A78:
    flag_goto_47           L1B18, 0x453, 0
    flag_goto_47           L1AB0, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1AB0:
    flag_goto_47           L1AD8, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1AD8:
    flag_goto_47           L1B00, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1B00:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1B18:
    flag_goto_47           L1B40, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1B40:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1B64:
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
    if_var_goto_21         L1C50, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1C50:
    if_var_goto_21         L1C8C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1C8C:
    if_var_goto_21         L1D84, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2DA8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L28B0
L1D84:
    set_handler_55         0
    ret_7
L1D90:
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
    if_var_goto_21         L1E7C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1E7C:
    if_var_goto_21         L204C, 0x5000, -1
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
    spawn_slot_22          0, L2DE8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L201C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1FF4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1FF4:
    flag_goto_47           L201C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L201C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L28B0
L204C:
    set_handler_55         0
    ret_7
L2058:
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
    if_var_goto_21         L2144, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2144:
    if_var_goto_21         L2314, 0x5000, -1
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
    spawn_slot_22          0, L2E28
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L22E4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L22BC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L22BC:
    flag_goto_47           L22E4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L22E4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L28B0
L2314:
    set_handler_55         0
    ret_7
L2320:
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
    if_var_goto_21         L240C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L240C:
    if_var_goto_21         L25DC, 0x5000, -1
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
    spawn_slot_22          0, L2E68
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L25AC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2584, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2584:
    flag_goto_47           L25AC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L25AC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L28B0
L25DC:
    set_handler_55         0
    ret_7
L25E8:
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
    if_var_goto_21         L26D4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L26D4:
    if_var_goto_21         L28A4, 0x5000, -1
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
    spawn_slot_22          0, L2E68
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2874, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L284C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L284C:
    flag_goto_47           L2874, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2874:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L28B0
L28A4:
    set_handler_55         0
    ret_7
L28B0:
    op19                   1, 0
    op97
    if_var_goto_21         L28E8, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L28E8:
    if_var_goto_21         L2910, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2910:
    op153                  0, 0
    if_var_goto_21         L295C, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L295C:
    if_var_goto_21         L29BC, 1, 0
    flag_goto_47           L2994, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2994:
    flag_goto_47           L29BC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L29BC:
    if_var_goto_21         L29E4, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L29E4:
    if_var_goto_21         L2A0C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2A0C:
    if_var_goto_21         L2A34, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2A34:
    if_var_goto_21         L2A5C, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2A5C:
    if_var_goto_21         L2A84, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2A84:
    if_var_goto_21         L2AAC, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2AAC:
    if_var_goto_21         L2AD4, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2AD4:
    if_var_goto_21         L2AFC, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2AFC:
    if_var_goto_21         L2B24, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2B24:
    if_var_goto_21         L2B4C, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2B4C:
    if_var_goto_21         L2B74, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2B74:
    if_var_goto_21         L2B9C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2B9C:
    if_var_goto_21         L2BC4, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2BC4:
    if_var_goto_21         L2BEC, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2BEC:
    if_var_goto_21         L2C14, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2C14:
    if_var_goto_21         L2C3C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2C3C:
    if_var_goto_21         L2C64, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2C64:
    if_var_goto_21         L2C8C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2C8C:
    if_var_goto_21         L2CB4, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2CB4:
    if_var_goto_21         L2CDC, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2CDC:
    if_var_goto_21         L2D04, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2D04:
    if_var_goto_21         L2D2C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2D2C:
    if_var_goto_21         L2D54, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2D54:
    if_var_goto_21         L2D7C, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2D7C:
    if_var_goto_21         L2DA4, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2DA4:
    ret_7
L2DA8:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2DE8:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2E28:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2E68:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2EA8:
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
L2F80:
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
L3058:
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
L3130:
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
L3208:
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
L32E0:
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
L33B8:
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
L3490:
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
L3568:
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
L3640:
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
L3718:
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
L37F0:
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
L38C8:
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
L3A5C:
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
L3BF0:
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
    spawn_slot_22          0, L3CEC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3CEC:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3D28:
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
    spawn_slot_22          0, L3E24
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3E24:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3E60:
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
    spawn_slot_22          0, L40C8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L40C8:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4104:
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
    spawn_slot_22          0, L436C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L436C:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L43A8:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L43E4:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4420:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4470:
    exit_0
.data
; data tables
    .word 0x2100190, 0x6E0110, 0x9000F0, 0xD0006D, 0x6C0070, 0x7800A0, 0xB0006B, 0x6A0080
    .word 0x7000B0, 0xC00069, 0x680078, 0x6800A0, 0x800067, 0x660078, 0x6C0068, 0x880065
    .word 0x64005C, 0xA00110, 0x2A00000, 0x10078, 0x500070, 0x2800002, 0x300F0, 0xB80270
    .word 0x1800004, 0x50100, 0xC80170, 0xFFFF, 0x6002F0, 0x7002D1, 0x6002B0, 0x5002D0
    .word 0x600001, 0x410038, 0x200048, 0x400038, 0x20028, 0xE80280, 0xF00290, 0xF80280
    .word 0xF00270, 0x2700003, 0x28000B0, 0x27000B8, 0x26000C0, 0x400B8, 0xF80180, 0x1000190
    .word 0x1080180, 0x1000170, 0x1700005, 0x18000C0, 0x17000C8, 0x16000D0, 0x600C8, 0xA80100
    .word 0x900130, 0x980140, 0xB00110
    .byte 0xFF, 0xFF
