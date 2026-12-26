; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3C70, 0x3CDE, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x92, 0, 0
    op41                   0x1F
    op69                   L0BC8
    stage_trigger_99       -1, L0DA0
    call_6                 L0170
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0D6C
    goto_10                L0B00
L008C:
    flag_goto_47           L00FC, 0x9DC, 0
    actor_spawn_53         0x1F5, L3C6C, 0x12, 0x276, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L3C6C, 0x13, 0x279, 0, 3, 7, 2, 0, 0, 0
L00FC:
    flag_goto_47           L016C, 0x9DC, 1
    actor_spawn_53         0x1F5, L3C6C, 0x12, 0x276, 1, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L3C6C, 0x13, 0x279, 1, 3, 7, 2, 0, 0, 0
L016C:
    ret_7
L0170:
    op52                   0, L0A50, 1, 0
    op52                   1, L0A7C, 1, 0
    op52                   2, L0AA8, 1, 0
    op52                   3, L0AD4, 1, 0
    op52                   4, L02A0, 3, 0
    op52                   5, L0308, 3, 0
    op52                   6, L0370, 3, 0
    op52                   7, L03D8, 3, 0
    op52                   8, L0440, 3, 0
    op52                   9, L04A8, 3, 0
    op52                   0xA, L0510, 3, 0
    op52                   0xB, L0578, 3, 0
    op52                   0xC, L05E0, 3, 0
    op52                   0xD, L0648, 3, 0
    op52                   0xE, L06B0, 3, 0
    ret_7
L02A0:
    set_handler_55         L02B0
    run_handler_56
    exit_0
L02B0:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L292C
    ret_7
L0308:
    set_handler_55         L0318
    run_handler_56
    exit_0
L0318:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L26A4
    ret_7
L0370:
    set_handler_55         L0380
    run_handler_56
    exit_0
L0380:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L277C
    ret_7
L03D8:
    set_handler_55         L03E8
    run_handler_56
    exit_0
L03E8:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 7, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2854
    ret_7
L0440:
    set_handler_55         L0450
    run_handler_56
    exit_0
L0450:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L277C
    ret_7
L04A8:
    set_handler_55         L04B8
    run_handler_56
    exit_0
L04B8:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 9, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2854
    ret_7
L0510:
    set_handler_55         L0520
    run_handler_56
    exit_0
L0520:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 0xA, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L277C
    ret_7
L0578:
    set_handler_55         L0588
    run_handler_56
    exit_0
L0588:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xB, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2854
    ret_7
L05E0:
    set_handler_55         L05F0
    run_handler_56
    exit_0
L05F0:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L292C
    ret_7
L0648:
    set_handler_55         L0658
    run_handler_56
    exit_0
L0658:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0xD, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L26A4
    ret_7
L06B0:
    flag_goto_47           L06CC, 0x9DC, 0
    set_handler_55         L06D0
    run_handler_56
L06CC:
    exit_0
L06D0:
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
    actor_set_pose_114     0, 1, 1, 0
    op141                  L09A8, 0x39A, 1
    flag_set_45            0x9DC
    actor_set_frame_79     0x13, 2, -1, 0
    sound_play_43          0x6C
    op80                   0x13, 0
    sound_wait_44          0x6C
    actor_set_frame_79     0x13, 1, -1, 0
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
    say_93                 0, 0, 0x76B
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    call_6                 L0D50
    obj_destroy_51         0
    warp_70                0x8E, 0x1FF, 0
    branch5_5              L0A4C
L09A8:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x76A
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L0A4C:
    ret_7
L0A50:
    set_handler_55         L0A5C
    exit_0
L0A5C:
    call_6                 L0D50
    obj_destroy_51         0
    warp_70                0x8B, 1, 0
L0A7C:
    set_handler_55         L0A88
    exit_0
L0A88:
    call_6                 L0D50
    obj_destroy_51         0
    warp_70                0x8C, 3, 0
L0AA8:
    set_handler_55         L0AB4
    exit_0
L0AB4:
    call_6                 L0D50
    obj_destroy_51         0
    warp_70                0x8F, 3, 0
L0AD4:
    set_handler_55         L0AE0
    exit_0
L0AE0:
    call_6                 L0D50
    obj_destroy_51         0
    warp_70                0x8D, 1, 0
L0B00:
    op158
    op153                  0, 0
    op176
    op57
L0B18:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0BB8, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0B98, 0, 0
    op175                  1
    branch5_5              L0BA0
L0B98:
    op175                  0
L0BA0:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0BB8:
    wait_frames_11         0
    jump_1                 L0B18
L0BC8:
    set_handler_55         L0BD4
    exit_0
L0BD4:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0C18, 0x77, 1
    goto_10                L0C28
L0C18:
    op57
    set_handler_55         0
    ret_7
L0C28:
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
    spawn_slot_22          0, L3C1C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0D50
    flag_goto_47           L0D28, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0D28:
    flag_goto_47           L0D50, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0D50:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0D6C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0DA0:
    set_handler_55         L0DAC
    exit_0
L0DAC:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L133C, 0x65, 1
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
    flag_goto_47           L1274, 0x577, 1
    flag_goto_47           L1274, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1274:
    flag_goto_47           L1314, 0x453, 0
    flag_goto_47           L12AC, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L12AC:
    flag_goto_47           L12D4, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L12D4:
    flag_goto_47           L12FC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L12FC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1314:
    flag_goto_47           L133C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L133C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1360:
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
    if_var_goto_21         L144C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L144C:
    if_var_goto_21         L1488, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1488:
    if_var_goto_21         L1580, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L25A4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L20AC
L1580:
    set_handler_55         0
    ret_7
L158C:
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
    if_var_goto_21         L1678, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1678:
    if_var_goto_21         L1848, 0x5000, -1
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
    spawn_slot_22          0, L25E4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1818, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L17F0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L17F0:
    flag_goto_47           L1818, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1818:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L20AC
L1848:
    set_handler_55         0
    ret_7
L1854:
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
    if_var_goto_21         L1940, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1940:
    if_var_goto_21         L1B10, 0x5000, -1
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
    spawn_slot_22          0, L2624
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1AE0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1AB8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1AB8:
    flag_goto_47           L1AE0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1AE0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L20AC
L1B10:
    set_handler_55         0
    ret_7
L1B1C:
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
    if_var_goto_21         L1C08, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1C08:
    if_var_goto_21         L1DD8, 0x5000, -1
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
    spawn_slot_22          0, L2664
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1DA8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1D80, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1D80:
    flag_goto_47           L1DA8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1DA8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L20AC
L1DD8:
    set_handler_55         0
    ret_7
L1DE4:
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
    if_var_goto_21         L1ED0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1ED0:
    if_var_goto_21         L20A0, 0x5000, -1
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
    spawn_slot_22          0, L2664
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2070, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2048, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2048:
    flag_goto_47           L2070, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2070:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L20AC
L20A0:
    set_handler_55         0
    ret_7
L20AC:
    op19                   1, 0
    op97
    if_var_goto_21         L20E4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L20E4:
    if_var_goto_21         L210C, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L210C:
    op153                  0, 0
    if_var_goto_21         L2158, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2158:
    if_var_goto_21         L21B8, 1, 0
    flag_goto_47           L2190, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2190:
    flag_goto_47           L21B8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L21B8:
    if_var_goto_21         L21E0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L21E0:
    if_var_goto_21         L2208, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2208:
    if_var_goto_21         L2230, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2230:
    if_var_goto_21         L2258, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2258:
    if_var_goto_21         L2280, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2280:
    if_var_goto_21         L22A8, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L22A8:
    if_var_goto_21         L22D0, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L22D0:
    if_var_goto_21         L22F8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L22F8:
    if_var_goto_21         L2320, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2320:
    if_var_goto_21         L2348, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2348:
    if_var_goto_21         L2370, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2370:
    if_var_goto_21         L2398, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2398:
    if_var_goto_21         L23C0, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L23C0:
    if_var_goto_21         L23E8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L23E8:
    if_var_goto_21         L2410, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2410:
    if_var_goto_21         L2438, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2438:
    if_var_goto_21         L2460, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2460:
    if_var_goto_21         L2488, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2488:
    if_var_goto_21         L24B0, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L24B0:
    if_var_goto_21         L24D8, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L24D8:
    if_var_goto_21         L2500, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2500:
    if_var_goto_21         L2528, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2528:
    if_var_goto_21         L2550, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2550:
    if_var_goto_21         L2578, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2578:
    if_var_goto_21         L25A0, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L25A0:
    ret_7
L25A4:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L25E4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2624:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2664:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L26A4:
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
L277C:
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
L2854:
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
L292C:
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
L2A04:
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
L2ADC:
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
L2BB4:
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
L2C8C:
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
L2D64:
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
L2E3C:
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
L2F14:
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
L2FEC:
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
L30C4:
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
L3258:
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
L33EC:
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
    spawn_slot_22          0, L34E8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L34E8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3524:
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
    spawn_slot_22          0, L3620
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3620:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L365C:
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
    spawn_slot_22          0, L38C4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L38C4:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3900:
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
    spawn_slot_22          0, L3B68
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3B68:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3BA4:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3BE0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3C1C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3C6C:
    exit_0
.data
; data tables
    .word 0x1E801FF, 0x1FE024C, 0x2400200, 0x21001F5, 0x1F40288, 0x2380210, 0xC0000D, 0xC0118
    .word 0xE000D0, 0xA0000B, 0xA01F8, 0x1C00090, 0x1A00009, 0x80248, 0x2100190, 0x2300007
    .word 0x60140, 0x1080220, 0x1B00005, 0x400B0, 0x7801C0, 0x600003, 0x20120, 0x29002A0
    .word 0x2A00001, 0x140, 0x480170, 0xEFFFF, 0x24001E0, 0x23801F0, 0x2480210, 0x2500200
    .word 0xC0000D, 0xD00110, 0xC00118, 0xB00120, 0xC0118, 0xD800D0, 0xE000E0, 0xE800D0
    .word 0xE000C0, 0xA0000B, 0xB001F0, 0xA001F8, 0x900200, 0xA01F8, 0x1B80090, 0x1C000A0
    .word 0x1C80090, 0x1C00080, 0x1A00009, 0x1B00240, 0x1A00248, 0x1900250, 0x80248, 0x2080190
    .word 0x21001A0, 0x2180190, 0x2100180, 0x2300007, 0x2400138, 0x2300140, 0x2200148, 0x60140
    .word 0x1000220, 0x1080230, 0x1100220, 0x1080210, 0x1B00005, 0x1C000A8, 0x1B000B0, 0x1A000B8
    .word 0x400B0, 0x7001C0, 0x7801D0, 0x8001C0, 0x7801B0, 0x500003, 0x310108, 0x100118
    .word 0x300108, 0x200F8, 0x2A802F0, 0x2B802D1, 0x2A802B0, 0x29802D0, 0x2F00001, 0x2D10128
    .word 0x2B00138, 0x2D00128, 0x118, 0x3001C0, 0x4001A1, 0x300180, 0x2001A0
    .byte 0xFF, 0xFF
