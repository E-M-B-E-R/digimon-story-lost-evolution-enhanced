; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4470, 0x44E4, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x83, 0, 0
    op41                   0x1D
    op69                   L13C8
    stage_trigger_99       -1, L15A0
    call_6                 L01E0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L156C
    goto_10                L1300
L008C:
    flag_goto_47           L00FC, 0x9C7, 0
    actor_spawn_53         0x1F5, L446C, 0x12, 0x26F, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L446C, 0x13, 0x271, 0, 3, 7, 2, 0, 0, 0
L00FC:
    flag_goto_47           L016C, 0x9C7, 1
    actor_spawn_53         0x1F5, L446C, 0x12, 0x270, 1, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L446C, 0x13, 0x271, 1, 3, 7, 2, 0, 0, 0
L016C:
    actor_spawn_53         0x190, L0854, 0x15, 0x24F, 5, 1, 7, 2, 0, 0, 0
    flag_goto_47           L01DC, 0x808, 0
    actor_spawn_53         0x258, L0CD8, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L01DC:
    ret_7
L01E0:
    op52                   0, L1224, 1, 0
    op52                   1, L1250, 1, 0
    op52                   2, L127C, 1, 0
    op52                   3, L12A8, 1, 0
    op52                   4, L12D4, 1, 0
    op52                   5, L0DAC, 3, 0
    op52                   6, L0E14, 3, 0
    op52                   7, L0E7C, 3, 0
    op52                   8, L02AC, 1, 0
    op52                   9, L0580, 1, 0
    ret_7
L02AC:
    flag_goto_47           L02C8, 0x4F9, 0
    set_handler_55         L02CC
    run_handler_56
L02C8:
    exit_0
L02CC:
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
    actor_place_77         0, -1, 0x192, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    op81                   0x15, 4, 0
    sound_play_43          0x6A
    op82                   0x15, 0
    wait_frames_11         0xF
    actor_place_77         0x15, -1, 0x191, 0x2000, 0
    wait_actor_idle_78     0x15, 0
    actor_set_pose_114     0x15, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x24F, 0x7DA
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    op81                   0, 2, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x193, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_place_77         0x15, -1, 0x190, 0x2000, 0
    wait_actor_idle_78     0x15, 0
    actor_set_pose_114     0x15, 1, 5, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L0580:
    flag_goto_47           L059C, 0x4F9, 0
    set_handler_55         L05A0
    run_handler_56
L059C:
    exit_0
L05A0:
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
    actor_place_77         0, -1, 0x194, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    op81                   0x15, 4, 0
    sound_play_43          0x6A
    op82                   0x15, 0
    wait_frames_11         0xF
    actor_place_77         0x15, -1, 0x191, 0x2000, 0
    wait_actor_idle_78     0x15, 0
    actor_set_pose_114     0x15, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x24F, 0x7DB
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    op81                   0, 2, 0
    sound_play_43          0x6A
    op82                   0, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x195, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_place_77         0x15, -1, 0x190, 0x2000, 0
    wait_actor_idle_78     0x15, 0
    actor_set_pose_114     0x15, 1, 5, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L0854:
    flag_goto_47           L0880, 0x451, 1
    flag_goto_47           L0880, 0x461, 0
    set_handler_55         L09D8
    run_handler_56
L0880:
    flag_goto_47           L08BC, 0x451, 1
    flag_goto_47           L08BC, 0x461, 1
    flag_goto_47           L08BC, 0x462, 0
    set_handler_55         L0A38
    run_handler_56
L08BC:
    flag_goto_47           L08F8, 0x451, 1
    flag_goto_47           L08F8, 0x462, 1
    flag_goto_47           L08F8, 0x463, 0
    set_handler_55         L0A98
    run_handler_56
L08F8:
    flag_goto_47           L0934, 0x451, 1
    flag_goto_47           L0934, 0x463, 1
    flag_goto_47           L0934, 0x464, 0
    set_handler_55         L0AF8
    run_handler_56
L0934:
    flag_goto_47           L0960, 0x451, 1
    flag_goto_47           L0960, 0x464, 1
    set_handler_55         L0B58
    run_handler_56
L0960:
    flag_goto_47           L097C, 0x452, 1
    set_handler_55         L0BB8
    run_handler_56
L097C:
    flag_goto_47           L09A8, 0x453, 1
    flag_goto_47           L09A8, 0x465, 0
    set_handler_55         L0C18
    run_handler_56
L09A8:
    flag_goto_47           L09D4, 0x453, 1
    flag_goto_47           L09D4, 0x465, 1
    set_handler_55         L0C78
    run_handler_56
L09D4:
    exit_0
L09D8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x24F, 0xCA8
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0A38:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x24F, 0xCA9
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0A98:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x24F, 0xCAA
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0AF8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x24F, 0xCAB
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0B58:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x24F, 0xCAC
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0BB8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x24F, 0xE8D
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0C18:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x24F, 0xF0F
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0C78:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x24F, 0xF10
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0CD8:
    flag_goto_47           L0D08, 0x808, 0
    op115                  L0D08, 0, 7, 0
    set_handler_55         L0D0C
    run_handler_56
L0D08:
    exit_0
L0D0C:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    op122                  0x3E8
    say_93                 0, 0, 0x7F1
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x808
    op57
    ret_7
L0DAC:
    set_handler_55         L0DBC
    run_handler_56
    exit_0
L0DBC:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L363C
    ret_7
L0E14:
    set_handler_55         L0E24
    run_handler_56
    exit_0
L0E24:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 6, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3714
    ret_7
L0E7C:
    flag_goto_47           L0E98, 0x9C7, 0
    set_handler_55         L0E9C
    run_handler_56
L0E98:
    exit_0
L0E9C:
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
    actor_set_pose_114     0, 1, 1, 0
    op141                  L117C, 0x385, 1
    flag_set_45            0x9C7
    op118                  0xD
    actor_set_frame_79     0x13, 2, -1, 0
    sound_play_43          0x6C
    op80                   0x13, 0
    sound_wait_44          0x6C
    actor_set_frame_79     0x13, 1, -1, 0
    wait_frames_11         0xF
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     0x12, 2, -1, 0
    sound_play_43          0x61
    op80                   0x12, 0
    sound_wait_44          0x61
    actor_set_frame_79     0x12, 1, -1, 0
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
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    call_6                 L1550
    obj_destroy_51         0
    warp_70                0x7F, 0x1FF, 0
    branch5_5              L1220
L117C:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x758
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x1FF, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L1220:
    ret_7
L1224:
    set_handler_55         L1230
    exit_0
L1230:
    call_6                 L1550
    obj_destroy_51         0
    warp_70                0x80, 0, 0
L1250:
    set_handler_55         L125C
    exit_0
L125C:
    call_6                 L1550
    obj_destroy_51         0
    warp_70                0x80, 1, 0
L127C:
    set_handler_55         L1288
    exit_0
L1288:
    call_6                 L1550
    obj_destroy_51         0
    warp_70                0x86, 0, 0
L12A8:
    set_handler_55         L12B4
    exit_0
L12B4:
    call_6                 L1550
    obj_destroy_51         0
    warp_70                0x8A, 0, 0
L12D4:
    set_handler_55         L12E0
    exit_0
L12E0:
    call_6                 L1550
    obj_destroy_51         0
    warp_70                0x84, 2, 0
L1300:
    op158
    op153                  0, 0
    op176
    op57
L1318:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L13B8, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1398, 0, 0
    op175                  1
    branch5_5              L13A0
L1398:
    op175                  0
L13A0:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L13B8:
    wait_frames_11         0
    jump_1                 L1318
L13C8:
    set_handler_55         L13D4
    exit_0
L13D4:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1418, 0x77, 1
    goto_10                L1428
L1418:
    op57
    set_handler_55         0
    ret_7
L1428:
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
    spawn_slot_22          0, L441C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1550
    flag_goto_47           L1528, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1528:
    flag_goto_47           L1550, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1550:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L156C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L15A0:
    set_handler_55         L15AC
    exit_0
L15AC:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1B3C, 0x65, 1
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
    flag_goto_47           L1A74, 0x577, 1
    flag_goto_47           L1A74, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1A74:
    flag_goto_47           L1B14, 0x453, 0
    flag_goto_47           L1AAC, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1AAC:
    flag_goto_47           L1AD4, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1AD4:
    flag_goto_47           L1AFC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1AFC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1B14:
    flag_goto_47           L1B3C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1B3C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1B60:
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
    if_var_goto_21         L1C4C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1C4C:
    if_var_goto_21         L1C88, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1C88:
    if_var_goto_21         L1D80, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2DA4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L28AC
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
    spawn_slot_22          0, L2DE4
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
    call_6                 L28AC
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
    spawn_slot_22          0, L2E24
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
    call_6                 L28AC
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
    spawn_slot_22          0, L2E64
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
    call_6                 L28AC
L25D8:
    set_handler_55         0
    ret_7
L25E4:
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
    if_var_goto_21         L26D0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L26D0:
    if_var_goto_21         L28A0, 0x5000, -1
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
    spawn_slot_22          0, L2E64
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2870, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2848, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2848:
    flag_goto_47           L2870, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2870:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L28AC
L28A0:
    set_handler_55         0
    ret_7
L28AC:
    op19                   1, 0
    op97
    if_var_goto_21         L28E4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L28E4:
    if_var_goto_21         L290C, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L290C:
    op153                  0, 0
    if_var_goto_21         L2958, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2958:
    if_var_goto_21         L29B8, 1, 0
    flag_goto_47           L2990, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2990:
    flag_goto_47           L29B8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L29B8:
    if_var_goto_21         L29E0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L29E0:
    if_var_goto_21         L2A08, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2A08:
    if_var_goto_21         L2A30, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2A30:
    if_var_goto_21         L2A58, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2A58:
    if_var_goto_21         L2A80, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2A80:
    if_var_goto_21         L2AA8, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2AA8:
    if_var_goto_21         L2AD0, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2AD0:
    if_var_goto_21         L2AF8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2AF8:
    if_var_goto_21         L2B20, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2B20:
    if_var_goto_21         L2B48, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2B48:
    if_var_goto_21         L2B70, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2B70:
    if_var_goto_21         L2B98, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2B98:
    if_var_goto_21         L2BC0, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2BC0:
    if_var_goto_21         L2BE8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2BE8:
    if_var_goto_21         L2C10, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2C10:
    if_var_goto_21         L2C38, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2C38:
    if_var_goto_21         L2C60, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2C60:
    if_var_goto_21         L2C88, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2C88:
    if_var_goto_21         L2CB0, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2CB0:
    if_var_goto_21         L2CD8, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2CD8:
    if_var_goto_21         L2D00, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2D00:
    if_var_goto_21         L2D28, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2D28:
    if_var_goto_21         L2D50, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2D50:
    if_var_goto_21         L2D78, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2D78:
    if_var_goto_21         L2DA0, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2DA0:
    ret_7
L2DA4:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2DE4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2E24:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2E64:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2EA4:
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
L2F7C:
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
L3054:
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
L312C:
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
L3204:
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
L32DC:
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
L33B4:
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
L348C:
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
L3564:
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
L363C:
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
L3714:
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
L37EC:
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
L38C4:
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
L3A58:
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
L3BEC:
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
    spawn_slot_22          0, L3CE8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3CE8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3D24:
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
    spawn_slot_22          0, L3E20
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3E20:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3E5C:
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
    spawn_slot_22          0, L40C4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L40C4:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4100:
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
    spawn_slot_22          0, L4368
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4368:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L43A4:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L43E0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L441C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L446C:
    exit_0
.data
; data tables
    .word 0x2800258, 0x1FF0130, 0x1EC0228, 0x24001FE, 0x1F501E0, 0x2080270, 0x25001F4, 0x19501D8
    .word 0x1C000E0, 0xC00194, 0x19301B0, 0x1900080, 0xA00192, 0x19101A0, 0x1A800B0, 0xD00190
    .word 0x12C0198, 0x1940088, 0x1200006, 0x50168, 0x1300110, 0x600004, 0x30180, 0x2B80090
    .word 0x2A00002, 0x10220, 0x6002A0, 0x1F00000, 0xFFFF0048, 0xD00009, 0xE001A8, 0xC001B0
    .word 0xB001C0, 0x801B8, 0x19800B0, 0x1A80090, 0x1A00080, 0x19000A0, 0x2400007, 0x22001F0
    .word 0x23001E0, 0x25001D8, 0x601E8, 0x1600120, 0x1680130, 0x1700120, 0x1680110, 0x1100005
    .word 0x1200128, 0x1100130, 0x1000138, 0x40130, 0x1680050, 0x1780031, 0x1680010, 0x1580030
    .word 0x800003, 0x6102D0, 0x4002E0, 0x6002D0, 0x202C0, 0x23802F0, 0x24802D1, 0x23802B0
    .word 0x22802D0, 0x2F00001, 0x2D10048, 0x2B00058, 0x2D00048, 0x38, 0x300240, 0x400221
    .word 0x300200, 0x200220
    .byte 0xFF, 0xFF
