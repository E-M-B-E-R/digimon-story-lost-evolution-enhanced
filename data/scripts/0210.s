; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4660, 0x46D4, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xD6, 0, 0
    op41                   0x16
    op69                   L15B8
    stage_trigger_99       -1, L1790
    call_6                 L0230
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L175C
    goto_10                L14F0
L008C:
    flag_goto_47           L011C, 0x6F8, 1
    flag_goto_47           L011C, 0x6F9, 1
    flag_goto_47           L011C, 0x6FA, 0
    actor_spawn_53         0x193, L465C, 0x13, 0x1EB, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x192, L465C, 0x14, 0x1EC, 7, 0, 7, 2, 0, 0, 0
L011C:
    flag_goto_47           L016C, 0x733, 1
    flag_goto_47           L016C, 0x737, 0
    actor_spawn_53         0x191, L0D04, 0x12, 0x1F4, 5, 1, 7, 2, 0, 0, 0
L016C:
    flag_goto_47           L01AC, 0x45B, 0
    actor_spawn_53         0x12C, L465C, 0x15, 0x27F, 0, 3, 7, 2, 0, 0, 0
L01AC:
    flag_goto_47           L01EC, 0x45B, 1
    actor_spawn_53         0x12C, L465C, 0x15, 0x27F, 1, 3, 7, 2, 0, 0, 0
L01EC:
    flag_goto_47           L022C, 0x82A, 0
    actor_spawn_53         0x258, L1084, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L022C:
    ret_7
L0230:
    op52                   0, L146C, 1, 0
    op52                   1, L14C4, 1, 0
    op52                   2, L1498, 1, 0
    op52                   3, L115C, 3, 0
    op52                   4, L11C4, 3, 0
    op52                   5, L122C, 3, 0
    op52                   6, L1294, 3, 0
    op52                   7, L12FC, 3, 0
    op52                   8, L02E8, 1, 0
    ret_7
L02E8:
    flag_goto_47           L0324, 0x6F8, 1
    flag_goto_47           L0324, 0x6F9, 1
    flag_goto_47           L0324, 0x6FA, 0
    set_handler_55         L0328
    run_handler_56
L0324:
    exit_0
L0328:
    flag_set_45            0x997
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x13, 3, 3, 0
    actor_set_pose_114     0x14, 3, 7, 0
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
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    actor_spawn_53         0x65, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    camera_set_72          0x3C, 8, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x1EB, 0xB5D
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    op81                   0x14, 6, 0
    sound_play_43          0x6A
    op82                   0x14, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1EC, 0xB5E
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    op81                   0x13, 3, 0
    sound_play_43          0x6A
    op82                   0x13, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x1EB, 0xB5F
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    op81                   0x14, 3, 0
    sound_play_43          0x6A
    op82                   0x14, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1EC, 0xB60
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    op81                   0x13, 3, 0
    op81                   0x14, 3, 0
    sound_play_43          0x6A
    op82                   0x13, 0
    op82                   0x14, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_place_77         8, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x4C, -1, 0x4D, -1
    op103                  0x27
    op104                  2
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L087C, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x997
    flag_goto_47           L0854, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0854:
    flag_goto_47           L087C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L087C:
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x13, 3, 5, 0
    actor_set_pose_114     0x14, 3, 5, 0
    actor_place_77         8, -1, 0x69, 0, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    camera_set_72          0x3C, 8, 0xA000, 0
    wait_camera_73         0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x6FA
    op81                   0x13, 4, 0
    op81                   0x14, 4, 0
    sound_play_43          0x6A
    op82                   0x13, 0
    op82                   0x14, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1EC, 0xB61
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x1EB, 0xB62
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x1EB, 0xB63
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x13, 3, 3, 0
    actor_set_pose_114     0x14, 3, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1EC, 0xB64
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    op81                   0x13, 5, 0
    op81                   0x14, 5, 0
    sound_play_43          0x6A
    op82                   0x13, 0
    op82                   0x14, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    op81                   0x13, 0, 0
    sound_play_43          0x6A
    op82                   0x13, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x13, 3, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x1EB, 0xB65
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1EC, 0xB66
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x13, 0
    op83                   0x14, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xD2, 0x69, 0
    ret_7
L0D04:
    flag_goto_47           L0D30, 0x733, 1
    flag_goto_47           L0D30, 0x734, 0
    set_handler_55         L0DB8
    run_handler_56
L0D30:
    flag_goto_47           L0D5C, 0x734, 1
    flag_goto_47           L0D5C, 0x735, 0
    set_handler_55         L0E20
    run_handler_56
L0D5C:
    flag_goto_47           L0D88, 0x735, 1
    flag_goto_47           L0D88, 0x736, 0
    set_handler_55         L0E80
    run_handler_56
L0D88:
    flag_goto_47           L0DB4, 0x736, 1
    flag_goto_47           L0DB4, 0x737, 0
    set_handler_55         L1024
    run_handler_56
L0DB4:
    exit_0
L0DB8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F4, 0xA83
    textbox_close_92
    flag_set_45            0x734
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0E20:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F4, 0xA84
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0E80:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F4, 0xA85
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x54, -1, -1
    op103                  0x27
    op104                  2
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0F98, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L0F70, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0F70:
    flag_goto_47           L0F98, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0F98:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F4, 0xA86
    textbox_close_92
    flag_set_45            0x736
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1024:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1F4, 0xA87
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1084:
    flag_goto_47           L10B4, 0x82A, 0
    op115                  L10B4, 0, 0xC1, 0
    set_handler_55         L10B8
    run_handler_56
L10B4:
    exit_0
L10B8:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x39B, 1
    say_93                 0, 0, 0x7F0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x82A
    op57
    ret_7
L115C:
    set_handler_55         L116C
    run_handler_56
    exit_0
L116C:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3244
    ret_7
L11C4:
    set_handler_55         L11D4
    run_handler_56
    exit_0
L11D4:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L316C
    ret_7
L122C:
    set_handler_55         L123C
    run_handler_56
    exit_0
L123C:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3094
    ret_7
L1294:
    set_handler_55         L12A4
    run_handler_56
    exit_0
L12A4:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L331C
    ret_7
L12FC:
    op115                  L1348, 0, 0xC1, 0
    flag_goto_47           L132C, 0x45B, 0
    set_handler_55         L134C
    run_handler_56
L132C:
    flag_goto_47           L1348, 0x45B, 1
    set_handler_55         L1400
    run_handler_56
L1348:
    exit_0
L134C:
    op58
    actor_set_pose_114     0, 1, 7, 0
    sound_play_43          0x1E
    sound_wait_44          0x1E
    actor_set_frame_79     0x15, 2, -1, 0
    wait_frames_11         0x3C
    actor_set_frame_79     0x15, 1, -1, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x7F2
    textbox_close_92
    flag_set_45            0x45B
    op132                  0, 0, -1, 7, 0, 7, 2
    op57
    ret_7
L1400:
    op58
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x7F3
    textbox_close_92
    op132                  0, 0, -1, 7, 0, 7, 2
    op57
    ret_7
L146C:
    set_handler_55         L1478
    exit_0
L1478:
    call_6                 L1740
    obj_destroy_51         0
    warp_70                0xD1, 2, 0
L1498:
    set_handler_55         L14A4
    exit_0
L14A4:
    call_6                 L1740
    obj_destroy_51         0
    warp_70                0xD1, 3, 0
L14C4:
    set_handler_55         L14D0
    exit_0
L14D0:
    call_6                 L1740
    obj_destroy_51         0
    warp_70                0xD3, 2, 0
L14F0:
    op158
    op153                  0, 0
    op176
    op57
L1508:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L15A8, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1588, 0, 0
    op175                  1
    branch5_5              L1590
L1588:
    op175                  0
L1590:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L15A8:
    wait_frames_11         0
    jump_1                 L1508
L15B8:
    set_handler_55         L15C4
    exit_0
L15C4:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1608, 0x77, 1
    goto_10                L1618
L1608:
    op57
    set_handler_55         0
    ret_7
L1618:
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
    spawn_slot_22          0, L460C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1740
    flag_goto_47           L1718, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1718:
    flag_goto_47           L1740, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1740:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L175C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1790:
    set_handler_55         L179C
    exit_0
L179C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1D2C, 0x65, 1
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
    flag_goto_47           L1C64, 0x577, 1
    flag_goto_47           L1C64, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1C64:
    flag_goto_47           L1D04, 0x453, 0
    flag_goto_47           L1C9C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1C9C:
    flag_goto_47           L1CC4, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1CC4:
    flag_goto_47           L1CEC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1CEC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1D04:
    flag_goto_47           L1D2C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1D2C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1D50:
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
    if_var_goto_21         L1E3C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1E3C:
    if_var_goto_21         L1E78, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1E78:
    if_var_goto_21         L1F70, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2F94
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2A9C
L1F70:
    set_handler_55         0
    ret_7
L1F7C:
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
    if_var_goto_21         L2068, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2068:
    if_var_goto_21         L2238, 0x5000, -1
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
    spawn_slot_22          0, L2FD4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2208, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L21E0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L21E0:
    flag_goto_47           L2208, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2208:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2A9C
L2238:
    set_handler_55         0
    ret_7
L2244:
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
    if_var_goto_21         L2330, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2330:
    if_var_goto_21         L2500, 0x5000, -1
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
    spawn_slot_22          0, L3014
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L24D0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L24A8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L24A8:
    flag_goto_47           L24D0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L24D0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2A9C
L2500:
    set_handler_55         0
    ret_7
L250C:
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
    if_var_goto_21         L25F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L25F8:
    if_var_goto_21         L27C8, 0x5000, -1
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
    spawn_slot_22          0, L3054
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2798, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2770, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2770:
    flag_goto_47           L2798, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2798:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2A9C
L27C8:
    set_handler_55         0
    ret_7
L27D4:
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
    if_var_goto_21         L28C0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L28C0:
    if_var_goto_21         L2A90, 0x5000, -1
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
    spawn_slot_22          0, L3054
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2A60, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2A38, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2A38:
    flag_goto_47           L2A60, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2A60:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2A9C
L2A90:
    set_handler_55         0
    ret_7
L2A9C:
    op19                   1, 0
    op97
    if_var_goto_21         L2AD4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2AD4:
    if_var_goto_21         L2AFC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2AFC:
    op153                  0, 0
    if_var_goto_21         L2B48, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2B48:
    if_var_goto_21         L2BA8, 1, 0
    flag_goto_47           L2B80, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2B80:
    flag_goto_47           L2BA8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2BA8:
    if_var_goto_21         L2BD0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2BD0:
    if_var_goto_21         L2BF8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2BF8:
    if_var_goto_21         L2C20, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2C20:
    if_var_goto_21         L2C48, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2C48:
    if_var_goto_21         L2C70, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2C70:
    if_var_goto_21         L2C98, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2C98:
    if_var_goto_21         L2CC0, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2CC0:
    if_var_goto_21         L2CE8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2CE8:
    if_var_goto_21         L2D10, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2D10:
    if_var_goto_21         L2D38, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2D38:
    if_var_goto_21         L2D60, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2D60:
    if_var_goto_21         L2D88, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2D88:
    if_var_goto_21         L2DB0, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2DB0:
    if_var_goto_21         L2DD8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2DD8:
    if_var_goto_21         L2E00, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2E00:
    if_var_goto_21         L2E28, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2E28:
    if_var_goto_21         L2E50, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2E50:
    if_var_goto_21         L2E78, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2E78:
    if_var_goto_21         L2EA0, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2EA0:
    if_var_goto_21         L2EC8, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2EC8:
    if_var_goto_21         L2EF0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2EF0:
    if_var_goto_21         L2F18, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2F18:
    if_var_goto_21         L2F40, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2F40:
    if_var_goto_21         L2F68, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2F68:
    if_var_goto_21         L2F90, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2F90:
    ret_7
L2F94:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2FD4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3014:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3054:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3094:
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
L316C:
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
L3244:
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
L331C:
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
L33F4:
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
L34CC:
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
L35A4:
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
L367C:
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
L3754:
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
L382C:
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
L3904:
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
L39DC:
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
L3AB4:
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
L3C48:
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
L3DDC:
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
    spawn_slot_22          0, L3ED8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3ED8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3F14:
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
    spawn_slot_22          0, L4010
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4010:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L404C:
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
    spawn_slot_22          0, L42B4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L42B4:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L42F0:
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
    spawn_slot_22          0, L4558
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4558:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4594:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L45D0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L460C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L465C:
    exit_0
.data
; data tables
    .word 0x880069, 0x680088, 0x7800A8, 0xB80067, 0x650070, 0x900078, 0xA80064, 0x12C00A8
    .word 0x300238, 0x2980191, 0x19200F0, 0x7800C8, 0xA80193, 0x1900068, 0xA00198, 0x1380258
    .word 0x120, 0x500178, 0x2980001, 0x20130, 0xD00058, 0x1D80003, 0x40108, 0xD001C8
    .word 0xB80005, 0x60138, 0x10000C8, 0x2500007, 0xFFFF003C, 0x1680000, 0x1490038, 0x1280048
    .word 0x1480038, 0x80028, 0xA800C8, 0xB800A8, 0xB00098, 0xA000B8, 0x480002, 0x2900B8
    .word 0x800C8, 0x2800B8, 0x300A8, 0x10001D8, 0x10801E8, 0x11001D8, 0x10801C8, 0x1C80004
    .word 0x1D800C8, 0x1C800D0, 0x1B800D8, 0x500D0, 0x13000B8, 0x13800C8, 0x14000B8, 0x13800A8
    .word 0xC80006, 0xD800F8, 0xC80100, 0xB80108, 0x70100, 0x380268, 0x480248, 0x400238
    .word 0x300258, 0x2E80001, 0x2C90118, 0x2A80128, 0x2C80118, 0xFFFF0108
