; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4DAC, 0x4E0E, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x23, 0, 0
    op41                   0x14
    op69                   L1D04
    stage_trigger_99       -1, L1EDC
    call_6                 L0280
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L1EA8
    goto_10                L1C3C
L008C:
    flag_goto_47           L017C, 0x44F, 1
    flag_goto_47           L017C, 0x4BA, 1
    flag_goto_47           L017C, 0x4BB, 0
    actor_spawn_53         0x6B, 0, 0xA, 0x1B0, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 0xB, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, 0, 0xC, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xD, 0x189, 1, 0, 7, 2, 0, 0, 0
L017C:
    flag_goto_47           L01BC, 0x66D, 1
    actor_spawn_53         0x190, L1318, 0x12, 0x1CA, 5, 1, 7, 2, 0, 0, 0
L01BC:
    flag_goto_47           L01FC, 0x6E7, 1
    actor_spawn_53         0x191, L15D0, 0x13, 0x1E6, 3, 1, 7, 2, 0, 0, 0
L01FC:
    flag_goto_47           L023C, 0x707, 1
    actor_spawn_53         0x192, L17FC, 0x14, 0x1ED, 3, 1, 7, 2, 0, 0, 0
L023C:
    flag_goto_47           L027C, 0x7A6, 1
    actor_spawn_53         0x193, L1A28, 0x15, 0x208, 5, 1, 7, 2, 0, 0, 0
L027C:
    ret_7
L0280:
    op52                   0, L1B3C, 1, 0
    op52                   1, L1C10, 1, 0
    op52                   2, L02C0, 1, 0
    ret_7
L02C0:
    flag_goto_47           L02FC, 0x44F, 1
    flag_goto_47           L02FC, 0x4BA, 1
    flag_goto_47           L02FC, 0x4BB, 0
    set_handler_55         L0300
    run_handler_56
L02FC:
    exit_0
L0300:
    flag_set_45            0x4BB
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    op41                   -1
    actor_set_pose_114     0xA, 3, 1, 0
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
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_set_pose_114     8, 1, 7, 0
    actor_spawn_53         0x64, 0, 9, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    op41                   0x33
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0xA, 3, 5, 0
    wait_frames_11         0x3C
    actor_set_pose_114     0xA, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B0, 0x1FB
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x1FC
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     0xC, 0x2D, -1, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 2, 0
    say_93                 0xC, 0x189, 0x1FD
    textbox_close_92
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B0, 0x1FE
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     0xC, 0x2F, -1, 0
    sound_play_43          0x74
    wait_frames_11         0x3C
    spawn_slot_22          0, L1238
    wait_frames_11         0x1E
    actor_place_77         0xA, 3, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    sound_wait_44          0x74
    op27                   0
    actor_set_pose_114     0xC, 1, 5, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    camera_look_at_74      0xC, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     0xC, 1, 1, 0
    actor_place_77         0xD, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x1FF
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x200
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xC, 0x189, 0x201
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x202
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         8, -1, 0x65, 0x2000, 0
    actor_place_77         9, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x203
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xD, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x204
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x205
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xC, 0x189, 0x206
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    op81                   8, 2, 0
    op81                   9, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x207
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x208
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x209
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x20A
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x20B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x20C
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x32, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x20D
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x20E
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x189, 0x20F
    textbox_close_92
    actor_set_pose_114     0xD, 1, 3, 0
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x10, 0xF, -1, 0x11
    op103                  0x27
    op104                  0x12
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0E78, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4BB
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0E78:
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xD, 1, 3, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4BC
    wait_frames_11         0x1E
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x210
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x211
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x212
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L1270
    spawn_slot_22          2, L12A8
    spawn_slot_22          3, L12E0
    sound_play_43          0x65
    actor_place_77         0xB, 3, 0, 0, 0
    actor_place_77         0xC, 3, 0, 0, 0
    actor_place_77         0xD, 3, 0, 0, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xD, 0
    sound_wait_44          0x65
    camera_look_at_74      9, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x213
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, 3, 0, 0, 0
    wait_actor_idle_78     9, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x1F, 0x65, 0
    ret_7
L1238:
    obj_create_59          0, 0x9E0, 0, 0xD0, 0x178, 0xF, 0, 0x28, 1, 0
    wait_frames_11         0x46
    exit_0
L1270:
    obj_create_59          0, 0x9E1, 0, 0x100, 0x160, 0xE, 0, 0x64, 2, 0
    wait_frames_11         0x5A
    exit_0
L12A8:
    obj_create_59          0, 0x9E1, 0, 0xF0, 0x168, 0xE, 0, 0x5A, 2, 0
    wait_frames_11         0x5A
    exit_0
L12E0:
    obj_create_59          0, 0x9E1, 0, 0xE0, 0x170, 0xE, 0, 0x50, 2, 0
    wait_frames_11         0x5A
    exit_0
L1318:
    flag_goto_47           L1334, 0xB80, 0
    set_handler_55         L13E8
    run_handler_56
L1334:
    flag_goto_47           L1360, 0x450, 1
    flag_goto_47           L1360, 0xB80, 1
    set_handler_55         L1450
    run_handler_56
L1360:
    flag_goto_47           L138C, 0x451, 1
    flag_goto_47           L138C, 0xB80, 1
    set_handler_55         L14B0
    run_handler_56
L138C:
    flag_goto_47           L13B8, 0x452, 1
    flag_goto_47           L13B8, 0xB80, 1
    set_handler_55         L1510
    run_handler_56
L13B8:
    flag_goto_47           L13E4, 0x453, 1
    flag_goto_47           L13E4, 0xB80, 1
    set_handler_55         L1570
    run_handler_56
L13E4:
    exit_0
L13E8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1CA, 0xC2D
    textbox_close_92
    flag_set_45            0xB80
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1450:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1CA, 0xC2E
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L14B0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1CA, 0xCA3
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1510:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1CA, 0xE8A
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1570:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1CA, 0xF0A
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L15D0:
    flag_goto_47           L15EC, 0xB86, 0
    set_handler_55         L1674
    run_handler_56
L15EC:
    flag_goto_47           L1618, 0x451, 1
    flag_goto_47           L1618, 0xB86, 1
    set_handler_55         L16DC
    run_handler_56
L1618:
    flag_goto_47           L1644, 0x452, 1
    flag_goto_47           L1644, 0xB86, 1
    set_handler_55         L173C
    run_handler_56
L1644:
    flag_goto_47           L1670, 0x453, 1
    flag_goto_47           L1670, 0xB86, 1
    set_handler_55         L179C
    run_handler_56
L1670:
    exit_0
L1674:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1E6, 0xCA4
    textbox_close_92
    flag_set_45            0xB86
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L16DC:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1E6, 0xCA5
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L173C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1E6, 0xE8B
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L179C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1E6, 0xF0B
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L17FC:
    flag_goto_47           L1818, 0xB87, 0
    set_handler_55         L18A0
    run_handler_56
L1818:
    flag_goto_47           L1844, 0x451, 1
    flag_goto_47           L1844, 0xB87, 1
    set_handler_55         L1908
    run_handler_56
L1844:
    flag_goto_47           L1870, 0x452, 1
    flag_goto_47           L1870, 0xB87, 1
    set_handler_55         L1968
    run_handler_56
L1870:
    flag_goto_47           L189C, 0x453, 1
    flag_goto_47           L189C, 0xB87, 1
    set_handler_55         L19C8
    run_handler_56
L189C:
    exit_0
L18A0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1ED, 0xCA6
    textbox_close_92
    flag_set_45            0xB87
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1908:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1ED, 0xCA7
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1968:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1ED, 0xE8C
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L19C8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1ED, 0xF0C
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1A28:
    flag_goto_47           L1A44, 0xB8F, 0
    set_handler_55         L1A74
    run_handler_56
L1A44:
    flag_goto_47           L1A70, 0x453, 1
    flag_goto_47           L1A70, 0xB8F, 1
    set_handler_55         L1ADC
    run_handler_56
L1A70:
    exit_0
L1A74:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x208, 0xF0D
    textbox_close_92
    flag_set_45            0xB8F
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1ADC:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x208, 0xF0E
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1B3C:
    flag_goto_47           L1B54, 0x44E, 1
    set_handler_55         L1BD0
L1B54:
    flag_goto_47           L1B6C, 0x44F, 1
    set_handler_55         L1BF0
L1B6C:
    flag_goto_47           L1B84, 0x450, 1
    set_handler_55         L1BF0
L1B84:
    flag_goto_47           L1B9C, 0x451, 1
    set_handler_55         L1BF0
L1B9C:
    flag_goto_47           L1BB4, 0x452, 1
    set_handler_55         L1BF0
L1BB4:
    flag_goto_47           L1BCC, 0x453, 1
    set_handler_55         L1BD0
L1BCC:
    exit_0
L1BD0:
    call_6                 L1E8C
    obj_destroy_51         0
    warp_70                0x14, 3, 0
L1BF0:
    call_6                 L1E8C
    obj_destroy_51         0
    warp_70                0x17, 3, 0
L1C10:
    set_handler_55         L1C1C
    exit_0
L1C1C:
    call_6                 L1E8C
    obj_destroy_51         0
    warp_70                0x20, 0, 0
L1C3C:
    op158
    op153                  0, 0
    op176
    op57
L1C54:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1CF4, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1CD4, 0, 0
    op175                  1
    branch5_5              L1CDC
L1CD4:
    op175                  0
L1CDC:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1CF4:
    wait_frames_11         0
    jump_1                 L1C54
L1D04:
    set_handler_55         L1D10
    exit_0
L1D10:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1D54, 0x77, 1
    goto_10                L1D64
L1D54:
    op57
    set_handler_55         0
    ret_7
L1D64:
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
    spawn_slot_22          0, L4D58
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1E8C
    flag_goto_47           L1E64, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1E64:
    flag_goto_47           L1E8C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1E8C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1EA8:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1EDC:
    set_handler_55         L1EE8
    exit_0
L1EE8:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L2478, 0x65, 1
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
    flag_goto_47           L23B0, 0x577, 1
    flag_goto_47           L23B0, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L23B0:
    flag_goto_47           L2450, 0x453, 0
    flag_goto_47           L23E8, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L23E8:
    flag_goto_47           L2410, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2410:
    flag_goto_47           L2438, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L2438:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2450:
    flag_goto_47           L2478, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2478:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L249C:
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
    if_var_goto_21         L2588, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2588:
    if_var_goto_21         L25C4, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L25C4:
    if_var_goto_21         L26BC, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L36E0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L31E8
L26BC:
    set_handler_55         0
    ret_7
L26C8:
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
    if_var_goto_21         L27B4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L27B4:
    if_var_goto_21         L2984, 0x5000, -1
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
    spawn_slot_22          0, L3720
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2954, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L292C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L292C:
    flag_goto_47           L2954, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2954:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L31E8
L2984:
    set_handler_55         0
    ret_7
L2990:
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
    if_var_goto_21         L2A7C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2A7C:
    if_var_goto_21         L2C4C, 0x5000, -1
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
    spawn_slot_22          0, L3760
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2C1C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2BF4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2BF4:
    flag_goto_47           L2C1C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2C1C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L31E8
L2C4C:
    set_handler_55         0
    ret_7
L2C58:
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
    if_var_goto_21         L2D44, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2D44:
    if_var_goto_21         L2F14, 0x5000, -1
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
    spawn_slot_22          0, L37A0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2EE4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2EBC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2EBC:
    flag_goto_47           L2EE4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2EE4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L31E8
L2F14:
    set_handler_55         0
    ret_7
L2F20:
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
    if_var_goto_21         L300C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L300C:
    if_var_goto_21         L31DC, 0x5000, -1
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
    spawn_slot_22          0, L37A0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L31AC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3184, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3184:
    flag_goto_47           L31AC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L31AC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L31E8
L31DC:
    set_handler_55         0
    ret_7
L31E8:
    op19                   1, 0
    op97
    if_var_goto_21         L3220, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3220:
    if_var_goto_21         L3248, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L3248:
    op153                  0, 0
    if_var_goto_21         L3294, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L3294:
    if_var_goto_21         L32F4, 1, 0
    flag_goto_47           L32CC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L32CC:
    flag_goto_47           L32F4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L32F4:
    if_var_goto_21         L331C, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L331C:
    if_var_goto_21         L3344, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L3344:
    if_var_goto_21         L336C, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L336C:
    if_var_goto_21         L3394, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L3394:
    if_var_goto_21         L33BC, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L33BC:
    if_var_goto_21         L33E4, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L33E4:
    if_var_goto_21         L340C, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L340C:
    if_var_goto_21         L3434, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L3434:
    if_var_goto_21         L345C, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L345C:
    if_var_goto_21         L3484, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L3484:
    if_var_goto_21         L34AC, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L34AC:
    if_var_goto_21         L34D4, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L34D4:
    if_var_goto_21         L34FC, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L34FC:
    if_var_goto_21         L3524, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L3524:
    if_var_goto_21         L354C, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L354C:
    if_var_goto_21         L3574, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L3574:
    if_var_goto_21         L359C, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L359C:
    if_var_goto_21         L35C4, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L35C4:
    if_var_goto_21         L35EC, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L35EC:
    if_var_goto_21         L3614, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L3614:
    if_var_goto_21         L363C, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L363C:
    if_var_goto_21         L3664, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L3664:
    if_var_goto_21         L368C, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L368C:
    if_var_goto_21         L36B4, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L36B4:
    if_var_goto_21         L36DC, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L36DC:
    ret_7
L36E0:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3720:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3760:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L37A0:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L37E0:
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
L38B8:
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
L3990:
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
L3A68:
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
L3B40:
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
L3C18:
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
L3CF0:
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
L3DC8:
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
L3EA0:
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
L3F78:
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
L4050:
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
L4128:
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
L4200:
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
L4394:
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
L4528:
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
    spawn_slot_22          0, L4624
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4624:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4660:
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
    spawn_slot_22          0, L475C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L475C:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4798:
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
    spawn_slot_22          0, L4A00
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4A00:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4A3C:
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
    spawn_slot_22          0, L4CA4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4CA4:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4CE0:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4D1C:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4D58:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4DA8:
    exit_0
.data
; data tables
    .word 0x2900193, 0x19200C8, 0x9800D0, 0x1700191, 0x19000F8, 0x1480130, 0x140006D, 0x6C0180
    .word 0x18800B0, 0xD0006B, 0x6A0178, 0x17000E0, 0xF00069, 0x680168, 0x1600100, 0x1000067
    .word 0x660170, 0x1800120, 0x1100065, 0x640168, 0x1780130, 0x700001, 0x1A8, 0x500280
    .word 0x2FFFF, 0x1900140, 0x1880130, 0x1780150, 0x1800160, 0x600001, 0x4101C0, 0x2001D0
    .word 0x4001C0, 0x1B0, 0x3802D0, 0x4802B1, 0x380290, 0x2802B0
    .byte 0xFF, 0xFF
