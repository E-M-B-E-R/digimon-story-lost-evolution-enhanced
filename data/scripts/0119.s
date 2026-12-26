; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3C1C, 0x3C8A, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x7B, 0, 0
    op41                   0x1D
    op69                   L0B74
    stage_trigger_99       -1, L0D4C
    call_6                 L0180
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0D18
    goto_10                L0AAC
L008C:
    flag_goto_47           L00DC, 0x75B, 1
    flag_goto_47           L00DC, 0x75F, 0
    actor_spawn_53         0x190, L0288, 0x12, 0x1DE, 3, 1, 7, 2, 0, 0, 0
L00DC:
    actor_spawn_53         0x1F5, L3C18, 0x13, 0x270, 0, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L3C18, 0x14, 0x271, 1, 3, 7, 2, 0, 0, 0
    flag_goto_47           L017C, 0x803, 0
    actor_spawn_53         0x258, L0544, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L017C:
    ret_7
L0180:
    op52                   0, L0A28, 1, 0
    op52                   1, L0A54, 1, 0
    op52                   2, L0A80, 1, 0
    op52                   3, L0618, 3, 0
    op52                   4, L0680, 3, 0
    op52                   5, L06E8, 3, 0
    op52                   6, L0750, 3, 0
    op52                   7, L07B8, 3, 0
    op52                   8, L0820, 3, 0
    op52                   9, L0888, 3, 0
    op52                   0xA, L08F0, 3, 0
    op52                   0xB, L0958, 3, 0
    op52                   0xC, L09C0, 3, 0
    ret_7
L0288:
    flag_goto_47           L02B4, 0x75B, 1
    flag_goto_47           L02B4, 0x75C, 0
    set_handler_55         L032C
    run_handler_56
L02B4:
    flag_goto_47           L02E0, 0x75C, 1
    flag_goto_47           L02E0, 0x75D, 0
    set_handler_55         L0394
    run_handler_56
L02E0:
    flag_goto_47           L030C, 0x75D, 1
    flag_goto_47           L030C, 0x75E, 0
    set_handler_55         L03F4
    run_handler_56
L030C:
    flag_goto_47           L0328, 0x75E, 1
    set_handler_55         L04E4
    run_handler_56
L0328:
    exit_0
L032C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1DE, 0xAB5
    textbox_close_92
    flag_set_45            0x75C
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0394:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1DE, 0xAB6
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L03F4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1DE, 0xAB7
    textbox_close_92
    give_item_121          0x340, -1
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x341, 1
    say_93                 0, 0, 0xABA
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1DE, 0xABB
    textbox_close_92
    flag_set_45            0x75E
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L04E4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1DE, 0xABC
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0544:
    flag_goto_47           L0574, 0x803, 0
    op115                  L0574, 0, 0xC1, 0
    set_handler_55         L0578
    run_handler_56
L0574:
    exit_0
L0578:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    op95                   0x20
    actor_set_frame_79     0x1B, 4, -1, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    op122                  0x1F40
    say_93                 0, 0, 0x7F1
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x803
    op57
    ret_7
L0618:
    set_handler_55         L0628
    run_handler_56
    exit_0
L0628:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2D10
    ret_7
L0680:
    set_handler_55         L0690
    run_handler_56
    exit_0
L0690:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2F98
    ret_7
L06E8:
    set_handler_55         L06F8
    run_handler_56
    exit_0
L06F8:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2EC0
    ret_7
L0750:
    set_handler_55         L0760
    run_handler_56
    exit_0
L0760:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2DE8
    ret_7
L07B8:
    set_handler_55         L07C8
    run_handler_56
    exit_0
L07C8:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 7, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2D10
    ret_7
L0820:
    set_handler_55         L0830
    run_handler_56
    exit_0
L0830:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2F98
    ret_7
L0888:
    set_handler_55         L0898
    run_handler_56
    exit_0
L0898:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 9, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2D10
    ret_7
L08F0:
    set_handler_55         L0900
    run_handler_56
    exit_0
L0900:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 0xA, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2F98
    ret_7
L0958:
    set_handler_55         L0968
    run_handler_56
    exit_0
L0968:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xB, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2EC0
    ret_7
L09C0:
    set_handler_55         L09D0
    run_handler_56
    exit_0
L09D0:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2DE8
    ret_7
L0A28:
    set_handler_55         L0A34
    exit_0
L0A34:
    call_6                 L0CFC
    obj_destroy_51         0
    warp_70                0x76, 0, 0
L0A54:
    set_handler_55         L0A60
    exit_0
L0A60:
    call_6                 L0CFC
    obj_destroy_51         0
    warp_70                0x78, 0, 0
L0A80:
    set_handler_55         L0A8C
    exit_0
L0A8C:
    call_6                 L0CFC
    obj_destroy_51         0
    warp_70                0x78, 1, 0
L0AAC:
    op158
    op153                  0, 0
    op176
    op57
L0AC4:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0B64, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0B44, 0, 0
    op175                  1
    branch5_5              L0B4C
L0B44:
    op175                  0
L0B4C:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0B64:
    wait_frames_11         0
    jump_1                 L0AC4
L0B74:
    set_handler_55         L0B80
    exit_0
L0B80:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0BC4, 0x77, 1
    goto_10                L0BD4
L0BC4:
    op57
    set_handler_55         0
    ret_7
L0BD4:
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
    spawn_slot_22          0, L3BC8
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0CFC
    flag_goto_47           L0CD4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0CD4:
    flag_goto_47           L0CFC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0CFC:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0D18:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0D4C:
    set_handler_55         L0D58
    exit_0
L0D58:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L12E8, 0x65, 1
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
    flag_goto_47           L1220, 0x577, 1
    flag_goto_47           L1220, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1220:
    flag_goto_47           L12C0, 0x453, 0
    flag_goto_47           L1258, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1258:
    flag_goto_47           L1280, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1280:
    flag_goto_47           L12A8, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L12A8:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L12C0:
    flag_goto_47           L12E8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L12E8:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L130C:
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
    if_var_goto_21         L13F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L13F8:
    if_var_goto_21         L1434, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1434:
    if_var_goto_21         L152C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2550
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2058
L152C:
    set_handler_55         0
    ret_7
L1538:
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
    if_var_goto_21         L1624, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1624:
    if_var_goto_21         L17F4, 0x5000, -1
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
    spawn_slot_22          0, L2590
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L17C4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L179C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L179C:
    flag_goto_47           L17C4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L17C4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2058
L17F4:
    set_handler_55         0
    ret_7
L1800:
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
    if_var_goto_21         L18EC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L18EC:
    if_var_goto_21         L1ABC, 0x5000, -1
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
    spawn_slot_22          0, L25D0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1A8C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1A64, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1A64:
    flag_goto_47           L1A8C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1A8C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2058
L1ABC:
    set_handler_55         0
    ret_7
L1AC8:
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
    if_var_goto_21         L1BB4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1BB4:
    if_var_goto_21         L1D84, 0x5000, -1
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
    spawn_slot_22          0, L2610
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1D54, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1D2C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1D2C:
    flag_goto_47           L1D54, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1D54:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2058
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
    spawn_slot_22          0, L2610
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
    call_6                 L2058
L204C:
    set_handler_55         0
    ret_7
L2058:
    op19                   1, 0
    op97
    if_var_goto_21         L2090, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2090:
    if_var_goto_21         L20B8, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L20B8:
    op153                  0, 0
    if_var_goto_21         L2104, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2104:
    if_var_goto_21         L2164, 1, 0
    flag_goto_47           L213C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L213C:
    flag_goto_47           L2164, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2164:
    if_var_goto_21         L218C, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L218C:
    if_var_goto_21         L21B4, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L21B4:
    if_var_goto_21         L21DC, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L21DC:
    if_var_goto_21         L2204, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2204:
    if_var_goto_21         L222C, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L222C:
    if_var_goto_21         L2254, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2254:
    if_var_goto_21         L227C, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L227C:
    if_var_goto_21         L22A4, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L22A4:
    if_var_goto_21         L22CC, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L22CC:
    if_var_goto_21         L22F4, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L22F4:
    if_var_goto_21         L231C, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L231C:
    if_var_goto_21         L2344, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2344:
    if_var_goto_21         L236C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L236C:
    if_var_goto_21         L2394, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2394:
    if_var_goto_21         L23BC, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L23BC:
    if_var_goto_21         L23E4, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L23E4:
    if_var_goto_21         L240C, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L240C:
    if_var_goto_21         L2434, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2434:
    if_var_goto_21         L245C, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L245C:
    if_var_goto_21         L2484, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2484:
    if_var_goto_21         L24AC, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L24AC:
    if_var_goto_21         L24D4, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L24D4:
    if_var_goto_21         L24FC, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L24FC:
    if_var_goto_21         L2524, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2524:
    if_var_goto_21         L254C, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L254C:
    ret_7
L2550:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2590:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L25D0:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2610:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2650:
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
L2728:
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
L2800:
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
L28D8:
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
L29B0:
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
L2A88:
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
L2B60:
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
L2C38:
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
L2D10:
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
L2DE8:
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
L2EC0:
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
L2F98:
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
L3070:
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
L3204:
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
L3398:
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
    spawn_slot_22          0, L3494
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3494:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L34D0:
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
    spawn_slot_22          0, L35CC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L35CC:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3608:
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
    spawn_slot_22          0, L3870
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3870:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L38AC:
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
    spawn_slot_22          0, L3B14
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3B14:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3B50:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3B8C:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3BC8:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3C18:
    exit_0
.data
; data tables
    .word 0x900258, 0x1FE00A8, 0x1E00280, 0x25001F5, 0x1F401B8, 0x1D80290, 0x1200190, 0x1C0
    .word 0x19002A0, 0x600001, 0x201B0, 0x2200060, 0x1C00003, 0x40258, 0x22001D0, 0x1B00005
    .word 0x60120, 0xE801A0, 0x1A00007, 0x801A8, 0x17001B0, 0xD00009, 0xA00C0, 0x8800E0
    .word 0xE0000B, 0xC0248, 0x21000D0, 0xFFFF, 0x17802F0, 0x18802D1, 0x17802B0, 0x16802D0
    .word 0x500001, 0x3101C8, 0x1001D8, 0x3001C8, 0x201B8, 0x2380050, 0x2480031, 0x2380010
    .word 0x2280030, 0x1C00003, 0x1D00250, 0x1C00258, 0x1B00260, 0x40258, 0x21801D0, 0x22001E0
    .word 0x22801D0, 0x22001C0, 0x1B00005, 0x1C00118, 0x1B00120, 0x1A00128, 0x60120, 0xE001A0
    .word 0xE801B0, 0xF001A0, 0xE80190, 0x1A00007, 0x1B001A0, 0x1A001A8, 0x19001B0, 0x801A8
    .word 0x16801B0, 0x17001C0, 0x17801B0, 0x17001A0, 0xD00009, 0xE000B8, 0xD000C0, 0xC000C8
    .word 0xA00C0, 0x8000E0, 0x8800F0, 0x9000E0, 0x8800D0, 0xE0000B, 0xF00240, 0xE00248
    .word 0xD00250, 0xC0248, 0x20800D0, 0x21000E0, 0x21800D0, 0x21000C0, 0x290000D, 0x27001E8
    .word 0x28001D8, 0x2A001D0, 0xFFFF01E0
