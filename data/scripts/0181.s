; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3BD4, 0x3C24, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xB9, 0, 0
    op41                   0x1B
    op69                   L0B2C
    stage_trigger_99       -1, L0D04
    call_6                 L0200
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0CD0
    goto_10                L0A64
L008C:
    flag_goto_47           L00DC, 0x73D, 1
    flag_goto_47           L00DC, 0x742, 0
    actor_spawn_53         0x190, L02A4, 0x12, 0x1FB, 5, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L014C, 0x9D7, 0
    actor_spawn_53         0x1F5, L3BD0, 0x13, 0x273, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L3BD0, 0x14, 0x275, 4, 3, 7, 2, 0, 0, 0
L014C:
    flag_goto_47           L01BC, 0x9D7, 1
    actor_spawn_53         0x1F5, L3BD0, 0x13, 0x273, 1, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L3BD0, 0x14, 0x275, 5, 3, 7, 2, 0, 0, 0
L01BC:
    flag_goto_47           L01FC, 0x821, 0
    actor_spawn_53         0x258, L03C8, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L01FC:
    ret_7
L0200:
    op52                   0, L09E0, 1, 0
    op52                   1, L0A0C, 1, 0
    op52                   2, L0A38, 1, 0
    op52                   3, L04A0, 3, 0
    op52                   4, L0508, 3, 0
    op52                   5, L0570, 3, 0
    op52                   6, L05D8, 3, 0
    op52                   7, L0640, 3, 0
    ret_7
L02A4:
    flag_goto_47           L02D0, 0x73D, 1
    flag_goto_47           L02D0, 0x740, 0
    set_handler_55         L0300
    run_handler_56
L02D0:
    flag_goto_47           L02FC, 0x740, 1
    flag_goto_47           L02FC, 0x742, 0
    set_handler_55         L0368
    run_handler_56
L02FC:
    exit_0
L0300:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1FB, 0xA91
    textbox_close_92
    flag_set_45            0x740
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0368:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1FB, 0xA92
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L03C8:
    flag_goto_47           L03F8, 0x821, 0
    op115                  L03F8, 0, 0xC1, 0
    set_handler_55         L03FC
    run_handler_56
L03F8:
    exit_0
L03FC:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x67, 1
    say_93                 0, 0, 0x7E9
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x821
    op57
    ret_7
L04A0:
    set_handler_55         L04B0
    run_handler_56
    exit_0
L04B0:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L27B8
    ret_7
L0508:
    set_handler_55         L0518
    run_handler_56
    exit_0
L0518:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L26E0
    ret_7
L0570:
    set_handler_55         L0580
    run_handler_56
    exit_0
L0580:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L27B8
    ret_7
L05D8:
    set_handler_55         L05E8
    run_handler_56
    exit_0
L05E8:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L26E0
    ret_7
L0640:
    flag_goto_47           L065C, 0x9D7, 0
    set_handler_55         L0660
    run_handler_56
L065C:
    exit_0
L0660:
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
    op141                  L0938, 0x3A1, 1
    flag_set_45            0x9D7
    actor_set_frame_79     0x14, 6, -1, 0
    sound_play_43          0x6C
    op80                   0x14, 0
    sound_wait_44          0x6C
    actor_set_frame_79     0x14, 5, -1, 0
    wait_frames_11         0xF
    camera_look_at_74      0x13, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     0x13, 2, -1, 0
    sound_play_43          0x61
    op80                   0x13, 0
    sound_wait_44          0x61
    actor_set_frame_79     0x13, 1, -1, 0
    wait_frames_11         0x1E
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    say_93                 0, 0, 0x761
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    call_6                 L0CB4
    obj_destroy_51         0
    warp_70                0xB5, 0x1FF, 0
    branch5_5              L09DC
L0938:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x760
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L09DC:
    ret_7
L09E0:
    set_handler_55         L09EC
    exit_0
L09EC:
    call_6                 L0CB4
    obj_destroy_51         0
    warp_70                0xBB, 1, 0
L0A0C:
    set_handler_55         L0A18
    exit_0
L0A18:
    call_6                 L0CB4
    obj_destroy_51         0
    warp_70                0xB4, 1, 0
L0A38:
    set_handler_55         L0A44
    exit_0
L0A44:
    call_6                 L0CB4
    obj_destroy_51         0
    warp_70                0xB4, 0, 0
L0A64:
    op158
    op153                  0, 0
    op176
    op57
L0A7C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0B1C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0AFC, 0, 0
    op175                  1
    branch5_5              L0B04
L0AFC:
    op175                  0
L0B04:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0B1C:
    wait_frames_11         0
    jump_1                 L0A7C
L0B2C:
    set_handler_55         L0B38
    exit_0
L0B38:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0B7C, 0x77, 1
    goto_10                L0B8C
L0B7C:
    op57
    set_handler_55         0
    ret_7
L0B8C:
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
    spawn_slot_22          0, L3B80
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0CB4
    flag_goto_47           L0C8C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0C8C:
    flag_goto_47           L0CB4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0CB4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0CD0:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0D04:
    set_handler_55         L0D10
    exit_0
L0D10:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L12A0, 0x65, 1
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
    flag_goto_47           L11D8, 0x577, 1
    flag_goto_47           L11D8, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L11D8:
    flag_goto_47           L1278, 0x453, 0
    flag_goto_47           L1210, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1210:
    flag_goto_47           L1238, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1238:
    flag_goto_47           L1260, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1260:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1278:
    flag_goto_47           L12A0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L12A0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L12C4:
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
    if_var_goto_21         L13B0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L13B0:
    if_var_goto_21         L13EC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L13EC:
    if_var_goto_21         L14E4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2508
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2010
L14E4:
    set_handler_55         0
    ret_7
L14F0:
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
    if_var_goto_21         L15DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L15DC:
    if_var_goto_21         L17AC, 0x5000, -1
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
    spawn_slot_22          0, L2548
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L177C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1754, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1754:
    flag_goto_47           L177C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L177C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2010
L17AC:
    set_handler_55         0
    ret_7
L17B8:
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
    if_var_goto_21         L18A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L18A4:
    if_var_goto_21         L1A74, 0x5000, -1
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
    spawn_slot_22          0, L2588
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1A44, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1A1C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1A1C:
    flag_goto_47           L1A44, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1A44:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2010
L1A74:
    set_handler_55         0
    ret_7
L1A80:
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
    if_var_goto_21         L1B6C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1B6C:
    if_var_goto_21         L1D3C, 0x5000, -1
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
    spawn_slot_22          0, L25C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1D0C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1CE4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1CE4:
    flag_goto_47           L1D0C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1D0C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2010
L1D3C:
    set_handler_55         0
    ret_7
L1D48:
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
    if_var_goto_21         L1E34, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1E34:
    if_var_goto_21         L2004, 0x5000, -1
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
    spawn_slot_22          0, L25C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1FD4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1FAC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1FAC:
    flag_goto_47           L1FD4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1FD4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2010
L2004:
    set_handler_55         0
    ret_7
L2010:
    op19                   1, 0
    op97
    if_var_goto_21         L2048, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2048:
    if_var_goto_21         L2070, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2070:
    op153                  0, 0
    if_var_goto_21         L20BC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L20BC:
    if_var_goto_21         L211C, 1, 0
    flag_goto_47           L20F4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L20F4:
    flag_goto_47           L211C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L211C:
    if_var_goto_21         L2144, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2144:
    if_var_goto_21         L216C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L216C:
    if_var_goto_21         L2194, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2194:
    if_var_goto_21         L21BC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L21BC:
    if_var_goto_21         L21E4, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L21E4:
    if_var_goto_21         L220C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L220C:
    if_var_goto_21         L2234, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2234:
    if_var_goto_21         L225C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L225C:
    if_var_goto_21         L2284, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2284:
    if_var_goto_21         L22AC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L22AC:
    if_var_goto_21         L22D4, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L22D4:
    if_var_goto_21         L22FC, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L22FC:
    if_var_goto_21         L2324, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2324:
    if_var_goto_21         L234C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L234C:
    if_var_goto_21         L2374, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2374:
    if_var_goto_21         L239C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L239C:
    if_var_goto_21         L23C4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L23C4:
    if_var_goto_21         L23EC, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L23EC:
    if_var_goto_21         L2414, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2414:
    if_var_goto_21         L243C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L243C:
    if_var_goto_21         L2464, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2464:
    if_var_goto_21         L248C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L248C:
    if_var_goto_21         L24B4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L24B4:
    if_var_goto_21         L24DC, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L24DC:
    if_var_goto_21         L2504, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2504:
    ret_7
L2508:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2548:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2588:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L25C8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2608:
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
L26E0:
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
L27B8:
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
L2890:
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
L2968:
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
L2A40:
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
L2B18:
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
L2BF0:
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
L2CC8:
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
L2DA0:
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
L2E78:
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
L2F50:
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
L3028:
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
L31BC:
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
L3350:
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
    spawn_slot_22          0, L344C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L344C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3488:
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
    spawn_slot_22          0, L3584
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3584:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L35C0:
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
    spawn_slot_22          0, L3828
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3828:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3864:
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
    spawn_slot_22          0, L3ACC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3ACC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3B08:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3B44:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3B80:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3BD0:
    exit_0
.data
; data tables
    .word 0x500258, 0x1FF0058, 0x8C01F8, 0x1E001FE, 0x1F50080, 0x980150, 0x1D001F4, 0x1900078
    .word 0x12802B0, 0xD00000, 0x10048, 0x1380170, 0x600002, 0x30110, 0xC402A8, 0x2980004
    .word 0x5008C, 0xE000F0, 0xE00006, 0xFFFF00A8, 0x1200000, 0x1010030, 0xE00040, 0x1000030
    .word 0x10020, 0x1500160, 0x1600141, 0x1500120, 0x1400140, 0x500002, 0x310128, 0x100138
    .word 0x300128, 0x30118, 0xBC02A8, 0xC402B8, 0xCC02A8, 0xC40298, 0x2980004, 0x2A80084
    .word 0x298008C, 0x2880094, 0x5008C, 0xD800F0, 0xE00100, 0xE800F0, 0xE000E0, 0xE00006
    .word 0xF000A0, 0xE000A8, 0xD000B0, 0x700A8, 0x800200, 0x9001E0, 0x8801D0, 0x7801F0
    .byte 0xFF, 0xFF
