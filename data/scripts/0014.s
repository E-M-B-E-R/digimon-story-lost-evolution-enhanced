; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3B50, 0x3B8E, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op50                   0, 0x12, 0, 0
    op95                   0x3C
    op41                   9
    op69                   L0AA8
    flag_goto_47           L0064, 0x488, 0
    call_6                 L006C
L0064:
    goto_10                L09E0
L006C:
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, 0, 9, 0x19B, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     9, 0x28, -1, 0
    actor_spawn_53         0x6B, 0, 0xA, 0x19C, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xA, 8, -1, 0
    actor_spawn_53         0x6A, 0, 0xB, 0x19D, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xB, 8, -1, 0
    actor_spawn_53         0x6C, 0, 0xC, 0x19F, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xC, 0x28, -1, 0
    actor_spawn_53         0x6D, 0, 0xD, 0x1A0, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xD, 0x28, -1, 0
    flag_set_45            0x488
    flag_set_45            0x44E
    flag_set_45            0xC0
    op58
    camera_set_72          0, 0, 0, 0
    branch3_33             L0238
    wait_frames_11         5
    branch5_5              L0240
L0238:
    wait_frames_11         0x41
L0240:
    draw_68                1, 0, 5, 0
    screen_fade_86         0, 1, 0xB4
    wait_fade_87           1
    spawn_slot_22          0, L06F0
    op27                   0
    screen_fade_86         0, 0, 0xB4
    wait_fade_87           0
    wait_frames_11         0x1E
    spawn_slot_22          0, L0634
    wait_frames_11         0x1E
    spawn_slot_22          1, L0578
    wait_frames_11         0xF
    spawn_slot_22          2, L07AC
    op27                   -1
    actor_set_frame_79     0xA, 0x28, -1, 0
    actor_set_frame_79     0xB, 0x1E, -1, 0
    op80                   0xB, 0
    wait_frames_11         0x78
    spawn_slot_22          3, L0868
    spawn_slot_22          0, L0634
    spawn_slot_22          4, L0924
    op27                   -1
    actor_set_frame_79     0xA, 0x28, -1, 0
    actor_set_frame_79     0xB, 0x28, -1, 0
    op80                   0xB, 0
    wait_frames_11         0x78
    obj_create_59          1, 0x9D3, 0, 0x70, 0x68, 0xC, 0, 0, 0, 0
    spawn_slot_22          2, L07AC
    wait_frames_11         0xB4
    sound_play_43          0x67
    wait_frames_11         0x28
    sound_play_43          0x66
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_frame_79     0xA, 0x28, -1, 0
    actor_set_frame_79     0xB, 0x28, -1, 0
    op80                   0xB, 0
    op80                   0xA, 0
    wait_frames_11         0x5A
    op100
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         5
    spawn_slot_22          3, L0868
    spawn_slot_22          0, L0634
    spawn_slot_22          4, L0924
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_frames_11         0x1E
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0x1E
    actor_place_77         8, -1, 0x68, 0x2000, 0
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op26                   0
    op26                   3
    op26                   4
    op95                   -1
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                0xF, 0x64, 0
    ret_7
L0578:
    obj_create_59          1, 0x9D7, 0, 0x60, 0xC0, 0xD, 0, 0, 0, 0
    op85                   1, 0xD, 1, 8, 2
    sound_play_43          0x5C
    op63                   0x60, 0x40, 0x24F6
    op65
    op63                   0x60, 0x38, 0x800
    op60                   1, 1
    op61
    wait_frames_11         0x28
    op60                   2, 1
    wait_frames_11         0x1E
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    op61
    exit_0
L0634:
    obj_create_59          1, 0x9D7, 0, 0xA0, 0xC0, 0xD, 0, 0, 0, 0
    op85                   1, 0xD, 1, 8, 2
    sound_play_43          0x5C
    op63                   0xA0, 0x30, 0x24F6
    op65
    op63                   0xA0, 0x28, 0x800
    op60                   1, 1
    op61
    wait_frames_11         0x28
    op60                   2, 1
    wait_frames_11         0x1E
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    op61
    exit_0
L06F0:
    obj_create_59          1, 0x9D7, 0, 0x80, 0xC0, 0xD, 0, 0, 0, 0
    op85                   1, 0xD, 1, 8, 6
    sound_play_43          0x5C
    op63                   0x80, 0x60, 0x24F6
    op65
    op63                   0x80, 0x58, 0x800
    op60                   1, 1
    op61
    wait_frames_11         0x28
    op60                   2, 1
    wait_frames_11         0x1E
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    op61
    exit_0
L07AC:
    obj_create_59          1, 0x9D8, 0, 0xB0, 0xC0, 0xE, 0, 0, 0, 0
    op85                   1, 0xE, 1, 8, 4
    sound_play_43          0x5C
    op63                   0xB0, 0x70, 0x24F6
    op65
    op63                   0xB0, 0x68, 0x800
    op60                   1, 1
    op61
    wait_frames_11         0x28
    op60                   2, 1
    wait_frames_11         0x1E
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    op61
    exit_0
L0868:
    obj_create_59          1, 0x9D8, 0, 0x50, 0xC0, 0xE, 0, 0, 0, 0
    op85                   1, 0xE, 1, 8, 2
    sound_play_43          0x5C
    op63                   0x50, 0x60, 0x24F6
    op65
    op63                   0x50, 0x58, 0x800
    op60                   1, 1
    op61
    wait_frames_11         0x28
    op60                   2, 1
    wait_frames_11         0x1E
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    op61
    exit_0
L0924:
    obj_create_59          1, 0x9D8, 0, 0xA8, 0xC0, 0xE, 0, 0, 0, 0
    op85                   1, 0xE, 1, 8, 6
    sound_play_43          0x5C
    op63                   0xA8, 0x88, 0x24F6
    op65
    op63                   0xA8, 0x80, 0x800
    op60                   1, 1
    op61
    wait_frames_11         0x28
    op60                   2, 1
    wait_frames_11         0x1E
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    op61
    exit_0
L09E0:
    op158
    op153                  0, 0
    op176
    op57
L09F8:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0A98, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0A78, 0, 0
    op175                  1
    branch5_5              L0A80
L0A78:
    op175                  0
L0A80:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0A98:
    wait_frames_11         0
    jump_1                 L09F8
L0AA8:
    set_handler_55         L0AB4
    exit_0
L0AB4:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0AF8, 0x77, 1
    goto_10                L0B08
L0AF8:
    op57
    set_handler_55         0
    ret_7
L0B08:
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
    spawn_slot_22          0, L3AFC
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0C30
    flag_goto_47           L0C08, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0C08:
    flag_goto_47           L0C30, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0C30:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0C4C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0C80:
    set_handler_55         L0C8C
    exit_0
L0C8C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L121C, 0x65, 1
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
    flag_goto_47           L1154, 0x577, 1
    flag_goto_47           L1154, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1154:
    flag_goto_47           L11F4, 0x453, 0
    flag_goto_47           L118C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L118C:
    flag_goto_47           L11B4, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L11B4:
    flag_goto_47           L11DC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L11DC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L11F4:
    flag_goto_47           L121C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L121C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1240:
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
    if_var_goto_21         L132C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L132C:
    if_var_goto_21         L1368, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1368:
    if_var_goto_21         L1460, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2484
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1F8C
L1460:
    set_handler_55         0
    ret_7
L146C:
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
    if_var_goto_21         L1558, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1558:
    if_var_goto_21         L1728, 0x5000, -1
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
    spawn_slot_22          0, L24C4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L16F8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L16D0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L16D0:
    flag_goto_47           L16F8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L16F8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1F8C
L1728:
    set_handler_55         0
    ret_7
L1734:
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
    if_var_goto_21         L1820, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1820:
    if_var_goto_21         L19F0, 0x5000, -1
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
    spawn_slot_22          0, L2504
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L19C0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1998, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1998:
    flag_goto_47           L19C0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L19C0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1F8C
L19F0:
    set_handler_55         0
    ret_7
L19FC:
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
    if_var_goto_21         L1AE8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1AE8:
    if_var_goto_21         L1CB8, 0x5000, -1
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
    spawn_slot_22          0, L2544
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1C88, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1C60, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1C60:
    flag_goto_47           L1C88, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1C88:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1F8C
L1CB8:
    set_handler_55         0
    ret_7
L1CC4:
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
    if_var_goto_21         L1DB0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1DB0:
    if_var_goto_21         L1F80, 0x5000, -1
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
    spawn_slot_22          0, L2544
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1F50, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1F28, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1F28:
    flag_goto_47           L1F50, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1F50:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1F8C
L1F80:
    set_handler_55         0
    ret_7
L1F8C:
    op19                   1, 0
    op97
    if_var_goto_21         L1FC4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1FC4:
    if_var_goto_21         L1FEC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1FEC:
    op153                  0, 0
    if_var_goto_21         L2038, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2038:
    if_var_goto_21         L2098, 1, 0
    flag_goto_47           L2070, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2070:
    flag_goto_47           L2098, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2098:
    if_var_goto_21         L20C0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L20C0:
    if_var_goto_21         L20E8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L20E8:
    if_var_goto_21         L2110, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2110:
    if_var_goto_21         L2138, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2138:
    if_var_goto_21         L2160, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2160:
    if_var_goto_21         L2188, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2188:
    if_var_goto_21         L21B0, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L21B0:
    if_var_goto_21         L21D8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L21D8:
    if_var_goto_21         L2200, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2200:
    if_var_goto_21         L2228, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2228:
    if_var_goto_21         L2250, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2250:
    if_var_goto_21         L2278, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2278:
    if_var_goto_21         L22A0, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L22A0:
    if_var_goto_21         L22C8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L22C8:
    if_var_goto_21         L22F0, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L22F0:
    if_var_goto_21         L2318, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2318:
    if_var_goto_21         L2340, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2340:
    if_var_goto_21         L2368, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2368:
    if_var_goto_21         L2390, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2390:
    if_var_goto_21         L23B8, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L23B8:
    if_var_goto_21         L23E0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L23E0:
    if_var_goto_21         L2408, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2408:
    if_var_goto_21         L2430, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2430:
    if_var_goto_21         L2458, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2458:
    if_var_goto_21         L2480, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2480:
    ret_7
L2484:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L24C4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2504:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2544:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2584:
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
L265C:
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
L2734:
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
L280C:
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
L28E4:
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
L29BC:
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
L2A94:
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
L2B6C:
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
L2C44:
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
L2D1C:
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
L2DF4:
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
L2ECC:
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
L2FA4:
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
L3138:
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
L32CC:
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
    spawn_slot_22          0, L33C8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L33C8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3404:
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
    spawn_slot_22          0, L3500
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3500:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L353C:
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
    spawn_slot_22          0, L37A4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L37A4:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L37E0:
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
    spawn_slot_22          0, L3A48
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3A48:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3A84:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3AC0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3AFC:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3B4C:
    exit_0
.data
; data tables
    .word 0xB8006B, 0x6A0038, 0x4000A8, 0x980069, 0x6C0048, 0x840040, 0x30006D, 0x68008C
    .word 0xBC0008, 0x900065, 0x670078, 0xC000E0, 0xA00066, 0x640080, 0x700080, 0xFFFFFFFF
