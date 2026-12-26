; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3F4C, 0x3FA8, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xF1, 0, 0
    op41                   0x1E
    op69                   L0EA4
    stage_trigger_99       -1, L107C
    call_6                 L0200
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L1048
    goto_10                L0DDC
L008C:
    flag_goto_47           L00DC, 0x76F, 1
    flag_goto_47           L00DC, 0x770, 0
    actor_spawn_53         0x190, L02A4, 0x12, 0x239, 5, 1, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L014C, 0x9DF, 0
    actor_spawn_53         0x1F5, L3F48, 0x13, 0x276, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L3F48, 0x14, 0x279, 4, 3, 7, 2, 0, 0, 0
L014C:
    flag_goto_47           L01BC, 0x9DF, 1
    actor_spawn_53         0x1F5, L3F48, 0x13, 0x276, 1, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L3F48, 0x14, 0x279, 5, 3, 7, 2, 0, 0, 0
L01BC:
    flag_goto_47           L01FC, 0x837, 0
    actor_spawn_53         0x258, L0740, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L01FC:
    ret_7
L0200:
    op52                   0, L0D58, 1, 0
    op52                   1, L0D84, 1, 0
    op52                   2, L0DB0, 1, 0
    op52                   3, L0818, 3, 0
    op52                   4, L0880, 3, 0
    op52                   5, L08E8, 3, 0
    op52                   6, L0950, 3, 0
    op52                   7, L09B8, 3, 0
    ret_7
L02A4:
    flag_goto_47           L02D0, 0x76F, 1
    flag_goto_47           L02D0, 0x770, 0
    set_handler_55         L02D4
    run_handler_56
L02D0:
    exit_0
L02D4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x239, 0xAC9
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    flag_set_45            0x99C
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x79, -1, -1, -1
    op103                  0x26
    op104                  5
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L03FC, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x99C
    flag_goto_47           L03D4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L03D4:
    flag_goto_47           L03FC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L03FC:
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    op84
    actor_set_pose_114     0x12, 3, 5, 0
    camera_look_at_74      0x12, 0, 0, 0xA000, 0
    wait_camera_73         0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x770
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x239, 0xB80
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L0708
    sound_play_43          0x65
    actor_place_77         0x12, -1, 0, 0, 0
    wait_actor_idle_78     0x12, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x190, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_frame_79     8, 0x2F, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x239, 0xB81
    textbox_close_92
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0x12, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xED, 0x65, 0
    set_handler_55         0
    ret_7
L0708:
    obj_create_59          0, 0x9E1, 0, 0x250, 0xE8, 0xF, 0, 0x78, 3, 0
    wait_frames_11         0x5A
    exit_0
L0740:
    flag_goto_47           L0770, 0x837, 0
    op115                  L0770, 0, 7, 0
    set_handler_55         L0774
    run_handler_56
L0770:
    exit_0
L0774:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x78, 1
    say_93                 0, 0, 0x7E9
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x837
    op57
    ret_7
L0818:
    set_handler_55         L0828
    run_handler_56
    exit_0
L0828:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2980
    ret_7
L0880:
    set_handler_55         L0890
    run_handler_56
    exit_0
L0890:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2C08
    ret_7
L08E8:
    set_handler_55         L08F8
    run_handler_56
    exit_0
L08F8:
    op58
    op126
    op132                  0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2980
    ret_7
L0950:
    set_handler_55         L0960
    run_handler_56
    exit_0
L0960:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L2C08
    ret_7
L09B8:
    flag_goto_47           L09D4, 0x9DF, 0
    set_handler_55         L09D8
    run_handler_56
L09D4:
    exit_0
L09D8:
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
    op141                  L0CB0, 0x39D, 1
    flag_set_45            0x9DF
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
    say_93                 0, 0, 0x769
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    call_6                 L102C
    obj_destroy_51         0
    warp_70                0xED, 0x1FF, 0
    branch5_5              L0D54
L0CB0:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x768
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L0D54:
    ret_7
L0D58:
    set_handler_55         L0D64
    exit_0
L0D64:
    call_6                 L102C
    obj_destroy_51         0
    warp_70                0xEC, 1, 0
L0D84:
    set_handler_55         L0D90
    exit_0
L0D90:
    call_6                 L102C
    obj_destroy_51         0
    warp_70                0xEF, 2, 0
L0DB0:
    set_handler_55         L0DBC
    exit_0
L0DBC:
    call_6                 L102C
    obj_destroy_51         0
    warp_70                0xEE, 0, 0
L0DDC:
    op158
    op153                  0, 0
    op176
    op57
L0DF4:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0E94, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0E74, 0, 0
    op175                  1
    branch5_5              L0E7C
L0E74:
    op175                  0
L0E7C:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0E94:
    wait_frames_11         0
    jump_1                 L0DF4
L0EA4:
    set_handler_55         L0EB0
    exit_0
L0EB0:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0EF4, 0x77, 1
    goto_10                L0F04
L0EF4:
    op57
    set_handler_55         0
    ret_7
L0F04:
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
    spawn_slot_22          0, L3EF8
    wait_frames_11         0x5A
    op26                   0
    call_6                 L102C
    flag_goto_47           L1004, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1004:
    flag_goto_47           L102C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L102C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1048:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L107C:
    set_handler_55         L1088
    exit_0
L1088:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1618, 0x65, 1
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
    flag_goto_47           L1550, 0x577, 1
    flag_goto_47           L1550, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1550:
    flag_goto_47           L15F0, 0x453, 0
    flag_goto_47           L1588, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1588:
    flag_goto_47           L15B0, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L15B0:
    flag_goto_47           L15D8, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L15D8:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L15F0:
    flag_goto_47           L1618, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1618:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L163C:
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
    if_var_goto_21         L1728, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1728:
    if_var_goto_21         L1764, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1764:
    if_var_goto_21         L185C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2880
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2388
L185C:
    set_handler_55         0
    ret_7
L1868:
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
    if_var_goto_21         L1954, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1954:
    if_var_goto_21         L1B24, 0x5000, -1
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
    spawn_slot_22          0, L28C0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1AF4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1ACC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1ACC:
    flag_goto_47           L1AF4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1AF4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2388
L1B24:
    set_handler_55         0
    ret_7
L1B30:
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
    if_var_goto_21         L1C1C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1C1C:
    if_var_goto_21         L1DEC, 0x5000, -1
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
    spawn_slot_22          0, L2900
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1DBC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1D94, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1D94:
    flag_goto_47           L1DBC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1DBC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2388
L1DEC:
    set_handler_55         0
    ret_7
L1DF8:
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
    if_var_goto_21         L1EE4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1EE4:
    if_var_goto_21         L20B4, 0x5000, -1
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
    spawn_slot_22          0, L2940
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2084, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L205C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L205C:
    flag_goto_47           L2084, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2084:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2388
L20B4:
    set_handler_55         0
    ret_7
L20C0:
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
    if_var_goto_21         L21AC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L21AC:
    if_var_goto_21         L237C, 0x5000, -1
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
    spawn_slot_22          0, L2940
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L234C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2324, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2324:
    flag_goto_47           L234C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L234C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2388
L237C:
    set_handler_55         0
    ret_7
L2388:
    op19                   1, 0
    op97
    if_var_goto_21         L23C0, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L23C0:
    if_var_goto_21         L23E8, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L23E8:
    op153                  0, 0
    if_var_goto_21         L2434, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2434:
    if_var_goto_21         L2494, 1, 0
    flag_goto_47           L246C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L246C:
    flag_goto_47           L2494, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2494:
    if_var_goto_21         L24BC, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L24BC:
    if_var_goto_21         L24E4, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L24E4:
    if_var_goto_21         L250C, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L250C:
    if_var_goto_21         L2534, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2534:
    if_var_goto_21         L255C, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L255C:
    if_var_goto_21         L2584, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2584:
    if_var_goto_21         L25AC, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L25AC:
    if_var_goto_21         L25D4, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L25D4:
    if_var_goto_21         L25FC, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L25FC:
    if_var_goto_21         L2624, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2624:
    if_var_goto_21         L264C, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L264C:
    if_var_goto_21         L2674, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2674:
    if_var_goto_21         L269C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L269C:
    if_var_goto_21         L26C4, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L26C4:
    if_var_goto_21         L26EC, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L26EC:
    if_var_goto_21         L2714, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2714:
    if_var_goto_21         L273C, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L273C:
    if_var_goto_21         L2764, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2764:
    if_var_goto_21         L278C, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L278C:
    if_var_goto_21         L27B4, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L27B4:
    if_var_goto_21         L27DC, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L27DC:
    if_var_goto_21         L2804, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2804:
    if_var_goto_21         L282C, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L282C:
    if_var_goto_21         L2854, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2854:
    if_var_goto_21         L287C, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L287C:
    ret_7
L2880:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L28C0:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2900:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2940:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2980:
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
L2A58:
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
L2B30:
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
L2C08:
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
L2CE0:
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
L2DB8:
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
L2E90:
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
L2F68:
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
L3040:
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
L3118:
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
L31F0:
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
L32C8:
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
L33A0:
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
L3534:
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
L36C8:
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
    spawn_slot_22          0, L37C4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L37C4:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3800:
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
    spawn_slot_22          0, L38FC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L38FC:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3938:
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
    spawn_slot_22          0, L3BA0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3BA0:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3BDC:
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
    spawn_slot_22          0, L3E44
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3E44:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3E80:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3EBC:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3EF8:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3F48:
    exit_0
.data
; data tables
    .word 0x12801FF, 0x2580124, 0x6801B0, 0x11001FE, 0x1F50118, 0xD800D0, 0x10001F4, 0x1900110
    .word 0xE80250, 0x2400065, 0x6400F0, 0xF80230, 0x1600000, 0x10050, 0x800260, 0xA00002
    .word 0x300F0, 0xF801C0, 0x1D00004, 0x500C0, 0xD80140, 0x1500006, 0xFFFF00A0, 0x1600000
    .word 0x1700040, 0x1900038, 0x1800048, 0x10050, 0x700260, 0x680270, 0x780290, 0x800280
    .word 0x700002, 0x8000F8, 0xA000F0, 0x900100, 0x30108, 0xF001C0, 0xF801D0, 0x10001C0
    .word 0xF801B0, 0x1D00004, 0x1E000B8, 0x1D000C0, 0x1C000C8, 0x500C0, 0xD00140, 0xD80150
    .word 0xE00140, 0xD80130, 0x1500006, 0x1600098, 0x15000A0, 0x14000A8, 0x700A0, 0x1180130
    .word 0x1280110, 0x1200100, 0x1100120
    .byte 0xFF, 0xFF
