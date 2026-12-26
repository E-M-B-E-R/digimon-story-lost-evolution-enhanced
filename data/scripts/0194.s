; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x46C4, 0x472C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xC6, 0, 0
    op41                   0x22
    op69                   L161C
    stage_trigger_99       -1, L17F4
    call_6                 L00E0
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L17C0
    goto_10                L1554
L008C:
    flag_goto_47           L00DC, 0x766, 1
    flag_goto_47           L00DC, 0x767, 0
    actor_spawn_53         0x190, L46C0, 0x12, 0x1BB, 3, 0, 7, 2, 0, 0, 0
L00DC:
    ret_7
L00E0:
    op52                   0, L14C8, 1, 0
    op52                   1, L14F4, 3, 0
    op52                   2, L1528, 1, 0
    op52                   3, L1390, 3, 0
    op52                   4, L13F8, 3, 0
    op52                   5, L1460, 3, 0
    op52                   6, L0170, 1, 0
    ret_7
L0170:
    flag_goto_47           L019C, 0x766, 1
    flag_goto_47           L019C, 0x767, 0
    set_handler_55         L01A0
    run_handler_56
L019C:
    exit_0
L01A0:
    flag_set_45            0x99A
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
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
    actor_set_pose_114     0, 1, 3, 0
    actor_spawn_53         0x65, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB6B
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         8, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    op81                   0x12, 0, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB6C
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     8, 0x2C, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB6D
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    op81                   0x12, 1, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB6E
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    actor_spawn_53         0x6A, 0, 9, 0x210, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 3, 0
    op81                   0x12, 0, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x210, 0xB6F
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB70
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x210, 0xB71
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   0x12, 3, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB72
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x210, 0xB73
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   0x12, 1, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB74
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    actor_place_77         0x12, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    op83                   0x12, 0
    actor_set_pose_114     0x12, 3, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x210, 0xB75
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         0xF
    op81                   8, 3, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x210, 0xB76
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0x78, -1, -1
    op103                  0x27
    op104                  0x11
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L0BC4, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x99A
    flag_goto_47           L0B9C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L0B9C:
    flag_goto_47           L0BC4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L0BC4:
    draw_68                1, 0, 0x10, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x767
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x210, 0xB77
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    wait_frames_11         0xF
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    say_93                 0, 0, 0xB78
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0x1E
    actor_place_77         9, -1, 0x6C, 0x1000, 0
    actor_place_77         8, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x210, 0xB79
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L1358
    sound_play_43          0x65
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    sound_wait_44          0x65
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0x12, 0x1BB, 0xB7A
    textbox_close_92
    actor_set_pose_114     8, 1, 7, 0
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_spawn_53         0x6A, L46C0, 0x12, 0x1BB, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0x12, 3, 3, 0
    actor_place_77         0x12, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    op81                   0x12, 0, 0
    sound_play_43          0x6A
    op82                   0x12, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_place_77         0x12, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB7B
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_frame_79     8, 0x1E, -1, 0
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    actor_set_frame_79     8, 0xE, -1, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB7D
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB7E
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1BB, 0xB7F
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0x12, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xC2, 0x69, 0
    ret_7
L1358:
    obj_create_59          0, 0x9E1, 0, 0x2B0, 0x148, 0xF, 0, 0x78, 3, 0
    wait_frames_11         0x5A
    exit_0
L1390:
    set_handler_55         L13A0
    run_handler_56
    exit_0
L13A0:
    op58
    op126
    op132                  0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 3, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L32A8
    ret_7
L13F8:
    set_handler_55         L1408
    run_handler_56
    exit_0
L1408:
    op58
    op126
    op132                  0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L31D0
    ret_7
L1460:
    set_handler_55         L1470
    run_handler_56
    exit_0
L1470:
    op58
    op126
    op132                  0, 0, 0x17E, 5, 0, 7, 2
    actor_place_77         0, -1, 5, 0x1000, 0
    wait_actor_idle_78     0, 0
    call_6                 L3CAC
    ret_7
L14C8:
    set_handler_55         L14D4
    exit_0
L14D4:
    call_6                 L17A4
    obj_destroy_51         0
    warp_70                0xC1, 2, 0
L14F4:
    set_handler_55         L1500
    exit_0
L1500:
    call_6                 L3E40
    call_6                 L17A4
    obj_destroy_51         0
    warp_70                0x8D, 2, 0
L1528:
    set_handler_55         L1534
    exit_0
L1534:
    call_6                 L17A4
    obj_destroy_51         0
    warp_70                0xC3, 1, 0
L1554:
    op158
    op153                  0, 0
    op176
    op57
L156C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L160C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L15EC, 0, 0
    op175                  1
    branch5_5              L15F4
L15EC:
    op175                  0
L15F4:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L160C:
    wait_frames_11         0
    jump_1                 L156C
L161C:
    set_handler_55         L1628
    exit_0
L1628:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L166C, 0x77, 1
    goto_10                L167C
L166C:
    op57
    set_handler_55         0
    ret_7
L167C:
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
    spawn_slot_22          0, L4670
    wait_frames_11         0x5A
    op26                   0
    call_6                 L17A4
    flag_goto_47           L177C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L177C:
    flag_goto_47           L17A4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L17A4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L17C0:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L17F4:
    set_handler_55         L1800
    exit_0
L1800:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1D90, 0x65, 1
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
    flag_goto_47           L1CC8, 0x577, 1
    flag_goto_47           L1CC8, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1CC8:
    flag_goto_47           L1D68, 0x453, 0
    flag_goto_47           L1D00, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1D00:
    flag_goto_47           L1D28, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1D28:
    flag_goto_47           L1D50, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1D50:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1D68:
    flag_goto_47           L1D90, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1D90:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1DB4:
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
    if_var_goto_21         L1EA0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1EA0:
    if_var_goto_21         L1EDC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1EDC:
    if_var_goto_21         L1FD4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2FF8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2B00
L1FD4:
    set_handler_55         0
    ret_7
L1FE0:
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
    if_var_goto_21         L20CC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L20CC:
    if_var_goto_21         L229C, 0x5000, -1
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
    spawn_slot_22          0, L3038
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L226C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2244, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2244:
    flag_goto_47           L226C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L226C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2B00
L229C:
    set_handler_55         0
    ret_7
L22A8:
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
    if_var_goto_21         L2394, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2394:
    if_var_goto_21         L2564, 0x5000, -1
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
    spawn_slot_22          0, L3078
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2534, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L250C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L250C:
    flag_goto_47           L2534, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2534:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2B00
L2564:
    set_handler_55         0
    ret_7
L2570:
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
    if_var_goto_21         L265C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L265C:
    if_var_goto_21         L282C, 0x5000, -1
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
    spawn_slot_22          0, L30B8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L27FC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L27D4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L27D4:
    flag_goto_47           L27FC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L27FC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2B00
L282C:
    set_handler_55         0
    ret_7
L2838:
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
    if_var_goto_21         L2924, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2924:
    if_var_goto_21         L2AF4, 0x5000, -1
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
    spawn_slot_22          0, L30B8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2AC4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2A9C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2A9C:
    flag_goto_47           L2AC4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2AC4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2B00
L2AF4:
    set_handler_55         0
    ret_7
L2B00:
    op19                   1, 0
    op97
    if_var_goto_21         L2B38, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2B38:
    if_var_goto_21         L2B60, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2B60:
    op153                  0, 0
    if_var_goto_21         L2BAC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2BAC:
    if_var_goto_21         L2C0C, 1, 0
    flag_goto_47           L2BE4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2BE4:
    flag_goto_47           L2C0C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2C0C:
    if_var_goto_21         L2C34, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2C34:
    if_var_goto_21         L2C5C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2C5C:
    if_var_goto_21         L2C84, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2C84:
    if_var_goto_21         L2CAC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2CAC:
    if_var_goto_21         L2CD4, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2CD4:
    if_var_goto_21         L2CFC, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2CFC:
    if_var_goto_21         L2D24, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2D24:
    if_var_goto_21         L2D4C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2D4C:
    if_var_goto_21         L2D74, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2D74:
    if_var_goto_21         L2D9C, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2D9C:
    if_var_goto_21         L2DC4, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2DC4:
    if_var_goto_21         L2DEC, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2DEC:
    if_var_goto_21         L2E14, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2E14:
    if_var_goto_21         L2E3C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2E3C:
    if_var_goto_21         L2E64, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2E64:
    if_var_goto_21         L2E8C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2E8C:
    if_var_goto_21         L2EB4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2EB4:
    if_var_goto_21         L2EDC, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2EDC:
    if_var_goto_21         L2F04, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2F04:
    if_var_goto_21         L2F2C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2F2C:
    if_var_goto_21         L2F54, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2F54:
    if_var_goto_21         L2F7C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2F7C:
    if_var_goto_21         L2FA4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2FA4:
    if_var_goto_21         L2FCC, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2FCC:
    if_var_goto_21         L2FF4, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2FF4:
    ret_7
L2FF8:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3038:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3078:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L30B8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L30F8:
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
L31D0:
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
L32A8:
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
L3380:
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
L3458:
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
L3530:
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
L3608:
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
L36E0:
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
L37B8:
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
L3890:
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
L3968:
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
L3A40:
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
L3B18:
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
L3CAC:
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
L3E40:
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
    spawn_slot_22          0, L3F3C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3F3C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3F78:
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
    spawn_slot_22          0, L4074
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4074:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L40B0:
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
    spawn_slot_22          0, L4318
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4318:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4354:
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
    spawn_slot_22          0, L45BC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L45BC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L45F8:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4634:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4670:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L46C0:
    exit_0
.data
; data tables
    .word 0x2B00384, 0x1900268, 0x1300280, 0x2B0006C, 0x6B0148, 0x1180270, 0x1C0006A, 0x6900E0
    .word 0x1280250, 0x2600068, 0x670120, 0x1380270, 0x2500066, 0x650118, 0x1000220, 0x2000064
    .word 0x50100, 0x1700190, 0xC00004, 0x30168, 0x1A000D0, 0x700002, 0x10288, 0x2580290
    .word 0x1A00000, 0xFFFF0050, 0x2100006, 0x22000E8, 0x1E000F0, 0x1D00110, 0x50108, 0x1680190
    .word 0x17001A0, 0x1780190, 0x1700180, 0xC00004, 0xD00160, 0xC00168, 0xB00170, 0x30168
    .word 0x19800D0, 0x1A000E0, 0x1A800D0, 0x1A000C0, 0x300002, 0x100288, 0x500278, 0x700258
    .word 0x10268, 0x26802D0, 0x27802B1, 0x2680290, 0x25802B0, 0x1E00000, 0x1A00050, 0x1C00030
    .word 0x2000020, 0xFFFF0040
