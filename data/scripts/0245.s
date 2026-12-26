; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3838, 0x3870, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xF9, 0, 0
    op41                   0x21
    op69                   L0790
    stage_trigger_99       -1, L0968
    call_6                 L0110
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0934
    goto_10                L06C8
L008C:
    flag_goto_47           L00CC, 0x840, 0
    actor_spawn_53         0x258, L0178, 0x1B, 0x26A, 0, 3, 7, 2, 0, 0, 0
L00CC:
    flag_goto_47           L010C, 0x939, 0
    actor_spawn_53         0x2BD, L3834, 0x12, 0x283, 0, 3, 7, 2, 0, 0, 0
L010C:
    ret_7
L0110:
    op52                   0, L0618, 1, 0
    op52                   1, L0644, 1, 0
    op52                   2, L0670, 1, 0
    op52                   3, L069C, 1, 0
    op52                   0x2BC, L0338, 1, 0
    ret_7
L0178:
    flag_goto_47           L01A8, 0x840, 0
    op115                  L01A8, 0, 7, 0
    set_handler_55         L01AC
    run_handler_56
L01A8:
    exit_0
L01AC:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x13D, -1, -1
    op103                  0x27
    op104                  0x15
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L02A8, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L0280, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0280:
    flag_goto_47           L02A8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L02A8:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x118, 1
    say_93                 0, 0, 0x7ED
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x840
    op57
    ret_7
L0338:
    flag_goto_47           L0354, 0x939, 0
    set_handler_55         L0358
    run_handler_56
L0354:
    exit_0
L0358:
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
    op136                  1, 0
    if_var_goto_21         L05AC, 0x5000, -1
    flag_set_45            0x939
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 1, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x739
    textbox_close_92
    actor_set_frame_79     0x12, 1, -1, 0
    sound_play_43          0x7C
    op80                   0x12, 0
    sound_wait_44          0x7C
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
    warp_70                0xF5, 0x2BC, 0
L05AC:
    if_var_goto_21         L0614, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x738
    textbox_close_92
    actor_place_77         0, -1, 0x2BE, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0614:
    ret_7
L0618:
    set_handler_55         L0624
    exit_0
L0624:
    call_6                 L0918
    obj_destroy_51         0
    warp_70                0xF6, 3, 0
L0644:
    set_handler_55         L0650
    exit_0
L0650:
    call_6                 L0918
    obj_destroy_51         0
    warp_70                0xF6, 2, 0
L0670:
    set_handler_55         L067C
    exit_0
L067C:
    call_6                 L0918
    obj_destroy_51         0
    warp_70                0xF3, 5, 0
L069C:
    set_handler_55         L06A8
    exit_0
L06A8:
    call_6                 L0918
    obj_destroy_51         0
    warp_70                0xF4, 0, 0
L06C8:
    op158
    op153                  0, 0
    op176
    op57
L06E0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0780, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0760, 0, 0
    op175                  1
    branch5_5              L0768
L0760:
    op175                  0
L0768:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0780:
    wait_frames_11         0
    jump_1                 L06E0
L0790:
    set_handler_55         L079C
    exit_0
L079C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L07E0, 0x77, 1
    goto_10                L07F0
L07E0:
    op57
    set_handler_55         0
    ret_7
L07F0:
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
    spawn_slot_22          0, L37E4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0918
    flag_goto_47           L08F0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L08F0:
    flag_goto_47           L0918, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0918:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0934:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0968:
    set_handler_55         L0974
    exit_0
L0974:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L0F04, 0x65, 1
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
    flag_goto_47           L0E3C, 0x577, 1
    flag_goto_47           L0E3C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L0E3C:
    flag_goto_47           L0EDC, 0x453, 0
    flag_goto_47           L0E74, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L0E74:
    flag_goto_47           L0E9C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0E9C:
    flag_goto_47           L0EC4, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L0EC4:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0EDC:
    flag_goto_47           L0F04, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0F04:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L0F28:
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
    if_var_goto_21         L1014, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1014:
    if_var_goto_21         L1050, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1050:
    if_var_goto_21         L1148, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L216C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1C74
L1148:
    set_handler_55         0
    ret_7
L1154:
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
    if_var_goto_21         L1240, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1240:
    if_var_goto_21         L1410, 0x5000, -1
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
    spawn_slot_22          0, L21AC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L13E0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L13B8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L13B8:
    flag_goto_47           L13E0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L13E0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1C74
L1410:
    set_handler_55         0
    ret_7
L141C:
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
    if_var_goto_21         L1508, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1508:
    if_var_goto_21         L16D8, 0x5000, -1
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
    spawn_slot_22          0, L21EC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L16A8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1680, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1680:
    flag_goto_47           L16A8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L16A8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1C74
L16D8:
    set_handler_55         0
    ret_7
L16E4:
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
    if_var_goto_21         L17D0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L17D0:
    if_var_goto_21         L19A0, 0x5000, -1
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
    spawn_slot_22          0, L222C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1970, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1948, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1948:
    flag_goto_47           L1970, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1970:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1C74
L19A0:
    set_handler_55         0
    ret_7
L19AC:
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
    if_var_goto_21         L1A98, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1A98:
    if_var_goto_21         L1C68, 0x5000, -1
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
    spawn_slot_22          0, L222C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1C38, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1C10, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1C10:
    flag_goto_47           L1C38, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1C38:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1C74
L1C68:
    set_handler_55         0
    ret_7
L1C74:
    op19                   1, 0
    op97
    if_var_goto_21         L1CAC, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1CAC:
    if_var_goto_21         L1CD4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1CD4:
    op153                  0, 0
    if_var_goto_21         L1D20, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1D20:
    if_var_goto_21         L1D80, 1, 0
    flag_goto_47           L1D58, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1D58:
    flag_goto_47           L1D80, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1D80:
    if_var_goto_21         L1DA8, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L1DA8:
    if_var_goto_21         L1DD0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L1DD0:
    if_var_goto_21         L1DF8, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L1DF8:
    if_var_goto_21         L1E20, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L1E20:
    if_var_goto_21         L1E48, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L1E48:
    if_var_goto_21         L1E70, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L1E70:
    if_var_goto_21         L1E98, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L1E98:
    if_var_goto_21         L1EC0, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L1EC0:
    if_var_goto_21         L1EE8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L1EE8:
    if_var_goto_21         L1F10, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L1F10:
    if_var_goto_21         L1F38, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L1F38:
    if_var_goto_21         L1F60, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L1F60:
    if_var_goto_21         L1F88, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L1F88:
    if_var_goto_21         L1FB0, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L1FB0:
    if_var_goto_21         L1FD8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L1FD8:
    if_var_goto_21         L2000, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2000:
    if_var_goto_21         L2028, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2028:
    if_var_goto_21         L2050, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2050:
    if_var_goto_21         L2078, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2078:
    if_var_goto_21         L20A0, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L20A0:
    if_var_goto_21         L20C8, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L20C8:
    if_var_goto_21         L20F0, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L20F0:
    if_var_goto_21         L2118, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2118:
    if_var_goto_21         L2140, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2140:
    if_var_goto_21         L2168, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2168:
    ret_7
L216C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L21AC:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L21EC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L222C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L226C:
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
L2344:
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
L241C:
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
L24F4:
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
L25CC:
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
L26A4:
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
L277C:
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
L2854:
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
L292C:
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
L2A04:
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
L2ADC:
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
L2BB4:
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
L2C8C:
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
L2E20:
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
L2FB4:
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
    spawn_slot_22          0, L30B0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L30B0:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L30EC:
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
    spawn_slot_22          0, L31E8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L31E8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3224:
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
    spawn_slot_22          0, L348C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L348C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L34C8:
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
    spawn_slot_22          0, L3730
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3730:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L376C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L37A8:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L37E4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3834:
    exit_0
.data
; data tables
    .word 0x7002BE, 0x2BD0208, 0x1F40098, 0x8002BC, 0x2580200, 0x1400140, 0x880004, 0x1FC
    .word 0xD002A0, 0x2A00001, 0x201FC, 0x26002A0, 0xB00003, 0xFFFF02B8, 0x7002BC, 0x8001F8
    .word 0xA001F0, 0x900200, 0x40208, 0x1F80070, 0x1F00080, 0x20000A0, 0x2080090, 0x2F00000
    .word 0x2D100B8, 0x2B000C8, 0x2D000B8, 0x100A8, 0x1E802F0, 0x1F802D1, 0x1E802B0, 0x1D802D0
    .word 0x2F00002, 0x2D10278, 0x2B00288, 0x2D00278, 0x30268, 0x2D00100, 0x2E000E1, 0x2D000C0
    .word 0x2C000E0
    .byte 0xFF, 0xFF
