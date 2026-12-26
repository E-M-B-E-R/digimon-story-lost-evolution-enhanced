; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x42E8, 0x437A, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xF4, 0, 0
    op41                   0x1E
    op69                   L1240
    stage_trigger_99       -1, L1418
    call_6                 L01A0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L13E4
    goto_10                L1178
L008C:
    flag_goto_47           L00DC, 0x770, 1
    flag_goto_47           L00DC, 0x771, 0
    actor_spawn_53         0x190, L02BC, 0x12, 0x238, 3, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L011C, 0x91F, 0
    actor_spawn_53         0x12C, L42E4, 0x13, 0x26D, 3, 1, 7, 2, 0, 0, 0
L011C:
    flag_goto_47           L015C, 0x83A, 0
    actor_spawn_53         0x258, L0780, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L015C:
    flag_goto_47           L019C, 0x83B, 0
    actor_spawn_53         0x259, L0858, 0x1A, 0x26A, 3, 3, 7, 2, 0, 0, 0
L019C:
    ret_7
L01A0:
    op52                   0, L0E90, 1, 0
    op52                   1, L0EBC, 1, 0
    op52                   2, L0A18, 3, 0
    op52                   3, L0A80, 3, 0
    op52                   4, L0AE8, 3, 0
    op52                   5, L0B50, 3, 0
    op52                   6, L0C88, 3, 0
    op52                   7, L0CF0, 3, 0
    op52                   8, L0BB8, 3, 0
    op52                   9, L0D58, 3, 0
    op52                   0xA, L0DC0, 3, 0
    op52                   0xB, L0E28, 3, 0
    op52                   0xD, L0C20, 3, 0
    op52                   0x320, L0EE8, 1, 0
    ret_7
L02BC:
    flag_goto_47           L02E8, 0x770, 1
    flag_goto_47           L02E8, 0x771, 0
    set_handler_55         L02EC
    run_handler_56
L02E8:
    exit_0
L02EC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x238, 0xACA
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    flag_set_45            0x99D
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, -1, 0x7A, -1
    op103                  0x26
    op104                  5
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0414, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x99D
    flag_goto_47           L03EC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L03EC:
    flag_goto_47           L0414, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0414:
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    op84
    actor_set_pose_114     0x12, 3, 3, 0
    camera_look_at_74      0x12, 0, 0, 0xA000, 0
    wait_camera_73         0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x771
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x238, 0xB82
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L0748
    sound_play_43          0x65
    actor_place_77         0x12, -1, 6, 0, 0
    wait_actor_idle_78     0x12, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x190, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_frame_79     8, 0x2E, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x238, 0xB83
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x12, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xF0, 0x65, 0
    set_handler_55         0
    ret_7
L0748:
    obj_create_59          0, 0x9E1, 0, 0x50, 0xC8, 0xF, 0, 0x78, 3, 0
    wait_frames_11         0x5A
    exit_0
L0780:
    flag_goto_47           L07B0, 0x83A, 0
    op115                  L07B0, 0, 7, 0
    set_handler_55         L07B4
    run_handler_56
L07B0:
    exit_0
L07B4:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x39D, 1
    say_93                 0, 0, 0x7F0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x83A
    op57
    ret_7
L0858:
    flag_goto_47           L0888, 0x83B, 0
    op115                  L0888, 0, 0xC1, 0
    set_handler_55         L088C
    run_handler_56
L0888:
    exit_0
L088C:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1A, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1A, 4, -1, 0
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x13B, 0x139, 0x13A, -1
    op103                  0x27
    op104                  5
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0988, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L0960, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0960:
    flag_goto_47           L0988, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0988:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x54, 1
    say_93                 0, 0, 0x7E9
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x83B
    op57
    ret_7
L0A18:
    set_handler_55         L0A28
    run_handler_56
    exit_0
L0A28:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 2, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2D1C
    ret_7
L0A80:
    set_handler_55         L0A90
    run_handler_56
    exit_0
L0A90:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2FA4
    ret_7
L0AE8:
    set_handler_55         L0AF8
    run_handler_56
    exit_0
L0AF8:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2ECC
    ret_7
L0B50:
    set_handler_55         L0B60
    run_handler_56
    exit_0
L0B60:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2DF4
    ret_7
L0BB8:
    set_handler_55         L0BC8
    run_handler_56
    exit_0
L0BC8:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2FA4
    ret_7
L0C20:
    set_handler_55         L0C30
    run_handler_56
    exit_0
L0C30:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0xE, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2D1C
    ret_7
L0C88:
    set_handler_55         L0C98
    run_handler_56
    exit_0
L0C98:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L38D0
    ret_7
L0CF0:
    set_handler_55         L0D00
    run_handler_56
    exit_0
L0D00:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 7, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L373C
    ret_7
L0D58:
    set_handler_55         L0D68
    run_handler_56
    exit_0
L0D68:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 9, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L38D0
    ret_7
L0DC0:
    set_handler_55         L0DD0
    run_handler_56
    exit_0
L0DD0:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 0xA, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L38D0
    ret_7
L0E28:
    set_handler_55         L0E38
    run_handler_56
    exit_0
L0E38:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 0xB, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L373C
    ret_7
L0E90:
    set_handler_55         L0E9C
    exit_0
L0E9C:
    call_6                 L13C8
    obj_destroy_51         0
    warp_70                0xEF, 0, 0
L0EBC:
    set_handler_55         L0EC8
    exit_0
L0EC8:
    call_6                 L13C8
    obj_destroy_51         0
    warp_70                0xEF, 1, 0
L0EE8:
    set_handler_55         L0EF4
    exit_0
L0EF4:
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
    actor_set_pose_114     0, 1, 3, 0
    op136                  4, 0
    if_var_goto_21         L1104, 0x5000, -1
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 3, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    actor_place_77         0, -1, 0x321, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_frame_79     0, 0x21, -1, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74B
    textbox_close_92
    wait_frames_11         0xF
    spawn_slot_22          0, L421C
    op83                   0, 0
    op27                   0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op83                   0, 0
    obj_destroy_51         0
    warp_70                0xF7, 0, 0
L1104:
    if_var_goto_21         L116C, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74A
    textbox_close_92
    actor_place_77         0, -1, 0x322, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L116C:
    set_handler_55         0
    ret_7
L1178:
    op158
    op153                  0, 0
    op176
    op57
L1190:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1230, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1210, 0, 0
    op175                  1
    branch5_5              L1218
L1210:
    op175                  0
L1218:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1230:
    wait_frames_11         0
    jump_1                 L1190
L1240:
    set_handler_55         L124C
    exit_0
L124C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1290, 0x77, 1
    goto_10                L12A0
L1290:
    op57
    set_handler_55         0
    ret_7
L12A0:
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
    spawn_slot_22          0, L4294
    wait_frames_11         0x5A
    op26                   0
    call_6                 L13C8
    flag_goto_47           L13A0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L13A0:
    flag_goto_47           L13C8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L13C8:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L13E4:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1418:
    set_handler_55         L1424
    exit_0
L1424:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L19B4, 0x65, 1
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
    flag_goto_47           L18EC, 0x577, 1
    flag_goto_47           L18EC, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L18EC:
    flag_goto_47           L198C, 0x453, 0
    flag_goto_47           L1924, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1924:
    flag_goto_47           L194C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L194C:
    flag_goto_47           L1974, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1974:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L198C:
    flag_goto_47           L19B4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L19B4:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L19D8:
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
    if_var_goto_21         L1AC4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1AC4:
    if_var_goto_21         L1B00, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1B00:
    if_var_goto_21         L1BF8, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2C1C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2724
L1BF8:
    set_handler_55         0
    ret_7
L1C04:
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
    if_var_goto_21         L1CF0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1CF0:
    if_var_goto_21         L1EC0, 0x5000, -1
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
    spawn_slot_22          0, L2C5C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1E90, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1E68, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1E68:
    flag_goto_47           L1E90, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1E90:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2724
L1EC0:
    set_handler_55         0
    ret_7
L1ECC:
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
    if_var_goto_21         L1FB8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1FB8:
    if_var_goto_21         L2188, 0x5000, -1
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
    spawn_slot_22          0, L2C9C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2158, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2130, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2130:
    flag_goto_47           L2158, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2158:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2724
L2188:
    set_handler_55         0
    ret_7
L2194:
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
    if_var_goto_21         L2280, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2280:
    if_var_goto_21         L2450, 0x5000, -1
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
    spawn_slot_22          0, L2CDC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2420, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L23F8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L23F8:
    flag_goto_47           L2420, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2420:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2724
L2450:
    set_handler_55         0
    ret_7
L245C:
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
    if_var_goto_21         L2548, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2548:
    if_var_goto_21         L2718, 0x5000, -1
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
    spawn_slot_22          0, L2CDC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L26E8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L26C0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L26C0:
    flag_goto_47           L26E8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L26E8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2724
L2718:
    set_handler_55         0
    ret_7
L2724:
    op19                   1, 0
    op97
    if_var_goto_21         L275C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L275C:
    if_var_goto_21         L2784, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2784:
    op153                  0, 0
    if_var_goto_21         L27D0, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L27D0:
    if_var_goto_21         L2830, 1, 0
    flag_goto_47           L2808, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2808:
    flag_goto_47           L2830, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2830:
    if_var_goto_21         L2858, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2858:
    if_var_goto_21         L2880, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2880:
    if_var_goto_21         L28A8, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L28A8:
    if_var_goto_21         L28D0, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L28D0:
    if_var_goto_21         L28F8, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L28F8:
    if_var_goto_21         L2920, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2920:
    if_var_goto_21         L2948, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2948:
    if_var_goto_21         L2970, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2970:
    if_var_goto_21         L2998, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2998:
    if_var_goto_21         L29C0, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L29C0:
    if_var_goto_21         L29E8, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L29E8:
    if_var_goto_21         L2A10, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2A10:
    if_var_goto_21         L2A38, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2A38:
    if_var_goto_21         L2A60, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2A60:
    if_var_goto_21         L2A88, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2A88:
    if_var_goto_21         L2AB0, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2AB0:
    if_var_goto_21         L2AD8, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2AD8:
    if_var_goto_21         L2B00, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2B00:
    if_var_goto_21         L2B28, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2B28:
    if_var_goto_21         L2B50, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2B50:
    if_var_goto_21         L2B78, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2B78:
    if_var_goto_21         L2BA0, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2BA0:
    if_var_goto_21         L2BC8, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2BC8:
    if_var_goto_21         L2BF0, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2BF0:
    if_var_goto_21         L2C18, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2C18:
    ret_7
L2C1C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2C5C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2C9C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2CDC:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2D1C:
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
L2DF4:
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
L2ECC:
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
L2FA4:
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
L307C:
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
L3154:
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
L322C:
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
L3304:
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
L33DC:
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
L34B4:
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
L358C:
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
L3664:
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
L373C:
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
L38D0:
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
L3A64:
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
    spawn_slot_22          0, L3B60
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3B60:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3B9C:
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
    spawn_slot_22          0, L3C98
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3C98:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3CD4:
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
    spawn_slot_22          0, L3F3C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3F3C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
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
    spawn_slot_22          0, L41E0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L41E0:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L421C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4258:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4294:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L42E4:
    exit_0
.data
; data tables
    .word 0x3000322, 0x3210110, 0x1280330, 0x3180320, 0x259011C, 0x1180170, 0x2C00258, 0x19000D0
    .word 0xC80050, 0x188012C, 0x650174, 0xE00080, 0x700064, 0xD8, 0xF00140, 0x1200001
    .word 0x20180, 0xC00170, 0x1800003, 0x40088, 0x1500130, 0x1200005, 0x60118, 0xC00330
    .word 0x2800007, 0x800A8, 0x12002D0, 0x2600009, 0xA0108, 0xB801E0, 0x1F0000B, 0xC0120
    .word 0x11C0318, 0x300000D, 0xE0110, 0x15802C0, 0x320FFFF, 0x1200301, 0x1100321, 0x1180331
    .word 0x1280311, 0x1300000, 0x11000D8, 0x10000E8, 0x12000E0, 0x100D0, 0x17800F0, 0x17000E0
    .word 0x1600100, 0x1680110, 0x1700002, 0x18000B8, 0x17000C0, 0x16000C8, 0x300C0, 0x800180
    .word 0x880190, 0x900180, 0x880170, 0x1300004, 0x1400148, 0x1300150, 0x1200158, 0x50150
    .word 0x1100120, 0x1180130, 0x1200120, 0x1180110, 0x3300006, 0x34000B8, 0x33000C0, 0x32000C8
    .word 0x700C0, 0xA00280, 0xA80290, 0xB00280, 0xA80270, 0x2D00008, 0x2E00118, 0x2D00120
    .word 0x2C00128, 0x90120, 0x1000260, 0x1080270, 0x1100260, 0x1080250, 0x1E0000A, 0x1F000B0
    .word 0x1E000B8, 0x1D000C0, 0xB00B8, 0x11801F0, 0x1200200, 0x12801F0, 0x12001E0, 0x330000C
    .word 0x3100118, 0x3000128, 0x3200120, 0xD0110, 0x15002C0, 0x15802D0, 0x16002C0, 0x15802B0
    .byte 0xFF, 0xFF
