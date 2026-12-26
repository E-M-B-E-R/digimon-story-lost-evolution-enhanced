; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x46A8, 0x46E0, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x79, 0, 0
    op41                   0x1C
    op69                   L1600
    stage_trigger_99       -1, L17D8
    call_6                 L02A0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L17A4
    goto_10                L1538
L008C:
    flag_goto_47           L00DC, 0x680, 1
    flag_goto_47           L00DC, 0x683, 0
    actor_spawn_53         0x190, L0AD0, 0x12, 0x1CE, 3, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L012C, 0x6C5, 1
    flag_goto_47           L012C, 0x6C7, 0
    actor_spawn_53         0x191, L0D88, 0x13, 0x1DD, 5, 1, 7, 2, 0, 0, 0
L012C:
    flag_goto_47           L017C, 0x752, 1
    flag_goto_47           L017C, 0x756, 0
    actor_spawn_53         0x191, L1054, 0x13, 0x1F8, 5, 1, 7, 2, 0, 0, 0
L017C:
    flag_goto_47           L01CC, 0x7B8, 1
    flag_goto_47           L01CC, 0x7B9, 0
    actor_spawn_53         0x192, L46A4, 0x14, 0x199, 3, 0, 7, 2, 0, 0, 0
L01CC:
    flag_goto_47           L021C, 0x7B9, 1
    flag_goto_47           L021C, 0x7BA, 0
    actor_spawn_53         0x192, L12B4, 0x14, 0x199, 3, 1, 7, 2, 0, 0, 0
L021C:
    flag_goto_47           L025C, 0x801, 0
    actor_spawn_53         0x258, L1334, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L025C:
    flag_goto_47           L029C, 0x802, 0
    actor_spawn_53         0x259, L1408, 0x1A, 0x269, 3, 3, 7, 2, 0, 0, 0
L029C:
    ret_7
L02A0:
    op52                   0, L14E0, 1, 0
    op52                   1, L150C, 1, 0
    op52                   2, L02E0, 1, 0
    ret_7
L02E0:
    flag_goto_47           L030C, 0x7B8, 1
    flag_goto_47           L030C, 0x7B9, 0
    set_handler_55         L0310
    run_handler_56
L030C:
    exit_0
L0310:
    flag_set_45            0x9AE
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x14, 3, 3, 0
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
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         0xF
    op81                   0x14, 0, 0
    sound_play_43          0x6A
    op82                   0x14, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x199, 0xBB9
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x199, 0xBBA
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x199, 0xBBB
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_frame_79     8, 0x32, -1, 0
    wait_frames_11         0x3C
    sound_play_43          0xA
    op97
    op105
    op101                  0x90, 0x8F, -1, -1, -1
    op103                  0x27
    op104                  0xD
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0720, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x9AE
    flag_goto_47           L06F8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L06F8:
    flag_goto_47           L0720, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0720:
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     8, 1, 7, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x9AF
    actor_place_77         0x14, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x199, 0xBBC
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x91, -1, -1, 0x92
    op103                  0x27
    op104                  0xD
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L08F4, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x9AE
    flag_clear_46          0x9AF
    flag_goto_47           L08CC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L08CC:
    flag_goto_47           L08F4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L08F4:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x7B9
    op81                   0x14, 1, 0
    sound_play_43          0x6A
    op82                   0x14, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x199, 0xBBD
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_frame_79     8, 0, -1, 0
    wait_frames_11         0x3C
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x199, 0xBBE
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x14, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x75, 0x64, 0
    ret_7
L0AD0:
    flag_goto_47           L0AFC, 0x680, 1
    flag_goto_47           L0AFC, 0x683, 0
    set_handler_55         L0B1C
    run_handler_56
L0AFC:
    flag_goto_47           L0B18, 0x683, 1
    set_handler_55         L0D28
    run_handler_56
L0B18:
    exit_0
L0B1C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1CE, 0x9AF
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  0x3E, -1, 0x3D, -1, -1
    op103                  0x26
    op104                  0xD
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0C34, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L0C0C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0C0C:
    flag_goto_47           L0C34, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0C34:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1CE, 0x9B0
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x325, 1
    say_93                 0, 0, 0x9B1
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1CE, 0x9B2
    textbox_close_92
    flag_set_45            0x683
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0D28:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1CE, 0x9B3
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0D88:
    flag_goto_47           L0DB4, 0x6C5, 1
    flag_goto_47           L0DB4, 0x6C6, 0
    set_handler_55         L0DD4
    run_handler_56
L0DB4:
    flag_goto_47           L0DD0, 0x6C6, 1
    set_handler_55         L0FF4
    run_handler_56
L0DD0:
    exit_0
L0DD4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1DD, 0x9FC
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x43, -1, 0x44, -1
    op103                  0x26
    op104                  0xD
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0EEC, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L0EC4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0EC4:
    flag_goto_47           L0EEC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0EEC:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1DD, 0x9FD
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x330, 1
    say_93                 0, 0, 0x9FE
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1DD, 0x9FF
    textbox_close_92
    flag_set_45            0x6C6
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0FF4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1DD, 0xA00
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1054:
    flag_goto_47           L1080, 0x752, 1
    flag_goto_47           L1080, 0x754, 0
    set_handler_55         L10B0
    run_handler_56
L1080:
    flag_goto_47           L10AC, 0x754, 1
    flag_goto_47           L10AC, 0x756, 0
    set_handler_55         L1254
    run_handler_56
L10AC:
    exit_0
L10B0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1F8, 0xAAA
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x5A, 0x59, -1, -1
    op103                  0x26
    op104                  0xD
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L11C8, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L11A0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L11A0:
    flag_goto_47           L11C8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L11C8:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1F8, 0xAAB
    textbox_close_92
    flag_set_45            0x754
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1254:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1F8, 0xAAC
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L12B4:
    flag_goto_47           L12D0, 0x7B9, 1
    set_handler_55         L12D4
    run_handler_56
L12D0:
    exit_0
L12D4:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x199, 0xB17
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1334:
    flag_goto_47           L1364, 0x801, 0
    op115                  L1364, 0, 0xC1, 0
    set_handler_55         L1368
    run_handler_56
L1364:
    exit_0
L1368:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    op122                  0x5DC
    say_93                 0, 0, 0x7F1
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x801
    op57
    ret_7
L1408:
    flag_goto_47           L1438, 0x802, 0
    op115                  L1438, 0, 0xC1, 0
    set_handler_55         L143C
    run_handler_56
L1438:
    exit_0
L143C:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1A, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1A, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0xF5, 1
    say_93                 0, 0, 0x7ED
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x802
    op57
    ret_7
L14E0:
    set_handler_55         L14EC
    exit_0
L14EC:
    call_6                 L1788
    obj_destroy_51         0
    warp_70                0x74, 1, 0
L150C:
    set_handler_55         L1518
    exit_0
L1518:
    call_6                 L1788
    obj_destroy_51         0
    warp_70                0x72, 2, 0
L1538:
    op158
    op153                  0, 0
    op176
    op57
L1550:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L15F0, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L15D0, 0, 0
    op175                  1
    branch5_5              L15D8
L15D0:
    op175                  0
L15D8:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L15F0:
    wait_frames_11         0
    jump_1                 L1550
L1600:
    set_handler_55         L160C
    exit_0
L160C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1650, 0x77, 1
    goto_10                L1660
L1650:
    op57
    set_handler_55         0
    ret_7
L1660:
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
    spawn_slot_22          0, L4654
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1788
    flag_goto_47           L1760, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1760:
    flag_goto_47           L1788, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1788:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L17A4:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L17D8:
    set_handler_55         L17E4
    exit_0
L17E4:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1D74, 0x65, 1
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
    flag_goto_47           L1CAC, 0x577, 1
    flag_goto_47           L1CAC, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1CAC:
    flag_goto_47           L1D4C, 0x453, 0
    flag_goto_47           L1CE4, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1CE4:
    flag_goto_47           L1D0C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1D0C:
    flag_goto_47           L1D34, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1D34:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1D4C:
    flag_goto_47           L1D74, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1D74:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1D98:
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
    if_var_goto_21         L1E84, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1E84:
    if_var_goto_21         L1EC0, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1EC0:
    if_var_goto_21         L1FB8, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2FDC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2AE4
L1FB8:
    set_handler_55         0
    ret_7
L1FC4:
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
    if_var_goto_21         L20B0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L20B0:
    if_var_goto_21         L2280, 0x5000, -1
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
    spawn_slot_22          0, L301C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2250, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2228, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2228:
    flag_goto_47           L2250, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2250:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2AE4
L2280:
    set_handler_55         0
    ret_7
L228C:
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
    if_var_goto_21         L2378, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2378:
    if_var_goto_21         L2548, 0x5000, -1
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
    spawn_slot_22          0, L305C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2518, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L24F0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L24F0:
    flag_goto_47           L2518, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2518:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2AE4
L2548:
    set_handler_55         0
    ret_7
L2554:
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
    if_var_goto_21         L2640, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2640:
    if_var_goto_21         L2810, 0x5000, -1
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
    spawn_slot_22          0, L309C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L27E0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L27B8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L27B8:
    flag_goto_47           L27E0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L27E0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2AE4
L2810:
    set_handler_55         0
    ret_7
L281C:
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
    if_var_goto_21         L2908, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2908:
    if_var_goto_21         L2AD8, 0x5000, -1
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
    spawn_slot_22          0, L309C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2AA8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2A80, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2A80:
    flag_goto_47           L2AA8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2AA8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2AE4
L2AD8:
    set_handler_55         0
    ret_7
L2AE4:
    op19                   1, 0
    op97
    if_var_goto_21         L2B1C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2B1C:
    if_var_goto_21         L2B44, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2B44:
    op153                  0, 0
    if_var_goto_21         L2B90, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2B90:
    if_var_goto_21         L2BF0, 1, 0
    flag_goto_47           L2BC8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2BC8:
    flag_goto_47           L2BF0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2BF0:
    if_var_goto_21         L2C18, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2C18:
    if_var_goto_21         L2C40, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2C40:
    if_var_goto_21         L2C68, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2C68:
    if_var_goto_21         L2C90, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2C90:
    if_var_goto_21         L2CB8, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2CB8:
    if_var_goto_21         L2CE0, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2CE0:
    if_var_goto_21         L2D08, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2D08:
    if_var_goto_21         L2D30, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2D30:
    if_var_goto_21         L2D58, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2D58:
    if_var_goto_21         L2D80, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2D80:
    if_var_goto_21         L2DA8, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2DA8:
    if_var_goto_21         L2DD0, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2DD0:
    if_var_goto_21         L2DF8, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2DF8:
    if_var_goto_21         L2E20, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2E20:
    if_var_goto_21         L2E48, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2E48:
    if_var_goto_21         L2E70, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2E70:
    if_var_goto_21         L2E98, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2E98:
    if_var_goto_21         L2EC0, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2EC0:
    if_var_goto_21         L2EE8, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2EE8:
    if_var_goto_21         L2F10, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2F10:
    if_var_goto_21         L2F38, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2F38:
    if_var_goto_21         L2F60, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2F60:
    if_var_goto_21         L2F88, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2F88:
    if_var_goto_21         L2FB0, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2FB0:
    if_var_goto_21         L2FD8, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2FD8:
    ret_7
L2FDC:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L301C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L305C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L309C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L30DC:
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
L31B4:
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
L328C:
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
L3364:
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
L343C:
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
L3514:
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
L35EC:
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
L36C4:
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
L379C:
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
L3874:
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
L394C:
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
L3A24:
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
L3AFC:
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
L3C90:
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
L3E24:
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
    spawn_slot_22          0, L3F20
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3F20:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3F5C:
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
    spawn_slot_22          0, L4058
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4058:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4094:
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
    spawn_slot_22          0, L42FC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L42FC:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4338:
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
    spawn_slot_22          0, L45A0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L45A0:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L45DC:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4618:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4654:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L46A4:
    exit_0
.data
; data tables
    .word 0x1000065, 0x640058, 0x680120, 0xF00192, 0x1910050, 0x13802A0, 0x1300190, 0x2590130
    .word 0x580060, 0x1D00258, 0x50, 0x5802A0, 0x600001, 0xFFFF0128, 0x2F00000, 0x2D10040
    .word 0x2B00050, 0x2D00040, 0x10030, 0x1100050, 0x1200031, 0x1100010, 0x1000030, 0x1400002
    .word 0x1200068, 0x1100078, 0x1300070, 0xFFFF0060
