; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3704, 0x3748, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x93, 0, 0
    op41                   0x1F
    op69                   L065C
    stage_trigger_99       -1, L0834
    call_6                 L00D0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0800
    goto_10                L0594
L008C:
    flag_goto_47           L00CC, 0x80F, 0
    actor_spawn_53         0x258, L019C, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L00CC:
    ret_7
L00D0:
    op52                   0, L04E4, 1, 0
    op52                   1, L0510, 1, 0
    op52                   2, L053C, 1, 0
    op52                   3, L0568, 1, 0
    op52                   4, L0274, 3, 0
    op52                   5, L02DC, 3, 0
    op52                   6, L0344, 3, 0
    op52                   7, L03AC, 3, 0
    op52                   8, L0414, 3, 0
    op52                   9, L047C, 3, 0
    ret_7
L019C:
    flag_goto_47           L01CC, 0x80F, 0
    op115                  L01CC, 0, 0xC1, 0
    set_handler_55         L01D0
    run_handler_56
L01CC:
    exit_0
L01D0:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x386, 1
    say_93                 0, 0, 0x7F0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x80F
    op57
    ret_7
L0274:
    set_handler_55         L0284
    run_handler_56
    exit_0
L0284:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L22E8
    ret_7
L02DC:
    set_handler_55         L02EC
    run_handler_56
    exit_0
L02EC:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2210
    ret_7
L0344:
    set_handler_55         L0354
    run_handler_56
    exit_0
L0354:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2138
    ret_7
L03AC:
    set_handler_55         L03BC
    run_handler_56
    exit_0
L03BC:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 7, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L23C0
    ret_7
L0414:
    set_handler_55         L0424
    run_handler_56
    exit_0
L0424:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2138
    ret_7
L047C:
    set_handler_55         L048C
    run_handler_56
    exit_0
L048C:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 9, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L23C0
    ret_7
L04E4:
    set_handler_55         L04F0
    exit_0
L04F0:
    call_6                 L07E4
    obj_destroy_51         0
    warp_70                0x8C, 2, 0
L0510:
    set_handler_55         L051C
    exit_0
L051C:
    call_6                 L07E4
    obj_destroy_51         0
    warp_70                0x90, 0, 0
L053C:
    set_handler_55         L0548
    exit_0
L0548:
    call_6                 L07E4
    obj_destroy_51         0
    warp_70                0x90, 1, 0
L0568:
    set_handler_55         L0574
    exit_0
L0574:
    call_6                 L07E4
    obj_destroy_51         0
    warp_70                0x8E, 2, 0
L0594:
    op158
    op153                  0, 0
    op176
    op57
L05AC:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L064C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L062C, 0, 0
    op175                  1
    branch5_5              L0634
L062C:
    op175                  0
L0634:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L064C:
    wait_frames_11         0
    jump_1                 L05AC
L065C:
    set_handler_55         L0668
    exit_0
L0668:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L06AC, 0x77, 1
    goto_10                L06BC
L06AC:
    op57
    set_handler_55         0
    ret_7
L06BC:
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
    spawn_slot_22          0, L36B0
    wait_frames_11         0x5A
    op26                   0
    call_6                 L07E4
    flag_goto_47           L07BC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L07BC:
    flag_goto_47           L07E4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L07E4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0800:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0834:
    set_handler_55         L0840
    exit_0
L0840:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L0DD0, 0x65, 1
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
    flag_goto_47           L0D08, 0x577, 1
    flag_goto_47           L0D08, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L0D08:
    flag_goto_47           L0DA8, 0x453, 0
    flag_goto_47           L0D40, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L0D40:
    flag_goto_47           L0D68, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0D68:
    flag_goto_47           L0D90, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L0D90:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0DA8:
    flag_goto_47           L0DD0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0DD0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L0DF4:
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
    if_var_goto_21         L0EE0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0EE0:
    if_var_goto_21         L0F1C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0F1C:
    if_var_goto_21         L1014, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2038
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1B40
L1014:
    set_handler_55         0
    ret_7
L1020:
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
    if_var_goto_21         L110C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L110C:
    if_var_goto_21         L12DC, 0x5000, -1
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
    spawn_slot_22          0, L2078
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L12AC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1284, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1284:
    flag_goto_47           L12AC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L12AC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1B40
L12DC:
    set_handler_55         0
    ret_7
L12E8:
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
    if_var_goto_21         L13D4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L13D4:
    if_var_goto_21         L15A4, 0x5000, -1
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
    spawn_slot_22          0, L20B8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1574, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L154C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L154C:
    flag_goto_47           L1574, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1574:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1B40
L15A4:
    set_handler_55         0
    ret_7
L15B0:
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
    if_var_goto_21         L169C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L169C:
    if_var_goto_21         L186C, 0x5000, -1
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
    spawn_slot_22          0, L20F8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L183C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1814, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1814:
    flag_goto_47           L183C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L183C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1B40
L186C:
    set_handler_55         0
    ret_7
L1878:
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
    if_var_goto_21         L1964, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1964:
    if_var_goto_21         L1B34, 0x5000, -1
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
    spawn_slot_22          0, L20F8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1B04, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1ADC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1ADC:
    flag_goto_47           L1B04, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1B04:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1B40
L1B34:
    set_handler_55         0
    ret_7
L1B40:
    op19                   1, 0
    op97
    if_var_goto_21         L1B78, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1B78:
    if_var_goto_21         L1BA0, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1BA0:
    op153                  0, 0
    if_var_goto_21         L1BEC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1BEC:
    if_var_goto_21         L1C4C, 1, 0
    flag_goto_47           L1C24, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1C24:
    flag_goto_47           L1C4C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1C4C:
    if_var_goto_21         L1C74, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L1C74:
    if_var_goto_21         L1C9C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L1C9C:
    if_var_goto_21         L1CC4, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L1CC4:
    if_var_goto_21         L1CEC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L1CEC:
    if_var_goto_21         L1D14, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L1D14:
    if_var_goto_21         L1D3C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L1D3C:
    if_var_goto_21         L1D64, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L1D64:
    if_var_goto_21         L1D8C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L1D8C:
    if_var_goto_21         L1DB4, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L1DB4:
    if_var_goto_21         L1DDC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L1DDC:
    if_var_goto_21         L1E04, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L1E04:
    if_var_goto_21         L1E2C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L1E2C:
    if_var_goto_21         L1E54, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L1E54:
    if_var_goto_21         L1E7C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L1E7C:
    if_var_goto_21         L1EA4, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L1EA4:
    if_var_goto_21         L1ECC, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L1ECC:
    if_var_goto_21         L1EF4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L1EF4:
    if_var_goto_21         L1F1C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L1F1C:
    if_var_goto_21         L1F44, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L1F44:
    if_var_goto_21         L1F6C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L1F6C:
    if_var_goto_21         L1F94, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L1F94:
    if_var_goto_21         L1FBC, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L1FBC:
    if_var_goto_21         L1FE4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L1FE4:
    if_var_goto_21         L200C, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L200C:
    if_var_goto_21         L2034, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2034:
    ret_7
L2038:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2078:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L20B8:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L20F8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2138:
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
L2210:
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
L22E8:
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
L23C0:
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
L2498:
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
L2570:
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
L2648:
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
L2720:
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
L27F8:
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
L28D0:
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
L29A8:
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
L2A80:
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
L2B58:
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
L2CEC:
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
L2E80:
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
    spawn_slot_22          0, L2F7C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L2F7C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2FB8:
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
    spawn_slot_22          0, L30B4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L30B4:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L30F0:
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
    spawn_slot_22          0, L3358
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3358:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3394:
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
    spawn_slot_22          0, L35FC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L35FC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3638:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3674:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L36B0:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3700:
    exit_0
.data
; data tables
    .word 0x1500258, 0xF8, 0x480150, 0x1F00001, 0x202B8, 0x2B800F0, 0x600003, 0x401D0
    .word 0x1800210, 0x2000005, 0x60148, 0x1D800C0, 0xD00007, 0x801A0, 0x2600110, 0x1200009
    .word 0xFFFF0228, 0x1A00000, 0x1810030, 0x1600040, 0x1800030, 0x10020, 0x2D00240, 0x2E00221
    .word 0x2D00200, 0x2C00220, 0x1400002, 0x12102D0, 0x10002E0, 0x12002D0, 0x302C0, 0x1B80050
    .word 0x1C80031, 0x1B80010, 0x1A80030, 0x2100004, 0x2200178, 0x2100180, 0x2000188, 0x50180
    .word 0x1400200, 0x1480210, 0x1500200, 0x14801F0, 0xC00006, 0xD001D0, 0xC001D8, 0xB001E0
    .word 0x701D8, 0x19800D0, 0x1A000E0, 0x1A800D0, 0x1A000C0, 0x1100008, 0x1200258, 0x1100260
    .word 0x1000268, 0x90260, 0x2200120, 0x2280130, 0x2300120, 0x2280110
    .byte 0xFF, 0xFF
