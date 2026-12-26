; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4704, 0x4784, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x68, 0, 0
    op41                   0x1A
    op69                   L165C
    stage_trigger_99       -1, L1834
    call_6                 L0170
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L1800
    goto_10                L1594
L008C:
    flag_goto_47           L011C, 0x450, 1
    flag_goto_47           L011C, 0x4E3, 1
    flag_goto_47           L011C, 0x4E4, 0
    actor_spawn_53         0x6C, 0, 0xA, 0x253, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6D, 0, 0xB, 0x1D9, 1, 0, 7, 2, 0, 0, 0
L011C:
    flag_goto_47           L016C, 0x844, 0
    flag_goto_47           L016C, 0x7AC, 1
    actor_spawn_53         0x67, L1294, 0x1B, 0x26A, 3, 3, 7, 2, 0, 0, 0
L016C:
    ret_7
L0170:
    op52                   0, L152C, 3, 0
    op52                   1, L145C, 3, 0
    op52                   2, L14C4, 3, 0
    op52                   3, L1560, 3, 0
    op52                   4, L01D8, 1, 0
    ret_7
L01D8:
    flag_goto_47           L0214, 0x450, 1
    flag_goto_47           L0214, 0x4E3, 1
    flag_goto_47           L0214, 0x4E4, 0
    set_handler_55         L0218
    run_handler_56
L0214:
    exit_0
L0218:
    flag_set_45            0x4E4
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    op41                   -1
    actor_set_pose_114     0xB, 3, 1, 0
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
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x253, 0x382
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_place_77         0xA, -1, 0x67, 0x1000, 0
    actor_place_77         0xB, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, -1, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    camera_set_72          0x90, 0x14, 0x1000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    actor_spawn_53         0x65, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x383
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x384
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x253, 0x385
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   8, 6, 0
    op81                   9, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x386
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    op41                   0x2E
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x253, 0x387
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_place_77         0xB, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x253, 0x388
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x26, -1, 0x27
    op103                  0x26
    op104                  0x16
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L09E4, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4E4
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L09E4:
    draw_68                1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4E5
    wait_frames_11         0x1E
    op81                   0xA, 1, 0
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x389
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x253, 0x38A
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    spawn_slot_22          0, L125C
    sound_play_43          0x65
    actor_place_77         0xA, -1, 1, 0, 0
    wait_actor_idle_78     0xA, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x38B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    op81                   0xB, 4, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1D9, 0x38C
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     0xB, 3, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xB, 3, 5, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xB, 3, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xB, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1D9, 0x38D
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x38E
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1D9, 0x38F
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_place_77         0xB, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x390
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xB, 3, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1D9, 0x391
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_place_77         0xB, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    op81                   9, 6, 0
    sound_play_43          0x6A
    op82                   9, 0
    actor_place_77         0xB, -1, 1, 0, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x392
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 1, 0, 0
    wait_actor_idle_78     9, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x64, 0x65, 0
    ret_7
L125C:
    obj_create_59          0, 0x9D5, 0, 0x140, 0x58, 0xE, 0, 0xE, 1, 0
    wait_frames_11         0x5A
    exit_0
L1294:
    flag_goto_47           L12C4, 0x844, 0
    op115                  L12C4, 0, 0xC1, 0
    set_handler_55         L12C8
    run_handler_56
L12C4:
    exit_0
L12C8:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    sound_play_43          0xA
    op97
    op105
    op101                  0x12A, 0x127, 0x126, 0x128, 0x129
    op103                  0x27
    op104                  0x16
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L13C4, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L139C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L139C:
    flag_goto_47           L13C4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L13C4:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x34A, 1
    say_93                 0, 0, 0x7F0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x844
    flag_set_45            0x7AE
    op57
    ret_7
L145C:
    set_handler_55         L146C
    run_handler_56
    exit_0
L146C:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 1, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3648
    ret_7
L14C4:
    set_handler_55         L14D4
    run_handler_56
    exit_0
L14D4:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 2, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3720
    ret_7
L152C:
    set_handler_55         L1538
    exit_0
L1538:
    call_6                 L3E80
    call_6                 L17E4
    obj_destroy_51         0
    warp_70                0x63, 2, 0
L1560:
    set_handler_55         L156C
    exit_0
L156C:
    call_6                 L3FB8
    call_6                 L17E4
    obj_destroy_51         0
    warp_70                0x65, 0, 0
L1594:
    op158
    op153                  0, 0
    op176
    op57
L15AC:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L164C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L162C, 0, 0
    op175                  1
    branch5_5              L1634
L162C:
    op175                  0
L1634:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L164C:
    wait_frames_11         0
    jump_1                 L15AC
L165C:
    set_handler_55         L1668
    exit_0
L1668:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L16AC, 0x77, 1
    goto_10                L16BC
L16AC:
    op57
    set_handler_55         0
    ret_7
L16BC:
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
    spawn_slot_22          0, L46B0
    wait_frames_11         0x5A
    op26                   0
    call_6                 L17E4
    flag_goto_47           L17BC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L17BC:
    flag_goto_47           L17E4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L17E4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1800:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1834:
    set_handler_55         L1840
    exit_0
L1840:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1DD0, 0x65, 1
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
    flag_goto_47           L1D08, 0x577, 1
    flag_goto_47           L1D08, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1D08:
    flag_goto_47           L1DA8, 0x453, 0
    flag_goto_47           L1D40, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1D40:
    flag_goto_47           L1D68, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1D68:
    flag_goto_47           L1D90, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1D90:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1DA8:
    flag_goto_47           L1DD0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1DD0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1DF4:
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
    if_var_goto_21         L1EE0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1EE0:
    if_var_goto_21         L1F1C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1F1C:
    if_var_goto_21         L2014, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L3038
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2B40
L2014:
    set_handler_55         0
    ret_7
L2020:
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
    if_var_goto_21         L210C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L210C:
    if_var_goto_21         L22DC, 0x5000, -1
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
    spawn_slot_22          0, L3078
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L22AC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2284, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2284:
    flag_goto_47           L22AC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L22AC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2B40
L22DC:
    set_handler_55         0
    ret_7
L22E8:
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
    if_var_goto_21         L23D4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L23D4:
    if_var_goto_21         L25A4, 0x5000, -1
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
    spawn_slot_22          0, L30B8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2574, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L254C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L254C:
    flag_goto_47           L2574, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2574:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2B40
L25A4:
    set_handler_55         0
    ret_7
L25B0:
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
    if_var_goto_21         L269C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L269C:
    if_var_goto_21         L286C, 0x5000, -1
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
    spawn_slot_22          0, L30F8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L283C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2814, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2814:
    flag_goto_47           L283C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L283C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2B40
L286C:
    set_handler_55         0
    ret_7
L2878:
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
    if_var_goto_21         L2964, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2964:
    if_var_goto_21         L2B34, 0x5000, -1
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
    spawn_slot_22          0, L30F8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2B04, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2ADC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2ADC:
    flag_goto_47           L2B04, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2B04:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2B40
L2B34:
    set_handler_55         0
    ret_7
L2B40:
    op19                   1, 0
    op97
    if_var_goto_21         L2B78, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2B78:
    if_var_goto_21         L2BA0, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2BA0:
    op153                  0, 0
    if_var_goto_21         L2BEC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2BEC:
    if_var_goto_21         L2C4C, 1, 0
    flag_goto_47           L2C24, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2C24:
    flag_goto_47           L2C4C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2C4C:
    if_var_goto_21         L2C74, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2C74:
    if_var_goto_21         L2C9C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2C9C:
    if_var_goto_21         L2CC4, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2CC4:
    if_var_goto_21         L2CEC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2CEC:
    if_var_goto_21         L2D14, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2D14:
    if_var_goto_21         L2D3C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2D3C:
    if_var_goto_21         L2D64, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2D64:
    if_var_goto_21         L2D8C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2D8C:
    if_var_goto_21         L2DB4, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2DB4:
    if_var_goto_21         L2DDC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2DDC:
    if_var_goto_21         L2E04, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2E04:
    if_var_goto_21         L2E2C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2E2C:
    if_var_goto_21         L2E54, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2E54:
    if_var_goto_21         L2E7C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2E7C:
    if_var_goto_21         L2EA4, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2EA4:
    if_var_goto_21         L2ECC, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2ECC:
    if_var_goto_21         L2EF4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2EF4:
    if_var_goto_21         L2F1C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2F1C:
    if_var_goto_21         L2F44, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2F44:
    if_var_goto_21         L2F6C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2F6C:
    if_var_goto_21         L2F94, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2F94:
    if_var_goto_21         L2FBC, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2FBC:
    if_var_goto_21         L2FE4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2FE4:
    if_var_goto_21         L300C, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L300C:
    if_var_goto_21         L3034, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L3034:
    ret_7
L3038:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3078:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L30B8:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L30F8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3138:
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
L3210:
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
L32E8:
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
L33C0:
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
L3498:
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
L3570:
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
L3648:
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
L3720:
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
L37F8:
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
L38D0:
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
L39A8:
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
L3A80:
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
L3B58:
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
L3CEC:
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
L3E80:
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
    spawn_slot_22          0, L3F7C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3F7C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3FB8:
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
    spawn_slot_22          0, L40B4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L40B4:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L40F0:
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
    spawn_slot_22          0, L4358
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4358:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4394:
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
    spawn_slot_22          0, L45FC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L45FC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4638:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4674:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L46B0:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4700:
    exit_0
.data
; data tables
    .word 0x1400385, 0x3840058, 0xE00090, 0x1A00072, 0x7100C8, 0xA00150, 0x1300070, 0x6F0090
    .word 0x840138, 0x120006E, 0x6D0078, 0x7000D0, 0xE0006C, 0x6B0068, 0x580140, 0x110006A
    .word 0x690080, 0x880100, 0xF00068, 0x670080, 0x780100, 0x1100066, 0x650090, 0x880120
    .word 0x1700064, 0x300B0, 0x680120, 0x2200002, 0x10090, 0xD80230, 0xB00000, 0xFFFF00F0
    .word 0xB00000, 0x9100E0, 0x7000F0, 0x9000E0, 0x100D0, 0xD00230, 0xD80240, 0xE00230
    .word 0xD80220, 0x2200002, 0x2300088, 0x2200090, 0x2100098, 0x30090, 0x580160, 0x680141
    .word 0x580120, 0x480140, 0x1700004, 0x16000C0, 0x18000B8, 0x19000A8, 0xFFFF00B0
