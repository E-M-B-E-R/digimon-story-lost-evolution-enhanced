; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3A0C, 0x3A4A, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xA7, 0, 0
    op41                   0x19
    op69                   L0964
    stage_trigger_99       -1, L0B3C
    call_6                 L0120
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0B08
    goto_10                L089C
L008C:
    flag_goto_47           L00DC, 0x715, 1
    flag_goto_47           L00DC, 0x718, 0
    actor_spawn_53         0x190, L019C, 0x12, 0x1F0, 7, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L011C, 0x933, 0
    actor_spawn_53         0x2BD, L3A08, 0x13, 0x286, 0, 3, 7, 2, 0, 0, 0
L011C:
    ret_7
L0120:
    op52                   0, L0818, 1, 0
    op52                   1, L0844, 1, 0
    op52                   2, L0870, 1, 0
    op52                   3, L0748, 3, 0
    op52                   4, L07B0, 3, 0
    op52                   0x2BC, L0468, 1, 0
    ret_7
L019C:
    flag_goto_47           L01C8, 0x715, 1
    flag_goto_47           L01C8, 0x716, 0
    set_handler_55         L01E8
    run_handler_56
L01C8:
    flag_goto_47           L01E4, 0x716, 1
    set_handler_55         L0408
    run_handler_56
L01E4:
    exit_0
L01E8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F0, 0xA60
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x4F, -1, 0x50
    op103                  0x26
    op104                  0xA
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0300, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L02D8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L02D8:
    flag_goto_47           L0300, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0300:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F0, 0xA61
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x33A, 1
    say_93                 0, 0, 0xA62
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F0, 0xA63
    textbox_close_92
    flag_set_45            0x716
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0408:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F0, 0xA64
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0468:
    flag_goto_47           L0484, 0x933, 0
    set_handler_55         L0488
    run_handler_56
L0484:
    exit_0
L0488:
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
    actor_set_pose_114     0, 1, 7, 0
    op136                  3, 0
    if_var_goto_21         L06DC, 0x5000, -1
    flag_set_45            0x933
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 7, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x745
    textbox_close_92
    actor_set_frame_79     0x13, 1, -1, 0
    sound_play_43          0x7E
    op80                   0x13, 0
    sound_wait_44          0x7E
    wait_frames_11         0xF
    actor_set_frame_79     0, 0, -1, 0
    op95                   0x20
    sound_play_43          0x7F
    sound_wait_44          0x7F
    wait_frames_11         0x14
    op95                   -1
    actor_set_pose_114     0, 1, 7, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, -1, 7, 0, 7, 2
    obj_destroy_51         0
    warp_70                0xA3, 0x2BC, 0
L06DC:
    if_var_goto_21         L0744, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0
    say_93                 0, 0, 0x744
    textbox_close_92
    actor_place_77         0, -1, 0x2BE, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0744:
    ret_7
L0748:
    set_handler_55         L0758
    run_handler_56
    exit_0
L0758:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L25F0
    ret_7
L07B0:
    set_handler_55         L07C0
    run_handler_56
    exit_0
L07C0:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2518
    ret_7
L0818:
    set_handler_55         L0824
    exit_0
L0824:
    call_6                 L0AEC
    obj_destroy_51         0
    warp_70                0xA5, 1, 0
L0844:
    set_handler_55         L0850
    exit_0
L0850:
    call_6                 L0AEC
    obj_destroy_51         0
    warp_70                0xA2, 0, 0
L0870:
    set_handler_55         L087C
    exit_0
L087C:
    call_6                 L0AEC
    obj_destroy_51         0
    warp_70                0xA4, 2, 0
L089C:
    op158
    op153                  0, 0
    op176
    op57
L08B4:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0954, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0934, 0, 0
    op175                  1
    branch5_5              L093C
L0934:
    op175                  0
L093C:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0954:
    wait_frames_11         0
    jump_1                 L08B4
L0964:
    set_handler_55         L0970
    exit_0
L0970:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L09B4, 0x77, 1
    goto_10                L09C4
L09B4:
    op57
    set_handler_55         0
    ret_7
L09C4:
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
    spawn_slot_22          0, L39B8
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0AEC
    flag_goto_47           L0AC4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0AC4:
    flag_goto_47           L0AEC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0AEC:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0B08:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0B3C:
    set_handler_55         L0B48
    exit_0
L0B48:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L10D8, 0x65, 1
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
    flag_goto_47           L1010, 0x577, 1
    flag_goto_47           L1010, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1010:
    flag_goto_47           L10B0, 0x453, 0
    flag_goto_47           L1048, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1048:
    flag_goto_47           L1070, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1070:
    flag_goto_47           L1098, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1098:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L10B0:
    flag_goto_47           L10D8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L10D8:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L10FC:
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
    if_var_goto_21         L11E8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L11E8:
    if_var_goto_21         L1224, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1224:
    if_var_goto_21         L131C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2340
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1E48
L131C:
    set_handler_55         0
    ret_7
L1328:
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
    if_var_goto_21         L1414, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1414:
    if_var_goto_21         L15E4, 0x5000, -1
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
    spawn_slot_22          0, L2380
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L15B4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L158C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L158C:
    flag_goto_47           L15B4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L15B4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1E48
L15E4:
    set_handler_55         0
    ret_7
L15F0:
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
    if_var_goto_21         L16DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L16DC:
    if_var_goto_21         L18AC, 0x5000, -1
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
    spawn_slot_22          0, L23C0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L187C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1854, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1854:
    flag_goto_47           L187C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L187C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1E48
L18AC:
    set_handler_55         0
    ret_7
L18B8:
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
    if_var_goto_21         L19A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L19A4:
    if_var_goto_21         L1B74, 0x5000, -1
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
    spawn_slot_22          0, L2400
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1B44, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1B1C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1B1C:
    flag_goto_47           L1B44, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1B44:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1E48
L1B74:
    set_handler_55         0
    ret_7
L1B80:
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
    if_var_goto_21         L1C6C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1C6C:
    if_var_goto_21         L1E3C, 0x5000, -1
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
    spawn_slot_22          0, L2400
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1E0C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1DE4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1DE4:
    flag_goto_47           L1E0C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1E0C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1E48
L1E3C:
    set_handler_55         0
    ret_7
L1E48:
    op19                   1, 0
    op97
    if_var_goto_21         L1E80, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1E80:
    if_var_goto_21         L1EA8, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1EA8:
    op153                  0, 0
    if_var_goto_21         L1EF4, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1EF4:
    if_var_goto_21         L1F54, 1, 0
    flag_goto_47           L1F2C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1F2C:
    flag_goto_47           L1F54, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1F54:
    if_var_goto_21         L1F7C, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L1F7C:
    if_var_goto_21         L1FA4, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L1FA4:
    if_var_goto_21         L1FCC, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L1FCC:
    if_var_goto_21         L1FF4, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L1FF4:
    if_var_goto_21         L201C, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L201C:
    if_var_goto_21         L2044, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2044:
    if_var_goto_21         L206C, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L206C:
    if_var_goto_21         L2094, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2094:
    if_var_goto_21         L20BC, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L20BC:
    if_var_goto_21         L20E4, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L20E4:
    if_var_goto_21         L210C, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L210C:
    if_var_goto_21         L2134, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2134:
    if_var_goto_21         L215C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L215C:
    if_var_goto_21         L2184, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2184:
    if_var_goto_21         L21AC, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L21AC:
    if_var_goto_21         L21D4, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L21D4:
    if_var_goto_21         L21FC, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L21FC:
    if_var_goto_21         L2224, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2224:
    if_var_goto_21         L224C, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L224C:
    if_var_goto_21         L2274, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2274:
    if_var_goto_21         L229C, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L229C:
    if_var_goto_21         L22C4, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L22C4:
    if_var_goto_21         L22EC, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L22EC:
    if_var_goto_21         L2314, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2314:
    if_var_goto_21         L233C, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L233C:
    ret_7
L2340:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2380:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L23C0:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2400:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2440:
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
L2518:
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
L25F0:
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
L26C8:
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
L27A0:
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
L2878:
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
L2950:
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
L2A28:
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
L2B00:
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
L2BD8:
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
L2CB0:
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
L2D88:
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
L2E60:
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
L2FF4:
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
L3188:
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
    spawn_slot_22          0, L3284
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3284:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L32C0:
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
    spawn_slot_22          0, L33BC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L33BC:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L33F8:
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
    spawn_slot_22          0, L3660
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3660:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L369C:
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
    spawn_slot_22          0, L3904
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3904:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3940:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L397C:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L39B8:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A08:
    exit_0
.data
; data tables
    .word 0xB002BE, 0x2BD0118, 0x1040088, 0xA002BC, 0x1900110, 0x780210, 0x980005, 0x10C
    .word 0x5000C0, 0x2400001, 0x20130, 0xF80070, 0x2700003, 0x400D0, 0x980260, 0x2BCFFFF
    .word 0x1100080, 0x10000A0, 0x10800B0, 0x1180090, 0x900005, 0x800118, 0xA00110, 0xB00100
    .word 0x108, 0x380110, 0x4800F1, 0x3800D0, 0x2800F0, 0x2300001, 0x2110148, 0x1F00158
    .word 0x2100148, 0x20138, 0xE00060, 0xF00041, 0xE00020, 0xD00040, 0x2700003, 0x28000C8
    .word 0x27000D0, 0x26000D8, 0x400D0, 0x900260, 0x980270, 0xA00260, 0x980250
    .byte 0xFF, 0xFF
