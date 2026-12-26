; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3A48, 0x3A92, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x62, 0, 0
    op41                   0x1A
    op69                   L09A0
    stage_trigger_99       -1, L0B78
    call_6                 L0150
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0B44
    goto_10                L08D8
L008C:
    flag_goto_47           L00CC, 0x7F7, 0
    actor_spawn_53         0x258, L01E0, 0x1B, 0x26A, 0, 3, 7, 2, 0, 0, 0
L00CC:
    flag_goto_47           L010C, 0x7F8, 0
    actor_spawn_53         0x259, L03A0, 0x1A, 0x269, 3, 3, 7, 2, 0, 0, 0
L010C:
    flag_goto_47           L014C, 0x929, 0
    actor_spawn_53         0x2BD, L3A44, 0x12, 0x287, 0, 3, 7, 2, 0, 0, 0
L014C:
    ret_7
L0150:
    op52                   0, L0828, 1, 0
    op52                   1, L0854, 1, 0
    op52                   2, L0880, 1, 0
    op52                   3, L08AC, 1, 0
    op52                   4, L0758, 3, 0
    op52                   5, L07C0, 3, 0
    op52                   0x2BC, L0478, 1, 0
    ret_7
L01E0:
    flag_goto_47           L0210, 0x7F7, 0
    op115                  L0210, 0, 7, 0
    set_handler_55         L0214
    run_handler_56
L0210:
    exit_0
L0214:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x114, -1, -1
    op103                  0x27
    op104                  0x16
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0310, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L02E8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L02E8:
    flag_goto_47           L0310, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0310:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x112, 1
    say_93                 0, 0, 0x7ED
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7F7
    op57
    ret_7
L03A0:
    flag_goto_47           L03D0, 0x7F8, 0
    op115                  L03D0, 0, 0xC1, 0
    set_handler_55         L03D4
    run_handler_56
L03D0:
    exit_0
L03D4:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1A, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1A, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xE, 3
    say_93                 0, 0, 0x7E8
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7F8
    op57
    ret_7
L0478:
    flag_goto_47           L0494, 0x929, 0
    set_handler_55         L0498
    run_handler_56
L0494:
    exit_0
L0498:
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
    actor_place_77         0, -1, 0x2BC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    op136                  3, 0
    if_var_goto_21         L06EC, 0x5000, -1
    flag_set_45            0x929
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 1, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x745
    textbox_close_92
    actor_set_frame_79     0x12, 1, -1, 0
    sound_play_43          0x7E
    op80                   0x12, 0
    sound_wait_44          0x7E
    wait_frames_11         0xF
    actor_set_frame_79     0, 0, -1, 0
    op95                   0x20
    sound_play_43          0x7F
    sound_wait_44          0x7F
    wait_frames_11         0x14
    op95                   -1
    actor_set_pose_114     0, 1, 1, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, -1, 1, 0, 7, 2
    obj_destroy_51         0
    warp_70                0x5E, 0x2BC, 0
L06EC:
    if_var_goto_21         L0754, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0
    say_93                 0, 0, 0x744
    textbox_close_92
    actor_place_77         0, -1, 0x2BE, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0754:
    ret_7
L0758:
    set_handler_55         L0768
    run_handler_56
    exit_0
L0768:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L262C
    ret_7
L07C0:
    set_handler_55         L07D0
    run_handler_56
    exit_0
L07D0:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2554
    ret_7
L0828:
    set_handler_55         L0834
    exit_0
L0834:
    call_6                 L0B28
    obj_destroy_51         0
    warp_70                0x61, 1, 0
L0854:
    set_handler_55         L0860
    exit_0
L0860:
    call_6                 L0B28
    obj_destroy_51         0
    warp_70                0x5D, 1, 0
L0880:
    set_handler_55         L088C
    exit_0
L088C:
    call_6                 L0B28
    obj_destroy_51         0
    warp_70                0x5D, 0, 0
L08AC:
    set_handler_55         L08B8
    exit_0
L08B8:
    call_6                 L0B28
    obj_destroy_51         0
    warp_70                0x5F, 2, 0
L08D8:
    op158
    op153                  0, 0
    op176
    op57
L08F0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0990, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0970, 0, 0
    op175                  1
    branch5_5              L0978
L0970:
    op175                  0
L0978:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0990:
    wait_frames_11         0
    jump_1                 L08F0
L09A0:
    set_handler_55         L09AC
    exit_0
L09AC:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L09F0, 0x77, 1
    goto_10                L0A00
L09F0:
    op57
    set_handler_55         0
    ret_7
L0A00:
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
    spawn_slot_22          0, L39F4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0B28
    flag_goto_47           L0B00, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0B00:
    flag_goto_47           L0B28, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0B28:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0B44:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0B78:
    set_handler_55         L0B84
    exit_0
L0B84:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1114, 0x65, 1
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
    flag_goto_47           L104C, 0x577, 1
    flag_goto_47           L104C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L104C:
    flag_goto_47           L10EC, 0x453, 0
    flag_goto_47           L1084, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1084:
    flag_goto_47           L10AC, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L10AC:
    flag_goto_47           L10D4, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L10D4:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L10EC:
    flag_goto_47           L1114, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1114:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1138:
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
    if_var_goto_21         L1224, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1224:
    if_var_goto_21         L1260, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1260:
    if_var_goto_21         L1358, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L237C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1E84
L1358:
    set_handler_55         0
    ret_7
L1364:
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
    if_var_goto_21         L1450, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1450:
    if_var_goto_21         L1620, 0x5000, -1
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
    spawn_slot_22          0, L23BC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L15F0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L15C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L15C8:
    flag_goto_47           L15F0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L15F0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1E84
L1620:
    set_handler_55         0
    ret_7
L162C:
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
    if_var_goto_21         L1718, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1718:
    if_var_goto_21         L18E8, 0x5000, -1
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
    spawn_slot_22          0, L23FC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L18B8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1890, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1890:
    flag_goto_47           L18B8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L18B8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1E84
L18E8:
    set_handler_55         0
    ret_7
L18F4:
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
    if_var_goto_21         L19E0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L19E0:
    if_var_goto_21         L1BB0, 0x5000, -1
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
    spawn_slot_22          0, L243C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1B80, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1B58, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1B58:
    flag_goto_47           L1B80, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1B80:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1E84
L1BB0:
    set_handler_55         0
    ret_7
L1BBC:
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
    if_var_goto_21         L1CA8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1CA8:
    if_var_goto_21         L1E78, 0x5000, -1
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
    spawn_slot_22          0, L243C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1E48, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1E20, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1E20:
    flag_goto_47           L1E48, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1E48:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1E84
L1E78:
    set_handler_55         0
    ret_7
L1E84:
    op19                   1, 0
    op97
    if_var_goto_21         L1EBC, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1EBC:
    if_var_goto_21         L1EE4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1EE4:
    op153                  0, 0
    if_var_goto_21         L1F30, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1F30:
    if_var_goto_21         L1F90, 1, 0
    flag_goto_47           L1F68, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1F68:
    flag_goto_47           L1F90, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1F90:
    if_var_goto_21         L1FB8, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L1FB8:
    if_var_goto_21         L1FE0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L1FE0:
    if_var_goto_21         L2008, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2008:
    if_var_goto_21         L2030, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2030:
    if_var_goto_21         L2058, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2058:
    if_var_goto_21         L2080, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2080:
    if_var_goto_21         L20A8, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L20A8:
    if_var_goto_21         L20D0, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L20D0:
    if_var_goto_21         L20F8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L20F8:
    if_var_goto_21         L2120, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2120:
    if_var_goto_21         L2148, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2148:
    if_var_goto_21         L2170, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2170:
    if_var_goto_21         L2198, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2198:
    if_var_goto_21         L21C0, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L21C0:
    if_var_goto_21         L21E8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L21E8:
    if_var_goto_21         L2210, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2210:
    if_var_goto_21         L2238, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2238:
    if_var_goto_21         L2260, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2260:
    if_var_goto_21         L2288, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2288:
    if_var_goto_21         L22B0, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L22B0:
    if_var_goto_21         L22D8, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L22D8:
    if_var_goto_21         L2300, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2300:
    if_var_goto_21         L2328, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2328:
    if_var_goto_21         L2350, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2350:
    if_var_goto_21         L2378, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2378:
    ret_7
L237C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L23BC:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L23FC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L243C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L247C:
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
L2554:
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
L262C:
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
L2704:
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
L27DC:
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
L28B4:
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
L298C:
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
L2A64:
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
L2B3C:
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
L2C14:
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
L2CEC:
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
L2DC4:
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
L2E9C:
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
L3030:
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
L31C4:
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
    spawn_slot_22          0, L32C0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L32C0:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L32FC:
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
    spawn_slot_22          0, L33F8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L33F8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3434:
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
    spawn_slot_22          0, L369C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L369C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L36D8:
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
    spawn_slot_22          0, L3940
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3940:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L397C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L39B8:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L39F4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A44:
    exit_0
.data
; data tables
    .word 0x23002BE, 0x2BD0138, 0x1240258, 0x24002BC, 0x2590130, 0x6000A0, 0x2900258, 0x60108
    .word 0x12C0248, 0x2A00000, 0x100A0, 0x1380170, 0x600002, 0x30110, 0x900060, 0x1000004
    .word 0x500B8, 0x8000F0, 0x2BCFFFF, 0x1280230, 0x1200240, 0x1300260, 0x1380250, 0x2300006
    .word 0x2400128, 0x2600120, 0x2500130, 0x138, 0x8802F0, 0x9802D1, 0x8802B0, 0x7802D0
    .word 0x1600001, 0x1410150, 0x1200160, 0x1400150, 0x20140, 0x1280050, 0x1380031, 0x1280010
    .word 0x1180030, 0x500003, 0x310078, 0x100088, 0x300078, 0x40068, 0xB00100, 0xB80110
    .word 0xC00100, 0xB800F0, 0xF00005, 0x1000078, 0xF00080, 0xE00088, 0xFFFF0080
