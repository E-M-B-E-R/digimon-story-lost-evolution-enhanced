; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3928, 0x3960, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x7E, 0, 0
    op41                   0x1D
    op69                   L0880
    stage_trigger_99       -1, L0A58
    call_6                 L01B0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0A24
    goto_10                L07B8
L008C:
    flag_goto_47           L00FC, 0x9DB, 0
    actor_spawn_53         0x1F5, L3924, 0x12, 0x277, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L3924, 0x13, 0x279, 4, 3, 7, 2, 0, 0, 0
L00FC:
    flag_goto_47           L016C, 0x9DB, 1
    actor_spawn_53         0x1F5, L3924, 0x12, 0x277, 1, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L3924, 0x13, 0x279, 5, 3, 7, 2, 0, 0, 0
L016C:
    flag_goto_47           L01AC, 0x805, 0
    actor_spawn_53         0x258, L0218, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L01AC:
    ret_7
L01B0:
    op52                   0, L0760, 1, 0
    op52                   1, L078C, 1, 0
    op52                   2, L02F0, 3, 0
    op52                   3, L0358, 3, 0
    op52                   4, L03C0, 3, 0
    ret_7
L0218:
    flag_goto_47           L0248, 0x805, 0
    op115                  L0248, 0, 0xC1, 0
    set_handler_55         L024C
    run_handler_56
L0248:
    exit_0
L024C:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x103, 1
    say_93                 0, 0, 0x7ED
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x805
    op57
    ret_7
L02F0:
    set_handler_55         L0300
    run_handler_56
    exit_0
L0300:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 2, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2A1C
    ret_7
L0358:
    set_handler_55         L0368
    run_handler_56
    exit_0
L0368:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2CA4
    ret_7
L03C0:
    flag_goto_47           L03DC, 0x9DB, 0
    set_handler_55         L03E0
    run_handler_56
L03DC:
    exit_0
L03E0:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    op132                  0, 0, 0x17E, 4, 0, 7, 2
    wait_frames_11         0x1E
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    actor_place_77         0, -1, 0x1FE, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    op141                  L06B8, 0x399, 1
    flag_set_45            0x9DB
    actor_set_frame_79     0x13, 6, -1, 0
    sound_play_43          0x6C
    op80                   0x13, 0
    sound_wait_44          0x6C
    actor_set_frame_79     0x13, 5, -1, 0
    wait_frames_11         0xF
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     0x12, 2, -1, 0
    sound_play_43          0x61
    op80                   0x12, 0
    sound_wait_44          0x61
    actor_set_frame_79     0x12, 1, -1, 0
    wait_frames_11         0x1E
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    say_93                 0, 0, 0x767
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    call_6                 L0A08
    obj_destroy_51         0
    warp_70                0x7A, 0x1FF, 0
    branch5_5              L075C
L06B8:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x766
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L075C:
    ret_7
L0760:
    set_handler_55         L076C
    exit_0
L076C:
    call_6                 L0A08
    obj_destroy_51         0
    warp_70                0x7B, 0, 0
L078C:
    set_handler_55         L0798
    exit_0
L0798:
    call_6                 L0A08
    obj_destroy_51         0
    warp_70                0x79, 0, 0
L07B8:
    op158
    op153                  0, 0
    op176
    op57
L07D0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0870, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0850, 0, 0
    op175                  1
    branch5_5              L0858
L0850:
    op175                  0
L0858:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0870:
    wait_frames_11         0
    jump_1                 L07D0
L0880:
    set_handler_55         L088C
    exit_0
L088C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L08D0, 0x77, 1
    goto_10                L08E0
L08D0:
    op57
    set_handler_55         0
    ret_7
L08E0:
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
    spawn_slot_22          0, L38D4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0A08
    flag_goto_47           L09E0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L09E0:
    flag_goto_47           L0A08, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0A08:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0A24:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0A58:
    set_handler_55         L0A64
    exit_0
L0A64:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L0FF4, 0x65, 1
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
    flag_goto_47           L0F2C, 0x577, 1
    flag_goto_47           L0F2C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L0F2C:
    flag_goto_47           L0FCC, 0x453, 0
    flag_goto_47           L0F64, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L0F64:
    flag_goto_47           L0F8C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0F8C:
    flag_goto_47           L0FB4, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L0FB4:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0FCC:
    flag_goto_47           L0FF4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0FF4:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1018:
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
    if_var_goto_21         L1104, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1104:
    if_var_goto_21         L1140, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1140:
    if_var_goto_21         L1238, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L225C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1D64
L1238:
    set_handler_55         0
    ret_7
L1244:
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
    if_var_goto_21         L1330, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1330:
    if_var_goto_21         L1500, 0x5000, -1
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
    spawn_slot_22          0, L229C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L14D0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L14A8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L14A8:
    flag_goto_47           L14D0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L14D0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1D64
L1500:
    set_handler_55         0
    ret_7
L150C:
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
    if_var_goto_21         L15F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L15F8:
    if_var_goto_21         L17C8, 0x5000, -1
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
    spawn_slot_22          0, L22DC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1798, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1770, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1770:
    flag_goto_47           L1798, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1798:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1D64
L17C8:
    set_handler_55         0
    ret_7
L17D4:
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
    if_var_goto_21         L18C0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L18C0:
    if_var_goto_21         L1A90, 0x5000, -1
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
    spawn_slot_22          0, L231C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1A60, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1A38, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1A38:
    flag_goto_47           L1A60, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1A60:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1D64
L1A90:
    set_handler_55         0
    ret_7
L1A9C:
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
    if_var_goto_21         L1B88, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1B88:
    if_var_goto_21         L1D58, 0x5000, -1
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
    spawn_slot_22          0, L231C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1D28, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1D00, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1D00:
    flag_goto_47           L1D28, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1D28:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1D64
L1D58:
    set_handler_55         0
    ret_7
L1D64:
    op19                   1, 0
    op97
    if_var_goto_21         L1D9C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1D9C:
    if_var_goto_21         L1DC4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1DC4:
    op153                  0, 0
    if_var_goto_21         L1E10, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1E10:
    if_var_goto_21         L1E70, 1, 0
    flag_goto_47           L1E48, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1E48:
    flag_goto_47           L1E70, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1E70:
    if_var_goto_21         L1E98, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L1E98:
    if_var_goto_21         L1EC0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L1EC0:
    if_var_goto_21         L1EE8, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L1EE8:
    if_var_goto_21         L1F10, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L1F10:
    if_var_goto_21         L1F38, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L1F38:
    if_var_goto_21         L1F60, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L1F60:
    if_var_goto_21         L1F88, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L1F88:
    if_var_goto_21         L1FB0, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L1FB0:
    if_var_goto_21         L1FD8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L1FD8:
    if_var_goto_21         L2000, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2000:
    if_var_goto_21         L2028, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2028:
    if_var_goto_21         L2050, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2050:
    if_var_goto_21         L2078, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2078:
    if_var_goto_21         L20A0, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L20A0:
    if_var_goto_21         L20C8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L20C8:
    if_var_goto_21         L20F0, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L20F0:
    if_var_goto_21         L2118, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2118:
    if_var_goto_21         L2140, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2140:
    if_var_goto_21         L2168, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2168:
    if_var_goto_21         L2190, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2190:
    if_var_goto_21         L21B8, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L21B8:
    if_var_goto_21         L21E0, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L21E0:
    if_var_goto_21         L2208, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2208:
    if_var_goto_21         L2230, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2230:
    if_var_goto_21         L2258, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2258:
    ret_7
L225C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L229C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L22DC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L231C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L235C:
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
L2434:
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
L250C:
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
L25E4:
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
L26BC:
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
L2794:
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
L286C:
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
L2944:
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
L2A1C:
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
L2AF4:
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
L2BCC:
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
L2CA4:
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
L2D7C:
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
L2F10:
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
L30A4:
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
    spawn_slot_22          0, L31A0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L31A0:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L31DC:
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
    spawn_slot_22          0, L32D8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L32D8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3314:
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
    spawn_slot_22          0, L357C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L357C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L35B8:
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
    spawn_slot_22          0, L3820
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3820:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L385C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3898:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L38D4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3924:
    exit_0
.data
; data tables
    .word 0x500258, 0x1FF0118, 0xCC0078, 0x6001FE, 0x1F500C0, 0x680090, 0x5001F4, 0xB8
    .word 0x500060, 0x1900001, 0x200F8, 0xB80120, 0x1300003, 0xFFFF0080, 0x500000, 0x310038
    .word 0x100048, 0x300038, 0x10028, 0x11001E0, 0x12001C1, 0x11001A0, 0x10001C0, 0x1200002
    .word 0x13000B0, 0x12000B8, 0x11000C0, 0x300B8, 0x780130, 0x800140, 0x880130, 0x800120
    .word 0x600004, 0x5000D0, 0x7000C8, 0x8000B8, 0xFFFF00C0
