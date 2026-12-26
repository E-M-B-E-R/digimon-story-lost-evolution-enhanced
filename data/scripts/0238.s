; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x43F0, 0x444C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xF2, 0, 0
    op41                   0x1E
    op69                   L1348
    stage_trigger_99       -1, L1520
    call_6                 L0250
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L14EC
    goto_10                L1280
L008C:
    flag_goto_47           L00DC, 0x771, 1
    flag_goto_47           L00DC, 0x772, 0
    actor_spawn_53         0x190, L43EC, 0x12, 0x239, 1, 0, 7, 2, 0, 0, 0
L00DC:
    flag_goto_47           L011C, 0x838, 0
    actor_spawn_53         0x258, L0ED4, 0x1B, 0x26A, 0, 3, 7, 2, 0, 0, 0
L011C:
    flag_goto_47           L015C, 0x839, 0
    actor_spawn_53         0x259, L1094, 0x1A, 0x26A, 0, 3, 7, 2, 0, 0, 0
L015C:
    flag_goto_47           L01AC, 0x799, 1
    flag_goto_47           L01AC, 0x79B, 0
    actor_spawn_53         0x191, L0CC4, 0x13, 0x26B, 0, 3, 7, 2, 0, 0, 0
L01AC:
    flag_goto_47           L024C, 0x799, 1
    flag_goto_47           L024C, 0x79C, 0
    flag_goto_47           L020C, 0x7BF, 0
    actor_spawn_53         0x192, L0D74, 0x14, 0x26B, 0, 3, 7, 2, 0, 0, 0
L020C:
    flag_goto_47           L024C, 0x7C0, 0
    actor_spawn_53         0x193, L0E24, 0x15, 0x26B, 0, 3, 7, 2, 0, 0, 0
L024C:
    ret_7
L0250:
    op52                   0, L1254, 1, 0
    op52                   1, L027C, 1, 0
    ret_7
L027C:
    flag_goto_47           L02A8, 0x771, 1
    flag_goto_47           L02A8, 0x772, 0
    set_handler_55         L02AC
    run_handler_56
L02A8:
    exit_0
L02AC:
    flag_set_45            0x99E
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 1, 0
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
    actor_set_pose_114     0, 1, 5, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         0xF
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    op81                   0x12, 1, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x239, 0xB84
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    actor_spawn_53         0x6B, 0, 9, 0x238, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 5, 0
    actor_place_77         9, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x238, 0xB85
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x7B, -1, 0x7C, -1
    op103                  0x27
    op104                  5
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L075C, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x99E
    flag_goto_47           L0734, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0734:
    flag_goto_47           L075C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L075C:
    draw_68                1, 0, 0x10, 0
    actor_place_77         0x12, -1, 0x67, 0, 0
    actor_place_77         9, -1, 0x68, 0, 0
    wait_actor_idle_78     0x12, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     0x12, 3, 1, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x772
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x239, 0xB86
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x238, 0xB87
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     0x12, 3, 3, 0
    actor_set_pose_114     9, 3, 7, 0
    wait_frames_11         0xF
    actor_place_77         0x12, -1, 0x6A, 0x1000, 0
    actor_place_77         9, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     0x12, 3, 3, 0
    actor_set_pose_114     9, 3, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 5, 0
    actor_set_pose_114     9, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x239, 0xB88
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x238, 0xB89
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         0x12, -1, 0x68, 0x1000, 0
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     0x12, 3, 1, 0
    actor_set_pose_114     9, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x239, 0xB8A
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x238, 0xB8B
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L0C54
    spawn_slot_22          1, L0C8C
    sound_play_43          0x65
    actor_place_77         0x12, -1, 0, 0, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     0x12, 0
    wait_actor_idle_78     9, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0x12, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xEE, 0x65, 0
    ret_7
L0C54:
    obj_create_59          0, 0x9E1, 0, 0xD0, 0x108, 0xF, 0, 0x78, 3, 0
    wait_frames_11         0x5A
    exit_0
L0C8C:
    obj_create_59          0, 0x9E1, 0, 0xB0, 0xF8, 0xF, 0, 0x78, 3, 0
    wait_frames_11         0x5A
    exit_0
L0CC4:
    flag_goto_47           L0CF0, 0x799, 1
    flag_goto_47           L0CF0, 0x79B, 0
    set_handler_55         L0CF4
    run_handler_56
L0CF0:
    exit_0
L0CF4:
    op58
    op83                   0x13, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x347, 1
    say_93                 0, 0, 0xAF2
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x79B
    op57
    set_handler_55         0
    ret_7
L0D74:
    flag_goto_47           L0DA0, 0x799, 1
    flag_goto_47           L0DA0, 0x7BF, 0
    set_handler_55         L0DA4
    run_handler_56
L0DA0:
    exit_0
L0DA4:
    op58
    op83                   0x14, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x11, 1
    say_93                 0, 0, 0xAF3
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7BF
    op57
    set_handler_55         0
    ret_7
L0E24:
    flag_goto_47           L0E50, 0x799, 1
    flag_goto_47           L0E50, 0x7C0, 0
    set_handler_55         L0E54
    run_handler_56
L0E50:
    exit_0
L0E54:
    op58
    op83                   0x15, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x11, 1
    say_93                 0, 0, 0xAF4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7C0
    op57
    set_handler_55         0
    ret_7
L0ED4:
    flag_goto_47           L0F04, 0x838, 0
    op115                  L0F04, 0, 7, 0
    set_handler_55         L0F08
    run_handler_56
L0F04:
    exit_0
L0F08:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    sound_play_43          0xA
    op97
    op105
    op101                  0x135, -1, 0x133, -1, 0x134
    op103                  0x27
    op104                  5
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1004, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L0FDC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0FDC:
    flag_goto_47           L1004, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1004:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x113, 1
    say_93                 0, 0, 0x7ED
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x838
    op57
    ret_7
L1094:
    flag_goto_47           L10C4, 0x839, 0
    op115                  L10C4, 0, 7, 0
    set_handler_55         L10C8
    run_handler_56
L10C4:
    exit_0
L10C8:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1A, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1A, 1, -1, 0
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x137, 0x136, 0x138, -1
    op103                  0x27
    op104                  5
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L11C4, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L119C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L119C:
    flag_goto_47           L11C4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L11C4:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x88, 1
    say_93                 0, 0, 0x7E9
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x839
    op57
    ret_7
L1254:
    set_handler_55         L1260
    exit_0
L1260:
    call_6                 L14D0
    obj_destroy_51         0
    warp_70                0xED, 2, 0
L1280:
    op158
    op153                  0, 0
    op176
    op57
L1298:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1338, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1318, 0, 0
    op175                  1
    branch5_5              L1320
L1318:
    op175                  0
L1320:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1338:
    wait_frames_11         0
    jump_1                 L1298
L1348:
    set_handler_55         L1354
    exit_0
L1354:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1398, 0x77, 1
    goto_10                L13A8
L1398:
    op57
    set_handler_55         0
    ret_7
L13A8:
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
    spawn_slot_22          0, L439C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L14D0
    flag_goto_47           L14A8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L14A8:
    flag_goto_47           L14D0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L14D0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L14EC:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1520:
    set_handler_55         L152C
    exit_0
L152C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1ABC, 0x65, 1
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
    flag_goto_47           L19F4, 0x577, 1
    flag_goto_47           L19F4, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L19F4:
    flag_goto_47           L1A94, 0x453, 0
    flag_goto_47           L1A2C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1A2C:
    flag_goto_47           L1A54, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1A54:
    flag_goto_47           L1A7C, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1A7C:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1A94:
    flag_goto_47           L1ABC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1ABC:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1AE0:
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
    if_var_goto_21         L1BCC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1BCC:
    if_var_goto_21         L1C08, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1C08:
    if_var_goto_21         L1D00, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2D24
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L282C
L1D00:
    set_handler_55         0
    ret_7
L1D0C:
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
    if_var_goto_21         L1DF8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1DF8:
    if_var_goto_21         L1FC8, 0x5000, -1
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
    spawn_slot_22          0, L2D64
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1F98, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1F70, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1F70:
    flag_goto_47           L1F98, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1F98:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L282C
L1FC8:
    set_handler_55         0
    ret_7
L1FD4:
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
    if_var_goto_21         L20C0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L20C0:
    if_var_goto_21         L2290, 0x5000, -1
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
    spawn_slot_22          0, L2DA4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2260, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2238, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2238:
    flag_goto_47           L2260, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2260:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L282C
L2290:
    set_handler_55         0
    ret_7
L229C:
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
    if_var_goto_21         L2388, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2388:
    if_var_goto_21         L2558, 0x5000, -1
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
    spawn_slot_22          0, L2DE4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2528, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2500, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2500:
    flag_goto_47           L2528, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2528:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L282C
L2558:
    set_handler_55         0
    ret_7
L2564:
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
    if_var_goto_21         L2650, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2650:
    if_var_goto_21         L2820, 0x5000, -1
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
    spawn_slot_22          0, L2DE4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L27F0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L27C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L27C8:
    flag_goto_47           L27F0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L27F0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L282C
L2820:
    set_handler_55         0
    ret_7
L282C:
    op19                   1, 0
    op97
    if_var_goto_21         L2864, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2864:
    if_var_goto_21         L288C, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L288C:
    op153                  0, 0
    if_var_goto_21         L28D8, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L28D8:
    if_var_goto_21         L2938, 1, 0
    flag_goto_47           L2910, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2910:
    flag_goto_47           L2938, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2938:
    if_var_goto_21         L2960, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2960:
    if_var_goto_21         L2988, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2988:
    if_var_goto_21         L29B0, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L29B0:
    if_var_goto_21         L29D8, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L29D8:
    if_var_goto_21         L2A00, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2A00:
    if_var_goto_21         L2A28, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2A28:
    if_var_goto_21         L2A50, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2A50:
    if_var_goto_21         L2A78, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2A78:
    if_var_goto_21         L2AA0, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2AA0:
    if_var_goto_21         L2AC8, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2AC8:
    if_var_goto_21         L2AF0, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2AF0:
    if_var_goto_21         L2B18, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2B18:
    if_var_goto_21         L2B40, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2B40:
    if_var_goto_21         L2B68, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2B68:
    if_var_goto_21         L2B90, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2B90:
    if_var_goto_21         L2BB8, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2BB8:
    if_var_goto_21         L2BE0, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2BE0:
    if_var_goto_21         L2C08, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2C08:
    if_var_goto_21         L2C30, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2C30:
    if_var_goto_21         L2C58, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2C58:
    if_var_goto_21         L2C80, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2C80:
    if_var_goto_21         L2CA8, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2CA8:
    if_var_goto_21         L2CD0, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2CD0:
    if_var_goto_21         L2CF8, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2CF8:
    if_var_goto_21         L2D20, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2D20:
    ret_7
L2D24:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2D64:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2DA4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2DE4:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2E24:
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
L2EFC:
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
L2FD4:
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
L30AC:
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
L3184:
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
L325C:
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
L3334:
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
L340C:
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
L34E4:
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
L35BC:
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
L3694:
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
L376C:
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
L3844:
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
L39D8:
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
L3B6C:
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
    spawn_slot_22          0, L3C68
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3C68:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3CA4:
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
    spawn_slot_22          0, L3DA0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3DA0:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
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
    spawn_slot_22          0, L4044
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4044:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4080:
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
    spawn_slot_22          0, L42E8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L42E8:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4324:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4360:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L439C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L43EC:
    exit_0
.data
; data tables
    .word 0x190006B, 0x6A0098, 0xF800D0, 0xB00069, 0x680108, 0x10800D0, 0xB00067, 0x6600F8
    .word 0xD00120, 0xF00065, 0x6400E8, 0xB80150, 0x1000193, 0x1920100, 0xF00100, 0xE00191
    .word 0x19000F0, 0x10000C0, 0x2000259, 0x2580040, 0x800280, 0x2300000, 0xFFFF0068, 0x2300000
    .word 0x2400058, 0x2600050, 0x2500060, 0x10068, 0xB00140, 0xA80150, 0xB80170, 0xC00160
    .byte 0xFF, 0xFF
