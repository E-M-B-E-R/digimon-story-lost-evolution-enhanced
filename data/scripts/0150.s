; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x66D4, 0x6736, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x9A, 0, 0
    op41                   0xE
    op69                   L362C
    stage_trigger_99       -1, L3804
    call_6                 L01F0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L37D0
    goto_10                L3564
L008C:
    flag_goto_47           L00EC, 0x451, 1
    flag_goto_47           L00EC, 0x4FA, 1
    flag_goto_47           L00EC, 0x4FF, 0
    actor_spawn_53         0x6D, 0, 9, 0x23C, 1, 0, 7, 2, 0, 0, 0
L00EC:
    actor_spawn_53         0x64, L0230, 0x12, 0x21B, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L23F4, 0x13, 0x21C, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L07D8, 0x14, 0x21A, 5, 1, 7, 2, 0, 0, 0
    flag_goto_47           L01BC, 0x453, 0
    actor_spawn_53         0x67, L29C8, 0x15, 0x23F, 3, 1, 7, 2, 0, 0, 0
L01BC:
    actor_spawn_53         0x68, L2E84, 0x16, 0x219, 3, 1, 7, 2, 0, 0, 0
    ret_7
L01F0:
    op52                   0, L350C, 1, 0
    op52                   1, L3538, 1, 0
    op52                   2, L0D80, 1, 0
    ret_7
L0230:
    flag_goto_47           L026C, 0x451, 1
    flag_goto_47           L026C, 0x4FA, 1
    flag_goto_47           L026C, 0x4FB, 0
    set_handler_55         L0488
    run_handler_56
L026C:
    flag_goto_47           L02A8, 0x451, 1
    flag_goto_47           L02A8, 0x4FC, 1
    flag_goto_47           L02A8, 0x50C, 0
    set_handler_55         L1C64
    run_handler_56
L02A8:
    flag_goto_47           L02E4, 0x451, 1
    flag_goto_47           L02E4, 0x50C, 1
    flag_goto_47           L02E4, 0x461, 0
    set_handler_55         L1CC4
    run_handler_56
L02E4:
    flag_goto_47           L0320, 0x451, 1
    flag_goto_47           L0320, 0x461, 1
    flag_goto_47           L0320, 0x462, 0
    set_handler_55         L1D24
    run_handler_56
L0320:
    flag_goto_47           L035C, 0x451, 1
    flag_goto_47           L035C, 0x462, 1
    flag_goto_47           L035C, 0x463, 0
    set_handler_55         L1D84
    run_handler_56
L035C:
    flag_goto_47           L0398, 0x451, 1
    flag_goto_47           L0398, 0x463, 1
    flag_goto_47           L0398, 0x464, 0
    set_handler_55         L1DE4
    run_handler_56
L0398:
    flag_goto_47           L03C4, 0x451, 1
    flag_goto_47           L03C4, 0x464, 1
    set_handler_55         L1E44
    run_handler_56
L03C4:
    flag_goto_47           L03E0, 0x452, 1
    set_handler_55         L1EA4
    run_handler_56
L03E0:
    flag_goto_47           L041C, 0x453, 1
    flag_goto_47           L041C, 0x465, 0
    flag_goto_47           L041C, 0xB30, 0
    set_handler_55         L1F04
    run_handler_56
L041C:
    flag_goto_47           L0458, 0x453, 1
    flag_goto_47           L0458, 0x465, 0
    flag_goto_47           L0458, 0xB30, 1
    set_handler_55         L1F6C
    run_handler_56
L0458:
    flag_goto_47           L0484, 0x453, 1
    flag_goto_47           L0484, 0x465, 1
    set_handler_55         L1FCC
    run_handler_56
L0484:
    exit_0
L0488:
    flag_set_45            0x4FB
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xA
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op106                  0x12, 0, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x21B, 0x40D
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    op81                   0, 0, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x21B, 0x40E
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x67, 0x66, -1, -1
    op103                  0x26
    op104                  0x19
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0700, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4FB
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0700:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4FC
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x21B, 0x40F
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    party_actors_place_125
    op57
    ret_7
L07D8:
    flag_goto_47           L0814, 0x451, 1
    flag_goto_47           L0814, 0x4FA, 1
    flag_goto_47           L0814, 0x4FD, 0
    set_handler_55         L0A30
    run_handler_56
L0814:
    flag_goto_47           L0850, 0x451, 1
    flag_goto_47           L0850, 0x4FE, 1
    flag_goto_47           L0850, 0x50C, 0
    set_handler_55         L202C
    run_handler_56
L0850:
    flag_goto_47           L088C, 0x451, 1
    flag_goto_47           L088C, 0x50C, 1
    flag_goto_47           L088C, 0x461, 0
    set_handler_55         L208C
    run_handler_56
L088C:
    flag_goto_47           L08C8, 0x451, 1
    flag_goto_47           L08C8, 0x461, 1
    flag_goto_47           L08C8, 0x462, 0
    set_handler_55         L20EC
    run_handler_56
L08C8:
    flag_goto_47           L0904, 0x451, 1
    flag_goto_47           L0904, 0x462, 1
    flag_goto_47           L0904, 0x463, 0
    set_handler_55         L214C
    run_handler_56
L0904:
    flag_goto_47           L0940, 0x451, 1
    flag_goto_47           L0940, 0x463, 1
    flag_goto_47           L0940, 0x464, 0
    set_handler_55         L21AC
    run_handler_56
L0940:
    flag_goto_47           L096C, 0x451, 1
    flag_goto_47           L096C, 0x464, 1
    set_handler_55         L220C
    run_handler_56
L096C:
    flag_goto_47           L0988, 0x452, 1
    set_handler_55         L226C
    run_handler_56
L0988:
    flag_goto_47           L09C4, 0x453, 1
    flag_goto_47           L09C4, 0x465, 0
    flag_goto_47           L09C4, 0xB32, 0
    set_handler_55         L22CC
    run_handler_56
L09C4:
    flag_goto_47           L0A00, 0x453, 1
    flag_goto_47           L0A00, 0x465, 0
    flag_goto_47           L0A00, 0xB32, 1
    set_handler_55         L2334
    run_handler_56
L0A00:
    flag_goto_47           L0A2C, 0x453, 1
    flag_goto_47           L0A2C, 0x465, 1
    set_handler_55         L2394
    run_handler_56
L0A2C:
    exit_0
L0A30:
    flag_set_45            0x4FD
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_set_pose_114     0x14, 3, -1, 0
    wait_frames_11         0xA
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op106                  0x14, 0, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x21A, 0x410
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    op81                   0, 6, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x21A, 0x411
    textbox_close_92
    actor_set_pose_114     0x14, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x69, 0x68, -1
    op103                  0x26
    op104                  0x19
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0CA8, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4FD
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0CA8:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4FE
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x21A, 0x412
    textbox_close_92
    actor_set_pose_114     0x14, 1, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    party_actors_place_125
    op57
    ret_7
L0D80:
    flag_goto_47           L0DBC, 0x451, 1
    flag_goto_47           L0DBC, 0x4FA, 1
    flag_goto_47           L0DBC, 0x4FF, 0
    set_handler_55         L0DC0
    run_handler_56
L0DBC:
    exit_0
L0DC0:
    flag_set_45            0x4FF
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     9, 3, -1, 0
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
    actor_place_77         0, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x6F, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x413
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2D, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x414
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     9, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x415
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_spawn_53         0x6B, 0, 0xA, 0x23D, 1, 0, 7, 2, 0, 0, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23D, 0x416
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         0xA, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, -1, 0
    wait_frames_11         0xF
    actor_spawn_53         0x6B, 0, 0xB, 0x23E, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23D, 0x417
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x418
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   0xA, 0, 0
    op81                   0xB, 0, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x419
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23D, 0x41A
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x23E, 0x41B
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x41C
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_place_77         8, 5, 0x71, 0x1000, 0
    actor_set_frame_79     8, 0xE, -1, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_place_77         9, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_place_77         0xA, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 1, 0
    actor_place_77         0xB, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x41D
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23D, 0x41E
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x23E, 0x41F
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x6A, -1, 0x6B, 0x6C
    op103                  0x26
    op104                  0x19
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1664, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4FF
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1664:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x500
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23D, 0x420
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x23E, 0x421
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23D, 0x422
    say_93                 0xA, 0x23D, 0x423
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x23E, 0x424
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     9, 0x29, -1, 0
    wait_frames_11         0x5A
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x23C, 0x425
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   0xA, 0, 0
    op81                   0xB, 0, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xB, 3, 7, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xB, 3, 7, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x23E, 0x426
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x23E, 0x427
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     9, 3, 5, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_place_77         0xB, -1, 0x6B, 0x2000, 0
    actor_place_77         0xA, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0, 0, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x23C, 0x428
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    wait_frames_11         0xF
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x96, 0x71, 0
    ret_7
L1C64:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xD1A
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1CC4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xD1B
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1D24:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xD1C
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1D84:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xD1D
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1DE4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xD1E
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1E44:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xD1F
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1EA4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xE9D
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1F04:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xF3D
    textbox_close_92
    flag_set_45            0xB30
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1F6C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xF3E
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1FCC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21B, 0xF3F
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L202C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xD26
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L208C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xD27
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L20EC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xD28
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L214C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xD29
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L21AC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xD2A
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L220C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xD2B
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L226C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xE9F
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L22CC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xF43
    textbox_close_92
    flag_set_45            0xB32
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2334:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xF44
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2394:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x21A, 0xF45
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L23F4:
    flag_goto_47           L2420, 0x451, 1
    flag_goto_47           L2420, 0x50C, 0
    set_handler_55         L2600
    run_handler_56
L2420:
    flag_goto_47           L245C, 0x451, 1
    flag_goto_47           L245C, 0x50C, 1
    flag_goto_47           L245C, 0x461, 0
    set_handler_55         L2660
    run_handler_56
L245C:
    flag_goto_47           L2498, 0x451, 1
    flag_goto_47           L2498, 0x461, 1
    flag_goto_47           L2498, 0x462, 0
    set_handler_55         L26C0
    run_handler_56
L2498:
    flag_goto_47           L24D4, 0x451, 1
    flag_goto_47           L24D4, 0x462, 1
    flag_goto_47           L24D4, 0x463, 0
    set_handler_55         L2720
    run_handler_56
L24D4:
    flag_goto_47           L2510, 0x451, 1
    flag_goto_47           L2510, 0x463, 1
    flag_goto_47           L2510, 0x464, 0
    set_handler_55         L2780
    run_handler_56
L2510:
    flag_goto_47           L253C, 0x451, 1
    flag_goto_47           L253C, 0x464, 1
    set_handler_55         L27E0
    run_handler_56
L253C:
    flag_goto_47           L2558, 0x452, 1
    set_handler_55         L2840
    run_handler_56
L2558:
    flag_goto_47           L2594, 0x453, 1
    flag_goto_47           L2594, 0x465, 0
    flag_goto_47           L2594, 0xB31, 0
    set_handler_55         L28A0
    run_handler_56
L2594:
    flag_goto_47           L25D0, 0x453, 1
    flag_goto_47           L25D0, 0x465, 0
    flag_goto_47           L25D0, 0xB31, 1
    set_handler_55         L2908
    run_handler_56
L25D0:
    flag_goto_47           L25FC, 0x453, 1
    flag_goto_47           L25FC, 0x465, 1
    set_handler_55         L2968
    run_handler_56
L25FC:
    exit_0
L2600:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xD20
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2660:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xD21
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L26C0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xD22
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2720:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xD23
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2780:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xD24
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L27E0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xD25
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2840:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xE9E
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L28A0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xF40
    textbox_close_92
    flag_set_45            0xB31
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2908:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xF41
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2968:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x21C, 0xF42
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L29C8:
    flag_goto_47           L2A04, 0x451, 1
    flag_goto_47           L2A04, 0x50C, 0
    flag_goto_47           L2A04, 0xAEA, 0
    set_handler_55         L2B7C
    run_handler_56
L2A04:
    flag_goto_47           L2A40, 0x451, 1
    flag_goto_47           L2A40, 0x50C, 0
    flag_goto_47           L2A40, 0xAEA, 1
    set_handler_55         L2BE4
    run_handler_56
L2A40:
    flag_goto_47           L2A7C, 0x451, 1
    flag_goto_47           L2A7C, 0x50C, 1
    flag_goto_47           L2A7C, 0x461, 0
    set_handler_55         L2C44
    run_handler_56
L2A7C:
    flag_goto_47           L2AB8, 0x451, 1
    flag_goto_47           L2AB8, 0x461, 1
    flag_goto_47           L2AB8, 0x462, 0
    set_handler_55         L2CA4
    run_handler_56
L2AB8:
    flag_goto_47           L2AF4, 0x451, 1
    flag_goto_47           L2AF4, 0x462, 1
    flag_goto_47           L2AF4, 0x463, 0
    set_handler_55         L2D04
    run_handler_56
L2AF4:
    flag_goto_47           L2B30, 0x451, 1
    flag_goto_47           L2B30, 0x463, 1
    flag_goto_47           L2B30, 0x464, 0
    set_handler_55         L2D64
    run_handler_56
L2B30:
    flag_goto_47           L2B5C, 0x451, 1
    flag_goto_47           L2B5C, 0x464, 1
    set_handler_55         L2DC4
    run_handler_56
L2B5C:
    flag_goto_47           L2B78, 0x452, 1
    set_handler_55         L2E24
    run_handler_56
L2B78:
    exit_0
L2B7C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD2C
    textbox_close_92
    flag_set_45            0xAEA
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2BE4:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD2D
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2C44:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD2E
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2CA4:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD2F
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2D04:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD30
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2D64:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD31
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2DC4:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xD32
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2E24:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x23F, 0xEA0
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2E84:
    flag_goto_47           L2EC0, 0x451, 1
    flag_goto_47           L2EC0, 0x50C, 0
    flag_goto_47           L2EC0, 0xAEB, 0
    set_handler_55         L30DC
    run_handler_56
L2EC0:
    flag_goto_47           L2EFC, 0x451, 1
    flag_goto_47           L2EFC, 0x50C, 0
    flag_goto_47           L2EFC, 0xAEB, 1
    set_handler_55         L3144
    run_handler_56
L2EFC:
    flag_goto_47           L2F38, 0x451, 1
    flag_goto_47           L2F38, 0x50C, 1
    flag_goto_47           L2F38, 0x461, 0
    set_handler_55         L31A4
    run_handler_56
L2F38:
    flag_goto_47           L2F74, 0x451, 1
    flag_goto_47           L2F74, 0x461, 1
    flag_goto_47           L2F74, 0x462, 0
    set_handler_55         L3204
    run_handler_56
L2F74:
    flag_goto_47           L2FB0, 0x451, 1
    flag_goto_47           L2FB0, 0x462, 1
    flag_goto_47           L2FB0, 0x463, 0
    set_handler_55         L3264
    run_handler_56
L2FB0:
    flag_goto_47           L2FEC, 0x451, 1
    flag_goto_47           L2FEC, 0x463, 1
    flag_goto_47           L2FEC, 0x464, 0
    set_handler_55         L32C4
    run_handler_56
L2FEC:
    flag_goto_47           L3018, 0x451, 1
    flag_goto_47           L3018, 0x464, 1
    set_handler_55         L3324
    run_handler_56
L3018:
    flag_goto_47           L3034, 0x452, 1
    set_handler_55         L3384
    run_handler_56
L3034:
    flag_goto_47           L3070, 0x453, 1
    flag_goto_47           L3070, 0x465, 0
    flag_goto_47           L3070, 0xB34, 0
    set_handler_55         L33E4
    run_handler_56
L3070:
    flag_goto_47           L30AC, 0x453, 1
    flag_goto_47           L30AC, 0x465, 0
    flag_goto_47           L30AC, 0xB34, 1
    set_handler_55         L344C
    run_handler_56
L30AC:
    flag_goto_47           L30D8, 0x453, 1
    flag_goto_47           L30D8, 0x465, 1
    set_handler_55         L34AC
    run_handler_56
L30D8:
    exit_0
L30DC:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD33
    textbox_close_92
    flag_set_45            0xAEB
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3144:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD34
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L31A4:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD35
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3204:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD36
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3264:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD37
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L32C4:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD38
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3324:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xD39
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L3384:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xEA1
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L33E4:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xF46
    textbox_close_92
    flag_set_45            0xB34
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L344C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xF47
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L34AC:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x219, 0xF48
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L350C:
    set_handler_55         L3518
    exit_0
L3518:
    call_6                 L37B4
    obj_destroy_51         0
    warp_70                0x90, 2, 0
L3538:
    set_handler_55         L3544
    exit_0
L3544:
    call_6                 L37B4
    obj_destroy_51         0
    warp_70                0x97, 0, 0
L3564:
    op158
    op153                  0, 0
    op176
    op57
L357C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L361C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L35FC, 0, 0
    op175                  1
    branch5_5              L3604
L35FC:
    op175                  0
L3604:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L361C:
    wait_frames_11         0
    jump_1                 L357C
L362C:
    set_handler_55         L3638
    exit_0
L3638:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L367C, 0x77, 1
    goto_10                L368C
L367C:
    op57
    set_handler_55         0
    ret_7
L368C:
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
    spawn_slot_22          0, L6680
    wait_frames_11         0x5A
    op26                   0
    call_6                 L37B4
    flag_goto_47           L378C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L378C:
    flag_goto_47           L37B4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L37B4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L37D0:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3804:
    set_handler_55         L3810
    exit_0
L3810:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L3DA0, 0x65, 1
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
    flag_goto_47           L3CD8, 0x577, 1
    flag_goto_47           L3CD8, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L3CD8:
    flag_goto_47           L3D78, 0x453, 0
    flag_goto_47           L3D10, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L3D10:
    flag_goto_47           L3D38, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3D38:
    flag_goto_47           L3D60, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L3D60:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L3D78:
    flag_goto_47           L3DA0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3DA0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L3DC4:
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
    if_var_goto_21         L3EB0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3EB0:
    if_var_goto_21         L3EEC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3EEC:
    if_var_goto_21         L3FE4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L5008
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L4B10
L3FE4:
    set_handler_55         0
    ret_7
L3FF0:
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
    if_var_goto_21         L40DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L40DC:
    if_var_goto_21         L42AC, 0x5000, -1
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
    spawn_slot_22          0, L5048
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L427C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4254, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4254:
    flag_goto_47           L427C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L427C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4B10
L42AC:
    set_handler_55         0
    ret_7
L42B8:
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
    if_var_goto_21         L43A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L43A4:
    if_var_goto_21         L4574, 0x5000, -1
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
    spawn_slot_22          0, L5088
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4544, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L451C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L451C:
    flag_goto_47           L4544, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4544:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4B10
L4574:
    set_handler_55         0
    ret_7
L4580:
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
    if_var_goto_21         L466C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L466C:
    if_var_goto_21         L483C, 0x5000, -1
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
    spawn_slot_22          0, L50C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L480C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L47E4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L47E4:
    flag_goto_47           L480C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L480C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4B10
L483C:
    set_handler_55         0
    ret_7
L4848:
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
    if_var_goto_21         L4934, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4934:
    if_var_goto_21         L4B04, 0x5000, -1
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
    spawn_slot_22          0, L50C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4AD4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4AAC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4AAC:
    flag_goto_47           L4AD4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4AD4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4B10
L4B04:
    set_handler_55         0
    ret_7
L4B10:
    op19                   1, 0
    op97
    if_var_goto_21         L4B48, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L4B48:
    if_var_goto_21         L4B70, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L4B70:
    op153                  0, 0
    if_var_goto_21         L4BBC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L4BBC:
    if_var_goto_21         L4C1C, 1, 0
    flag_goto_47           L4BF4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4BF4:
    flag_goto_47           L4C1C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4C1C:
    if_var_goto_21         L4C44, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L4C44:
    if_var_goto_21         L4C6C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L4C6C:
    if_var_goto_21         L4C94, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L4C94:
    if_var_goto_21         L4CBC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L4CBC:
    if_var_goto_21         L4CE4, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L4CE4:
    if_var_goto_21         L4D0C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L4D0C:
    if_var_goto_21         L4D34, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L4D34:
    if_var_goto_21         L4D5C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L4D5C:
    if_var_goto_21         L4D84, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L4D84:
    if_var_goto_21         L4DAC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L4DAC:
    if_var_goto_21         L4DD4, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L4DD4:
    if_var_goto_21         L4DFC, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L4DFC:
    if_var_goto_21         L4E24, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L4E24:
    if_var_goto_21         L4E4C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L4E4C:
    if_var_goto_21         L4E74, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L4E74:
    if_var_goto_21         L4E9C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L4E9C:
    if_var_goto_21         L4EC4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L4EC4:
    if_var_goto_21         L4EEC, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L4EEC:
    if_var_goto_21         L4F14, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L4F14:
    if_var_goto_21         L4F3C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L4F3C:
    if_var_goto_21         L4F64, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L4F64:
    if_var_goto_21         L4F8C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L4F8C:
    if_var_goto_21         L4FB4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L4FB4:
    if_var_goto_21         L4FDC, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L4FDC:
    if_var_goto_21         L5004, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L5004:
    ret_7
L5008:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5048:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5088:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L50C8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5108:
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
L51E0:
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
L52B8:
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
L5390:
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
L5468:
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
L5540:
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
L5618:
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
L56F0:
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
L57C8:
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
L58A0:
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
L5978:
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
L5A50:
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
L5B28:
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
L5CBC:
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
L5E50:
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
    spawn_slot_22          0, L5F4C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5F4C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5F88:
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
    spawn_slot_22          0, L6084
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L6084:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L60C0:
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
    spawn_slot_22          0, L6328
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L6328:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L6364:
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
    spawn_slot_22          0, L65CC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L65CC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L6608:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L6644:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L6680:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L66D0:
    exit_0
.data
; data tables
    .word 0xB00071, 0x700178, 0x19000A0, 0x90006F, 0x6E0188, 0x1800081, 0x60006D, 0x6C01A0
    .word 0x1B00040, 0x20006B, 0x6A01C0, 0xF001DF, 0x1800069, 0x680170, 0xC800B1, 0x1300067
    .word 0x660088, 0xE801F0, 0x2100065, 0x640158, 0x1680170, 0x2500000, 0x101B8, 0x1980070
    .word 0x2FFFF, 0x1800060, 0x1780070, 0x19800B0, 0x1A000A0, 0x300001, 0x600198, 0x4001B0
    .word 0x1001C0, 0x1A8, 0x1D80250, 0x1B80290, 0x1C802B0, 0x1E80270
    .byte 0xFF, 0xFF
