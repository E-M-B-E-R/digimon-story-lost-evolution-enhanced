; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x41DC, 0x4238, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xA4, 0, 0
    op41                   0x19
    op69                   L1134
    stage_trigger_99       -1, L130C
    call_6                 L01A0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L12D8
    goto_10                L106C
L008C:
    flag_goto_47           L00CC, 0x511, 1
    actor_spawn_53         0x196, L0A08, 0x16, 0x24F, 5, 1, 7, 2, 0, 0, 0
L00CC:
    flag_goto_47           L010C, 0x511, 0
    actor_spawn_53         0x190, L41D8, 0x15, 0x24F, 1, 1, 7, 2, 0, 0, 0
L010C:
    flag_goto_47           L015C, 0x70C, 1
    flag_goto_47           L015C, 0x70D, 0
    actor_spawn_53         0x191, L07B8, 0x12, 0x1BB, 3, 1, 7, 2, 0, 0, 0
L015C:
    flag_goto_47           L019C, 0x819, 0
    actor_spawn_53         0x258, L0E8C, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L019C:
    ret_7
L01A0:
    op52                   0, L0F64, 1, 0
    op52                   1, L0F90, 1, 0
    op52                   2, L0FBC, 1, 0
    op52                   3, L0FE8, 1, 0
    op52                   4, L1014, 1, 0
    op52                   5, L1040, 1, 0
    op52                   6, L0244, 1, 0
    op52                   7, L04FC, 1, 0
    ret_7
L0244:
    flag_goto_47           L0260, 0x511, 0
    set_handler_55         L0264
    run_handler_56
L0260:
    exit_0
L0264:
    op58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x192, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op81                   0x15, 4, 0
    sound_play_43          0x6A
    op82                   0x15, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x15, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x24F, 0x7DE
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    op81                   0, 2, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x193, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_set_pose_114     0x15, 1, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L04FC:
    flag_goto_47           L0518, 0x511, 0
    set_handler_55         L051C
    run_handler_56
L0518:
    exit_0
L051C:
    op58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x194, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op81                   0x15, 1, 0
    sound_play_43          0x6A
    op82                   0x15, 0
    wait_frames_11         0x3C
    op81                   0x15, 0, 0
    sound_play_43          0x6A
    op82                   0x15, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x24F, 0x7DF
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    op81                   0, 2, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x195, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L07B8:
    flag_goto_47           L07E4, 0x70C, 1
    flag_goto_47           L07E4, 0x70D, 0
    set_handler_55         L0804
    run_handler_56
L07E4:
    flag_goto_47           L0800, 0x70D, 1
    set_handler_55         L09A8
    run_handler_56
L0800:
    exit_0
L0804:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1BB, 0xA57
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x4E, -1, -1, -1
    op103                  0x27
    op104                  0xA
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L091C, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L08F4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L08F4:
    flag_goto_47           L091C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L091C:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1BB, 0xA58
    textbox_close_92
    flag_set_45            0x70D
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L09A8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1BB, 0xA59
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0A08:
    flag_goto_47           L0A34, 0x451, 1
    flag_goto_47           L0A34, 0x461, 0
    set_handler_55         L0B8C
    run_handler_56
L0A34:
    flag_goto_47           L0A70, 0x451, 1
    flag_goto_47           L0A70, 0x461, 1
    flag_goto_47           L0A70, 0x462, 0
    set_handler_55         L0BEC
    run_handler_56
L0A70:
    flag_goto_47           L0AAC, 0x451, 1
    flag_goto_47           L0AAC, 0x462, 1
    flag_goto_47           L0AAC, 0x463, 0
    set_handler_55         L0C4C
    run_handler_56
L0AAC:
    flag_goto_47           L0AE8, 0x451, 1
    flag_goto_47           L0AE8, 0x463, 1
    flag_goto_47           L0AE8, 0x464, 0
    set_handler_55         L0CAC
    run_handler_56
L0AE8:
    flag_goto_47           L0B14, 0x451, 1
    flag_goto_47           L0B14, 0x464, 1
    set_handler_55         L0D0C
    run_handler_56
L0B14:
    flag_goto_47           L0B30, 0x452, 1
    set_handler_55         L0D6C
    run_handler_56
L0B30:
    flag_goto_47           L0B5C, 0x453, 1
    flag_goto_47           L0B5C, 0x465, 0
    set_handler_55         L0DCC
    run_handler_56
L0B5C:
    flag_goto_47           L0B88, 0x453, 1
    flag_goto_47           L0B88, 0x465, 1
    set_handler_55         L0E2C
    run_handler_56
L0B88:
    exit_0
L0B8C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xD85
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0BEC:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xD86
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0C4C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xD87
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0CAC:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xD88
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0D0C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xD89
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0D6C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xEAD
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0DCC:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xF6A
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0E2C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xF6B
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0E8C:
    flag_goto_47           L0EBC, 0x819, 0
    op115                  L0EBC, 0, 0xC1, 0
    set_handler_55         L0EC0
    run_handler_56
L0EBC:
    exit_0
L0EC0:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          3, 3
    say_93                 0, 0, 0x7E8
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x819
    op57
    ret_7
L0F64:
    set_handler_55         L0F70
    exit_0
L0F70:
    call_6                 L12BC
    obj_destroy_51         0
    warp_70                0xA1, 2, 0
L0F90:
    set_handler_55         L0F9C
    exit_0
L0F9C:
    call_6                 L12BC
    obj_destroy_51         0
    warp_70                0xA2, 1, 0
L0FBC:
    set_handler_55         L0FC8
    exit_0
L0FC8:
    call_6                 L12BC
    obj_destroy_51         0
    warp_70                0x9E, 4, 0
L0FE8:
    set_handler_55         L0FF4
    exit_0
L0FF4:
    call_6                 L12BC
    obj_destroy_51         0
    warp_70                0x9F, 1, 0
L1014:
    set_handler_55         L1020
    exit_0
L1020:
    call_6                 L12BC
    obj_destroy_51         0
    warp_70                0x9F, 0, 0
L1040:
    set_handler_55         L104C
    exit_0
L104C:
    call_6                 L12BC
    obj_destroy_51         0
    warp_70                0xA9, 1, 0
L106C:
    op158
    op153                  0, 0
    op176
    op57
L1084:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1124, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1104, 0, 0
    op175                  1
    branch5_5              L110C
L1104:
    op175                  0
L110C:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1124:
    wait_frames_11         0
    jump_1                 L1084
L1134:
    set_handler_55         L1140
    exit_0
L1140:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1184, 0x77, 1
    goto_10                L1194
L1184:
    op57
    set_handler_55         0
    ret_7
L1194:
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
    spawn_slot_22          0, L4188
    wait_frames_11         0x5A
    op26                   0
    call_6                 L12BC
    flag_goto_47           L1294, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1294:
    flag_goto_47           L12BC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L12BC:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L12D8:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L130C:
    set_handler_55         L1318
    exit_0
L1318:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L18A8, 0x65, 1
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
    flag_goto_47           L17E0, 0x577, 1
    flag_goto_47           L17E0, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L17E0:
    flag_goto_47           L1880, 0x453, 0
    flag_goto_47           L1818, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1818:
    flag_goto_47           L1840, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1840:
    flag_goto_47           L1868, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1868:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1880:
    flag_goto_47           L18A8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L18A8:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L18CC:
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
    if_var_goto_21         L19B8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L19B8:
    if_var_goto_21         L19F4, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L19F4:
    if_var_goto_21         L1AEC, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2B10
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2618
L1AEC:
    set_handler_55         0
    ret_7
L1AF8:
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
    if_var_goto_21         L1BE4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1BE4:
    if_var_goto_21         L1DB4, 0x5000, -1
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
    spawn_slot_22          0, L2B50
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1D84, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1D5C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1D5C:
    flag_goto_47           L1D84, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1D84:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2618
L1DB4:
    set_handler_55         0
    ret_7
L1DC0:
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
    if_var_goto_21         L1EAC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1EAC:
    if_var_goto_21         L207C, 0x5000, -1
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
    spawn_slot_22          0, L2B90
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L204C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2024, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2024:
    flag_goto_47           L204C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L204C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2618
L207C:
    set_handler_55         0
    ret_7
L2088:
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
    if_var_goto_21         L2174, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2174:
    if_var_goto_21         L2344, 0x5000, -1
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
    spawn_slot_22          0, L2BD0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2314, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L22EC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L22EC:
    flag_goto_47           L2314, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2314:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2618
L2344:
    set_handler_55         0
    ret_7
L2350:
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
    if_var_goto_21         L243C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L243C:
    if_var_goto_21         L260C, 0x5000, -1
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
    spawn_slot_22          0, L2BD0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L25DC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L25B4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L25B4:
    flag_goto_47           L25DC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L25DC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2618
L260C:
    set_handler_55         0
    ret_7
L2618:
    op19                   1, 0
    op97
    if_var_goto_21         L2650, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2650:
    if_var_goto_21         L2678, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2678:
    op153                  0, 0
    if_var_goto_21         L26C4, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L26C4:
    if_var_goto_21         L2724, 1, 0
    flag_goto_47           L26FC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L26FC:
    flag_goto_47           L2724, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2724:
    if_var_goto_21         L274C, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L274C:
    if_var_goto_21         L2774, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2774:
    if_var_goto_21         L279C, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L279C:
    if_var_goto_21         L27C4, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L27C4:
    if_var_goto_21         L27EC, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L27EC:
    if_var_goto_21         L2814, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2814:
    if_var_goto_21         L283C, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L283C:
    if_var_goto_21         L2864, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2864:
    if_var_goto_21         L288C, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L288C:
    if_var_goto_21         L28B4, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L28B4:
    if_var_goto_21         L28DC, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L28DC:
    if_var_goto_21         L2904, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2904:
    if_var_goto_21         L292C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L292C:
    if_var_goto_21         L2954, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2954:
    if_var_goto_21         L297C, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L297C:
    if_var_goto_21         L29A4, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L29A4:
    if_var_goto_21         L29CC, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L29CC:
    if_var_goto_21         L29F4, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L29F4:
    if_var_goto_21         L2A1C, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2A1C:
    if_var_goto_21         L2A44, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2A44:
    if_var_goto_21         L2A6C, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2A6C:
    if_var_goto_21         L2A94, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2A94:
    if_var_goto_21         L2ABC, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2ABC:
    if_var_goto_21         L2AE4, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2AE4:
    if_var_goto_21         L2B0C, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2B0C:
    ret_7
L2B10:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2B50:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2B90:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2BD0:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2C10:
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
L2CE8:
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
L2DC0:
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
L2E98:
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
L2F70:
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
L3048:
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
L3120:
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
L31F8:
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
L32D0:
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
L33A8:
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
L3480:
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
L3558:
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
L3630:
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
L37C4:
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
L3958:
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
    spawn_slot_22          0, L3A54
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3A54:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A90:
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
    spawn_slot_22          0, L3B8C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3B8C:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3BC8:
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
    spawn_slot_22          0, L3E30
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3E30:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3E6C:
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
    spawn_slot_22          0, L40D4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L40D4:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4110:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L414C:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4188:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L41D8:
    exit_0
.data
; data tables
    .word 0x1800258, 0x1960160, 0xF80110, 0xF00195, 0x19400B8, 0xC800D0, 0x900193, 0x19200B8
    .word 0xC800B0, 0x1C00191, 0x1900140, 0xD000C0, 0x78012C, 0x5C, 0x48016F, 0x2A00001
    .word 0x20080, 0x21002A0, 0x1B00003, 0x402B8, 0x2500060, 0x600005, 0xFFFF0050, 0xC00007
    .word 0xD000C0, 0xF000B8, 0xE000C8, 0x600D0, 0xC000C0, 0xD000A0, 0xC80090, 0xB800B0
    .word 0x500005, 0x310038, 0x100048, 0x300038, 0x40028, 0x2680050, 0x2780031, 0x2680010
    .word 0x2580030, 0x1A00003, 0x18102D0, 0x16002E0, 0x18002D0, 0x202C0, 0x22802F0, 0x23802D1
    .word 0x22802B0, 0x21802D0, 0x2F00001, 0x2D10068, 0x2B00078, 0x2D00068, 0x58, 0x3001C0
    .word 0x4001A1, 0x300180, 0x2001A0
    .byte 0xFF, 0xFF
