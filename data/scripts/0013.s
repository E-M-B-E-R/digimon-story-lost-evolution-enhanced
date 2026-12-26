; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x447C, 0x44CC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x11, 0, 0
    op41                   8
    op69                   L13D4
    call_6                 L00C4
    call_6                 L0080
    op54                   4, 0, 0
    call_6                 L1578
    goto_10                L130C
L0080:
    flag_goto_47           L00C0, 0x4C0, 1
    actor_spawn_53         0x64, L06F8, 0x12, 0x1A4, 7, 1, 7, 2, 0, 0, 0
L00C0:
    ret_7
L00C4:
    op52                   0, L12D4, 1, 0
    op52                   1, L1300, 1, 0
    op52                   2, L0104, 1, 0
    ret_7
L0104:
    flag_goto_47           L0130, 0x4C0, 1
    flag_goto_47           L0130, 0x4CC, 0
    set_handler_55         L0134
    run_handler_56
L0130:
    exit_0
L0134:
    flag_set_45            0x4CC
    op58
    op153                  3, 0
    op88                   1, 0x1F
    flag_clear_46          0x74
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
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
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    actor_spawn_53         0x65, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_set_frame_79     8, 0x2F, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 3, 0
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x1A4, 0x2DB
    textbox_close_92
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      0x12, 0, 0, 0x1800, 0
    wait_camera_73         0
    actor_place_77         8, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0x12, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A4, 0x2DC
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0x12, 3, 5, 0
    camera_set_72          0x7C, 0x58, 0x14CD, 0
    wait_camera_73         0
    camera_set_72          0, 0x58, 0xB33, 0
    wait_camera_73         0
    camera_set_72          0x40, 0x58, 0xB33, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x1A4, 0x2DD
    textbox_close_92
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A4, 0x2DE
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A4, 0x2DF
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0x12, 3, 7, 0
    actor_place_77         8, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xD, 0x67, 0
    ret_7
L06F8:
    flag_goto_47           L0724, 0x44F, 1
    flag_goto_47           L0724, 0xABC, 0
    set_handler_55         L0B3C
    run_handler_56
L0724:
    flag_goto_47           L0750, 0x44F, 1
    flag_goto_47           L0750, 0xABC, 1
    set_handler_55         L0BA4
    run_handler_56
L0750:
    flag_goto_47           L077C, 0x450, 1
    flag_goto_47           L077C, 0x4D6, 0
    set_handler_55         L0C0C
    run_handler_56
L077C:
    flag_goto_47           L07B8, 0x450, 1
    flag_goto_47           L07B8, 0x4D6, 1
    flag_goto_47           L07B8, 0x4DA, 0
    set_handler_55         L0C6C
    run_handler_56
L07B8:
    flag_goto_47           L07F4, 0x450, 1
    flag_goto_47           L07F4, 0x4DA, 1
    flag_goto_47           L07F4, 0x4E9, 0
    set_handler_55         L0CCC
    run_handler_56
L07F4:
    flag_goto_47           L0820, 0x450, 1
    flag_goto_47           L0820, 0x4E9, 1
    set_handler_55         L0D2C
    run_handler_56
L0820:
    flag_goto_47           L084C, 0x451, 1
    flag_goto_47           L084C, 0x4FA, 0
    set_handler_55         L0D8C
    run_handler_56
L084C:
    flag_goto_47           L0888, 0x451, 1
    flag_goto_47           L0888, 0x4FA, 1
    flag_goto_47           L0888, 0x50C, 0
    set_handler_55         L0DEC
    run_handler_56
L0888:
    flag_goto_47           L08C4, 0x451, 1
    flag_goto_47           L08C4, 0x50C, 1
    flag_goto_47           L08C4, 0x517, 0
    set_handler_55         L0E4C
    run_handler_56
L08C4:
    flag_goto_47           L0900, 0x451, 1
    flag_goto_47           L0900, 0x517, 1
    flag_goto_47           L0900, 0x522, 0
    set_handler_55         L0EAC
    run_handler_56
L0900:
    flag_goto_47           L093C, 0x451, 1
    flag_goto_47           L093C, 0x522, 1
    flag_goto_47           L093C, 0x523, 0
    set_handler_55         L0F0C
    run_handler_56
L093C:
    flag_goto_47           L0978, 0x451, 1
    flag_goto_47           L0978, 0x523, 1
    flag_goto_47           L0978, 0x461, 0
    set_handler_55         L0F6C
    run_handler_56
L0978:
    flag_goto_47           L09B4, 0x451, 1
    flag_goto_47           L09B4, 0x461, 1
    flag_goto_47           L09B4, 0x462, 0
    set_handler_55         L0FCC
    run_handler_56
L09B4:
    flag_goto_47           L09F0, 0x451, 1
    flag_goto_47           L09F0, 0x462, 1
    flag_goto_47           L09F0, 0x463, 0
    set_handler_55         L102C
    run_handler_56
L09F0:
    flag_goto_47           L0A2C, 0x451, 1
    flag_goto_47           L0A2C, 0x463, 1
    flag_goto_47           L0A2C, 0x464, 0
    set_handler_55         L108C
    run_handler_56
L0A2C:
    flag_goto_47           L0A58, 0x451, 1
    flag_goto_47           L0A58, 0x464, 1
    set_handler_55         L10EC
    run_handler_56
L0A58:
    flag_goto_47           L0A94, 0x452, 1
    flag_goto_47           L0A94, 0x533, 0
    flag_goto_47           L0A94, 0xB0B, 0
    set_handler_55         L114C
    run_handler_56
L0A94:
    flag_goto_47           L0AD0, 0x452, 1
    flag_goto_47           L0AD0, 0x533, 0
    flag_goto_47           L0AD0, 0xB0B, 1
    set_handler_55         L11B4
    run_handler_56
L0AD0:
    flag_goto_47           L0B0C, 0x452, 1
    flag_goto_47           L0B0C, 0x533, 1
    flag_goto_47           L0B0C, 0x535, 0
    set_handler_55         L1214
    run_handler_56
L0B0C:
    flag_goto_47           L0B38, 0x452, 1
    flag_goto_47           L0B38, 0x535, 1
    set_handler_55         L1274
    run_handler_56
L0B38:
    exit_0
L0B3C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xBEC
    textbox_close_92
    flag_set_45            0xABC
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0BA4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xBED
    textbox_close_92
    flag_clear_46          0xABC
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0C0C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC00
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0C6C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC01
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0CCC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC02
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0D2C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC03
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0D8C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC6F
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0DEC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC70
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0E4C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC71
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0EAC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC72
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0F0C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC73
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0F6C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC74
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L0FCC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC75
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L102C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC76
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L108C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC77
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L10EC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xC78
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L114C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xE75
    textbox_close_92
    flag_set_45            0xB0B
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L11B4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xE76
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1214:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xE77
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1274:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A4, 0xE78
    textbox_close_92
    actor_set_pose_114     0x12, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L12D4:
    set_handler_55         L12E0
    exit_0
L12E0:
    call_6                 L155C
    obj_destroy_51         0
    warp_70                0xA, 2, 0
L1300:
    set_handler_55         L1B6C
    exit_0
L130C:
    op158
    op153                  0, 0
    op176
    op57
L1324:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L13C4, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L13A4, 0, 0
    op175                  1
    branch5_5              L13AC
L13A4:
    op175                  0
L13AC:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L13C4:
    wait_frames_11         0
    jump_1                 L1324
L13D4:
    set_handler_55         L13E0
    exit_0
L13E0:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1424, 0x77, 1
    goto_10                L1434
L1424:
    op57
    set_handler_55         0
    ret_7
L1434:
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
    spawn_slot_22          0, L4428
    wait_frames_11         0x5A
    op26                   0
    call_6                 L155C
    flag_goto_47           L1534, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1534:
    flag_goto_47           L155C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L155C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1578:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L15AC:
    set_handler_55         L15B8
    exit_0
L15B8:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L1B48, 0x65, 1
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
    flag_goto_47           L1A80, 0x577, 1
    flag_goto_47           L1A80, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L1A80:
    flag_goto_47           L1B20, 0x453, 0
    flag_goto_47           L1AB8, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L1AB8:
    flag_goto_47           L1AE0, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1AE0:
    flag_goto_47           L1B08, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L1B08:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1B20:
    flag_goto_47           L1B48, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1B48:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L1B6C:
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
    if_var_goto_21         L1C58, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1C58:
    if_var_goto_21         L1C94, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1C94:
    if_var_goto_21         L1D8C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2DB0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L28B8
L1D8C:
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
    if_var_goto_21         L2054, 0x5000, -1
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
    spawn_slot_22          0, L2DF0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2024, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1FFC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1FFC:
    flag_goto_47           L2024, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2024:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L28B8
L2054:
    set_handler_55         0
    ret_7
L2060:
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
    if_var_goto_21         L214C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L214C:
    if_var_goto_21         L231C, 0x5000, -1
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
    spawn_slot_22          0, L2E30
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L22EC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L22C4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L22C4:
    flag_goto_47           L22EC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L22EC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L28B8
L231C:
    set_handler_55         0
    ret_7
L2328:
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
    if_var_goto_21         L2414, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2414:
    if_var_goto_21         L25E4, 0x5000, -1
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
    spawn_slot_22          0, L2E70
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L25B4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L258C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L258C:
    flag_goto_47           L25B4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L25B4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L28B8
L25E4:
    set_handler_55         0
    ret_7
L25F0:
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
    if_var_goto_21         L26DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L26DC:
    if_var_goto_21         L28AC, 0x5000, -1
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
    spawn_slot_22          0, L2E70
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L287C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2854, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2854:
    flag_goto_47           L287C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L287C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L28B8
L28AC:
    set_handler_55         0
    ret_7
L28B8:
    op19                   1, 0
    op97
    if_var_goto_21         L28F0, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L28F0:
    if_var_goto_21         L2918, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2918:
    op153                  0, 0
    if_var_goto_21         L2964, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L2964:
    if_var_goto_21         L29C4, 1, 0
    flag_goto_47           L299C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L299C:
    flag_goto_47           L29C4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L29C4:
    if_var_goto_21         L29EC, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L29EC:
    if_var_goto_21         L2A14, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2A14:
    if_var_goto_21         L2A3C, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L2A3C:
    if_var_goto_21         L2A64, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L2A64:
    if_var_goto_21         L2A8C, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2A8C:
    if_var_goto_21         L2AB4, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2AB4:
    if_var_goto_21         L2ADC, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2ADC:
    if_var_goto_21         L2B04, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2B04:
    if_var_goto_21         L2B2C, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L2B2C:
    if_var_goto_21         L2B54, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L2B54:
    if_var_goto_21         L2B7C, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L2B7C:
    if_var_goto_21         L2BA4, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2BA4:
    if_var_goto_21         L2BCC, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2BCC:
    if_var_goto_21         L2BF4, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2BF4:
    if_var_goto_21         L2C1C, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2C1C:
    if_var_goto_21         L2C44, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L2C44:
    if_var_goto_21         L2C6C, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L2C6C:
    if_var_goto_21         L2C94, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2C94:
    if_var_goto_21         L2CBC, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2CBC:
    if_var_goto_21         L2CE4, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2CE4:
    if_var_goto_21         L2D0C, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2D0C:
    if_var_goto_21         L2D34, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L2D34:
    if_var_goto_21         L2D5C, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L2D5C:
    if_var_goto_21         L2D84, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L2D84:
    if_var_goto_21         L2DAC, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2DAC:
    ret_7
L2DB0:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2DF0:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2E30:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2E70:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2EB0:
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
L2F88:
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
L3060:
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
L3138:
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
L3210:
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
L32E8:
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
L33C0:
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
L3498:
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
L3570:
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
L3648:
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
L3720:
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
L37F8:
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
L38D0:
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
L3A64:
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
L3BF8:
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
    spawn_slot_22          0, L3CF4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3CF4:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3D30:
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
    spawn_slot_22          0, L3E2C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3E2C:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3E68:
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
    spawn_slot_22          0, L40D0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L40D0:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L410C:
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
    spawn_slot_22          0, L4374
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4374:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L43B0:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L43EC:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4428:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4478:
    exit_0
.data
; data tables
    .word 0x10000CA, 0xC90100, 0x12800B0, 0xE000C8, 0x6B0110, 0xC00080, 0xC0006A, 0x6900C0
    .word 0xC00100, 0x1400068, 0x6700A0, 0xB00120, 0x1400066, 0x6500C0, 0xD00160, 0x1500064
    .word 0x10098, 0xF80110, 0x1780000, 0xFFFF00C4, 0x1400002, 0x16000D0, 0x18000C0, 0x16000D0
    .word 0x100E0, 0x10000E0, 0x1100100, 0x11800F0, 0x10800D0, 0x1B00000, 0x19100B8, 0x17000C8
    .word 0x19000B8, 0xFFFF00A8
