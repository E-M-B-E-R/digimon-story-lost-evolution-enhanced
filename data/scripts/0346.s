; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4FC4, 0x505C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x100, 0, 0
    op41                   0x1B
    flag_goto_47           L0060, 0x577, 0
    call_6                 L0264
L0060:
    flag_goto_47           L0088, 0x578, 1
    flag_goto_47           L0088, 0x57C, 0
    call_6                 L0CF4
L0088:
    flag_goto_47           L00B0, 0x65, 1
    flag_goto_47           L00B0, 0x492, 0
    call_6                 L1428
L00B0:
    stage_trigger_99       -1, L20F4
    call_6                 L0210
    call_6                 L00EC
    op54                   4, 0, 0
    call_6                 L20C0
    goto_10                L1E54
L00EC:
    flag_goto_47           L015C, 0x586, 0
    actor_spawn_53         0x1F5, L4FC0, 0x12, 0x26F, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L4FC0, 0x13, 0x271, 4, 3, 7, 2, 0, 0, 0
L015C:
    flag_goto_47           L01CC, 0x586, 1
    actor_spawn_53         0x1F5, L4FC0, 0x12, 0x270, 1, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L4FC0, 0x13, 0x271, 5, 3, 7, 2, 0, 0, 0
L01CC:
    flag_goto_47           L020C, 0x58C, 0
    actor_spawn_53         0x258, L19CC, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L020C:
    ret_7
L0210:
    op52                   2, L1DFC, 1, 0
    op52                   3, L1E28, 1, 0
    op52                   4, L1AA4, 3, 0
    op52                   6, L10F0, 1, 0
    ret_7
L0264:
    op88                   3, 0x1F
    actor_spawn_53         0x320, 0, 9, 0x1C0, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_spawn_53         0x1F5, 0, 0xB, 0x26F, 0, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F4, 0, 0xC, 0x271, 4, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x258, 0, 0xD, 0x269, 0, 3, 7, 2, 0, 0, 0
    flag_set_45            0x577
    op58
    camera_look_at_74      9, 0, 0, 0, 0
    wait_camera_73         0
    op71                   9, 0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x322, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xF
    actor_spawn_53         0x322, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1C0, 0x88C
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 5, 0
    actor_place_77         9, -1, 0x321, 0x1000, 0
    actor_place_77         8, -1, 0x322, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L4EF8
    op83                   9, 0
    op27                   0
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2E, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0x1E
    actor_set_frame_79     8, 0x2E, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_spawn_53         0x67, 0, 0xA, 0x195, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xA, 3, -1, 0
    camera_look_at_74      0xA, 0, 0, 0x2800, 0
    wait_camera_73         0
    op71                   0xA, 0
    actor_place_77         0xA, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x88D
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         8, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x66, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    actor_place_77         0xA, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 1, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xA, 0x2E, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xA, 3, 1, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xA, 0x2E, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xA, 3, 1, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xA, 0x2E, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xA, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    op124                  4, 0x20000000
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x88E
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x88F
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xA, 0x2E, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xA, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x890
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    camera_look_at_74      0xD, 0, 0, 0x2800, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x891
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    camera_look_at_74      0xC, 0, 0, 0x3800, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x892
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x893
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    actor_place_77         0xA, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    op83                   0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x66, 0
    ret_7
L0CF4:
    op88                   3, 0x1F
    actor_spawn_53         3, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, 0, 9, 0x186, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x1F5, L4FC0, 0x12, 0x270, 1, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L4FC0, 0x13, 0x271, 5, 3, 7, 2, 0, 0, 0
    flag_set_45            0x57C
    op58
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    camera_look_at_74      9, 0, 0, 0x2800, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x186, 0x8B3
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x28, -1, 0
    sound_play_43          0x6E
    wait_frames_11         0x5A
    sound_wait_44          0x6E
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    say_93                 9, 0x186, 0x8B4
    textbox_close_92
    textbox_open_90        0, 7, 0
    say_93                 0, 0x187, 0x8B5
    textbox_close_92
    textbox_open_90        0, 9, 0
    say_93                 9, 0x186, 0x8B6
    textbox_close_92
    textbox_open_90        0, 7, 0
    say_93                 0, 0x187, 0x8B7
    textbox_close_92
    textbox_open_90        0, 9, 0
    say_93                 9, 0x186, 0x8B8
    textbox_close_92
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0x1E
    actor_place_77         9, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     9, 0
    op83                   9, 0
    camera_look_at_74      8, 0, 0, 0x2800, 0
    wait_camera_73         0
    op71                   8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x6C, 0
    ret_7
L10F0:
    flag_goto_47           L110C, 0x578, 0
    set_handler_55         L1110
    run_handler_56
L110C:
    exit_0
L1110:
    op58
    op153                  3, 0
    op88                   1, 0x1F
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
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x6F, 0, 9, 0x195, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    camera_look_at_74      9, 0, 0, 0x3000, 0
    wait_camera_73         0
    flag_goto_47           L12C4, 0x586, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8EB
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L12C4:
    flag_goto_47           L1320, 0x586, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x8EC
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L1320:
    actor_place_77         9, -1, 0x67, 0x1000, 0
    camera_look_at_74      0, 0, 0, 0x3000, 0
    wait_actor_idle_78     9, 0
    op83                   9, 0
    wait_camera_73         0
    op71                   0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0x1E
    actor_place_77         0, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    op57
    set_handler_55         0
    ret_7
L1428:
    op88                   3, 0x1F
    op41                   -1
    actor_spawn_53         0x64, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     8, 0x35, -1, 0
    flag_clear_46          0x65
    op58
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    op19                   0, 0
    spawn_slot_22          0, L16F4
    sound_play_43          0x5A
    sound_wait_44          0x5A
    wait_frames_11         0x1E
    op41                   0x1B
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_set_frame_79     8, 0x33, -1, 0
    wait_frames_11         5
    op19                   0, 1
    op80                   8, 0
    op26                   0
    op138
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0x1E
    actor_set_frame_79     8, 0x2E, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 3, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    textbox_open_90        0, 7, 0
    say_93                 0, 0x195, 0x8ED
    textbox_close_92
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
    ret_7
L16F4:
    draw_68                0, 1, 0x12, 0xF
L1708:
    op29                   0, 0
    if_var_goto_21         L1724, 0, 0
L1724:
    if_var_goto_21         L19B8, 0, 1
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 2, 0, 0xB
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 4, 0, 0xA
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 6, 0, 9
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 8, 0, 8
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0xA, 0, 7
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0xC, 0, 6
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0xE, 0, 5
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x10, 0, 4
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x12, 0, 3
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x14, 0, 2
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x16, 0, 1
    wait_frames_11         4
    draw_89                0, 1, -1, 0, 0, 0, 0x20, 0x18, 0, 0
    wait_frames_11         4
    draw_68                0, 1, -1, 0
L19B8:
    wait_frames_11         0
    jump_1                 L1708
L19C8:
    exit_0
L19CC:
    flag_goto_47           L19FC, 0x58C, 0
    op115                  L19FC, 0, 7, 0
    set_handler_55         L1A00
    run_handler_56
L19FC:
    exit_0
L1A00:
    op58
    sound_play_43          0x20
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x37F, 1
    say_93                 0, 0, 0x7F0
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x58C
    op57
    ret_7
L1AA4:
    flag_goto_47           L1AC0, 0x586, 0
    set_handler_55         L1AC4
    run_handler_56
L1AC0:
    exit_0
L1AC4:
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
    op141                  L1D78, 0x37F, 1
    flag_set_45            0x586
    actor_set_frame_79     0x13, 6, -1, 0
    sound_play_43          0x6C
    op80                   0x13, 0
    sound_wait_44          0x6C
    actor_set_frame_79     0x13, 5, -1, 0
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
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    call_6                 L20A4
    obj_destroy_51         0
    warp_70                0x15A, 0x1FE, 0
    branch5_5              L1DF8
L1D78:
    wait_frames_11         0x1E
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x758
    textbox_close_92
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 3, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    op57
L1DF8:
    ret_7
L1DFC:
    set_handler_55         L1E08
    exit_0
L1E08:
    call_6                 L20A4
    obj_destroy_51         0
    warp_70                0x15B, 0, 0
L1E28:
    set_handler_55         L1E34
    exit_0
L1E34:
    call_6                 L20A4
    obj_destroy_51         0
    warp_70                0x159, 0, 0
L1E54:
    op158
    op153                  0, 0
    op176
    op57
L1E6C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1F0C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1EEC, 0, 0
    op175                  1
    branch5_5              L1EF4
L1EEC:
    op175                  0
L1EF4:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1F0C:
    wait_frames_11         0
    jump_1                 L1E6C
L1F1C:
    set_handler_55         L1F28
    exit_0
L1F28:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1F6C, 0x77, 1
    goto_10                L1F7C
L1F6C:
    op57
    set_handler_55         0
    ret_7
L1F7C:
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
    spawn_slot_22          0, L4F70
    wait_frames_11         0x5A
    op26                   0
    call_6                 L20A4
    flag_goto_47           L207C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L207C:
    flag_goto_47           L20A4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L20A4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L20C0:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L20F4:
    set_handler_55         L2100
    exit_0
L2100:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L2690, 0x65, 1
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
    flag_goto_47           L25C8, 0x577, 1
    flag_goto_47           L25C8, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L25C8:
    flag_goto_47           L2668, 0x453, 0
    flag_goto_47           L2600, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L2600:
    flag_goto_47           L2628, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2628:
    flag_goto_47           L2650, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L2650:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2668:
    flag_goto_47           L2690, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2690:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L26B4:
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
    if_var_goto_21         L27A0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L27A0:
    if_var_goto_21         L27DC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L27DC:
    if_var_goto_21         L28D4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L38F8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L3400
L28D4:
    set_handler_55         0
    ret_7
L28E0:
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
    if_var_goto_21         L29CC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L29CC:
    if_var_goto_21         L2B9C, 0x5000, -1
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
    spawn_slot_22          0, L3938
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2B6C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2B44, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2B44:
    flag_goto_47           L2B6C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2B6C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3400
L2B9C:
    set_handler_55         0
    ret_7
L2BA8:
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
    if_var_goto_21         L2C94, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2C94:
    if_var_goto_21         L2E64, 0x5000, -1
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
    spawn_slot_22          0, L3978
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2E34, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2E0C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2E0C:
    flag_goto_47           L2E34, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2E34:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3400
L2E64:
    set_handler_55         0
    ret_7
L2E70:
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
    if_var_goto_21         L2F5C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2F5C:
    if_var_goto_21         L312C, 0x5000, -1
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
    spawn_slot_22          0, L39B8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L30FC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L30D4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L30D4:
    flag_goto_47           L30FC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L30FC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3400
L312C:
    set_handler_55         0
    ret_7
L3138:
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
    if_var_goto_21         L3224, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3224:
    if_var_goto_21         L33F4, 0x5000, -1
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
    spawn_slot_22          0, L39B8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L33C4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L339C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L339C:
    flag_goto_47           L33C4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L33C4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3400
L33F4:
    set_handler_55         0
    ret_7
L3400:
    op19                   1, 0
    op97
    if_var_goto_21         L3438, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3438:
    if_var_goto_21         L3460, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L3460:
    op153                  0, 0
    if_var_goto_21         L34AC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L34AC:
    if_var_goto_21         L350C, 1, 0
    flag_goto_47           L34E4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L34E4:
    flag_goto_47           L350C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L350C:
    if_var_goto_21         L3534, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3534:
    if_var_goto_21         L355C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L355C:
    if_var_goto_21         L3584, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L3584:
    if_var_goto_21         L35AC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L35AC:
    if_var_goto_21         L35D4, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L35D4:
    if_var_goto_21         L35FC, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L35FC:
    if_var_goto_21         L3624, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L3624:
    if_var_goto_21         L364C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L364C:
    if_var_goto_21         L3674, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L3674:
    if_var_goto_21         L369C, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L369C:
    if_var_goto_21         L36C4, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L36C4:
    if_var_goto_21         L36EC, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L36EC:
    if_var_goto_21         L3714, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L3714:
    if_var_goto_21         L373C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L373C:
    if_var_goto_21         L3764, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L3764:
    if_var_goto_21         L378C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L378C:
    if_var_goto_21         L37B4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L37B4:
    if_var_goto_21         L37DC, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L37DC:
    if_var_goto_21         L3804, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L3804:
    if_var_goto_21         L382C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L382C:
    if_var_goto_21         L3854, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L3854:
    if_var_goto_21         L387C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L387C:
    if_var_goto_21         L38A4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L38A4:
    if_var_goto_21         L38CC, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L38CC:
    if_var_goto_21         L38F4, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L38F4:
    ret_7
L38F8:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3938:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3978:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L39B8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L39F8:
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
L3AD0:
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
L3BA8:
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
L3C80:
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
L3D58:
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
L3E30:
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
L3F08:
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
L3FE0:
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
L40B8:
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
L4190:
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
L4268:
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
L4340:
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
L4418:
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
L45AC:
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
L4740:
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
    spawn_slot_22          0, L483C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L483C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4878:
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
    spawn_slot_22          0, L4974
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4974:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L49B0:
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
    spawn_slot_22          0, L4C18
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4C18:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4C54:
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
    spawn_slot_22          0, L4EBC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4EBC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4EF8:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4F34:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4F70:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4FC0:
    exit_0
.data
; data tables
    .word 0x700322, 0x3210048, 0x600040, 0x580320, 0x2580054, 0x5001A0, 0x6001FE, 0x1F50100
    .word 0xD80090, 0x5001F4, 0x6F00F8, 0xC80070, 0x1D0006E, 0x6D0198, 0x1A801B0, 0xF0006C
    .word 0x6B0108, 0x1F80110, 0x1F0006A, 0x690188, 0xD00080, 0x300068, 0x6700A8, 0x980010
    .word 0x700066, 0x650088, 0x6800B0, 0x800064, 0x50, 0x10002A0, 0x2A00001, 0x201A0
    .word 0x1B80190, 0x600003, 0x400C0, 0x540058, 0x700005, 0xFFFF0048, 0x400320, 0x500050
    .word 0x700048, 0x600058, 0x60060, 0x1A80190, 0x19801B0, 0x1A801D0, 0x1B801B0, 0x600005
    .word 0x400060, 0x500050, 0x700048, 0x58, 0x11802F0, 0x12802D1, 0x11802B0, 0x10802D0
    .word 0x2F00001, 0x2D101B8, 0x2B001C8, 0x2D001B8, 0x201A8, 0x1D00180, 0x1E00161, 0x1D00140
    .word 0x1C00160, 0x500003, 0x3100A8, 0x1000B8, 0x3000A8, 0x40098, 0x1100060, 0x1080050
    .word 0xF80070, 0x1000080
    .byte 0xFF, 0xFF
