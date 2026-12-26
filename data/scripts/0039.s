; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3E54, 0x3E8C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x2B, 0, 0
    op41                   0x15
    op69                   L0DAC
    stage_trigger_99       -1, L0F84
    call_6                 L0200
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0F50
    goto_10                L0CE4
L008C:
    flag_goto_47           L00DC, 0x66B, 1
    flag_goto_47           L00DC, 0x66D, 0
    actor_spawn_53         0x191, L0268, 0x13, 0x1CA, 5, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L012C, 0x625, 1
    flag_goto_47           L012C, 0x627, 0
    actor_spawn_53         0x190, L0530, 0x12, 0x1BD, 5, 1, 7, 2, 0, 0, 0
L012C:
    flag_goto_47           L017C, 0x69D, 1
    flag_goto_47           L017C, 0x69F, 0
    actor_spawn_53         0x191, L0780, 0x13, 0x1DA, 5, 1, 7, 2, 0, 0, 0
L017C:
    flag_goto_47           L01BC, 0x7D9, 0
    actor_spawn_53         0x258, L09E0, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L01BC:
    flag_goto_47           L01FC, 0x7DA, 0
    actor_spawn_53         0x259, L0AB8, 0x1A, 0x269, 0, 3, 7, 2, 0, 0, 0
L01FC:
    ret_7
L0200:
    op52                   0, L0C60, 1, 0
    op52                   1, L0C8C, 1, 0
    op52                   2, L0CB8, 1, 0
    op52                   3, L0B90, 3, 0
    op52                   4, L0BF8, 3, 0
    ret_7
L0268:
    flag_goto_47           L0294, 0x66B, 1
    flag_goto_47           L0294, 0x66C, 0
    set_handler_55         L02C4
    run_handler_56
L0294:
    flag_goto_47           L02C0, 0x66C, 1
    flag_goto_47           L02C0, 0x66D, 0
    set_handler_55         L04D0
    run_handler_56
L02C0:
    exit_0
L02C4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1CA, 0x98C
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x38, -1, -1
    op103                  0x26
    op104                  1
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L03DC, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L03B4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L03B4:
    flag_goto_47           L03DC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L03DC:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1CA, 0x98D
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x321, 1
    say_93                 0, 0, 0x98E
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1CA, 0x98F
    textbox_close_92
    flag_set_45            0x66C
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L04D0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1CA, 0x990
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0530:
    flag_goto_47           L055C, 0x625, 1
    flag_goto_47           L055C, 0x626, 0
    set_handler_55         L057C
    run_handler_56
L055C:
    flag_goto_47           L0578, 0x626, 1
    set_handler_55         L0720
    run_handler_56
L0578:
    exit_0
L057C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1BD, 0x94D
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, -1, 0x31, -1
    op103                  0x26
    op104                  1
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0694, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L066C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L066C:
    flag_goto_47           L0694, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0694:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1BD, 0x94E
    textbox_close_92
    flag_set_45            0x626
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0720:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1BD, 0x94F
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0780:
    flag_goto_47           L07AC, 0x69D, 1
    flag_goto_47           L07AC, 0x69E, 0
    set_handler_55         L07DC
    run_handler_56
L07AC:
    flag_goto_47           L07D8, 0x69E, 1
    flag_goto_47           L07D8, 0x69F, 0
    set_handler_55         L0980
    run_handler_56
L07D8:
    exit_0
L07DC:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1DA, 0x9D5
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x40, -1, -1
    op103                  0x26
    op104                  1
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L08F4, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L08CC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L08CC:
    flag_goto_47           L08F4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L08F4:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1DA, 0x9D6
    textbox_close_92
    flag_set_45            0x69E
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0980:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1DA, 0x9D7
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L09E0:
    flag_goto_47           L0A10, 0x7D9, 0
    op115                  L0A10, 0, 7, 0
    set_handler_55         L0A14
    run_handler_56
L0A10:
    exit_0
L0A14:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          1, 3
    say_93                 0, 0, 0x7E8
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7D9
    op57
    ret_7
L0AB8:
    flag_goto_47           L0AE8, 0x7DA, 0
    op115                  L0AE8, 0, 7, 0
    set_handler_55         L0AEC
    run_handler_56
L0AE8:
    exit_0
L0AEC:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1A, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1A, 1, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x12, 1
    say_93                 0, 0, 0x7E7
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7DA
    op57
    ret_7
L0B90:
    set_handler_55         L0BA0
    run_handler_56
    exit_0
L0BA0:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2888
    ret_7
L0BF8:
    set_handler_55         L0C08
    run_handler_56
    exit_0
L0C08:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2B10
    ret_7
L0C60:
    set_handler_55         L0C6C
    exit_0
L0C6C:
    call_6                 L0F34
    obj_destroy_51         0
    warp_70                0x28, 1, 0
L0C8C:
    set_handler_55         L0C98
    exit_0
L0C98:
    call_6                 L0F34
    obj_destroy_51         0
    warp_70                0x26, 0, 0
L0CB8:
    set_handler_55         L0CC4
    exit_0
L0CC4:
    call_6                 L0F34
    obj_destroy_51         0
    warp_70                0x25, 0, 0
L0CE4:
    op158
    op153                  0, 0
    op176
    op57
L0CFC:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0D9C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0D7C, 0, 0
    op175                  1
    branch5_5              L0D84
L0D7C:
    op175                  0
L0D84:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0D9C:
    wait_frames_11         0
    jump_1                 L0CFC
L0DAC:
    set_handler_55         L0DB8
    exit_0
L0DB8:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0DFC, 0x77, 1
    goto_10                L0E0C
L0DFC:
    op57
    set_handler_55         0
    ret_7
L0E0C:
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
    spawn_slot_22          0, L3E00
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0F34
    flag_goto_47           L0F0C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0F0C:
    flag_goto_47           L0F34, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0F34:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0F50:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0F84:
    set_handler_55         L0F90
    exit_0
L0F90:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1520, 0x65, 1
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
    flag_goto_47           L1458, 0x577, 1
    flag_goto_47           L1458, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1458:
    flag_goto_47           L14F8, 0x453, 0
    flag_goto_47           L1490, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1490:
    flag_goto_47           L14B8, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L14B8:
    flag_goto_47           L14E0, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L14E0:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L14F8:
    flag_goto_47           L1520, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1520:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1544:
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
    if_var_goto_21         L1630, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1630:
    if_var_goto_21         L166C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L166C:
    if_var_goto_21         L1764, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2788
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2290
L1764:
    set_handler_55         0
    ret_7
L1770:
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
    if_var_goto_21         L185C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L185C:
    if_var_goto_21         L1A2C, 0x5000, -1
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
    spawn_slot_22          0, L27C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L19FC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L19D4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L19D4:
    flag_goto_47           L19FC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L19FC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2290
L1A2C:
    set_handler_55         0
    ret_7
L1A38:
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
    if_var_goto_21         L1B24, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1B24:
    if_var_goto_21         L1CF4, 0x5000, -1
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
    spawn_slot_22          0, L2808
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1CC4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1C9C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1C9C:
    flag_goto_47           L1CC4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1CC4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2290
L1CF4:
    set_handler_55         0
    ret_7
L1D00:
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
    if_var_goto_21         L1DEC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1DEC:
    if_var_goto_21         L1FBC, 0x5000, -1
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
    spawn_slot_22          0, L2848
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1F8C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1F64, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1F64:
    flag_goto_47           L1F8C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1F8C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2290
L1FBC:
    set_handler_55         0
    ret_7
L1FC8:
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
    if_var_goto_21         L20B4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L20B4:
    if_var_goto_21         L2284, 0x5000, -1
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
    spawn_slot_22          0, L2848
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2254, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L222C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L222C:
    flag_goto_47           L2254, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2254:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2290
L2284:
    set_handler_55         0
    ret_7
L2290:
    op19                   1, 0
    op97
    if_var_goto_21         L22C8, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L22C8:
    if_var_goto_21         L22F0, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L22F0:
    op153                  0, 0
    if_var_goto_21         L233C, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L233C:
    if_var_goto_21         L239C, 1, 0
    flag_goto_47           L2374, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2374:
    flag_goto_47           L239C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L239C:
    if_var_goto_21         L23C4, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L23C4:
    if_var_goto_21         L23EC, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L23EC:
    if_var_goto_21         L2414, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2414:
    if_var_goto_21         L243C, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L243C:
    if_var_goto_21         L2464, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2464:
    if_var_goto_21         L248C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L248C:
    if_var_goto_21         L24B4, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L24B4:
    if_var_goto_21         L24DC, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L24DC:
    if_var_goto_21         L2504, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2504:
    if_var_goto_21         L252C, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L252C:
    if_var_goto_21         L2554, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2554:
    if_var_goto_21         L257C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L257C:
    if_var_goto_21         L25A4, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L25A4:
    if_var_goto_21         L25CC, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L25CC:
    if_var_goto_21         L25F4, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L25F4:
    if_var_goto_21         L261C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L261C:
    if_var_goto_21         L2644, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2644:
    if_var_goto_21         L266C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L266C:
    if_var_goto_21         L2694, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2694:
    if_var_goto_21         L26BC, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L26BC:
    if_var_goto_21         L26E4, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L26E4:
    if_var_goto_21         L270C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L270C:
    if_var_goto_21         L2734, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2734:
    if_var_goto_21         L275C, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L275C:
    if_var_goto_21         L2784, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2784:
    ret_7
L2788:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L27C8:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2808:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2848:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2888:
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
L2960:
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
L2A38:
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
L2B10:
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
L2BE8:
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
L2CC0:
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
L2D98:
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
L2E70:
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
L2F48:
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
L3020:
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
L30F8:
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
L31D0:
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
L32A8:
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
L343C:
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
L35D0:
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
    spawn_slot_22          0, L36CC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L36CC:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3708:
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
    spawn_slot_22          0, L3804
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3804:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3840:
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
    spawn_slot_22          0, L3AA8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3AA8:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3AE4:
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
    spawn_slot_22          0, L3D4C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3D4C:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3D88:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3DC4:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3E00:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3E50:
    exit_0
.data
; data tables
    .word 0x1900259, 0x2580048, 0x7000C0, 0x2B00191, 0x1900098, 0x1600100, 0x1600004, 0x30078
    .word 0xB00150, 0x600002, 0x101B0, 0x1B80250, 0x2700000, 0xFFFF0048, 0x1600004, 0x1700070
    .word 0x1600078, 0x1500080, 0x30078, 0xA80150, 0xB00160, 0xB80150, 0xB00140, 0x600002
    .word 0x4101C0, 0x2001D0, 0x4001C0, 0x101B0, 0x1C80250, 0x1D80231, 0x1C80210, 0x1B80230
    .word 0x2B00000, 0x2910038, 0x2700048, 0x2900038, 0xFFFF0028
