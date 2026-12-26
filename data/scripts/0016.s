; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x3EF0, 0x3F5E, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op50                   0, 0x14, 0, 0
    op41                   9
    op69                   L0E48
    flag_goto_47           L006C, 0x48A, 0
    flag_goto_47           L006C, 0x44E, 1
    call_6                 L0074
L006C:
    goto_10                L0D80
L0074:
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    op75                   8, 0, -32, -32, 0, 0
    wait_actor_idle_78     8, 0
    actor_spawn_53         0x6B, 0, 9, 0x181, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xA, 0x184, 7, 0, 7, 2, 0, 0, 0
    op75                   0xA, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xA, 0
    actor_spawn_53         0x6F, 0, 0xB, 0x183, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6E, 0, 0xC, 0x182, 7, 0, 7, 2, 0, 0, 0
    flag_set_45            0x48A
    op58
    camera_set_72          0, 0, 0, 0
    draw_68                1, 0, 5, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    spawn_slot_22          5, L0994
    wait_frames_11         0x1E
    actor_place_77         9, -1, 0x72, 0x2000, 0
    wait_frames_11         0x1E
    op81                   0xB, 4, 0
    op81                   0xC, 4, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    op82                   0xC, 0
    wait_actor_idle_78     9, 0
    actor_place_77         0xB, -1, 0x70, 0x2000, 0
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x71, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_frame_79     0xB, 0x28, -1, 0
    op80                   0xB, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x183, 6
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 7
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 8
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x73, 0x2000, 0
    wait_actor_idle_78     9, 0
    op83                   9, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x183, 9
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    op75                   8, 7, 0x100, 0xB0, 0, 0
    op75                   0xA, 7, 0xF0, 0xC0, 0, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    actor_place_77         0xA, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     0xA, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x184, 0xA
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 3, 0
    say_93                 0xC, 0x182, 0xB
    textbox_close_92
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x184, 0xC
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 3, 0
    say_93                 0xC, 0x182, 0xD
    textbox_close_92
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x183, 0xE
    actor_set_pose_114     0xC, 1, 7, 0
    say_93                 0xB, 0x183, 0xF
    textbox_close_92
    actor_set_pose_114     0xB, 1, 3, 0
    op81                   8, 2, 0
    op81                   0xA, 2, 0
    op81                   0xC, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    op82                   0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x10
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x11
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_set_frame_79     0xA, 0x28, -1, 0
    actor_set_frame_79     0xB, 0x29, -1, 0
    op80                   8, 0
    op80                   0xA, 0
    op80                   0xB, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_place_77         0xB, -1, 0x66, 0x2000, 0
    actor_place_77         0xC, -1, 0x72, 0x2000, 0
    actor_place_77         0xA, -1, 0x69, 0x2000, 0
    actor_place_77         8, -1, 0x75, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x74, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x73, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6A, 0x2000, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op26                   5
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                0x11, 0x64, 0
    ret_7
L0994:
    op19                   0, 0
    op19                   1, 0
    op12                   0, 4
    if_var_goto_21         L09D4, 0, 0
    spawn_slot_22          4, L0C08
L09D4:
    if_var_goto_21         L0A1C, 0, 1
    spawn_slot_22          2, L0C08
    spawn_slot_22          3, L0C08
    wait_frames_11         8
    spawn_slot_22          0, L0ADC
    spawn_slot_22          1, L0ADC
L0A1C:
    if_var_goto_21         L0A5C, 0, 2
    spawn_slot_22          0, L0C08
    spawn_slot_22          1, L0C08
    spawn_slot_22          2, L0C08
    spawn_slot_22          3, L0C08
L0A5C:
    if_var_goto_21         L0A98, 0, 3
    spawn_slot_22          3, L0C08
    spawn_slot_22          4, L0C08
    wait_frames_11         8
    spawn_slot_22          1, L0ADC
L0A98:
    spawn_slot_22          7, L0BDC
    op27                   0
    op27                   1
    op27                   2
    op27                   3
    op27                   4
    op26                   7
    jump_1                 L0994
L0ADC:
    op12                   0, 0x40
    op12                   1, 0x20
    op12                   2, 0x1E
    op17                   2, 0x1E
    wait_frames_11         v2
    op17                   0, 0x60
    op17                   1, 0x48
    obj_create_59          1, 0x9D7, 0, v0, 0xC0, 0xF, 0, 0, 0, 0
    sound_play_43          0x5C
    op63                   v0, v1, 0x1B33
    op65
    op18                   1, 0x10
    op63                   v0, v1, 0x800
    op60                   1, 1
    op61
    wait_frames_11         0x28
    op60                   2, 1
    wait_frames_11         0x1E
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    op61
    exit_0
L0BDC:
    op85                   1, 0xF, 1, 8, 2
    wait_frames_11         0x10
    jump_1                 L0BDC
L0C04:
    exit_0
L0C08:
    op12                   0, 0x80
    op17                   0, 0x40
    op12                   1, 0x3C
    op17                   1, 0x5C
    op12                   2, 0x3C
    wait_frames_11         v2
    obj_create_59          1, 0x9D8, 0, v0, 0xC0, 0xE, 0, 0, 0, 0
    sound_play_43          0x5C
    op63                   v0, v1, 0x2333
    op65
    op18                   1, 0x10
    op63                   v0, v1, 0x800
    op29                   1, 2
    if_var_goto_21         L0D08, 2, 0
    op12                   3, 3
    op17                   3, v3
    op85                   1, 0xE, 1, 8, v3
    op28                   1, 1
L0D08:
    op60                   1, 1
    op61
    wait_frames_11         0x28
    op60                   2, 1
    wait_frames_11         0x1E
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    op61
    exit_0
L0D54:
    op85                   1, 0xE, 1, 8, 2
    wait_frames_11         8
    jump_1                 L0D54
L0D7C:
    exit_0
L0D80:
    op158
    op153                  0, 0
    op176
    op57
L0D98:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L0E38, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L0E18, 0, 0
    op175                  1
    branch5_5              L0E20
L0E18:
    op175                  0
L0E20:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L0E38:
    wait_frames_11         0
    jump_1                 L0D98
L0E48:
    set_handler_55         L0E54
    exit_0
L0E54:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L0E98, 0x77, 1
    goto_10                L0EA8
L0E98:
    op57
    set_handler_55         0
    ret_7
L0EA8:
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
    spawn_slot_22          0, L3E9C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L0FD0
    flag_goto_47           L0FA8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L0FA8:
    flag_goto_47           L0FD0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L0FD0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L0FEC:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1020:
    set_handler_55         L102C
    exit_0
L102C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L15BC, 0x65, 1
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
    flag_goto_47           L14F4, 0x577, 1
    flag_goto_47           L14F4, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L14F4:
    flag_goto_47           L1594, 0x453, 0
    flag_goto_47           L152C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L152C:
    flag_goto_47           L1554, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L1554:
    flag_goto_47           L157C, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L157C:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1594:
    flag_goto_47           L15BC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L15BC:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L15E0:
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
    if_var_goto_21         L16CC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L16CC:
    if_var_goto_21         L1708, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1708:
    if_var_goto_21         L1800, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L2824
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L232C
L1800:
    set_handler_55         0
    ret_7
L180C:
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
    if_var_goto_21         L18F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L18F8:
    if_var_goto_21         L1AC8, 0x5000, -1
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
    spawn_slot_22          0, L2864
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1A98, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1A70, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1A70:
    flag_goto_47           L1A98, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1A98:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L232C
L1AC8:
    set_handler_55         0
    ret_7
L1AD4:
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
    if_var_goto_21         L1BC0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1BC0:
    if_var_goto_21         L1D90, 0x5000, -1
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
    spawn_slot_22          0, L28A4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L1D60, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L1D38, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L1D38:
    flag_goto_47           L1D60, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L1D60:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L232C
L1D90:
    set_handler_55         0
    ret_7
L1D9C:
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
    if_var_goto_21         L1E88, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L1E88:
    if_var_goto_21         L2058, 0x5000, -1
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
    spawn_slot_22          0, L28E4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2028, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2000, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2000:
    flag_goto_47           L2028, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2028:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L232C
L2058:
    set_handler_55         0
    ret_7
L2064:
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
    if_var_goto_21         L2150, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2150:
    if_var_goto_21         L2320, 0x5000, -1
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
    spawn_slot_22          0, L28E4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L22F0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L22C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L22C8:
    flag_goto_47           L22F0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L22F0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L232C
L2320:
    set_handler_55         0
    ret_7
L232C:
    op19                   1, 0
    op97
    if_var_goto_21         L2364, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2364:
    if_var_goto_21         L238C, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L238C:
    op153                  0, 0
    if_var_goto_21         L23D8, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L23D8:
    if_var_goto_21         L2438, 1, 0
    flag_goto_47           L2410, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2410:
    flag_goto_47           L2438, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2438:
    if_var_goto_21         L2460, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L2460:
    if_var_goto_21         L2488, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L2488:
    if_var_goto_21         L24B0, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L24B0:
    if_var_goto_21         L24D8, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L24D8:
    if_var_goto_21         L2500, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L2500:
    if_var_goto_21         L2528, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L2528:
    if_var_goto_21         L2550, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L2550:
    if_var_goto_21         L2578, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L2578:
    if_var_goto_21         L25A0, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L25A0:
    if_var_goto_21         L25C8, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L25C8:
    if_var_goto_21         L25F0, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L25F0:
    if_var_goto_21         L2618, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L2618:
    if_var_goto_21         L2640, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L2640:
    if_var_goto_21         L2668, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L2668:
    if_var_goto_21         L2690, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L2690:
    if_var_goto_21         L26B8, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L26B8:
    if_var_goto_21         L26E0, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L26E0:
    if_var_goto_21         L2708, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L2708:
    if_var_goto_21         L2730, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L2730:
    if_var_goto_21         L2758, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L2758:
    if_var_goto_21         L2780, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L2780:
    if_var_goto_21         L27A8, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L27A8:
    if_var_goto_21         L27D0, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L27D0:
    if_var_goto_21         L27F8, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L27F8:
    if_var_goto_21         L2820, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L2820:
    ret_7
L2824:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2864:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L28A4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L28E4:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2924:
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
L29FC:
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
L2AD4:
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
L2BAC:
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
L2C84:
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
L2D5C:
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
L2E34:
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
L2F0C:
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
L2FE4:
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
L30BC:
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
L3194:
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
L326C:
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
L3344:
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
L34D8:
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
L366C:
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
    spawn_slot_22          0, L3768
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L3768:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L37A4:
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
    spawn_slot_22          0, L38A0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L38A0:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L38DC:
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
    spawn_slot_22          0, L3B44
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3B44:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L3B80:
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
    spawn_slot_22          0, L3DE8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L3DE8:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L3E24:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L3E60:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L3E9C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3EEC:
    exit_0
.data
; data tables
    .word 0x8006A, 0x75003C, 0x500040, 0x80074, 0x73000C, 0x80010, 0x880071, 0x700064
    .word 0x600070, 0x80006F, 0x6E0058, 0x600090, 0x8006D, 0x6B0030, 0x7800B0, 0x280069
    .word 0x68005C, 0x880080, 0xC80067, 0x6600AC, 0x4C0048, 0x980065, 0x64007C, 0xA000E0
    .word 0x30006C, 0x720058, 0x480050, 0xFFFFFFFF
