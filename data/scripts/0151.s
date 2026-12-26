; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6E54, 0x6EA4, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x9B, 0, 0
    op41                   0xE
    op69                   L3DAC
    stage_trigger_99       -1, L3F84
    call_6                 L0210
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L3F50
    goto_10                L3CE4
L008C:
    actor_spawn_53         0x64, L1530, 0x12, 0x21D, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L0250, 0x13, 0x21E, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L1BB8, 0x14, 0x21F, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L2240, 0x15, 0x220, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L28C8, 0x16, 0x23C, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, L2F50, 0x17, 0x23D, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, L35D8, 0x18, 0x23E, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, L07F8, 0x19, 0x221, 5, 1, 7, 2, 0, 0, 0
    ret_7
L0210:
    op52                   0, L3C60, 1, 0
    op52                   1, L3C8C, 1, 0
    op52                   2, L3CB8, 1, 0
    ret_7
L0250:
    flag_goto_47           L028C, 0x451, 1
    flag_goto_47           L028C, 0x500, 1
    flag_goto_47           L028C, 0x501, 0
    set_handler_55         L04A8
    run_handler_56
L028C:
    flag_goto_47           L02C8, 0x451, 1
    flag_goto_47           L02C8, 0x502, 1
    flag_goto_47           L02C8, 0x50C, 0
    set_handler_55         L0DA0
    run_handler_56
L02C8:
    flag_goto_47           L0304, 0x451, 1
    flag_goto_47           L0304, 0x50C, 1
    flag_goto_47           L0304, 0x461, 0
    set_handler_55         L0E00
    run_handler_56
L0304:
    flag_goto_47           L0340, 0x451, 1
    flag_goto_47           L0340, 0x461, 1
    flag_goto_47           L0340, 0x462, 0
    set_handler_55         L0E60
    run_handler_56
L0340:
    flag_goto_47           L037C, 0x451, 1
    flag_goto_47           L037C, 0x462, 1
    flag_goto_47           L037C, 0x463, 0
    set_handler_55         L0EC0
    run_handler_56
L037C:
    flag_goto_47           L03B8, 0x451, 1
    flag_goto_47           L03B8, 0x463, 1
    flag_goto_47           L03B8, 0x464, 0
    set_handler_55         L0F20
    run_handler_56
L03B8:
    flag_goto_47           L03E4, 0x451, 1
    flag_goto_47           L03E4, 0x464, 1
    set_handler_55         L0F80
    run_handler_56
L03E4:
    flag_goto_47           L0400, 0x452, 1
    set_handler_55         L0FE0
    run_handler_56
L0400:
    flag_goto_47           L043C, 0x453, 1
    flag_goto_47           L043C, 0x465, 0
    flag_goto_47           L043C, 0xB36, 0
    set_handler_55         L1040
    run_handler_56
L043C:
    flag_goto_47           L0478, 0x453, 1
    flag_goto_47           L0478, 0x465, 0
    flag_goto_47           L0478, 0xB36, 1
    set_handler_55         L10A8
    run_handler_56
L0478:
    flag_goto_47           L04A4, 0x453, 1
    flag_goto_47           L04A4, 0x465, 1
    set_handler_55         L1108
    run_handler_56
L04A4:
    exit_0
L04A8:
    flag_set_45            0x501
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_set_pose_114     0x13, 3, -1, 0
    wait_frames_11         0xA
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op106                  0x13, 0, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x21E, 0x429
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    op81                   0, 0, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x21E, 0x42A
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  0x6D, -1, 0x6E, -1, -1
    op103                  0x26
    op104                  0x19
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0720, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x501
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0720:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x502
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x21E, 0x42B
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    party_actors_place_125
    op57
    ret_7
L07F8:
    flag_goto_47           L0834, 0x451, 1
    flag_goto_47           L0834, 0x500, 1
    flag_goto_47           L0834, 0x503, 0
    set_handler_55         L0A50
    run_handler_56
L0834:
    flag_goto_47           L0870, 0x451, 1
    flag_goto_47           L0870, 0x50C, 0
    flag_goto_47           L0870, 0x504, 1
    set_handler_55         L1168
    run_handler_56
L0870:
    flag_goto_47           L08AC, 0x451, 1
    flag_goto_47           L08AC, 0x50C, 1
    flag_goto_47           L08AC, 0x461, 0
    set_handler_55         L11C8
    run_handler_56
L08AC:
    flag_goto_47           L08E8, 0x451, 1
    flag_goto_47           L08E8, 0x461, 1
    flag_goto_47           L08E8, 0x462, 0
    set_handler_55         L1228
    run_handler_56
L08E8:
    flag_goto_47           L0924, 0x451, 1
    flag_goto_47           L0924, 0x462, 1
    flag_goto_47           L0924, 0x463, 0
    set_handler_55         L1288
    run_handler_56
L0924:
    flag_goto_47           L0960, 0x451, 1
    flag_goto_47           L0960, 0x463, 1
    flag_goto_47           L0960, 0x464, 0
    set_handler_55         L12E8
    run_handler_56
L0960:
    flag_goto_47           L098C, 0x451, 1
    flag_goto_47           L098C, 0x464, 1
    set_handler_55         L1348
    run_handler_56
L098C:
    flag_goto_47           L09A8, 0x452, 1
    set_handler_55         L13A8
    run_handler_56
L09A8:
    flag_goto_47           L09E4, 0x453, 1
    flag_goto_47           L09E4, 0x465, 0
    flag_goto_47           L09E4, 0xB3C, 0
    set_handler_55         L1408
    run_handler_56
L09E4:
    flag_goto_47           L0A20, 0x453, 1
    flag_goto_47           L0A20, 0x465, 0
    flag_goto_47           L0A20, 0xB3C, 1
    set_handler_55         L1470
    run_handler_56
L0A20:
    flag_goto_47           L0A4C, 0x453, 1
    flag_goto_47           L0A4C, 0x465, 1
    set_handler_55         L14D0
    run_handler_56
L0A4C:
    exit_0
L0A50:
    flag_set_45            0x503
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_set_pose_114     0x19, 3, -1, 0
    wait_frames_11         0xA
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op106                  0x19, 0, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x19, 4, -1, 0
    say_93                 0x19, 0x221, 0x42C
    textbox_close_92
    actor_set_pose_114     0x19, 3, -1, 0
    op81                   0, 6, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x19, 4, -1, 0
    say_93                 0x19, 0x221, 0x42D
    textbox_close_92
    actor_set_pose_114     0x19, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x6F, -1, 0x70
    op103                  0x26
    op104                  0x19
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0CC8, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x503
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0CC8:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x504
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x19, 4, -1, 0
    say_93                 0x19, 0x221, 0x42E
    textbox_close_92
    actor_set_pose_114     0x19, 1, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    party_actors_place_125
    op57
    ret_7
L0DA0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xD41
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0E00:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xD42
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0E60:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xD43
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0EC0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xD44
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0F20:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xD45
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0F80:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xD46
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0FE0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xEA3
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1040:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xF4C
    textbox_close_92
    flag_set_45            0xB36
    actor_set_pose_114     0x13, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L10A8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xF4D
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1108:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xF4E
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1168:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xD6A
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L11C8:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xD6B
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1228:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xD6C
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1288:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xD6D
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L12E8:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xD6E
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1348:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xD6F
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L13A8:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xEA9
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1408:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xF5E
    textbox_close_92
    flag_set_45            0xB3C
    actor_set_pose_114     0x19, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1470:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xF5F
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L14D0:
    op58
    op106                  0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xF60
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1530:
    flag_goto_47           L156C, 0x451, 1
    flag_goto_47           L156C, 0x50C, 0
    flag_goto_47           L156C, 0xAEC, 0
    set_handler_55         L1788
    run_handler_56
L156C:
    flag_goto_47           L15A8, 0x451, 1
    flag_goto_47           L15A8, 0x50C, 0
    flag_goto_47           L15A8, 0xAEC, 1
    set_handler_55         L17F0
    run_handler_56
L15A8:
    flag_goto_47           L15E4, 0x451, 1
    flag_goto_47           L15E4, 0x50C, 1
    flag_goto_47           L15E4, 0x461, 0
    set_handler_55         L1850
    run_handler_56
L15E4:
    flag_goto_47           L1620, 0x451, 1
    flag_goto_47           L1620, 0x461, 1
    flag_goto_47           L1620, 0x462, 0
    set_handler_55         L18B0
    run_handler_56
L1620:
    flag_goto_47           L165C, 0x451, 1
    flag_goto_47           L165C, 0x462, 1
    flag_goto_47           L165C, 0x463, 0
    set_handler_55         L1910
    run_handler_56
L165C:
    flag_goto_47           L1698, 0x451, 1
    flag_goto_47           L1698, 0x463, 1
    flag_goto_47           L1698, 0x464, 0
    set_handler_55         L1970
    run_handler_56
L1698:
    flag_goto_47           L16C4, 0x451, 1
    flag_goto_47           L16C4, 0x464, 1
    set_handler_55         L19D0
    run_handler_56
L16C4:
    flag_goto_47           L16E0, 0x452, 1
    set_handler_55         L1A30
    run_handler_56
L16E0:
    flag_goto_47           L171C, 0x453, 1
    flag_goto_47           L171C, 0x465, 0
    flag_goto_47           L171C, 0xB35, 0
    set_handler_55         L1A90
    run_handler_56
L171C:
    flag_goto_47           L1758, 0x453, 1
    flag_goto_47           L1758, 0x465, 0
    flag_goto_47           L1758, 0xB35, 1
    set_handler_55         L1AF8
    run_handler_56
L1758:
    flag_goto_47           L1784, 0x453, 1
    flag_goto_47           L1784, 0x465, 1
    set_handler_55         L1B58
    run_handler_56
L1784:
    exit_0
L1788:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD3A
    textbox_close_92
    flag_set_45            0xAEC
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L17F0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD3B
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1850:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD3C
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L18B0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD3D
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1910:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD3E
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1970:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD3F
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L19D0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD40
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1A30:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xEA2
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1A90:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xF49
    textbox_close_92
    flag_set_45            0xB35
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1AF8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xF4A
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1B58:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xF4B
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1BB8:
    flag_goto_47           L1BF4, 0x451, 1
    flag_goto_47           L1BF4, 0x50C, 0
    flag_goto_47           L1BF4, 0xAED, 0
    set_handler_55         L1E10
    run_handler_56
L1BF4:
    flag_goto_47           L1C30, 0x451, 1
    flag_goto_47           L1C30, 0x50C, 0
    flag_goto_47           L1C30, 0xAED, 1
    set_handler_55         L1E78
    run_handler_56
L1C30:
    flag_goto_47           L1C6C, 0x451, 1
    flag_goto_47           L1C6C, 0x50C, 1
    flag_goto_47           L1C6C, 0x461, 0
    set_handler_55         L1ED8
    run_handler_56
L1C6C:
    flag_goto_47           L1CA8, 0x451, 1
    flag_goto_47           L1CA8, 0x461, 1
    flag_goto_47           L1CA8, 0x462, 0
    set_handler_55         L1F38
    run_handler_56
L1CA8:
    flag_goto_47           L1CE4, 0x451, 1
    flag_goto_47           L1CE4, 0x462, 1
    flag_goto_47           L1CE4, 0x463, 0
    set_handler_55         L1F98
    run_handler_56
L1CE4:
    flag_goto_47           L1D20, 0x451, 1
    flag_goto_47           L1D20, 0x463, 1
    flag_goto_47           L1D20, 0x464, 0
    set_handler_55         L1FF8
    run_handler_56
L1D20:
    flag_goto_47           L1D4C, 0x451, 1
    flag_goto_47           L1D4C, 0x464, 1
    set_handler_55         L2058
    run_handler_56
L1D4C:
    flag_goto_47           L1D68, 0x452, 1
    set_handler_55         L20B8
    run_handler_56
L1D68:
    flag_goto_47           L1DA4, 0x453, 1
    flag_goto_47           L1DA4, 0x465, 0
    flag_goto_47           L1DA4, 0xB37, 0
    set_handler_55         L2118
    run_handler_56
L1DA4:
    flag_goto_47           L1DE0, 0x453, 1
    flag_goto_47           L1DE0, 0x465, 0
    flag_goto_47           L1DE0, 0xB37, 1
    set_handler_55         L2180
    run_handler_56
L1DE0:
    flag_goto_47           L1E0C, 0x453, 1
    flag_goto_47           L1E0C, 0x465, 1
    set_handler_55         L21E0
    run_handler_56
L1E0C:
    exit_0
L1E10:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD47
    textbox_close_92
    flag_set_45            0xAED
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1E78:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD48
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1ED8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD49
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1F38:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD4A
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1F98:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD4B
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1FF8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD4C
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2058:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD4D
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L20B8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xEA4
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2118:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xF4F
    textbox_close_92
    flag_set_45            0xB37
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2180:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xF50
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L21E0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xF51
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2240:
    flag_goto_47           L227C, 0x451, 1
    flag_goto_47           L227C, 0x50C, 0
    flag_goto_47           L227C, 0xAEE, 0
    set_handler_55         L2498
    run_handler_56
L227C:
    flag_goto_47           L22B8, 0x451, 1
    flag_goto_47           L22B8, 0x50C, 0
    flag_goto_47           L22B8, 0xAEE, 1
    set_handler_55         L2500
    run_handler_56
L22B8:
    flag_goto_47           L22F4, 0x451, 1
    flag_goto_47           L22F4, 0x50C, 1
    flag_goto_47           L22F4, 0x461, 0
    set_handler_55         L2560
    run_handler_56
L22F4:
    flag_goto_47           L2330, 0x451, 1
    flag_goto_47           L2330, 0x461, 1
    flag_goto_47           L2330, 0x462, 0
    set_handler_55         L25C0
    run_handler_56
L2330:
    flag_goto_47           L236C, 0x451, 1
    flag_goto_47           L236C, 0x462, 1
    flag_goto_47           L236C, 0x463, 0
    set_handler_55         L2620
    run_handler_56
L236C:
    flag_goto_47           L23A8, 0x451, 1
    flag_goto_47           L23A8, 0x463, 1
    flag_goto_47           L23A8, 0x464, 0
    set_handler_55         L2680
    run_handler_56
L23A8:
    flag_goto_47           L23D4, 0x451, 1
    flag_goto_47           L23D4, 0x464, 1
    set_handler_55         L26E0
    run_handler_56
L23D4:
    flag_goto_47           L23F0, 0x452, 1
    set_handler_55         L2740
    run_handler_56
L23F0:
    flag_goto_47           L242C, 0x453, 1
    flag_goto_47           L242C, 0x465, 0
    flag_goto_47           L242C, 0xB38, 0
    set_handler_55         L27A0
    run_handler_56
L242C:
    flag_goto_47           L2468, 0x453, 1
    flag_goto_47           L2468, 0x465, 0
    flag_goto_47           L2468, 0xB38, 1
    set_handler_55         L2808
    run_handler_56
L2468:
    flag_goto_47           L2494, 0x453, 1
    flag_goto_47           L2494, 0x465, 1
    set_handler_55         L2868
    run_handler_56
L2494:
    exit_0
L2498:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD4E
    textbox_close_92
    flag_set_45            0xAEE
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2500:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD4F
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2560:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD50
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L25C0:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD51
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2620:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD52
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2680:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD53
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L26E0:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD54
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2740:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xEA5
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L27A0:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xF52
    textbox_close_92
    flag_set_45            0xB38
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2808:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xF53
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2868:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xF54
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L28C8:
    flag_goto_47           L2904, 0x451, 1
    flag_goto_47           L2904, 0x50C, 0
    flag_goto_47           L2904, 0xAEF, 0
    set_handler_55         L2B20
    run_handler_56
L2904:
    flag_goto_47           L2940, 0x451, 1
    flag_goto_47           L2940, 0x50C, 0
    flag_goto_47           L2940, 0xAEF, 1
    set_handler_55         L2B88
    run_handler_56
L2940:
    flag_goto_47           L297C, 0x451, 1
    flag_goto_47           L297C, 0x50C, 1
    flag_goto_47           L297C, 0x461, 0
    set_handler_55         L2BE8
    run_handler_56
L297C:
    flag_goto_47           L29B8, 0x451, 1
    flag_goto_47           L29B8, 0x461, 1
    flag_goto_47           L29B8, 0x462, 0
    set_handler_55         L2C48
    run_handler_56
L29B8:
    flag_goto_47           L29F4, 0x451, 1
    flag_goto_47           L29F4, 0x462, 1
    flag_goto_47           L29F4, 0x463, 0
    set_handler_55         L2CA8
    run_handler_56
L29F4:
    flag_goto_47           L2A30, 0x451, 1
    flag_goto_47           L2A30, 0x463, 1
    flag_goto_47           L2A30, 0x464, 0
    set_handler_55         L2D08
    run_handler_56
L2A30:
    flag_goto_47           L2A5C, 0x451, 1
    flag_goto_47           L2A5C, 0x464, 1
    set_handler_55         L2D68
    run_handler_56
L2A5C:
    flag_goto_47           L2A78, 0x452, 1
    set_handler_55         L2DC8
    run_handler_56
L2A78:
    flag_goto_47           L2AB4, 0x453, 1
    flag_goto_47           L2AB4, 0x465, 0
    flag_goto_47           L2AB4, 0xB39, 0
    set_handler_55         L2E28
    run_handler_56
L2AB4:
    flag_goto_47           L2AF0, 0x453, 1
    flag_goto_47           L2AF0, 0x465, 0
    flag_goto_47           L2AF0, 0xB39, 1
    set_handler_55         L2E90
    run_handler_56
L2AF0:
    flag_goto_47           L2B1C, 0x453, 1
    flag_goto_47           L2B1C, 0x465, 1
    set_handler_55         L2EF0
    run_handler_56
L2B1C:
    exit_0
L2B20:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD55
    textbox_close_92
    flag_set_45            0xAEF
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2B88:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD56
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2BE8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD57
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2C48:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD58
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2CA8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD59
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2D08:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD5A
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2D68:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD5B
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2DC8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xEA6
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2E28:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xF55
    textbox_close_92
    flag_set_45            0xB39
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2E90:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xF56
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2EF0:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xF57
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2F50:
    flag_goto_47           L2F8C, 0x451, 1
    flag_goto_47           L2F8C, 0x50C, 0
    flag_goto_47           L2F8C, 0xAF0, 0
    set_handler_55         L31A8
    run_handler_56
L2F8C:
    flag_goto_47           L2FC8, 0x451, 1
    flag_goto_47           L2FC8, 0x50C, 0
    flag_goto_47           L2FC8, 0xAF0, 1
    set_handler_55         L3210
    run_handler_56
L2FC8:
    flag_goto_47           L3004, 0x451, 1
    flag_goto_47           L3004, 0x50C, 1
    flag_goto_47           L3004, 0x461, 0
    set_handler_55         L3270
    run_handler_56
L3004:
    flag_goto_47           L3040, 0x451, 1
    flag_goto_47           L3040, 0x461, 1
    flag_goto_47           L3040, 0x462, 0
    set_handler_55         L32D0
    run_handler_56
L3040:
    flag_goto_47           L307C, 0x451, 1
    flag_goto_47           L307C, 0x462, 1
    flag_goto_47           L307C, 0x463, 0
    set_handler_55         L3330
    run_handler_56
L307C:
    flag_goto_47           L30B8, 0x451, 1
    flag_goto_47           L30B8, 0x463, 1
    flag_goto_47           L30B8, 0x464, 0
    set_handler_55         L3390
    run_handler_56
L30B8:
    flag_goto_47           L30E4, 0x451, 1
    flag_goto_47           L30E4, 0x464, 1
    set_handler_55         L33F0
    run_handler_56
L30E4:
    flag_goto_47           L3100, 0x452, 1
    set_handler_55         L3450
    run_handler_56
L3100:
    flag_goto_47           L313C, 0x453, 1
    flag_goto_47           L313C, 0x465, 0
    flag_goto_47           L313C, 0xB3A, 0
    set_handler_55         L34B0
    run_handler_56
L313C:
    flag_goto_47           L3178, 0x453, 1
    flag_goto_47           L3178, 0x465, 0
    flag_goto_47           L3178, 0xB3A, 1
    set_handler_55         L3518
    run_handler_56
L3178:
    flag_goto_47           L31A4, 0x453, 1
    flag_goto_47           L31A4, 0x465, 1
    set_handler_55         L3578
    run_handler_56
L31A4:
    exit_0
L31A8:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD5C
    textbox_close_92
    flag_set_45            0xAF0
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3210:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD5D
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3270:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD5E
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L32D0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD5F
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3330:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD60
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3390:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD61
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L33F0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD62
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3450:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xEA7
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L34B0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xF58
    textbox_close_92
    flag_set_45            0xB3A
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3518:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xF59
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3578:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xF5A
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L35D8:
    flag_goto_47           L3614, 0x451, 1
    flag_goto_47           L3614, 0x50C, 0
    flag_goto_47           L3614, 0xAF1, 0
    set_handler_55         L3830
    run_handler_56
L3614:
    flag_goto_47           L3650, 0x451, 1
    flag_goto_47           L3650, 0x50C, 0
    flag_goto_47           L3650, 0xAF1, 1
    set_handler_55         L3898
    run_handler_56
L3650:
    flag_goto_47           L368C, 0x451, 1
    flag_goto_47           L368C, 0x50C, 1
    flag_goto_47           L368C, 0x461, 0
    set_handler_55         L38F8
    run_handler_56
L368C:
    flag_goto_47           L36C8, 0x451, 1
    flag_goto_47           L36C8, 0x461, 1
    flag_goto_47           L36C8, 0x462, 0
    set_handler_55         L3958
    run_handler_56
L36C8:
    flag_goto_47           L3704, 0x451, 1
    flag_goto_47           L3704, 0x462, 1
    flag_goto_47           L3704, 0x463, 0
    set_handler_55         L39B8
    run_handler_56
L3704:
    flag_goto_47           L3740, 0x451, 1
    flag_goto_47           L3740, 0x463, 1
    flag_goto_47           L3740, 0x464, 0
    set_handler_55         L3A18
    run_handler_56
L3740:
    flag_goto_47           L376C, 0x451, 1
    flag_goto_47           L376C, 0x464, 1
    set_handler_55         L3A78
    run_handler_56
L376C:
    flag_goto_47           L3788, 0x452, 1
    set_handler_55         L3AD8
    run_handler_56
L3788:
    flag_goto_47           L37C4, 0x453, 1
    flag_goto_47           L37C4, 0x465, 0
    flag_goto_47           L37C4, 0xB3B, 0
    set_handler_55         L3B38
    run_handler_56
L37C4:
    flag_goto_47           L3800, 0x453, 1
    flag_goto_47           L3800, 0x465, 0
    flag_goto_47           L3800, 0xB3B, 1
    set_handler_55         L3BA0
    run_handler_56
L3800:
    flag_goto_47           L382C, 0x453, 1
    flag_goto_47           L382C, 0x465, 1
    set_handler_55         L3C00
    run_handler_56
L382C:
    exit_0
L3830:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD63
    textbox_close_92
    flag_set_45            0xAF1
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3898:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD64
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L38F8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD65
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3958:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD66
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L39B8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD67
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3A18:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD68
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3A78:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD69
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3AD8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xEA8
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3B38:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xF5B
    textbox_close_92
    flag_set_45            0xB3B
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3BA0:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xF5C
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3C00:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xF5D
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3C60:
    set_handler_55         L3C6C
    exit_0
L3C6C:
    call_6                 L3F34
    obj_destroy_51         0
    warp_70                0x96, 1, 0
L3C8C:
    set_handler_55         L3C98
    exit_0
L3C98:
    call_6                 L3F34
    obj_destroy_51         0
    warp_70                0x9A, 0, 0
L3CB8:
    set_handler_55         L3CC4
    exit_0
L3CC4:
    call_6                 L3F34
    obj_destroy_51         0
    warp_70                0x91, 1, 0
L3CE4:
    op158
    op153                  0, 0
    op176
    op57
L3CFC:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L3D9C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L3D7C, 0, 0
    op175                  1
    branch5_5              L3D84
L3D7C:
    op175                  0
L3D84:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L3D9C:
    wait_frames_11         0
    jump_1                 L3CFC
L3DAC:
    set_handler_55         L3DB8
    exit_0
L3DB8:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L3DFC, 0x77, 1
    goto_10                L3E0C
L3DFC:
    op57
    set_handler_55         0
    ret_7
L3E0C:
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
    spawn_slot_22          0, L6E00
    wait_frames_11         0x5A
    op26                   0
    call_6                 L3F34
    flag_goto_47           L3F0C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L3F0C:
    flag_goto_47           L3F34, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L3F34:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L3F50:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3F84:
    set_handler_55         L3F90
    exit_0
L3F90:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L4520, 0x65, 1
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
    flag_goto_47           L4458, 0x577, 1
    flag_goto_47           L4458, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L4458:
    flag_goto_47           L44F8, 0x453, 0
    flag_goto_47           L4490, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L4490:
    flag_goto_47           L44B8, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L44B8:
    flag_goto_47           L44E0, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L44E0:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L44F8:
    flag_goto_47           L4520, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L4520:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L4544:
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
    if_var_goto_21         L4630, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4630:
    if_var_goto_21         L466C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L466C:
    if_var_goto_21         L4764, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L5788
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L5290
L4764:
    set_handler_55         0
    ret_7
L4770:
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
    if_var_goto_21         L485C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L485C:
    if_var_goto_21         L4A2C, 0x5000, -1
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
    spawn_slot_22          0, L57C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L49FC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L49D4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L49D4:
    flag_goto_47           L49FC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L49FC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L5290
L4A2C:
    set_handler_55         0
    ret_7
L4A38:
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
    if_var_goto_21         L4B24, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4B24:
    if_var_goto_21         L4CF4, 0x5000, -1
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
    spawn_slot_22          0, L5808
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4CC4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4C9C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4C9C:
    flag_goto_47           L4CC4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4CC4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L5290
L4CF4:
    set_handler_55         0
    ret_7
L4D00:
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
    if_var_goto_21         L4DEC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4DEC:
    if_var_goto_21         L4FBC, 0x5000, -1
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
    spawn_slot_22          0, L5848
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4F8C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4F64, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4F64:
    flag_goto_47           L4F8C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4F8C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L5290
L4FBC:
    set_handler_55         0
    ret_7
L4FC8:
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
    if_var_goto_21         L50B4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L50B4:
    if_var_goto_21         L5284, 0x5000, -1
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
    spawn_slot_22          0, L5848
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5254, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L522C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L522C:
    flag_goto_47           L5254, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5254:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L5290
L5284:
    set_handler_55         0
    ret_7
L5290:
    op19                   1, 0
    op97
    if_var_goto_21         L52C8, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L52C8:
    if_var_goto_21         L52F0, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L52F0:
    op153                  0, 0
    if_var_goto_21         L533C, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L533C:
    if_var_goto_21         L539C, 1, 0
    flag_goto_47           L5374, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5374:
    flag_goto_47           L539C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L539C:
    if_var_goto_21         L53C4, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L53C4:
    if_var_goto_21         L53EC, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L53EC:
    if_var_goto_21         L5414, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L5414:
    if_var_goto_21         L543C, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L543C:
    if_var_goto_21         L5464, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L5464:
    if_var_goto_21         L548C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L548C:
    if_var_goto_21         L54B4, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L54B4:
    if_var_goto_21         L54DC, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L54DC:
    if_var_goto_21         L5504, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L5504:
    if_var_goto_21         L552C, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L552C:
    if_var_goto_21         L5554, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L5554:
    if_var_goto_21         L557C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L557C:
    if_var_goto_21         L55A4, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L55A4:
    if_var_goto_21         L55CC, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L55CC:
    if_var_goto_21         L55F4, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L55F4:
    if_var_goto_21         L561C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L561C:
    if_var_goto_21         L5644, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L5644:
    if_var_goto_21         L566C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L566C:
    if_var_goto_21         L5694, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L5694:
    if_var_goto_21         L56BC, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L56BC:
    if_var_goto_21         L56E4, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L56E4:
    if_var_goto_21         L570C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L570C:
    if_var_goto_21         L5734, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L5734:
    if_var_goto_21         L575C, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L575C:
    if_var_goto_21         L5784, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L5784:
    ret_7
L5788:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L57C8:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5808:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5848:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5888:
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
L5960:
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
L5A38:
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
L5B10:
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
L5BE8:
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
L5CC0:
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
L5D98:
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
L5E70:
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
L5F48:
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
L6020:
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
L60F8:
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
L61D0:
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
L62A8:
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
L643C:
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
L65D0:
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
    spawn_slot_22          0, L66CC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L66CC:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6708:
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
    spawn_slot_22          0, L6804
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L6804:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6840:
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
    spawn_slot_22          0, L6AA8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L6AA8:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L6AE4:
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
    spawn_slot_22          0, L6D4C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L6D4C:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L6D88:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L6DC4:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L6E00:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6E50:
    exit_0
.data
; data tables
    .word 0x1F0006D, 0x6C0248, 0x1280130, 0x1E0006B, 0x6A0240, 0x1D00140, 0x1800069, 0x6801D0
    .word 0x1C00160, 0x2600067, 0x660180, 0x1A80090, 0x1400065, 0x640130, 0xB00180, 0xA00002
    .word 0x100DC, 0x2480290, 0x2400000, 0xFFFF0050, 0x2800000, 0x2400050, 0x2600030, 0x2A00020
    .word 0x10040, 0x2280290, 0x21802B0, 0x23802F0, 0x24802D0, 0x2, 0x4000B0, 0x600090
    .word 0x2000A0, 0xFFFF00C0
