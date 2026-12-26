; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x393C, 0x3962, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x77, 0, 0
    op41                   0x1C
    op69                   L0894
    stage_trigger_99       -1, L0A6C
    call_6                 L0170
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L0A38
    goto_10                L07CC
L008C:
    flag_goto_47           L00DC, 0x752, 1
    flag_goto_47           L00DC, 0x756, 0
    actor_spawn_53         0x190, L01B0, 0x12, 0x1F7, 5, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L012C, 0x7B5, 1
    flag_goto_47           L012C, 0x7B7, 0
    actor_spawn_53         0x191, L0410, 0x13, 0x186, 5, 1, 7, 2, 0, 0, 0
L012C:
    flag_goto_47           L016C, 0x800, 0
    actor_spawn_53         0x258, L0670, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L016C:
    ret_7
L0170:
    op52                   0, L0748, 1, 0
    op52                   1, L0774, 1, 0
    op52                   2, L07A0, 1, 0
    ret_7
L01B0:
    flag_goto_47           L01DC, 0x752, 1
    flag_goto_47           L01DC, 0x753, 0
    set_handler_55         L020C
    run_handler_56
L01DC:
    flag_goto_47           L0208, 0x753, 1
    flag_goto_47           L0208, 0x756, 0
    set_handler_55         L03B0
    run_handler_56
L0208:
    exit_0
L020C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F7, 0xAA7
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  0x57, -1, -1, -1, 0x58
    op103                  0x26
    op104                  0xD
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0324, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L02FC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L02FC:
    flag_goto_47           L0324, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0324:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F7, 0xAA8
    textbox_close_92
    flag_set_45            0x753
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L03B0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F7, 0xAA9
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0410:
    flag_goto_47           L043C, 0x7B5, 1
    flag_goto_47           L043C, 0x7B6, 0
    set_handler_55         L046C
    run_handler_56
L043C:
    flag_goto_47           L0468, 0x7B6, 1
    flag_goto_47           L0468, 0x7B7, 0
    set_handler_55         L0610
    run_handler_56
L0468:
    exit_0
L046C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x186, 0xB0E
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x8A, 0x89, -1, -1
    op103                  0x27
    op104                  0xD
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0584, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L055C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L055C:
    flag_goto_47           L0584, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0584:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x186, 0xB0F
    textbox_close_92
    flag_set_45            0x7B6
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0610:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x186, 0xB10
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0670:
    flag_goto_47           L06A0, 0x800, 0
    op115                  L06A0, 0, 7, 0
    set_handler_55         L06A4
    run_handler_56
L06A0:
    exit_0
L06A4:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x36, 1
    say_93                 0, 0, 0x7E9
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x800
    op57
    ret_7
L0748:
    set_handler_55         L0754
    exit_0
L0754:
    call_6                 L0A1C
    obj_destroy_51         0
    warp_70                0x74, 0, 0
L0774:
    set_handler_55         L0780
    exit_0
L0780:
    call_6                 L0A1C
    obj_destroy_51         0
    warp_70                0x72, 1, 0
L07A0:
    set_handler_55         L07AC
    exit_0
L07AC:
    call_6                 L0A1C
    obj_destroy_51         0
    warp_70                0x72, 0, 0
L07CC:
    op158
    op153                  0, 0
    op176
    op57
L07E4:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0884, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0864, 0, 0
    op175                  1
    branch5_5              L086C
L0864:
    op175                  0
L086C:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0884:
    wait_frames_11         0
    jump_1                 L07E4
L0894:
    set_handler_55         L08A0
    exit_0
L08A0:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L08E4, 0x77, 1
    goto_10                L08F4
L08E4:
    op57
    set_handler_55         0
    ret_7
L08F4:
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
    spawn_slot_22          0, L38E8
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0A1C
    flag_goto_47           L09F4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L09F4:
    flag_goto_47           L0A1C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0A1C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0A38:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L0A6C:
    set_handler_55         L0A78
    exit_0
L0A78:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1008, 0x65, 1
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
    flag_goto_47           L0F40, 0x577, 1
    flag_goto_47           L0F40, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L0F40:
    flag_goto_47           L0FE0, 0x453, 0
    flag_goto_47           L0F78, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L0F78:
    flag_goto_47           L0FA0, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0FA0:
    flag_goto_47           L0FC8, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L0FC8:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0FE0:
    flag_goto_47           L1008, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1008:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L102C:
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
    if_var_goto_21         L1118, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1118:
    if_var_goto_21         L1154, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1154:
    if_var_goto_21         L124C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2270
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L1D78
L124C:
    set_handler_55         0
    ret_7
L1258:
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
    if_var_goto_21         L1344, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1344:
    if_var_goto_21         L1514, 0x5000, -1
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
    spawn_slot_22          0, L22B0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L14E4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L14BC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L14BC:
    flag_goto_47           L14E4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L14E4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1D78
L1514:
    set_handler_55         0
    ret_7
L1520:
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
    if_var_goto_21         L160C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L160C:
    if_var_goto_21         L17DC, 0x5000, -1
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
    spawn_slot_22          0, L22F0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L17AC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1784, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1784:
    flag_goto_47           L17AC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L17AC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1D78
L17DC:
    set_handler_55         0
    ret_7
L17E8:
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
    if_var_goto_21         L18D4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L18D4:
    if_var_goto_21         L1AA4, 0x5000, -1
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
    spawn_slot_22          0, L2330
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1A74, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1A4C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1A4C:
    flag_goto_47           L1A74, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1A74:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1D78
L1AA4:
    set_handler_55         0
    ret_7
L1AB0:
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
    if_var_goto_21         L1B9C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1B9C:
    if_var_goto_21         L1D6C, 0x5000, -1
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
    spawn_slot_22          0, L2330
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1D3C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1D14, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1D14:
    flag_goto_47           L1D3C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1D3C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L1D78
L1D6C:
    set_handler_55         0
    ret_7
L1D78:
    op19                   1, 0
    op97
    if_var_goto_21         L1DB0, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L1DB0:
    if_var_goto_21         L1DD8, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L1DD8:
    op153                  0, 0
    if_var_goto_21         L1E24, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L1E24:
    if_var_goto_21         L1E84, 1, 0
    flag_goto_47           L1E5C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1E5C:
    flag_goto_47           L1E84, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1E84:
    if_var_goto_21         L1EAC, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L1EAC:
    if_var_goto_21         L1ED4, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L1ED4:
    if_var_goto_21         L1EFC, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L1EFC:
    if_var_goto_21         L1F24, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L1F24:
    if_var_goto_21         L1F4C, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L1F4C:
    if_var_goto_21         L1F74, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L1F74:
    if_var_goto_21         L1F9C, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L1F9C:
    if_var_goto_21         L1FC4, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L1FC4:
    if_var_goto_21         L1FEC, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L1FEC:
    if_var_goto_21         L2014, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2014:
    if_var_goto_21         L203C, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L203C:
    if_var_goto_21         L2064, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2064:
    if_var_goto_21         L208C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L208C:
    if_var_goto_21         L20B4, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L20B4:
    if_var_goto_21         L20DC, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L20DC:
    if_var_goto_21         L2104, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2104:
    if_var_goto_21         L212C, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L212C:
    if_var_goto_21         L2154, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2154:
    if_var_goto_21         L217C, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L217C:
    if_var_goto_21         L21A4, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L21A4:
    if_var_goto_21         L21CC, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L21CC:
    if_var_goto_21         L21F4, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L21F4:
    if_var_goto_21         L221C, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L221C:
    if_var_goto_21         L2244, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2244:
    if_var_goto_21         L226C, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L226C:
    ret_7
L2270:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L22B0:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L22F0:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2330:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2370:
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
L2448:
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
L2520:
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
L25F8:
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
L26D0:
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
L27A8:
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
L2880:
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
L2958:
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
L2A30:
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
L2B08:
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
L2BE0:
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
L2CB8:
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
L2D90:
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
L2F24:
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
L30B8:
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
    spawn_slot_22          0, L31B4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L31B4:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L31F0:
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
    spawn_slot_22          0, L32EC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L32EC:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3328:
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
    spawn_slot_22          0, L3590
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3590:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L35CC:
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
    spawn_slot_22          0, L3834
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3834:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3870:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L38AC:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L38E8:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3938:
    exit_0
.data
; data tables
    .word 0x800191, 0x1900058, 0x11001B0, 0x1B00258, 0x50, 0x7002B0, 0x2600001, 0x20138
    .word 0x13800A0, 0xFFFF, 0x8002F0, 0x9002D1, 0x8002B0, 0x7002D0, 0x2500001, 0x2310150
    .word 0x2100160, 0x2300150, 0x20140, 0x1500090, 0x1600071, 0x1500050, 0x1400070
    .byte 0xFF, 0xFF
