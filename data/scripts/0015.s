; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3B40, 0x3B84, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op50                   0, 0x13, 0, 0
    op41                   9
    op69                   L0A98
    flag_goto_47           L006C, 0x489, 0
    flag_goto_47           L006C, 0x44E, 1
    call_6                 L0074
L006C:
    goto_10                L09D0
L0074:
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 0xA, 0x184, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, 0, 0xB, 0x19C, 1, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xB, 0x29, -1, 0
    actor_spawn_53         0x6B, 0, 0xC, 0x19E, 3, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xC, 0x28, -1, 0
    actor_spawn_53         0x6C, 0, 0xD, 0x19B, 1, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xD, 0x29, -1, 0
    actor_spawn_53         0x6E, 0, 0xE, 0x19F, 1, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xE, 0x29, -1, 0
    actor_spawn_53         0x6D, 0, 0xF, 0x1A0, 1, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xF, 0x29, -1, 0
    flag_set_45            0x489
    op58
    camera_set_72          0, 0, 0, 0
    draw_68                1, 0, 5, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    spawn_slot_22          5, L05E4
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     9, 1, 3, 0
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 1
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 3, 0
    say_93                 0xA, 0x184, 2
    textbox_close_92
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 3
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     9, 0
    op83                   9, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 3, 0
    say_93                 0xA, 0x184, 4
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x184, 5
    textbox_close_92
    actor_place_77         0xA, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    op83                   0xA, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_place_77         8, -1, 0x66, 0x1000, 0
    wait_frames_11         0x1E
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op26                   5
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                0x10, 0x64, 0
    ret_7
L05E4:
    op19                   0, 0
    op19                   1, 0
    op12                   0, 4
    if_var_goto_21         L0624, 0, 0
    spawn_slot_22          4, L0858
L0624:
    if_var_goto_21         L066C, 0, 1
    spawn_slot_22          2, L0858
    spawn_slot_22          3, L0858
    wait_frames_11         8
    spawn_slot_22          0, L072C
    spawn_slot_22          1, L072C
L066C:
    if_var_goto_21         L06AC, 0, 2
    spawn_slot_22          0, L0858
    spawn_slot_22          1, L0858
    spawn_slot_22          2, L0858
    spawn_slot_22          3, L0858
L06AC:
    if_var_goto_21         L06E8, 0, 3
    spawn_slot_22          3, L0858
    spawn_slot_22          4, L0858
    wait_frames_11         8
    spawn_slot_22          1, L072C
L06E8:
    spawn_slot_22          7, L082C
    op27                   0
    op27                   1
    op27                   2
    op27                   3
    op27                   4
    op26                   7
    jump_1                 L05E4
L072C:
    op12                   0, 0x40
    op12                   1, 0x20
    op12                   2, 0x1E
    op17                   2, 0x1E
    wait_frames_11         v2
    op17                   0, 0x60
    op17                   1, 0x48
    obj_create_59          1, 0x9D7, 0, v0, 0xC0, 0xF, 0, 0, 0, 0
    sound_play_43          0x5C
    op63                   v0, v1, 0x1B33
    op65
    op18                   1, 0x10
    op63                   v0, v1, 0x800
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
L082C:
    op85                   1, 0xF, 1, 8, 2
    wait_frames_11         0x10
    jump_1                 L082C
L0854:
    exit_0
L0858:
    op12                   0, 0x80
    op17                   0, 0x40
    op12                   1, 0x3C
    op17                   1, 0x5C
    op12                   2, 0x3C
    wait_frames_11         v2
    obj_create_59          1, 0x9D8, 0, v0, 0xC0, 0xE, 0, 0, 0, 0
    sound_play_43          0x5C
    op63                   v0, v1, 0x2333
    op65
    op18                   1, 0x10
    op63                   v0, v1, 0x800
    op29                   1, 2
    if_var_goto_21         L0958, 2, 0
    op12                   3, 3
    op17                   3, v3
    op85                   1, 0xE, 1, 8, v3
    op28                   1, 1
L0958:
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
L09A4:
    op85                   1, 0xE, 1, 8, 2
    wait_frames_11         8
    jump_1                 L09A4
L09CC:
    exit_0
L09D0:
    op158
    op153                  0, 0
    op176
    op57
L09E8:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0A88, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0A68, 0, 0
    op175                  1
    branch5_5              L0A70
L0A68:
    op175                  0
L0A70:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0A88:
    wait_frames_11         0
    jump_1                 L09E8
L0A98:
    set_handler_55         L0AA4
    exit_0
L0AA4:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0AE8, 0x77, 1
    goto_10                L0AF8
L0AE8:
    op57
    set_handler_55         0
    ret_7
L0AF8:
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
    spawn_slot_22          0, L3AEC
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0C20
    flag_goto_47           L0BF8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0BF8:
    flag_goto_47           L0C20, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0C20:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0C3C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0C70:
    set_handler_55         L0C7C
    exit_0
L0C7C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L120C, 0x65, 1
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
    flag_goto_47           L1144, 0x577, 1
    flag_goto_47           L1144, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1144:
    flag_goto_47           L11E4, 0x453, 0
    flag_goto_47           L117C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L117C:
    flag_goto_47           L11A4, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L11A4:
    flag_goto_47           L11CC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L11CC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L11E4:
    flag_goto_47           L120C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L120C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1230:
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
    if_var_goto_21         L131C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L131C:
    if_var_goto_21         L1358, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1358:
    if_var_goto_21         L1450, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2474
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1F7C
L1450:
    set_handler_55         0
    ret_7
L145C:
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
    if_var_goto_21         L1548, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1548:
    if_var_goto_21         L1718, 0x5000, -1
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
    spawn_slot_22          0, L24B4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L16E8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L16C0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L16C0:
    flag_goto_47           L16E8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L16E8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1F7C
L1718:
    set_handler_55         0
    ret_7
L1724:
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
    if_var_goto_21         L1810, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1810:
    if_var_goto_21         L19E0, 0x5000, -1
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
    spawn_slot_22          0, L24F4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L19B0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1988, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1988:
    flag_goto_47           L19B0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L19B0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1F7C
L19E0:
    set_handler_55         0
    ret_7
L19EC:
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
    if_var_goto_21         L1AD8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1AD8:
    if_var_goto_21         L1CA8, 0x5000, -1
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
    spawn_slot_22          0, L2534
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1C78, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1C50, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1C50:
    flag_goto_47           L1C78, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1C78:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1F7C
L1CA8:
    set_handler_55         0
    ret_7
L1CB4:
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
    if_var_goto_21         L1DA0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1DA0:
    if_var_goto_21         L1F70, 0x5000, -1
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
    spawn_slot_22          0, L2534
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1F40, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1F18, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1F18:
    flag_goto_47           L1F40, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1F40:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1F7C
L1F70:
    set_handler_55         0
    ret_7
L1F7C:
    op19                   1, 0
    op97
    if_var_goto_21         L1FB4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1FB4:
    if_var_goto_21         L1FDC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1FDC:
    op153                  0, 0
    if_var_goto_21         L2028, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2028:
    if_var_goto_21         L2088, 1, 0
    flag_goto_47           L2060, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2060:
    flag_goto_47           L2088, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2088:
    if_var_goto_21         L20B0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L20B0:
    if_var_goto_21         L20D8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L20D8:
    if_var_goto_21         L2100, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2100:
    if_var_goto_21         L2128, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2128:
    if_var_goto_21         L2150, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2150:
    if_var_goto_21         L2178, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2178:
    if_var_goto_21         L21A0, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L21A0:
    if_var_goto_21         L21C8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L21C8:
    if_var_goto_21         L21F0, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L21F0:
    if_var_goto_21         L2218, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2218:
    if_var_goto_21         L2240, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2240:
    if_var_goto_21         L2268, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2268:
    if_var_goto_21         L2290, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2290:
    if_var_goto_21         L22B8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L22B8:
    if_var_goto_21         L22E0, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L22E0:
    if_var_goto_21         L2308, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2308:
    if_var_goto_21         L2330, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2330:
    if_var_goto_21         L2358, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2358:
    if_var_goto_21         L2380, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2380:
    if_var_goto_21         L23A8, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L23A8:
    if_var_goto_21         L23D0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L23D0:
    if_var_goto_21         L23F8, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L23F8:
    if_var_goto_21         L2420, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2420:
    if_var_goto_21         L2448, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2448:
    if_var_goto_21         L2470, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2470:
    ret_7
L2474:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L24B4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L24F4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2534:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2574:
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
L264C:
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
L2724:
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
L27FC:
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
L28D4:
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
L29AC:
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
L2A84:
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
L2B5C:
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
L2C34:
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
L2D0C:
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
L2DE4:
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
L2EBC:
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
L2F94:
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
L3128:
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
L32BC:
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
    spawn_slot_22          0, L33B8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L33B8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L33F4:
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
    spawn_slot_22          0, L34F0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L34F0:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L352C:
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
    spawn_slot_22          0, L3794
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3794:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L37D0:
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
    spawn_slot_22          0, L3A38
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3A38:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3A74:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3AB0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3AEC:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3B3C:
    exit_0
.data
; data tables
    .word 0x80069, 0x6E004C, 0x400050, 0x60006D, 0x680048, 0x640038, 0xA8006C, 0x6A006C
    .word 0xB000A8, 0xC0006B, 0x6700A4, 0x340008, 0x500066, 0x650058, 0x700080, 0xF00064
    .word 0xFFFF00A8
    .byte 0xFF, 0xFF
