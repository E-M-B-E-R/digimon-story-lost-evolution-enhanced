; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x430C, 0x434A, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x75, 0, 0
    op41                   0x1C
    op69                   L1264
    stage_trigger_99       -1, L143C
    call_6                 L02A0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L1408
    goto_10                L119C
L008C:
    flag_goto_47           L00DC, 0x680, 1
    flag_goto_47           L00DC, 0x682, 0
    actor_spawn_53         0x190, L02F4, 0x12, 0x1CD, 5, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L012C, 0x751, 1
    flag_goto_47           L012C, 0x757, 0
    actor_spawn_53         0x190, L05AC, 0x12, 0x1F6, 5, 1, 7, 2, 0, 0, 0
L012C:
    flag_goto_47           L017C, 0x7B7, 1
    flag_goto_47           L017C, 0x7B8, 0
    actor_spawn_53         0x191, L0960, 0x13, 0x185, 3, 1, 7, 2, 0, 0, 0
L017C:
    flag_goto_47           L01EC, 0x9C5, 0
    actor_spawn_53         0x1F5, L4308, 0x14, 0x26F, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L4308, 0x15, 0x271, 0, 3, 7, 2, 0, 0, 0
L01EC:
    flag_goto_47           L025C, 0x9C5, 1
    actor_spawn_53         0x1F5, L4308, 0x14, 0x270, 1, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L4308, 0x15, 0x271, 1, 3, 7, 2, 0, 0, 0
L025C:
    flag_goto_47           L029C, 0x7FE, 0
    actor_spawn_53         0x258, L0BB0, 0x1B, 0x26A, 3, 3, 7, 2, 0, 0, 0
L029C:
    ret_7
L02A0:
    op52                   0, L1118, 1, 0
    op52                   1, L1144, 1, 0
    op52                   2, L1170, 1, 0
    op52                   3, L0D70, 3, 0
    ret_7
L02F4:
    flag_goto_47           L0320, 0x680, 1
    flag_goto_47           L0320, 0x682, 0
    set_handler_55         L0340
    run_handler_56
L0320:
    flag_goto_47           L033C, 0x682, 1
    set_handler_55         L054C
    run_handler_56
L033C:
    exit_0
L0340:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1CD, 0x9AA
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x3B, 0x3C, -1
    op103                  0x26
    op104                  0xD
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0458, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L0430, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0430:
    flag_goto_47           L0458, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0458:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1CD, 0x9AB
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x324, 1
    say_93                 0, 0, 0x9AC
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1CD, 0x9AD
    textbox_close_92
    flag_set_45            0x682
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L054C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1CD, 0x9AE
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L05AC:
    flag_goto_47           L05D8, 0x751, 1
    flag_goto_47           L05D8, 0x752, 0
    set_handler_55         L0694
    run_handler_56
L05D8:
    flag_goto_47           L0618, 0x752, 1
    flags_any_goto_49      L0618, 3, 0x753, 0, 0x754, 0, 0x755, 0
    set_handler_55         L06FC
    run_handler_56
L0618:
    flag_goto_47           L0664, 0x753, 1
    flag_goto_47           L0664, 0x754, 1
    flag_goto_47           L0664, 0x755, 1
    flag_goto_47           L0664, 0x756, 0
    set_handler_55         L075C
    run_handler_56
L0664:
    flag_goto_47           L0690, 0x756, 1
    flag_goto_47           L0690, 0x757, 0
    set_handler_55         L0900
    run_handler_56
L0690:
    exit_0
L0694:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F6, 0xAA2
    textbox_close_92
    flag_set_45            0x752
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L06FC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F6, 0xAA3
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L075C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F6, 0xAA4
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x56, -1, -1
    op103                  0x27
    op104                  0xD
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0874, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L084C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L084C:
    flag_goto_47           L0874, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0874:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F6, 0xAA5
    textbox_close_92
    flag_set_45            0x756
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0900:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F6, 0xAA6
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0960:
    flag_goto_47           L098C, 0x7B7, 1
    flag_goto_47           L098C, 0x7B8, 0
    set_handler_55         L09AC
    run_handler_56
L098C:
    flag_goto_47           L09A8, 0x7B8, 1
    set_handler_55         L0B50
    run_handler_56
L09A8:
    exit_0
L09AC:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x185, 0xB14
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x8D, -1, -1, 0x8E
    op103                  0x27
    op104                  0xD
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0AC4, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L0A9C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0A9C:
    flag_goto_47           L0AC4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0AC4:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x185, 0xB15
    textbox_close_92
    flag_set_45            0x7B8
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0B50:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x185, 0xB16
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0BB0:
    flag_goto_47           L0BE0, 0x7FE, 0
    op115                  L0BE0, 0, 0xC1, 0
    set_handler_55         L0BE4
    run_handler_56
L0BE0:
    exit_0
L0BE4:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    sound_play_43          0xA
    op97
    op105
    op101                  0x116, 0x118, 0x115, 0x119, 0x117
    op103                  0x27
    op104                  0xD
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0CE0, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L0CB8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0CB8:
    flag_goto_47           L0CE0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0CE0:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x32, 1
    say_93                 0, 0, 0x7E9
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7FE
    op57
    ret_7
L0D70:
    flag_goto_47           L0D8C, 0x9C5, 0
    set_handler_55         L0D90
    run_handler_56
L0D8C:
    exit_0
L0D90:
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
    op141                  L1070, 0x384, 1
    flag_set_45            0x9C5
    op118                  0xB
    actor_set_frame_79     0x15, 2, -1, 0
    sound_play_43          0x6C
    op80                   0x15, 0
    sound_wait_44          0x6C
    actor_set_frame_79     0x15, 1, -1, 0
    wait_frames_11         0xF
    camera_look_at_74      0x14, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     0x14, 2, -1, 0
    sound_play_43          0x61
    op80                   0x14, 0
    sound_wait_44          0x61
    actor_set_frame_79     0x14, 1, -1, 0
    wait_frames_11         0x1E
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    say_93                 0, 0, 0x759
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    call_6                 L13EC
    obj_destroy_51         0
    warp_70                0x71, 0x1FF, 0
    branch5_5              L1114
L1070:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x758
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L1114:
    ret_7
L1118:
    set_handler_55         L1124
    exit_0
L1124:
    call_6                 L13EC
    obj_destroy_51         0
    warp_70                0x72, 4, 0
L1144:
    set_handler_55         L1150
    exit_0
L1150:
    call_6                 L13EC
    obj_destroy_51         0
    warp_70                0x72, 3, 0
L1170:
    set_handler_55         L117C
    exit_0
L117C:
    call_6                 L13EC
    obj_destroy_51         0
    warp_70                0x70, 0, 0
L119C:
    op158
    op153                  0, 0
    op176
    op57
L11B4:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1254, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1234, 0, 0
    op175                  1
    branch5_5              L123C
L1234:
    op175                  0
L123C:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1254:
    wait_frames_11         0
    jump_1                 L11B4
L1264:
    set_handler_55         L1270
    exit_0
L1270:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L12B4, 0x77, 1
    goto_10                L12C4
L12B4:
    op57
    set_handler_55         0
    ret_7
L12C4:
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
    spawn_slot_22          0, L42B8
    wait_frames_11         0x5A
    op26                   0
    call_6                 L13EC
    flag_goto_47           L13C4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L13C4:
    flag_goto_47           L13EC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L13EC:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1408:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L143C:
    set_handler_55         L1448
    exit_0
L1448:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L19D8, 0x65, 1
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
    flag_goto_47           L1910, 0x577, 1
    flag_goto_47           L1910, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1910:
    flag_goto_47           L19B0, 0x453, 0
    flag_goto_47           L1948, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1948:
    flag_goto_47           L1970, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1970:
    flag_goto_47           L1998, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1998:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L19B0:
    flag_goto_47           L19D8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L19D8:
    op153                  0, 0
    spawn_task_109
    op98
    op57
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
    if_var_goto_21         L1B24, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1B24:
    if_var_goto_21         L1C1C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2C40
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2748
L1C1C:
    set_handler_55         0
    ret_7
L1C28:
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
    if_var_goto_21         L1D14, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1D14:
    if_var_goto_21         L1EE4, 0x5000, -1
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
    spawn_slot_22          0, L2C80
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1EB4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1E8C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1E8C:
    flag_goto_47           L1EB4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1EB4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2748
L1EE4:
    set_handler_55         0
    ret_7
L1EF0:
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
    if_var_goto_21         L1FDC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1FDC:
    if_var_goto_21         L21AC, 0x5000, -1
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
    spawn_slot_22          0, L2CC0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L217C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2154, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2154:
    flag_goto_47           L217C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L217C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2748
L21AC:
    set_handler_55         0
    ret_7
L21B8:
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
    if_var_goto_21         L22A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L22A4:
    if_var_goto_21         L2474, 0x5000, -1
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
    spawn_slot_22          0, L2D00
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2444, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L241C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L241C:
    flag_goto_47           L2444, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2444:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2748
L2474:
    set_handler_55         0
    ret_7
L2480:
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
    if_var_goto_21         L256C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L256C:
    if_var_goto_21         L273C, 0x5000, -1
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
    spawn_slot_22          0, L2D00
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L270C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L26E4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L26E4:
    flag_goto_47           L270C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L270C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2748
L273C:
    set_handler_55         0
    ret_7
L2748:
    op19                   1, 0
    op97
    if_var_goto_21         L2780, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2780:
    if_var_goto_21         L27A8, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L27A8:
    op153                  0, 0
    if_var_goto_21         L27F4, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L27F4:
    if_var_goto_21         L2854, 1, 0
    flag_goto_47           L282C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L282C:
    flag_goto_47           L2854, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2854:
    if_var_goto_21         L287C, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L287C:
    if_var_goto_21         L28A4, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L28A4:
    if_var_goto_21         L28CC, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L28CC:
    if_var_goto_21         L28F4, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L28F4:
    if_var_goto_21         L291C, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L291C:
    if_var_goto_21         L2944, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2944:
    if_var_goto_21         L296C, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L296C:
    if_var_goto_21         L2994, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2994:
    if_var_goto_21         L29BC, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L29BC:
    if_var_goto_21         L29E4, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L29E4:
    if_var_goto_21         L2A0C, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2A0C:
    if_var_goto_21         L2A34, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2A34:
    if_var_goto_21         L2A5C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2A5C:
    if_var_goto_21         L2A84, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2A84:
    if_var_goto_21         L2AAC, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2AAC:
    if_var_goto_21         L2AD4, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2AD4:
    if_var_goto_21         L2AFC, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2AFC:
    if_var_goto_21         L2B24, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2B24:
    if_var_goto_21         L2B4C, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2B4C:
    if_var_goto_21         L2B74, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2B74:
    if_var_goto_21         L2B9C, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2B9C:
    if_var_goto_21         L2BC4, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2BC4:
    if_var_goto_21         L2BEC, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2BEC:
    if_var_goto_21         L2C14, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2C14:
    if_var_goto_21         L2C3C, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2C3C:
    ret_7
L2C40:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2C80:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2CC0:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2D00:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2D40:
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
L2E18:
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
L2EF0:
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
L2FC8:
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
L30A0:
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
L3178:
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
L3250:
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
L3328:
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
L3400:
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
L34D8:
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
L35B0:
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
L3688:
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
L3760:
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
L38F4:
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
L3A88:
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
    spawn_slot_22          0, L3B84
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3B84:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3BC0:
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
    spawn_slot_22          0, L3CBC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3CBC:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3CF8:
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
    spawn_slot_22          0, L3F60
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3F60:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3F9C:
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
    spawn_slot_22          0, L4204
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4204:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4240:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L427C:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L42B8:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4308:
    exit_0
.data
; data tables
    .word 0x2500258, 0x1FF0188, 0x21C00A8, 0xC001FE, 0x1F50210, 0x2080090, 0xD001F4, 0x1910208
    .word 0x2580070, 0x1900190, 0x20068, 0x1F00060, 0x2C00001, 0x230, 0x7002A0, 0x3FFFF
    .word 0x21000A0, 0x20800B0, 0x21800D0, 0x22000C0, 0x500002, 0x3101D8, 0x1001E8, 0x3001D8
    .word 0x101C8, 0x2180310, 0x22802F1, 0x21802D0, 0x20802F0, 0x2F00000, 0x2D10058, 0x2B00068
    .word 0x2D00058, 0xFFFF0048
