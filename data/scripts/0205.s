; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x382C, 0x3852, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xD1, 0, 0
    op41                   0x1F
    op69                   L0784
    stage_trigger_99       -1, L095C
    call_6                 L0170
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0928
    goto_10                L06BC
L008C:
    flag_goto_47           L00EC, 0x720, 1
    flag_goto_47           L00EC, 0x721, 1
    flag_goto_47           L00EC, 0x723, 0
    actor_spawn_53         0x190, L01B0, 0x12, 0x1F1, 1, 1, 7, 2, 0, 0, 0
L00EC:
    flag_goto_47           L012C, 0x827, 0
    actor_spawn_53         0x258, L048C, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L012C:
    flag_goto_47           L016C, 0x828, 0
    actor_spawn_53         0x259, L0560, 0x1A, 0x269, 3, 3, 7, 2, 0, 0, 0
L016C:
    ret_7
L0170:
    op52                   0, L0638, 1, 0
    op52                   1, L0664, 1, 0
    op52                   2, L0690, 1, 0
    ret_7
L01B0:
    flag_goto_47           L01EC, 0x720, 1
    flag_goto_47           L01EC, 0x721, 1
    flag_goto_47           L01EC, 0x722, 0
    set_handler_55         L020C
    run_handler_56
L01EC:
    flag_goto_47           L0208, 0x722, 1
    set_handler_55         L042C
    run_handler_56
L0208:
    exit_0
L020C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F1, 0xA6D
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x51, -1, -1
    op103                  0x26
    op104                  0xF
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0324, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L02FC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L02FC:
    flag_goto_47           L0324, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0324:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F1, 0xA6E
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x33D, 1
    say_93                 0, 0, 0xA6F
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F1, 0xA70
    textbox_close_92
    flag_set_45            0x722
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L042C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F1, 0xA71
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L048C:
    flag_goto_47           L04BC, 0x827, 0
    op115                  L04BC, 0, 0xC1, 0
    set_handler_55         L04C0
    run_handler_56
L04BC:
    exit_0
L04C0:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    op122                  0x7D0
    say_93                 0, 0, 0x7F1
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x827
    op57
    ret_7
L0560:
    flag_goto_47           L0590, 0x828, 0
    op115                  L0590, 0, 0xC1, 0
    set_handler_55         L0594
    run_handler_56
L0590:
    exit_0
L0594:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1A, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1A, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x55, 1
    say_93                 0, 0, 0x7E9
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x828
    op57
    ret_7
L0638:
    set_handler_55         L0644
    exit_0
L0644:
    call_6                 L090C
    obj_destroy_51         0
    warp_70                0xCE, 1, 0
L0664:
    set_handler_55         L0670
    exit_0
L0670:
    call_6                 L090C
    obj_destroy_51         0
    warp_70                0xCC, 1, 0
L0690:
    set_handler_55         L069C
    exit_0
L069C:
    call_6                 L090C
    obj_destroy_51         0
    warp_70                0xCC, 0, 0
L06BC:
    op158
    op153                  0, 0
    op176
    op57
L06D4:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0774, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0754, 0, 0
    op175                  1
    branch5_5              L075C
L0754:
    op175                  0
L075C:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0774:
    wait_frames_11         0
    jump_1                 L06D4
L0784:
    set_handler_55         L0790
    exit_0
L0790:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L07D4, 0x77, 1
    goto_10                L07E4
L07D4:
    op57
    set_handler_55         0
    ret_7
L07E4:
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
    spawn_slot_22          0, L37D8
    wait_frames_11         0x5A
    op26                   0
    call_6                 L090C
    flag_goto_47           L08E4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L08E4:
    flag_goto_47           L090C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L090C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0928:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L095C:
    set_handler_55         L0968
    exit_0
L0968:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L0EF8, 0x65, 1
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
    flag_goto_47           L0E30, 0x577, 1
    flag_goto_47           L0E30, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L0E30:
    flag_goto_47           L0ED0, 0x453, 0
    flag_goto_47           L0E68, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L0E68:
    flag_goto_47           L0E90, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0E90:
    flag_goto_47           L0EB8, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L0EB8:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0ED0:
    flag_goto_47           L0EF8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0EF8:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L0F1C:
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
    if_var_goto_21         L1008, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1008:
    if_var_goto_21         L1044, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1044:
    if_var_goto_21         L113C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2160
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1C68
L113C:
    set_handler_55         0
    ret_7
L1148:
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
    if_var_goto_21         L1234, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1234:
    if_var_goto_21         L1404, 0x5000, -1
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
    spawn_slot_22          0, L21A0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L13D4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L13AC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L13AC:
    flag_goto_47           L13D4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L13D4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1C68
L1404:
    set_handler_55         0
    ret_7
L1410:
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
    if_var_goto_21         L14FC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L14FC:
    if_var_goto_21         L16CC, 0x5000, -1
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
    spawn_slot_22          0, L21E0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L169C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1674, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1674:
    flag_goto_47           L169C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L169C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1C68
L16CC:
    set_handler_55         0
    ret_7
L16D8:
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
    if_var_goto_21         L17C4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L17C4:
    if_var_goto_21         L1994, 0x5000, -1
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
    spawn_slot_22          0, L2220
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1964, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L193C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L193C:
    flag_goto_47           L1964, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1964:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1C68
L1994:
    set_handler_55         0
    ret_7
L19A0:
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
    if_var_goto_21         L1A8C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1A8C:
    if_var_goto_21         L1C5C, 0x5000, -1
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
    spawn_slot_22          0, L2220
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1C2C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1C04, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1C04:
    flag_goto_47           L1C2C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1C2C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1C68
L1C5C:
    set_handler_55         0
    ret_7
L1C68:
    op19                   1, 0
    op97
    if_var_goto_21         L1CA0, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1CA0:
    if_var_goto_21         L1CC8, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1CC8:
    op153                  0, 0
    if_var_goto_21         L1D14, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1D14:
    if_var_goto_21         L1D74, 1, 0
    flag_goto_47           L1D4C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1D4C:
    flag_goto_47           L1D74, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1D74:
    if_var_goto_21         L1D9C, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L1D9C:
    if_var_goto_21         L1DC4, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L1DC4:
    if_var_goto_21         L1DEC, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L1DEC:
    if_var_goto_21         L1E14, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L1E14:
    if_var_goto_21         L1E3C, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L1E3C:
    if_var_goto_21         L1E64, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L1E64:
    if_var_goto_21         L1E8C, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L1E8C:
    if_var_goto_21         L1EB4, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L1EB4:
    if_var_goto_21         L1EDC, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L1EDC:
    if_var_goto_21         L1F04, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L1F04:
    if_var_goto_21         L1F2C, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L1F2C:
    if_var_goto_21         L1F54, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L1F54:
    if_var_goto_21         L1F7C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L1F7C:
    if_var_goto_21         L1FA4, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L1FA4:
    if_var_goto_21         L1FCC, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L1FCC:
    if_var_goto_21         L1FF4, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L1FF4:
    if_var_goto_21         L201C, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L201C:
    if_var_goto_21         L2044, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2044:
    if_var_goto_21         L206C, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L206C:
    if_var_goto_21         L2094, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2094:
    if_var_goto_21         L20BC, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L20BC:
    if_var_goto_21         L20E4, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L20E4:
    if_var_goto_21         L210C, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L210C:
    if_var_goto_21         L2134, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2134:
    if_var_goto_21         L215C, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L215C:
    ret_7
L2160:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L21A0:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L21E0:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2220:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2260:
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
L2338:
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
L2410:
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
L24E8:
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
L25C0:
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
L2698:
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
L2770:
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
L2848:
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
L2920:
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
L29F8:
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
L2AD0:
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
L2BA8:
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
L2C80:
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
L2E14:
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
L2FA8:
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
    spawn_slot_22          0, L30A4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L30A4:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L30E0:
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
    spawn_slot_22          0, L31DC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L31DC:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3218:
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
    spawn_slot_22          0, L3480
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3480:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L34BC:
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
    spawn_slot_22          0, L3724
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3724:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3760:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L379C:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L37D8:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3828:
    exit_0
.data
; data tables
    .word 0x2900190, 0x2590118, 0x880070, 0x1200258, 0xF0, 0x7801B0, 0x1600001, 0x20140
    .word 0x14000A0, 0xFFFF, 0x6001A0, 0x700180, 0x680170, 0x580190, 0x1200001, 0x1300150
    .word 0x1500148, 0x1400158, 0x20160, 0x1500060, 0x1480070, 0x1580090, 0x1600080
    .byte 0xFF, 0xFF
