; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3E48, 0x3EB0, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x76, 0, 0
    op41                   0x1C
    op69                   L0DA0
    stage_trigger_99       -1, L0F78
    call_6                 L01B0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0F44
    goto_10                L0CD8
L008C:
    flag_goto_47           L00DC, 0x67F, 1
    flag_goto_47           L00DC, 0x680, 0
    actor_spawn_53         0x190, L0240, 0x12, 0x1D7, 3, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L012C, 0x752, 1
    flag_goto_47           L012C, 0x756, 0
    actor_spawn_53         0x191, L0354, 0x13, 0x1F9, 5, 1, 7, 2, 0, 0, 0
L012C:
    flag_goto_47           L016C, 0x7FF, 0
    actor_spawn_53         0x258, L05B4, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L016C:
    flag_goto_47           L01AC, 0x92B, 0
    actor_spawn_53         0x2BD, L3E44, 0x14, 0x283, 0, 3, 7, 2, 0, 0, 0
L01AC:
    ret_7
L01B0:
    op52                   0, L096C, 1, 0
    op52                   1, L0998, 1, 0
    op52                   2, L09C4, 1, 0
    op52                   3, L09F0, 1, 0
    op52                   4, L0A1C, 1, 0
    op52                   0x2BC, L068C, 1, 0
    op52                   0x320, L0A48, 1, 0
    ret_7
L0240:
    flag_goto_47           L026C, 0x67F, 1
    flag_goto_47           L026C, 0x680, 0
    set_handler_55         L028C
    run_handler_56
L026C:
    flag_goto_47           L0288, 0x680, 1
    set_handler_55         L02F4
    run_handler_56
L0288:
    exit_0
L028C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1D7, 0x9A3
    textbox_close_92
    flag_set_45            0x680
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L02F4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1D7, 0x9A4
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0354:
    flag_goto_47           L0380, 0x752, 1
    flag_goto_47           L0380, 0x755, 0
    set_handler_55         L03B0
    run_handler_56
L0380:
    flag_goto_47           L03AC, 0x755, 1
    flag_goto_47           L03AC, 0x756, 0
    set_handler_55         L0554
    run_handler_56
L03AC:
    exit_0
L03B0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1F9, 0xAAD
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x5B, -1, 0x5C, -1
    op103                  0x26
    op104                  0xD
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L04C8, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L04A0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L04A0:
    flag_goto_47           L04C8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L04C8:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1F9, 0xAAE
    textbox_close_92
    flag_set_45            0x755
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0554:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1F9, 0xAAF
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L05B4:
    flag_goto_47           L05E4, 0x7FF, 0
    op115                  L05E4, 0, 0xC1, 0
    set_handler_55         L05E8
    run_handler_56
L05E4:
    exit_0
L05E8:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x384, 1
    say_93                 0, 0, 0x7F0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7FF
    op57
    ret_7
L068C:
    flag_goto_47           L06A8, 0x92B, 0
    set_handler_55         L06AC
    run_handler_56
L06A8:
    exit_0
L06AC:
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
    actor_set_pose_114     0, 1, 5, 0
    op136                  1, 0
    if_var_goto_21         L0900, 0x5000, -1
    flag_set_45            0x92B
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 5, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x739
    textbox_close_92
    actor_set_frame_79     0x14, 1, -1, 0
    sound_play_43          0x7C
    op80                   0x14, 0
    sound_wait_44          0x7C
    wait_frames_11         0xF
    actor_set_frame_79     0, 0, -1, 0
    op95                   0x20
    sound_play_43          0x7F
    sound_wait_44          0x7F
    wait_frames_11         0x14
    op95                   -1
    actor_set_pose_114     0, 1, 5, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, -1, 5, 0, 7, 2
    obj_destroy_51         0
    warp_70                0x72, 0x2BC, 0
L0900:
    if_var_goto_21         L0968, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x738
    textbox_close_92
    actor_place_77         0, -1, 0x2BE, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0968:
    ret_7
L096C:
    set_handler_55         L0978
    exit_0
L0978:
    call_6                 L0F28
    obj_destroy_51         0
    warp_70                0x73, 2, 0
L0998:
    set_handler_55         L09A4
    exit_0
L09A4:
    call_6                 L0F28
    obj_destroy_51         0
    warp_70                0x73, 1, 0
L09C4:
    set_handler_55         L09D0
    exit_0
L09D0:
    call_6                 L0F28
    obj_destroy_51         0
    warp_70                0x75, 1, 0
L09F0:
    set_handler_55         L09FC
    exit_0
L09FC:
    call_6                 L0F28
    obj_destroy_51         0
    warp_70                0x71, 1, 0
L0A1C:
    set_handler_55         L0A28
    exit_0
L0A28:
    call_6                 L0F28
    obj_destroy_51         0
    warp_70                0x71, 0, 0
L0A48:
    set_handler_55         L0A54
    exit_0
L0A54:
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
    actor_place_77         0, -1, 0x320, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op136                  4, 0
    if_var_goto_21         L0C64, 0x5000, -1
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op132                  0, 0, v0, 5, 0, 7, 2
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    actor_place_77         0, -1, 0x321, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_frame_79     0, 0x21, -1, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74B
    textbox_close_92
    wait_frames_11         0xF
    spawn_slot_22          0, L3D7C
    op83                   0, 0
    op27                   0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op83                   0, 0
    obj_destroy_51         0
    warp_70                0x67, 0, 0
L0C64:
    if_var_goto_21         L0CCC, 0, -1
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x74A
    textbox_close_92
    actor_place_77         0, -1, 0x322, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L0CCC:
    set_handler_55         0
    ret_7
L0CD8:
    op158
    op153                  0, 0
    op176
    op57
L0CF0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0D90, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0D70, 0, 0
    op175                  1
    branch5_5              L0D78
L0D70:
    op175                  0
L0D78:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0D90:
    wait_frames_11         0
    jump_1                 L0CF0
L0DA0:
    set_handler_55         L0DAC
    exit_0
L0DAC:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0DF0, 0x77, 1
    goto_10                L0E00
L0DF0:
    op57
    set_handler_55         0
    ret_7
L0E00:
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
    spawn_slot_22          0, L3DF4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0F28
    flag_goto_47           L0F00, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0F00:
    flag_goto_47           L0F28, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0F28:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0F44:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0F78:
    set_handler_55         L0F84
    exit_0
L0F84:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1514, 0x65, 1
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
    flag_goto_47           L144C, 0x577, 1
    flag_goto_47           L144C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L144C:
    flag_goto_47           L14EC, 0x453, 0
    flag_goto_47           L1484, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1484:
    flag_goto_47           L14AC, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L14AC:
    flag_goto_47           L14D4, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L14D4:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L14EC:
    flag_goto_47           L1514, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1514:
    op153                  0, 0
    spawn_task_109
    op98
    op57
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
    if_var_goto_21         L1660, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1660:
    if_var_goto_21         L1758, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L277C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2284
L1758:
    set_handler_55         0
    ret_7
L1764:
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
    if_var_goto_21         L1850, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1850:
    if_var_goto_21         L1A20, 0x5000, -1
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
    spawn_slot_22          0, L27BC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L19F0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L19C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L19C8:
    flag_goto_47           L19F0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L19F0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2284
L1A20:
    set_handler_55         0
    ret_7
L1A2C:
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
    if_var_goto_21         L1B18, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1B18:
    if_var_goto_21         L1CE8, 0x5000, -1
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
    spawn_slot_22          0, L27FC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1CB8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1C90, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1C90:
    flag_goto_47           L1CB8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1CB8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2284
L1CE8:
    set_handler_55         0
    ret_7
L1CF4:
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
    if_var_goto_21         L1DE0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1DE0:
    if_var_goto_21         L1FB0, 0x5000, -1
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
    spawn_slot_22          0, L283C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1F80, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1F58, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1F58:
    flag_goto_47           L1F80, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1F80:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2284
L1FB0:
    set_handler_55         0
    ret_7
L1FBC:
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
    if_var_goto_21         L20A8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L20A8:
    if_var_goto_21         L2278, 0x5000, -1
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
    spawn_slot_22          0, L283C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2248, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2220, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2220:
    flag_goto_47           L2248, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2248:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2284
L2278:
    set_handler_55         0
    ret_7
L2284:
    op19                   1, 0
    op97
    if_var_goto_21         L22BC, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L22BC:
    if_var_goto_21         L22E4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L22E4:
    op153                  0, 0
    if_var_goto_21         L2330, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2330:
    if_var_goto_21         L2390, 1, 0
    flag_goto_47           L2368, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2368:
    flag_goto_47           L2390, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2390:
    if_var_goto_21         L23B8, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L23B8:
    if_var_goto_21         L23E0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L23E0:
    if_var_goto_21         L2408, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2408:
    if_var_goto_21         L2430, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2430:
    if_var_goto_21         L2458, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2458:
    if_var_goto_21         L2480, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2480:
    if_var_goto_21         L24A8, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L24A8:
    if_var_goto_21         L24D0, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L24D0:
    if_var_goto_21         L24F8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L24F8:
    if_var_goto_21         L2520, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2520:
    if_var_goto_21         L2548, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2548:
    if_var_goto_21         L2570, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2570:
    if_var_goto_21         L2598, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2598:
    if_var_goto_21         L25C0, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L25C0:
    if_var_goto_21         L25E8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L25E8:
    if_var_goto_21         L2610, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2610:
    if_var_goto_21         L2638, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2638:
    if_var_goto_21         L2660, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2660:
    if_var_goto_21         L2688, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2688:
    if_var_goto_21         L26B0, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L26B0:
    if_var_goto_21         L26D8, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L26D8:
    if_var_goto_21         L2700, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2700:
    if_var_goto_21         L2728, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2728:
    if_var_goto_21         L2750, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2750:
    if_var_goto_21         L2778, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2778:
    ret_7
L277C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L27BC:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L27FC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L283C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L287C:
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
L2954:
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
L2A2C:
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
L2B04:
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
L2BDC:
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
L2CB4:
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
L2D8C:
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
L2E64:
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
L2F3C:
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
L3014:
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
L30EC:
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
L31C4:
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
L329C:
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
L3430:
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
L35C4:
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
    spawn_slot_22          0, L36C0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L36C0:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L36FC:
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
    spawn_slot_22          0, L37F8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L37F8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3834:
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
    spawn_slot_22          0, L3A9C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3A9C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3AD8:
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
    spawn_slot_22          0, L3D40
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3D40:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3D7C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3DB8:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3DF4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3E44:
    exit_0
.data
; data tables
    .word 0x1800322, 0x3210130, 0x1480150, 0x1680320, 0x2BE013C, 0x29801D0, 0x1A802BD, 0x2BC02AC
    .word 0x2A001C0, 0x600258, 0x19101E0, 0x1400220, 0xF00190, 0x70088, 0x2A401B8, 0x2A00001
    .word 0x160, 0x90029C, 0x2A00002, 0x30280, 0x2B80190, 0x600004, 0x50170, 0x13C0168
    .word 0x1800006, 0xFFFF0130, 0x1500320, 0x1600138, 0x1800130, 0x1700140, 0x2BC0148, 0x2A001A0
    .word 0x29801B0, 0x2A801D0, 0x2B001C0, 0x1A00006, 0x1B002A0, 0x1D00298, 0x1C002A8, 0x2B0
    .word 0x7802F0, 0x8802D1, 0x7802B0, 0x6802D0, 0x2F00001, 0x2D10148, 0x2B00158, 0x2D00148
    .word 0x20138, 0x29802F0, 0x2A802D1, 0x29802B0, 0x28802D0, 0x1800003, 0x16102D0, 0x14002E0
    .word 0x16002D0, 0x402C0, 0x1880050, 0x1980031, 0x1880010, 0x1780030, 0x1500005, 0x1600138
    .word 0x1800130, 0x1700140, 0xFFFF0148
