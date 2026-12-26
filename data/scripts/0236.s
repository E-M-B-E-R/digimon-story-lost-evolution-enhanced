; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x40A8, 0x411C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xF0, 0, 0
    op41                   0x1E
    op69                   L1000
    stage_trigger_99       -1, L11D8
    call_6                 L0250
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L11A4
    goto_10                L0F38
L008C:
    flag_goto_47           L00FC, 0x9D2, 0
    actor_spawn_53         0x1F5, L40A4, 0x13, 0x26E, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L40A4, 0x14, 0x271, 4, 3, 7, 2, 0, 0, 0
L00FC:
    flag_goto_47           L016C, 0x9D2, 1
    actor_spawn_53         0x1F5, L40A4, 0x1A, 0x270, 0, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L40A4, 0x19, 0x271, 5, 3, 7, 2, 0, 0, 0
L016C:
    flag_goto_47           L01AC, 0x836, 0
    actor_spawn_53         0x258, L05E8, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L01AC:
    flag_goto_47           L01FC, 0x797, 1
    flag_goto_47           L01FC, 0x798, 0
    actor_spawn_53         0x190, L036C, 0x12, 0x211, 3, 1, 7, 2, 0, 0, 0
L01FC:
    flag_goto_47           L024C, 0x799, 1
    flag_goto_47           L024C, 0x79A, 0
    actor_spawn_53         0x190, L036C, 0x12, 0x211, 3, 1, 7, 2, 0, 0, 0
L024C:
    ret_7
L0250:
    op52                   0, L0EE0, 1, 0
    op52                   1, L0F0C, 1, 0
    op52                   2, L06C0, 3, 0
    op52                   3, L0728, 3, 0
    op52                   4, L0790, 3, 0
    op52                   5, L07F8, 3, 0
    op52                   6, L0860, 3, 0
    op52                   7, L08C8, 3, 0
    op52                   8, L0930, 3, 0
    op52                   9, L0998, 3, 0
    op52                   0xA, L0A00, 3, 0
    op52                   0xB, L0A68, 3, 0
    op52                   0xC, L0AD0, 3, 0
    op52                   0xD, L0B38, 3, 0
    ret_7
L036C:
    flag_goto_47           L0398, 0x797, 1
    flag_goto_47           L0398, 0x798, 0
    set_handler_55         L0400
    run_handler_56
L0398:
    flag_goto_47           L03B4, 0x798, 1
    set_handler_55         L0468
    run_handler_56
L03B4:
    flag_goto_47           L03E0, 0x799, 1
    flag_goto_47           L03E0, 0x79A, 0
    set_handler_55         L04C8
    run_handler_56
L03E0:
    flag_goto_47           L03FC, 0x79A, 1
    set_handler_55         L0588
    run_handler_56
L03FC:
    exit_0
L0400:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x211, 0xAED
    textbox_close_92
    flag_set_45            0x798
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0468:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x211, 0xAEE
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L04C8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x211, 0xAEF
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x346, 1
    say_93                 0, 0, 0xAF0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x79A
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0588:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x211, 0xAF1
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L05E8:
    flag_goto_47           L0618, 0x836, 0
    op115                  L0618, 0, 0xC1, 0
    set_handler_55         L061C
    run_handler_56
L0618:
    exit_0
L061C:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x38E, 1
    say_93                 0, 0, 0x7F0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x836
    op57
    ret_7
L06C0:
    set_handler_55         L06D0
    run_handler_56
    exit_0
L06D0:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 2, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2C8C
    ret_7
L0728:
    set_handler_55         L0738
    run_handler_56
    exit_0
L0738:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2BB4
    ret_7
L0790:
    set_handler_55         L07A0
    run_handler_56
    exit_0
L07A0:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2C8C
    ret_7
L07F8:
    set_handler_55         L0808
    run_handler_56
    exit_0
L0808:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2BB4
    ret_7
L0860:
    set_handler_55         L0870
    run_handler_56
    exit_0
L0870:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2C8C
    ret_7
L08C8:
    set_handler_55         L08D8
    run_handler_56
    exit_0
L08D8:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 7, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2BB4
    ret_7
L0930:
    set_handler_55         L0940
    run_handler_56
    exit_0
L0940:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2C8C
    ret_7
L0998:
    set_handler_55         L09A8
    run_handler_56
    exit_0
L09A8:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 9, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2BB4
    ret_7
L0A00:
    set_handler_55         L0A10
    run_handler_56
    exit_0
L0A10:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 0xA, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3690
    ret_7
L0A68:
    set_handler_55         L0A78
    run_handler_56
    exit_0
L0A78:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 0xB, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L34FC
    ret_7
L0AD0:
    set_handler_55         L0AE0
    run_handler_56
    exit_0
L0AE0:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L34FC
    ret_7
L0B38:
    flag_goto_47           L0B54, 0x9D2, 0
    set_handler_55         L0B58
    run_handler_56
L0B54:
    exit_0
L0B58:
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
    actor_set_pose_114     0, 1, 7, 0
    op141                  L0E38, 0x38E, 1
    flag_set_45            0x9D2
    op118                  0x18
    actor_set_frame_79     0x14, 6, -1, 0
    sound_play_43          0x6C
    op80                   0x14, 0
    sound_wait_44          0x6C
    actor_set_frame_79     0x14, 5, -1, 0
    wait_frames_11         0xF
    camera_look_at_74      0x13, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     0x13, 2, -1, 0
    sound_play_43          0x61
    op80                   0x13, 0
    sound_wait_44          0x61
    actor_set_frame_79     0x13, 1, -1, 0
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
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    call_6                 L1188
    obj_destroy_51         0
    warp_70                0xEC, 0x1FF, 0
    branch5_5              L0EDC
L0E38:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x758
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L0EDC:
    ret_7
L0EE0:
    set_handler_55         L0EEC
    exit_0
L0EEC:
    call_6                 L1188
    obj_destroy_51         0
    warp_70                0xEB, 0, 0
L0F0C:
    set_handler_55         L0F18
    exit_0
L0F18:
    call_6                 L1188
    obj_destroy_51         0
    warp_70                0xED, 0, 0
L0F38:
    op158
    op153                  0, 0
    op176
    op57
L0F50:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0FF0, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0FD0, 0, 0
    op175                  1
    branch5_5              L0FD8
L0FD0:
    op175                  0
L0FD8:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0FF0:
    wait_frames_11         0
    jump_1                 L0F50
L1000:
    set_handler_55         L100C
    exit_0
L100C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1050, 0x77, 1
    goto_10                L1060
L1050:
    op57
    set_handler_55         0
    ret_7
L1060:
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
    spawn_slot_22          0, L4054
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1188
    flag_goto_47           L1160, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1160:
    flag_goto_47           L1188, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1188:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L11A4:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L11D8:
    set_handler_55         L11E4
    exit_0
L11E4:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1774, 0x65, 1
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
    flag_goto_47           L16AC, 0x577, 1
    flag_goto_47           L16AC, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L16AC:
    flag_goto_47           L174C, 0x453, 0
    flag_goto_47           L16E4, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L16E4:
    flag_goto_47           L170C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L170C:
    flag_goto_47           L1734, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1734:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L174C:
    flag_goto_47           L1774, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1774:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1798:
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
    if_var_goto_21         L1884, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1884:
    if_var_goto_21         L18C0, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L18C0:
    if_var_goto_21         L19B8, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L29DC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L24E4
L19B8:
    set_handler_55         0
    ret_7
L19C4:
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
    if_var_goto_21         L1AB0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1AB0:
    if_var_goto_21         L1C80, 0x5000, -1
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
    spawn_slot_22          0, L2A1C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1C50, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1C28, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1C28:
    flag_goto_47           L1C50, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1C50:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L24E4
L1C80:
    set_handler_55         0
    ret_7
L1C8C:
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
    if_var_goto_21         L1D78, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1D78:
    if_var_goto_21         L1F48, 0x5000, -1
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
    spawn_slot_22          0, L2A5C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1F18, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1EF0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1EF0:
    flag_goto_47           L1F18, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1F18:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L24E4
L1F48:
    set_handler_55         0
    ret_7
L1F54:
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
    if_var_goto_21         L2040, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2040:
    if_var_goto_21         L2210, 0x5000, -1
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
    spawn_slot_22          0, L2A9C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L21E0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L21B8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L21B8:
    flag_goto_47           L21E0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L21E0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L24E4
L2210:
    set_handler_55         0
    ret_7
L221C:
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
    if_var_goto_21         L2308, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2308:
    if_var_goto_21         L24D8, 0x5000, -1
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
    spawn_slot_22          0, L2A9C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L24A8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2480, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2480:
    flag_goto_47           L24A8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L24A8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L24E4
L24D8:
    set_handler_55         0
    ret_7
L24E4:
    op19                   1, 0
    op97
    if_var_goto_21         L251C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L251C:
    if_var_goto_21         L2544, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2544:
    op153                  0, 0
    if_var_goto_21         L2590, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2590:
    if_var_goto_21         L25F0, 1, 0
    flag_goto_47           L25C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L25C8:
    flag_goto_47           L25F0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L25F0:
    if_var_goto_21         L2618, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2618:
    if_var_goto_21         L2640, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2640:
    if_var_goto_21         L2668, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2668:
    if_var_goto_21         L2690, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2690:
    if_var_goto_21         L26B8, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L26B8:
    if_var_goto_21         L26E0, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L26E0:
    if_var_goto_21         L2708, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2708:
    if_var_goto_21         L2730, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2730:
    if_var_goto_21         L2758, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2758:
    if_var_goto_21         L2780, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2780:
    if_var_goto_21         L27A8, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L27A8:
    if_var_goto_21         L27D0, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L27D0:
    if_var_goto_21         L27F8, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L27F8:
    if_var_goto_21         L2820, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2820:
    if_var_goto_21         L2848, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2848:
    if_var_goto_21         L2870, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2870:
    if_var_goto_21         L2898, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2898:
    if_var_goto_21         L28C0, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L28C0:
    if_var_goto_21         L28E8, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L28E8:
    if_var_goto_21         L2910, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2910:
    if_var_goto_21         L2938, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2938:
    if_var_goto_21         L2960, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2960:
    if_var_goto_21         L2988, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2988:
    if_var_goto_21         L29B0, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L29B0:
    if_var_goto_21         L29D8, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L29D8:
    ret_7
L29DC:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2A1C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2A5C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2A9C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2ADC:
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
L2BB4:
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
L2C8C:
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
L2D64:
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
L2E3C:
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
L2F14:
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
L2FEC:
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
L30C4:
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
L319C:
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
L3274:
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
L334C:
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
L3424:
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
L34FC:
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
L3690:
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
L3824:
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
    spawn_slot_22          0, L3920
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3920:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L395C:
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
    spawn_slot_22          0, L3A58
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3A58:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A94:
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
    spawn_slot_22          0, L3CFC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3CFC:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3D38:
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
    spawn_slot_22          0, L3FA0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3FA0:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3FDC:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4018:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4054:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L40A4:
    exit_0
.data
; data tables
    .word 0xF00258, 0x1FF0088, 0x1240328, 0x31001FE, 0x1F50118, 0xD802D0, 0x30001F4, 0x1900110
    .word 0xF00220, 0x3000000, 0x100C0, 0x1800100, 0x2B00002, 0x300A0, 0x6802A0, 0x1E00004
    .word 0x50198, 0x16001D0, 0x1600006, 0x70128, 0xF00150, 0xA00008, 0x90118, 0xE00090
    .word 0x1D0000A, 0xB0060, 0x980240, 0x280000C, 0xFFFF0108, 0x3100000, 0x32000A8, 0x34000A0
    .word 0x33000B0, 0x100B8, 0x1A000E0, 0x19000C0, 0x18800D0, 0x19800F0, 0x2B00002, 0x2C00098
    .word 0x2B000A0, 0x2A000A8, 0xC00A0, 0x1000280, 0x1080290, 0x1100280, 0x1080270, 0x2A00003
    .word 0x2B00060, 0x2A00068, 0x2900070, 0x40068, 0x19001E0, 0x19801F0, 0x1A001E0, 0x19801D0
    .word 0x1D00005, 0x1E00158, 0x1D00160, 0x1C00168, 0x60160, 0x1200160, 0x1280170, 0x1300160
    .word 0x1280150, 0x1500007, 0x16000E8, 0x15000F0, 0x14000F8, 0x800F0, 0x11000A0, 0x11800B0
    .word 0x12000A0, 0x1180090, 0x900009, 0xA000D8, 0x9000E0, 0x8000E8, 0xA00E0, 0x5801D0
    .word 0x6001E0, 0x6801D0, 0x6001C0, 0x240000B, 0x2500090, 0x2400098, 0x23000A0, 0xD0098
    .word 0x1180330, 0x1280310, 0x1200300, 0x1100320
    .byte 0xFF, 0xFF
