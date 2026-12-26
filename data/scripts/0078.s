; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x41A8, 0x41E0, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x52, 0, 0
    op41                   0x1B
    op69                   L1100
    stage_trigger_99       -1, L12D8
    call_6                 L0178
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L12A4
    goto_10                L1038
L008C:
    flag_goto_47           L0134, 0x450, 1
    flag_goto_47           L0134, 0x4D6, 1
    flag_goto_47           L0134, 0x4D7, 0
    flag_goto_47           L0104, 0x97, 1
    actor_spawn_53         0x66, 0, 9, 0x17D, 5, 0, 7, 2, 0, 0, 0
    branch5_5              L0134
L0104:
    actor_spawn_53         0x66, 0, 9, 0x17C, 5, 0, 7, 2, 0, 0, 0
L0134:
    flag_goto_47           L0174, 0x7EC, 0
    actor_spawn_53         0x258, L0EDC, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L0174:
    ret_7
L0178:
    op52                   0, L0FB4, 1, 0
    op52                   1, L0FE0, 1, 0
    op52                   2, L100C, 1, 0
    op52                   3, L01CC, 1, 0
    ret_7
L01CC:
    flag_goto_47           L0208, 0x450, 1
    flag_goto_47           L0208, 0x4D6, 1
    flag_goto_47           L0208, 0x4D7, 0
    set_handler_55         L020C
    run_handler_56
L0208:
    exit_0
L020C:
    flag_set_45            0x4D7
    op58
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
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 4, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    flag_goto_47           L0638, 0x97, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x30B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x30D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    msg_setup_110          1, 0, 1, 0x310, 0x311, 0x310, 0x30F
    if_var_goto_21         L0580, 0, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x312
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
L0580:
    if_var_goto_21         L05DC, 0, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x314
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L05DC:
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x316
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    branch5_5              L0844
L0638:
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x30C
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x30E
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    msg_setup_110          1, 0, 1, 0x310, 0x311, 0x310, 0x30F
    if_var_goto_21         L0794, 0, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x313
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
L0794:
    if_var_goto_21         L07F0, 0, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x315
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L07F0:
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x317
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
L0844:
    sound_play_43          0xA
    op97
    op105
    op101                  0x1C, -1, 0x1B, 0x1D, -1
    op103                  0x26
    op104                  7
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L08D4, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4D7
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L08D4:
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4D8
    op81                   9, 1, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    flag_goto_47           L0BA0, 0x97, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x318
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x31A
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x31C
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x31E
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op41                   0x2F
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x320
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    branch5_5              L0DF4
L0BA0:
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x319
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x31B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x31D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x31F
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op41                   0x2F
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x321
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L0DF4:
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 1, 0
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op41                   -1
    obj_destroy_51         0
    warp_70                0x4E, 0x65, 0
    ret_7
L0EDC:
    flag_goto_47           L0F0C, 0x7EC, 0
    op115                  L0F0C, 0, 0xC1, 0
    set_handler_55         L0F10
    run_handler_56
L0F0C:
    exit_0
L0F10:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xA, 1
    say_93                 0, 0, 0x7E7
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7EC
    op57
    ret_7
L0FB4:
    set_handler_55         L0FC0
    exit_0
L0FC0:
    call_6                 L1288
    obj_destroy_51         0
    warp_70                0x4D, 2, 0
L0FE0:
    set_handler_55         L0FEC
    exit_0
L0FEC:
    call_6                 L1288
    obj_destroy_51         0
    warp_70                0x4D, 3, 0
L100C:
    set_handler_55         L1018
    exit_0
L1018:
    call_6                 L1288
    obj_destroy_51         0
    warp_70                0x19, 1, 0
L1038:
    op158
    op153                  0, 0
    op176
    op57
L1050:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L10F0, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L10D0, 0, 0
    op175                  1
    branch5_5              L10D8
L10D0:
    op175                  0
L10D8:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L10F0:
    wait_frames_11         0
    jump_1                 L1050
L1100:
    set_handler_55         L110C
    exit_0
L110C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1150, 0x77, 1
    goto_10                L1160
L1150:
    op57
    set_handler_55         0
    ret_7
L1160:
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
    spawn_slot_22          0, L4154
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1288
    flag_goto_47           L1260, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1260:
    flag_goto_47           L1288, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1288:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L12A4:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L12D8:
    set_handler_55         L12E4
    exit_0
L12E4:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1874, 0x65, 1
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
    flag_goto_47           L17AC, 0x577, 1
    flag_goto_47           L17AC, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L17AC:
    flag_goto_47           L184C, 0x453, 0
    flag_goto_47           L17E4, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L17E4:
    flag_goto_47           L180C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L180C:
    flag_goto_47           L1834, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1834:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L184C:
    flag_goto_47           L1874, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1874:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1898:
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
    if_var_goto_21         L1984, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1984:
    if_var_goto_21         L19C0, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L19C0:
    if_var_goto_21         L1AB8, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2ADC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L25E4
L1AB8:
    set_handler_55         0
    ret_7
L1AC4:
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
    if_var_goto_21         L1BB0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1BB0:
    if_var_goto_21         L1D80, 0x5000, -1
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
    spawn_slot_22          0, L2B1C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1D50, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1D28, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1D28:
    flag_goto_47           L1D50, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1D50:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L25E4
L1D80:
    set_handler_55         0
    ret_7
L1D8C:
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
    if_var_goto_21         L1E78, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1E78:
    if_var_goto_21         L2048, 0x5000, -1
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
    spawn_slot_22          0, L2B5C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2018, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1FF0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1FF0:
    flag_goto_47           L2018, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2018:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L25E4
L2048:
    set_handler_55         0
    ret_7
L2054:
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
    if_var_goto_21         L2140, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2140:
    if_var_goto_21         L2310, 0x5000, -1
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
    spawn_slot_22          0, L2B9C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L22E0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L22B8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L22B8:
    flag_goto_47           L22E0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L22E0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L25E4
L2310:
    set_handler_55         0
    ret_7
L231C:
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
    if_var_goto_21         L2408, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2408:
    if_var_goto_21         L25D8, 0x5000, -1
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
    spawn_slot_22          0, L2B9C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L25A8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2580, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2580:
    flag_goto_47           L25A8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L25A8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L25E4
L25D8:
    set_handler_55         0
    ret_7
L25E4:
    op19                   1, 0
    op97
    if_var_goto_21         L261C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L261C:
    if_var_goto_21         L2644, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2644:
    op153                  0, 0
    if_var_goto_21         L2690, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2690:
    if_var_goto_21         L26F0, 1, 0
    flag_goto_47           L26C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L26C8:
    flag_goto_47           L26F0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L26F0:
    if_var_goto_21         L2718, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2718:
    if_var_goto_21         L2740, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2740:
    if_var_goto_21         L2768, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2768:
    if_var_goto_21         L2790, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2790:
    if_var_goto_21         L27B8, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L27B8:
    if_var_goto_21         L27E0, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L27E0:
    if_var_goto_21         L2808, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2808:
    if_var_goto_21         L2830, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2830:
    if_var_goto_21         L2858, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2858:
    if_var_goto_21         L2880, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2880:
    if_var_goto_21         L28A8, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L28A8:
    if_var_goto_21         L28D0, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L28D0:
    if_var_goto_21         L28F8, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L28F8:
    if_var_goto_21         L2920, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2920:
    if_var_goto_21         L2948, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2948:
    if_var_goto_21         L2970, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2970:
    if_var_goto_21         L2998, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2998:
    if_var_goto_21         L29C0, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L29C0:
    if_var_goto_21         L29E8, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L29E8:
    if_var_goto_21         L2A10, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2A10:
    if_var_goto_21         L2A38, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2A38:
    if_var_goto_21         L2A60, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2A60:
    if_var_goto_21         L2A88, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2A88:
    if_var_goto_21         L2AB0, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2AB0:
    if_var_goto_21         L2AD8, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2AD8:
    ret_7
L2ADC:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2B1C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2B5C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2B9C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2BDC:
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
L2CB4:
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
L2D8C:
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
L2E64:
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
L2F3C:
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
L3014:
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
L30EC:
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
L31C4:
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
L329C:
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
L3374:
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
L344C:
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
L3524:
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
L35FC:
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
L3790:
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
L3924:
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
    spawn_slot_22          0, L3A20
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3A20:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A5C:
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
    spawn_slot_22          0, L3B58
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3B58:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3B94:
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
    spawn_slot_22          0, L3DFC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3DFC:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3E38:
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
    spawn_slot_22          0, L40A0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L40A0:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L40DC:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4118:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4154:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L41A4:
    exit_0
.data
; data tables
    .word 0x900258, 0x680128, 0xB00180, 0x2600067, 0x660040, 0x8801D0, 0x1C00065, 0x640090
    .word 0xA80190, 0x2500002, 0x10048, 0x1000060, 0x600000, 0xFFFF00A0, 0x1800003, 0x16000C0
    .word 0x17000B0, 0x19000A8, 0x200B8, 0x3002A0, 0x400281, 0x300260, 0x200280, 0x500001
    .word 0x310118, 0x100128, 0x300118, 0x108, 0xB80050, 0xC80031, 0xB80010, 0xA80030
    .byte 0xFF, 0xFF
