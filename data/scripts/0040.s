; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x399C, 0x39E0, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x2C, 0, 0
    op41                   0x15
    op69                   L08F4
    stage_trigger_99       -1, L0ACC
    call_6                 L0130
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0A98
    goto_10                L082C
L008C:
    flag_goto_47           L00DC, 0x661, 1
    flag_goto_47           L00DC, 0x663, 0
    actor_spawn_53         0x190, L01E8, 0x12, 0x1C8, 3, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L012C, 0xBAB, 1
    flag_goto_47           L012C, 0xBAC, 0
    actor_spawn_53         0x191, L0424, 0x13, 0x26B, 0, 3, 7, 2, 0, 0, 0
L012C:
    ret_7
L0130:
    op52                   0, L078C, 1, 0
    op52                   1, L0800, 1, 0
    op52                   3, L04B4, 3, 0
    op52                   4, L051C, 3, 0
    op52                   5, L0584, 3, 0
    op52                   6, L05EC, 3, 0
    op52                   7, L0654, 3, 0
    op52                   8, L06BC, 3, 0
    op52                   9, L0724, 3, 0
    ret_7
L01E8:
    flag_goto_47           L0214, 0x661, 1
    flag_goto_47           L0214, 0x662, 0
    set_handler_55         L0234
    run_handler_56
L0214:
    flag_goto_47           L0230, 0x662, 1
    set_handler_55         L03C4
    run_handler_56
L0230:
    exit_0
L0234:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1C8, 0x984
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x37, -1, -1, -1
    op103                  0x27
    op104                  1
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L034C, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L0324, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0324:
    flag_goto_47           L034C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L034C:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1C8, 0x985
    textbox_close_92
    flag_set_45            0x662
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L03C4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1C8, 0x986
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0424:
    set_handler_55         L0434
    run_handler_56
    exit_0
L0434:
    op58
    op83                   0x13, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x351, 1
    say_93                 0, 0, 0xB3B
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0xBAC
    op57
    set_handler_55         0
    ret_7
L04B4:
    set_handler_55         L04C4
    run_handler_56
    exit_0
L04C4:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 2, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2580
    ret_7
L051C:
    set_handler_55         L052C
    run_handler_56
    exit_0
L052C:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L24A8
    ret_7
L0584:
    set_handler_55         L0594
    run_handler_56
    exit_0
L0594:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L23D0
    ret_7
L05EC:
    set_handler_55         L05FC
    run_handler_56
    exit_0
L05FC:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2658
    ret_7
L0654:
    set_handler_55         L0664
    run_handler_56
    exit_0
L0664:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2DF0
    ret_7
L06BC:
    set_handler_55         L06CC
    run_handler_56
    exit_0
L06CC:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 7, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2F84
    ret_7
L0724:
    set_handler_55         L0734
    run_handler_56
    exit_0
L0734:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2DF0
    ret_7
L078C:
    flag_goto_47           L07A4, 0x4BA, 0
    set_handler_55         L07C0
L07A4:
    flag_goto_47           L07BC, 0x4BA, 1
    set_handler_55         L07E0
L07BC:
    exit_0
L07C0:
    call_6                 L0A7C
    obj_destroy_51         0
    warp_70                0x1D, 1, 0
L07E0:
    call_6                 L0A7C
    obj_destroy_51         0
    warp_70                0x1E, 1, 0
L0800:
    set_handler_55         L080C
    exit_0
L080C:
    call_6                 L0A7C
    obj_destroy_51         0
    warp_70                0x27, 0, 0
L082C:
    op158
    op153                  0, 0
    op176
    op57
L0844:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L08E4, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L08C4, 0, 0
    op175                  1
    branch5_5              L08CC
L08C4:
    op175                  0
L08CC:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L08E4:
    wait_frames_11         0
    jump_1                 L0844
L08F4:
    set_handler_55         L0900
    exit_0
L0900:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0944, 0x77, 1
    goto_10                L0954
L0944:
    op57
    set_handler_55         0
    ret_7
L0954:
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
    spawn_slot_22          0, L3948
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0A7C
    flag_goto_47           L0A54, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0A54:
    flag_goto_47           L0A7C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0A7C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0A98:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0ACC:
    set_handler_55         L0AD8
    exit_0
L0AD8:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1068, 0x65, 1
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
    flag_goto_47           L0FA0, 0x577, 1
    flag_goto_47           L0FA0, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L0FA0:
    flag_goto_47           L1040, 0x453, 0
    flag_goto_47           L0FD8, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L0FD8:
    flag_goto_47           L1000, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1000:
    flag_goto_47           L1028, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1028:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1040:
    flag_goto_47           L1068, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1068:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L108C:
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
    if_var_goto_21         L1178, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1178:
    if_var_goto_21         L11B4, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L11B4:
    if_var_goto_21         L12AC, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L22D0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1DD8
L12AC:
    set_handler_55         0
    ret_7
L12B8:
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
    if_var_goto_21         L13A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L13A4:
    if_var_goto_21         L1574, 0x5000, -1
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
    spawn_slot_22          0, L2310
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1544, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L151C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L151C:
    flag_goto_47           L1544, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1544:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1DD8
L1574:
    set_handler_55         0
    ret_7
L1580:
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
    if_var_goto_21         L166C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L166C:
    if_var_goto_21         L183C, 0x5000, -1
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
    spawn_slot_22          0, L2350
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L180C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L17E4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L17E4:
    flag_goto_47           L180C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L180C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1DD8
L183C:
    set_handler_55         0
    ret_7
L1848:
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
    if_var_goto_21         L1934, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1934:
    if_var_goto_21         L1B04, 0x5000, -1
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
    spawn_slot_22          0, L2390
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1AD4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1AAC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1AAC:
    flag_goto_47           L1AD4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1AD4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1DD8
L1B04:
    set_handler_55         0
    ret_7
L1B10:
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
    if_var_goto_21         L1BFC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1BFC:
    if_var_goto_21         L1DCC, 0x5000, -1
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
    spawn_slot_22          0, L2390
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1D9C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1D74, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1D74:
    flag_goto_47           L1D9C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1D9C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1DD8
L1DCC:
    set_handler_55         0
    ret_7
L1DD8:
    op19                   1, 0
    op97
    if_var_goto_21         L1E10, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1E10:
    if_var_goto_21         L1E38, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1E38:
    op153                  0, 0
    if_var_goto_21         L1E84, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1E84:
    if_var_goto_21         L1EE4, 1, 0
    flag_goto_47           L1EBC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1EBC:
    flag_goto_47           L1EE4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1EE4:
    if_var_goto_21         L1F0C, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L1F0C:
    if_var_goto_21         L1F34, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L1F34:
    if_var_goto_21         L1F5C, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L1F5C:
    if_var_goto_21         L1F84, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L1F84:
    if_var_goto_21         L1FAC, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L1FAC:
    if_var_goto_21         L1FD4, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L1FD4:
    if_var_goto_21         L1FFC, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L1FFC:
    if_var_goto_21         L2024, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2024:
    if_var_goto_21         L204C, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L204C:
    if_var_goto_21         L2074, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2074:
    if_var_goto_21         L209C, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L209C:
    if_var_goto_21         L20C4, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L20C4:
    if_var_goto_21         L20EC, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L20EC:
    if_var_goto_21         L2114, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2114:
    if_var_goto_21         L213C, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L213C:
    if_var_goto_21         L2164, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2164:
    if_var_goto_21         L218C, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L218C:
    if_var_goto_21         L21B4, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L21B4:
    if_var_goto_21         L21DC, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L21DC:
    if_var_goto_21         L2204, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2204:
    if_var_goto_21         L222C, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L222C:
    if_var_goto_21         L2254, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2254:
    if_var_goto_21         L227C, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L227C:
    if_var_goto_21         L22A4, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L22A4:
    if_var_goto_21         L22CC, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L22CC:
    ret_7
L22D0:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2310:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2350:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2390:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L23D0:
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
L24A8:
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
L2580:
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
L2658:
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
L2730:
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
L2808:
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
L28E0:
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
L29B8:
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
L2A90:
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
L2B68:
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
L2C40:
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
L2D18:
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
L2DF0:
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
L2F84:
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
L3118:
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
    spawn_slot_22          0, L3214
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3214:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3250:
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
    spawn_slot_22          0, L334C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L334C:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3388:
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
    spawn_slot_22          0, L35F0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L35F0:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L362C:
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
    spawn_slot_22          0, L3894
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3894:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L38D0:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L390C:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3948:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3998:
    exit_0
.data
; data tables
    .word 0x1400191, 0x1900070, 0x800100, 0x2A00000, 0x100A0, 0x1B00060, 0x1700002, 0x30130
    .word 0xF80160, 0x700004, 0x50110, 0xD80080, 0x2200006, 0x700F8, 0x7001F0, 0x1C00008
    .word 0xFFFF00C8, 0x2F00000, 0x2D10088, 0x2B00098, 0x2D00088, 0x10078, 0x1C80050, 0x1D80031
    .word 0x1C80010, 0x1B80030, 0xE00002, 0xB000C0, 0xC000A8, 0xF000A0, 0x300B8, 0x1280170
    .word 0x1300180, 0x1380170, 0x1300160, 0x1600004, 0x17000F0, 0x16000F8, 0x1500100, 0x500F8
    .word 0x1080070, 0x1100080, 0x1180070, 0x1100060, 0x800006, 0x9000D0, 0x8000D8, 0x7000E0
    .word 0x700D8, 0xF00220, 0xF80230, 0x1000220, 0xF80210, 0x1F00008, 0x2000068, 0x1F00070
    .word 0x1E00078, 0x90070, 0xC001C0, 0xC801D0, 0xD001C0, 0xC801B0
    .byte 0xFF, 0xFF
