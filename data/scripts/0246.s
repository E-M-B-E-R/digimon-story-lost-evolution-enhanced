; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5E20, 0x5ED6, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xFA, 0, 0
    op41                   0x21
    op69                   L2D78
    stage_trigger_99       -1, L2F50
    call_6                 L02D0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L2F1C
    goto_10                L2CB0
L008C:
    flag_goto_47           L011C, 0x77A, 1
    flag_goto_47           L011C, 0x77B, 1
    flag_goto_47           L011C, 0x77C, 0
    actor_spawn_53         0x190, L5E1C, 0x12, 0x212, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x191, L5E1C, 0x13, 0x213, 1, 0, 7, 2, 0, 0, 0
L011C:
    flag_goto_47           L01EC, 0x7A1, 1
    flag_goto_47           L016C, 0x7A2, 0
    actor_spawn_53         0x193, L5E1C, 0x14, 0x235, 3, 0, 7, 2, 0, 0, 0
L016C:
    flag_goto_47           L01AC, 0x7A3, 0
    actor_spawn_53         0x194, L5E1C, 0x15, 0x236, 3, 0, 7, 2, 0, 0, 0
L01AC:
    flag_goto_47           L01EC, 0x7A4, 0
    actor_spawn_53         0x195, L5E1C, 0x16, 0x208, 5, 0, 7, 2, 0, 0, 0
L01EC:
    flag_goto_47           L023C, 0x7A4, 1
    flag_goto_47           L023C, 0x7A6, 0
    actor_spawn_53         0x6B, L29C0, 0x17, 0x237, 5, 1, 7, 2, 0, 0, 0
L023C:
    flag_goto_47           L028C, 0x779, 1
    flag_goto_47           L028C, 0x77A, 0
    actor_spawn_53         0x192, L2568, 0x18, 0x26B, 0, 3, 7, 2, 0, 0, 0
L028C:
    flag_goto_47           L02CC, 0x841, 0
    actor_spawn_53         0x258, L2A40, 0x1B, 0x26A, 3, 3, 7, 2, 0, 0, 0
L02CC:
    ret_7
L02D0:
    op52                   0, L2C00, 1, 0
    op52                   1, L2C2C, 1, 0
    op52                   2, L2C58, 1, 0
    op52                   3, L2C84, 1, 0
    op52                   4, L0374, 1, 0
    op52                   5, L0E54, 1, 0
    op52                   6, L1394, 1, 0
    op52                   7, L18CC, 1, 0
    ret_7
L0374:
    flag_goto_47           L03B0, 0x77A, 1
    flag_goto_47           L03B0, 0x77B, 1
    flag_goto_47           L03B0, 0x77C, 0
    set_handler_55         L03E0
    run_handler_56
L03B0:
    flag_goto_47           L03DC, 0x7A4, 1
    flag_goto_47           L03DC, 0x7A5, 0
    set_handler_55         L1E30
    run_handler_56
L03DC:
    exit_0
L03E0:
    flag_set_45            0x9A2
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 1, 0
    actor_set_pose_114     0x13, 3, 1, 0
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
    actor_set_pose_114     0, 1, 1, 0
    actor_spawn_53         0x68, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         0xF
    op81                   0x12, 0, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x13, 3, 5, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_place_77         8, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x212, 0xB8C
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x213, 0xB8D
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x212, 0xB8E
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0x3C
    msg_setup_110          1, 0, 1, 0xB90, 0xB91, 0xB90, 0xB8F
    actor_set_frame_79     8, 0x38, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    op81                   0x12, 3, 0
    op81                   0x13, 3, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    op82                   0x13, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x213, 0xB92
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x212, 0xB93
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  0x7D, -1, -1, -1, 0x7E
    op103                  0x27
    op104                  0x15
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0958, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x9A2
    flag_goto_47           L0930, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0930:
    flag_goto_47           L0958, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0958:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x77C
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x212, 0xB94
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x213, 0xB95
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x212, 0xB96
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L0DE4
    sound_play_43          0x65
    actor_place_77         0x12, -1, 0, 0, 0
    wait_actor_idle_78     0x12, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x213, 0xB97
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x213, 0xB98
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    spawn_slot_22          1, L0E1C
    sound_play_43          0x65
    actor_place_77         0x13, -1, 0, 0, 0
    wait_actor_idle_78     0x13, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    actor_spawn_53         0x6A, 0, 9, 0x26B, 0, 2, 7, 2, 0, 0, 0
    sound_play_43          0x1D
    sound_wait_44          0x1D
    wait_frames_11         0xF
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    op83                   9, 0
    sound_play_43          0x76
    sound_wait_44          0x76
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    wait_frames_11         0xF
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x344, 1
    say_93                 0, 0, 0xB99
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0x1E
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x12, 0
    op83                   0x13, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xF6, 0x6B, 0
    ret_7
L0DE4:
    obj_create_59          0, 0x9E1, 0, 0x240, 0x90, 0xF, 0, 0x78, 2, 0
    wait_frames_11         0x5A
    exit_0
L0E1C:
    obj_create_59          0, 0x9E1, 0, 0x260, 0xA0, 0xF, 0, 0x78, 2, 0
    wait_frames_11         0x5A
    exit_0
L0E54:
    flag_goto_47           L0E80, 0x7A1, 1
    flag_goto_47           L0E80, 0x7A2, 0
    set_handler_55         L0E84
    run_handler_56
L0E80:
    exit_0
L0E84:
    flag_set_45            0x9A6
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
    actor_place_77         0, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x6C, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_set_72          0x164, 0x144, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x235, 0xBA7
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_frame_79     8, 0x32, -1, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x235, 0xBA8
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x81, 0x82, -1
    op103                  0x26
    op104                  0x15
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1180, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x9A6
    flag_goto_47           L1158, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1158:
    flag_goto_47           L1180, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1180:
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     8, 1, 7, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x7A2
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x235, 0xBA9
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x235, 0xBAA
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_place_77         0x14, -1, 0x73, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x74, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x194, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 7, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x14, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xF6, 0x6C, 0
    ret_7
L1394:
    flag_goto_47           L13C0, 0x7A2, 1
    flag_goto_47           L13C0, 0x7A3, 0
    set_handler_55         L13C4
    run_handler_56
L13C0:
    exit_0
L13C4:
    flag_set_45            0x9A8
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x15, 3, 3, 0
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
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x6D, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    wait_frames_11         0xF
    actor_place_77         0x15, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0x15, 0
    actor_set_pose_114     0x15, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x236, 0xBAB
    textbox_close_92
    actor_set_pose_114     0x15, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x83, 0x84, -1
    op103                  0x26
    op104                  0x15
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L167C, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x9A8
    flag_goto_47           L1654, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1654:
    flag_goto_47           L167C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L167C:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x7A3
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x236, 0xBAC
    textbox_close_92
    actor_set_pose_114     0x15, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    op81                   0x15, 0, 0
    sound_play_43          0x6A
    op82                   0x15, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x236, 0xBAD
    textbox_close_92
    actor_set_pose_114     0x15, 3, -1, 0
    actor_place_77         0x15, -1, 0x194, 0x2000, 0
    wait_actor_idle_78     0x15, 0
    actor_place_77         0x15, -1, 0x75, 0x2000, 0
    wait_actor_idle_78     0x15, 0
    actor_place_77         0x15, -1, 0x76, 0x2000, 0
    wait_actor_idle_78     0x15, 0
    actor_place_77         0x15, -1, 0x6F, 0xA000, 0
    wait_actor_idle_78     0x15, 0
    actor_set_pose_114     0x15, 3, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x15, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xF6, 0x6D, 0
    ret_7
L18CC:
    flag_goto_47           L18F8, 0x7A3, 1
    flag_goto_47           L18F8, 0x7A4, 0
    set_handler_55         L18FC
    run_handler_56
L18F8:
    exit_0
L18FC:
    flag_set_45            0x9AA
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x16, 3, 5, 0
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
    actor_set_pose_114     0, 1, 1, 0
    actor_spawn_53         0x6F, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_place_77         0x16, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0x16, 0
    actor_set_pose_114     0x16, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x208, 0xBAE
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x208, 0xBAF
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x85, 0x86, -1
    op103                  0x26
    op104                  0x15
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1C4C, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x9AA
    flag_goto_47           L1C24, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1C24:
    flag_goto_47           L1C4C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1C4C:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x7A4
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x208, 0xBB0
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    op81                   0x16, 5, 0
    sound_play_43          0x6A
    op82                   0x16, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x208, 0xBB1
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    actor_place_77         0x16, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0x16, 0
    actor_set_pose_114     0x16, 3, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x16, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xF6, 0x6F, 0
    ret_7
L1E30:
    flag_set_45            0x9AC
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x17, 3, 5, 0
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
    actor_set_pose_114     0, 1, 1, 0
    actor_spawn_53         0x68, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    wait_frames_11         0xF
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    camera_look_at_74      0x17, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x17, 4, -1, 0
    say_93                 0x17, 0x237, 0xBB2
    textbox_close_92
    actor_set_pose_114     0x17, 3, -1, 0
    actor_place_77         8, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0x1E
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x17, 4, -1, 0
    say_93                 0x17, 0x237, 0xBB3
    textbox_close_92
    actor_set_pose_114     0x17, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x87, 0x88, -1
    op103                  0x27
    op104                  0x15
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L21BC, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x9AC
    flag_goto_47           L2194, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2194:
    flag_goto_47           L21BC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L21BC:
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x191, L5E1C, 0x14, 0x235, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0x14, 3, 5, 0
    actor_spawn_53         0x72, L5E1C, 0x15, 0x236, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0x15, 3, 5, 0
    actor_spawn_53         0x71, L5E1C, 0x16, 0x208, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0x16, 3, 5, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x7A5
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x17, 4, -1, 0
    say_93                 0x17, 0x237, 0xBB4
    textbox_close_92
    actor_set_pose_114     0x17, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    actor_set_pose_114     8, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x236, 0xBB5
    textbox_close_92
    actor_set_pose_114     0x15, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x235, 0xBB6
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x208, 0xBB7
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x17, 4, -1, 0
    say_93                 0x17, 0x237, 0xBB8
    textbox_close_92
    actor_set_pose_114     0x17, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x14, 0
    op83                   0x15, 0
    op83                   0x16, 0
    op83                   0x17, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xF6, 0x69, 0
    ret_7
L2568:
    set_handler_55         L2578
    run_handler_56
    exit_0
L2578:
    op58
    op83                   0x18, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x342, 1
    say_93                 0, 0, 0xAD2
    sound_wait_44          0x7F
    op95                   -1
    textbox_close_92
    flag_set_45            0x77A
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
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x192, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         0xF
    actor_spawn_53         0x64, 0, 9, 0x212, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    wait_frames_11         0xF
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    actor_place_77         8, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     0, 1, 3, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xF6, 0x66, 0
    set_handler_55         0
    ret_7
L29C0:
    flag_goto_47           L29DC, 0x7A5, 1
    set_handler_55         L29E0
    run_handler_56
L29DC:
    exit_0
L29E0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x237, 0xAF9
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2A40:
    flag_goto_47           L2A70, 0x841, 0
    op115                  L2A70, 0, 0xC1, 0
    set_handler_55         L2A74
    run_handler_56
L2A70:
    exit_0
L2A74:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    sound_play_43          0xA
    op97
    op105
    op101                  0x13F, -1, 0x13E, -1, 0x140
    op103                  0x27
    op104                  0x15
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L2B70, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L2B48, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2B48:
    flag_goto_47           L2B70, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2B70:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x31, 1
    say_93                 0, 0, 0x7E9
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x841
    op57
    ret_7
L2C00:
    set_handler_55         L2C0C
    exit_0
L2C0C:
    call_6                 L2F00
    obj_destroy_51         0
    warp_70                0xF2, 0, 0
L2C2C:
    set_handler_55         L2C38
    exit_0
L2C38:
    call_6                 L2F00
    obj_destroy_51         0
    warp_70                0xF3, 0, 0
L2C58:
    set_handler_55         L2C64
    exit_0
L2C64:
    call_6                 L2F00
    obj_destroy_51         0
    warp_70                0xF5, 1, 0
L2C84:
    set_handler_55         L2C90
    exit_0
L2C90:
    call_6                 L2F00
    obj_destroy_51         0
    warp_70                0xF5, 0, 0
L2CB0:
    op158
    op153                  0, 0
    op176
    op57
L2CC8:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L2D68, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L2D48, 0, 0
    op175                  1
    branch5_5              L2D50
L2D48:
    op175                  0
L2D50:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L2D68:
    wait_frames_11         0
    jump_1                 L2CC8
L2D78:
    set_handler_55         L2D84
    exit_0
L2D84:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L2DC8, 0x77, 1
    goto_10                L2DD8
L2DC8:
    op57
    set_handler_55         0
    ret_7
L2DD8:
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
    spawn_slot_22          0, L5DCC
    wait_frames_11         0x5A
    op26                   0
    call_6                 L2F00
    flag_goto_47           L2ED8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L2ED8:
    flag_goto_47           L2F00, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L2F00:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2F1C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2F50:
    set_handler_55         L2F5C
    exit_0
L2F5C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L34EC, 0x65, 1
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
    flag_goto_47           L3424, 0x577, 1
    flag_goto_47           L3424, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L3424:
    flag_goto_47           L34C4, 0x453, 0
    flag_goto_47           L345C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L345C:
    flag_goto_47           L3484, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3484:
    flag_goto_47           L34AC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L34AC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L34C4:
    flag_goto_47           L34EC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L34EC:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L3510:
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
    if_var_goto_21         L35FC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L35FC:
    if_var_goto_21         L3638, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3638:
    if_var_goto_21         L3730, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4754
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L425C
L3730:
    set_handler_55         0
    ret_7
L373C:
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
    if_var_goto_21         L3828, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3828:
    if_var_goto_21         L39F8, 0x5000, -1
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
    spawn_slot_22          0, L4794
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L39C8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L39A0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L39A0:
    flag_goto_47           L39C8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L39C8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L425C
L39F8:
    set_handler_55         0
    ret_7
L3A04:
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
    if_var_goto_21         L3AF0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3AF0:
    if_var_goto_21         L3CC0, 0x5000, -1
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
    spawn_slot_22          0, L47D4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3C90, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3C68, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3C68:
    flag_goto_47           L3C90, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3C90:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L425C
L3CC0:
    set_handler_55         0
    ret_7
L3CCC:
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
    if_var_goto_21         L3DB8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3DB8:
    if_var_goto_21         L3F88, 0x5000, -1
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
    spawn_slot_22          0, L4814
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3F58, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3F30, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3F30:
    flag_goto_47           L3F58, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3F58:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L425C
L3F88:
    set_handler_55         0
    ret_7
L3F94:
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
    if_var_goto_21         L4080, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4080:
    if_var_goto_21         L4250, 0x5000, -1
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
    spawn_slot_22          0, L4814
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4220, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L41F8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L41F8:
    flag_goto_47           L4220, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4220:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L425C
L4250:
    set_handler_55         0
    ret_7
L425C:
    op19                   1, 0
    op97
    if_var_goto_21         L4294, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L4294:
    if_var_goto_21         L42BC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L42BC:
    op153                  0, 0
    if_var_goto_21         L4308, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L4308:
    if_var_goto_21         L4368, 1, 0
    flag_goto_47           L4340, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4340:
    flag_goto_47           L4368, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4368:
    if_var_goto_21         L4390, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L4390:
    if_var_goto_21         L43B8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L43B8:
    if_var_goto_21         L43E0, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L43E0:
    if_var_goto_21         L4408, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L4408:
    if_var_goto_21         L4430, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L4430:
    if_var_goto_21         L4458, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L4458:
    if_var_goto_21         L4480, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L4480:
    if_var_goto_21         L44A8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L44A8:
    if_var_goto_21         L44D0, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L44D0:
    if_var_goto_21         L44F8, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L44F8:
    if_var_goto_21         L4520, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L4520:
    if_var_goto_21         L4548, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L4548:
    if_var_goto_21         L4570, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L4570:
    if_var_goto_21         L4598, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L4598:
    if_var_goto_21         L45C0, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L45C0:
    if_var_goto_21         L45E8, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L45E8:
    if_var_goto_21         L4610, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L4610:
    if_var_goto_21         L4638, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L4638:
    if_var_goto_21         L4660, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L4660:
    if_var_goto_21         L4688, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L4688:
    if_var_goto_21         L46B0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L46B0:
    if_var_goto_21         L46D8, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L46D8:
    if_var_goto_21         L4700, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L4700:
    if_var_goto_21         L4728, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L4728:
    if_var_goto_21         L4750, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L4750:
    ret_7
L4754:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4794:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L47D4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4814:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4854:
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
L492C:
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
L4A04:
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
L4ADC:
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
L4BB4:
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
L4C8C:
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
L4D64:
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
L4E3C:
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
L4F14:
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
L4FEC:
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
L50C4:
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
L519C:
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
L5274:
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
L5408:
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
L559C:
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
    spawn_slot_22          0, L5698
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5698:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L56D4:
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
    spawn_slot_22          0, L57D0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L57D0:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L580C:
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
    spawn_slot_22          0, L5A74
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5A74:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L5AB0:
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
    spawn_slot_22          0, L5D18
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5D18:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L5D54:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L5D90:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L5DCC:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5E1C:
    exit_0
.data
; data tables
    .word 0x1A00076, 0x7500F0, 0x1500140, 0x1900074, 0x730188, 0x1A801B0, 0x2200072, 0x710080
    .word 0xB00280, 0x1E00070, 0x6F00D0, 0xE001C0, 0x150006E, 0x6D0168, 0x1780170, 0x1F0006C
    .word 0x6B01D8, 0xA00240, 0x250006A, 0x690098, 0xB00220, 0x2100068, 0x6700B8, 0xA000B0
    .word 0xB00066, 0x650098, 0xC80070, 0x100064, 0x19500F8, 0xC00200, 0x1300194, 0x1930158
    .word 0x1B001C0, 0x900192, 0x1910088, 0xA00260, 0x2400190, 0x2580090, 0x6000E0, 0x2A00000
    .word 0x101A0, 0x2B80150, 0x600002, 0x30200, 0xD00060, 0x7FFFF, 0xF001C0, 0xE001A0
    .word 0xD801B0, 0xE801D0, 0x1800006, 0x1900170, 0x1700178, 0x1600188, 0x50180, 0x1D00200
    .word 0x1D80210, 0x1E801F0, 0x1E001E0, 0x2F00000, 0x2D101B8, 0x2B001C8, 0x2D001B8, 0x101A8
    .word 0x2D001A0, 0x2E00181, 0x2D00160, 0x2C00180, 0x500002, 0x310218, 0x100228, 0x300218
    .word 0x30208, 0xE80050, 0xF80031, 0xE80010, 0xD80030, 0x2100004, 0x1F000C8, 0x20000B8
    .word 0x22000B0, 0xFFFF00C0
