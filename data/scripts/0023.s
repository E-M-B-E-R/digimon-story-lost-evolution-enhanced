; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x8F10, 0x902C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x1B, 0, 0
    flags_all_goto_48      L006C, 2, 0x44F, 1, 0x4B7, 0
    op41                   0x2D
    branch5_5              L0074
L006C:
    op41                   0x14
L0074:
    flag_goto_47           L00AC, 0x44F, 1
    flag_goto_47           L00AC, 0x4B2, 1
    flag_goto_47           L00AC, 0x4B3, 0
    op41                   0x2E
L00AC:
    op69                   L5E68
    flag_goto_47           L0104, 0x44F, 1
    flag_goto_47           L00DC, 0x4B0, 0
    call_6                 L0548
L00DC:
    flag_goto_47           L0104, 0x4B2, 1
    flag_goto_47           L0104, 0x4B3, 0
    call_6                 L28B4
L0104:
    stage_trigger_99       -1, L6040
    call_6                 L04F4
    call_6                 L0140
    op54                   4, 0, 0
    call_6                 L600C
    goto_10                L5DA0
L0140:
    flag_goto_47           L01D8, 0xB9C, 1
    flag_goto_47           L01D8, 0xB9D, 0
    flag_goto_47           L01A8, 0x97, 1
    actor_spawn_53         0x86, L48F8, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    branch5_5              L01D8
L01A8:
    actor_spawn_53         0x86, L3D24, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L01D8:
    flag_goto_47           L0270, 0xBA3, 1
    flag_goto_47           L0270, 0xBA4, 0
    flag_goto_47           L0240, 0x97, 1
    actor_spawn_53         0x86, L48F8, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    branch5_5              L0270
L0240:
    actor_spawn_53         0x86, L3D24, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L0270:
    flag_goto_47           L0308, 0xBAA, 1
    flag_goto_47           L0308, 0xBAB, 0
    flag_goto_47           L02D8, 0x97, 1
    actor_spawn_53         0x86, L48F8, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    branch5_5              L0308
L02D8:
    actor_spawn_53         0x86, L3D24, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L0308:
    flag_goto_47           L03A0, 0xBB1, 1
    flag_goto_47           L03A0, 0xBB2, 0
    flag_goto_47           L0370, 0x97, 1
    actor_spawn_53         0x86, L48F8, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    branch5_5              L03A0
L0370:
    actor_spawn_53         0x86, L3D24, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L03A0:
    flag_goto_47           L03E0, 0x5E1, 1
    actor_spawn_53         0x191, L54CC, 0x12, 0x1B4, 3, 1, 7, 2, 0, 0, 0
L03E0:
    flag_goto_47           L0420, 0x679, 1
    actor_spawn_53         0x190, L5784, 0x13, 0x1CB, 5, 1, 7, 2, 0, 0, 0
L0420:
    flag_goto_47           L0460, 0x742, 1
    actor_spawn_53         0x192, L59B0, 0x14, 0x1D8, 7, 1, 7, 2, 0, 0, 0
L0460:
    flag_goto_47           L04A0, 0x749, 1
    actor_spawn_53         0x193, L5B50, 0x15, 0x1F5, 3, 1, 7, 2, 0, 0, 0
L04A0:
    flag_goto_47           L04F0, 0x44F, 1
    flag_goto_47           L04F0, 0x4B9, 0
    actor_spawn_53         3, L8F0C, 0x16, 0x26C, 1, 1, 7, 2, 0, 0, 0
L04F0:
    ret_7
L04F4:
    op52                   0, L5D1C, 1, 0
    op52                   1, L5CF0, 1, 0
    op52                   2, L5D48, 1, 0
    op52                   3, L5D74, 1, 0
    ret_7
L0548:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x81, 0, 8, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x81, 0, 9, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x81, 0, 0xA, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x81, 0, 0xB, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x81, 0, 0xC, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 0xD, 0x1AD, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_spawn_53         0x74, 0, 0xE, 0x1AE, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 1, 0
    actor_spawn_53         0x77, 0, 0xF, 0x1AF, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xF, 3, 5, 0
    actor_spawn_53         3, L8F0C, 0x16, 0x26C, 5, 1, 7, 2, 0, 0, 0
    op19                   0, 0
    op19                   1, 0
    op19                   2, 0
    op19                   3, 0
    op19                   4, 0
    op19                   5, 0
    op19                   6, 0
    op19                   7, 0
    flag_set_45            0x4B0
    camera_look_at_74      0xE, 0, 0, 0, 0
    wait_camera_73         0
    op71                   0xE, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AD, 0x158
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AE, 0x159
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1AF, 0x15A
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    actor_set_pose_114     0xE, 3, 5, 0
    camera_look_at_74      0x16, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1AF, 0x15B
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AD, 0x15C
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AE, 0x15D
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    camera_look_at_74      0xE, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0xE, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AD, 0x15E
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1AF, 0x15F
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    op41                   -1
    op150                  0
    sound_play_43          0x6F
    op150                  5
    wait_frames_11         0xA
    op150                  0xA
    wait_frames_11         0xA
    op150                  0xF
    wait_frames_11         0xA
    op150                  0x14
    wait_frames_11         0xA
    op150                  0x19
    wait_frames_11         0xA
    op150                  0x1E
    wait_frames_11         0xA
    op150                  0x23
    wait_frames_11         0xA
    op150                  0x28
    wait_frames_11         0xA
    op150                  0x2D
    wait_frames_11         0xA
    op150                  0x32
    wait_frames_11         0xA
    op150                  0x37
    wait_frames_11         0xA
    op150                  0x3C
    wait_frames_11         0xA
    op150                  0x41
    wait_frames_11         0xA
    op150                  0x46
    wait_frames_11         0xA
    op150                  0x4B
    wait_frames_11         0xA
    op150                  0x50
    wait_frames_11         0xA
    op150                  0x55
    wait_frames_11         0xA
    op150                  0x5A
    wait_frames_11         0xA
    op150                  0x64
    op81                   0xD, 0, 0
    op81                   0xE, 0, 0
    op81                   0xF, 0, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    op82                   0xE, 0
    op82                   0xF, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xF, 3, 1, 0
    camera_set_72          0x120, 0xC4, 0x2000, 0
    wait_camera_73         0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    draw_68                1, 3, 0xF, 0
    op41                   0x33
    spawn_slot_22          2, L1E40
    spawn_slot_22          1, L1C78
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    spawn_slot_22          0, L1BC8
    sound_play_43          0x277F
    op150                  -1
    sound_play_43          0x6B
    wait_frames_11         0x168
    sound_play_43          0x277B
    actor_show_134         0, 8, 0
    actor_show_134         0, 9, 0
    actor_show_134         0, 0xA, 0
    actor_show_134         0, 0xB, 0
    actor_show_134         0, 0xC, 0
    spawn_slot_22          3, L1F60
    spawn_slot_22          4, L2120
    spawn_slot_22          5, L22E0
    spawn_slot_22          6, L24A0
    spawn_slot_22          7, L2660
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_set_frame_79     9, 0x2B, -1, 0
    actor_set_frame_79     0xA, 0x2B, -1, 0
    actor_set_frame_79     0xB, 0x2B, -1, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    wait_frames_11         0x2D0
    actor_place_77         8, 4, 0x69, 0x3000, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    wait_actor_idle_78     8, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    sound_play_43          0x72
    op80                   8, 0
    actor_show_134         0, 8, 1
    actor_place_77         8, -1, 0x7C, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0x3C
    actor_place_77         9, 4, 0x69, 0x3000, 0
    actor_set_frame_79     9, 0x2B, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_play_43          0x72
    op80                   9, 0
    actor_show_134         0, 9, 1
    actor_place_77         9, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0x5A
    actor_place_77         0xA, 4, 0x69, 0x3000, 0
    actor_set_frame_79     0xA, 0x2B, -1, 0
    wait_actor_idle_78     0xA, 0
    actor_set_frame_79     0xA, 0x2A, -1, 0
    sound_play_43          0x72
    op80                   0xA, 0
    actor_show_134         0, 0xA, 1
    actor_place_77         0xA, -1, 0x7E, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0x5A
    actor_place_77         0xB, 4, 0x69, 0x3000, 0
    actor_set_frame_79     0xB, 0x2B, -1, 0
    wait_actor_idle_78     0xB, 0
    actor_set_frame_79     0xB, 0x2A, -1, 0
    sound_play_43          0x72
    op80                   0xB, 0
    actor_show_134         0, 0xB, 1
    actor_place_77         0xB, -1, 0x7F, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 5, 0
    wait_frames_11         0x5A
    actor_place_77         0xC, 4, 0x69, 0x3000, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    wait_actor_idle_78     0xC, 0
    actor_set_frame_79     0xC, 0x2A, -1, 0
    sound_play_43          0x72
    op80                   0xC, 0
    actor_show_134         0, 0xC, 1
    actor_set_pose_114     0xC, 1, 5, 0
    op19                   2, 3
    op19                   1, 3
    wait_frames_11         0x78
    op19                   0, 2
    sound_play_43          0x6B
    wait_frames_11         0x5A
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    op131                  1, 1, 0, 0
    draw_68                1, 1, -1, 0
    draw_68                1, 3, -1, 0
    draw_68                1, 0, 0x10, 0
    sound_play_43          0x277B
    op26                   0
    op26                   1
    op26                   3
    op26                   4
    op26                   5
    op26                   6
    op26                   7
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    wait_frames_11         0x3C
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x160
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     8, 4, -1, 0
    say_93                 8, 0x189, 0x161
    textbox_close_92
    actor_set_pose_114     8, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x189, 0x161
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x189, 0x161
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x161
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         0xD, -1, 0x79, 0x2000, 0
    actor_place_77         0xE, -1, 0x78, 0x2000, 0
    actor_place_77         0xF, -1, 0x7A, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    wait_actor_idle_78     0xF, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xF, 3, 1, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xE, 3, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AD, 0x162
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1AF, 0x163
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AE, 0x164
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x165
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x166
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x189, 0x167
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   0xD, 6, 0
    op81                   0xE, 6, 0
    op81                   0xF, 6, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    op82                   0xE, 0
    op82                   0xF, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AE, 0x168
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_set_frame_79     8, 0x2D, -1, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 9, 0
    say_93                 8, 0x189, 0x169
    textbox_close_92
    actor_set_frame_79     8, 0x2F, -1, 0
    sound_play_43          0x74
    wait_frames_11         0x3C
    spawn_slot_22          1, L280C
    spawn_slot_22          2, L2844
    spawn_slot_22          3, L287C
    wait_frames_11         0xA
    op83                   0xD, 0
    op83                   0xE, 0
    op83                   0xF, 0
    sound_wait_44          0x74
    op27                   1
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     8, 4, -1, 0
    say_93                 8, 0x189, 0x16A
    textbox_close_92
    actor_set_pose_114     8, 1, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x16B
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_place_77         8, -1, 0x74, 0x2000, 0
    actor_place_77         9, -1, 0x74, 0x2000, 0
    actor_place_77         0xA, -1, 0x74, 0x2000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    camera_look_at_74      0xC, 0, 0, 0x2000, 0
    wait_camera_73         0
    op71                   0xC, 0
    actor_place_77         0xB, -1, 0x70, 0x2000, 0
    actor_place_77         0xC, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x71, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x71, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    op83                   0xB, 0
    wait_actor_idle_78     0xC, 0
    op83                   0xC, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0x16, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                9, 0, 0
    ret_7
L1BC8:
    obj_create_59          0, 0x9D9, 1, 0x1A0, 0x130, 0xF, 0, 0x5A, 2, 0
L1BF4:
    op29                   0, 0
    if_var_goto_21         L1C30, 0, 0
    wait_frames_11         0x3C
    op60                   0, 0
    op28                   0, 1
L1C30:
    if_var_goto_21         L1C40, 0, 1
L1C40:
    if_var_goto_21         L1C64, 0, 2
    op60                   2, 1
    op61
    op100
L1C64:
    wait_frames_11         0
    jump_1                 L1BF4
L1C74:
    ret_7
L1C78:
    obj_create_59          1, 0x9E5, 0, 0x80, -96, 0xC, 0, 5, 0, 1
L1CA4:
    op29                   1, 1
    if_var_goto_21         L1CE0, 1, 0
    op63                   0x80, 0x60, 0x800
    op65
    op28                   1, 1
L1CE0:
    if_var_goto_21         L1D68, 1, 1
    op60                   1, 1
    sound_play_43          0x70
    op61
    op60                   2, 1
    op28                   1, 2
    op28                   2, 2
    op28                   3, 2
    op28                   4, 1
    op28                   5, 1
    op28                   6, 1
    op28                   7, 1
L1D68:
    if_var_goto_21         L1DB0, 1, 2
    op63                   0x80, 0x68, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x60, 0x333
    op65
    wait_frames_11         1
L1DB0:
    if_var_goto_21         L1DFC, 1, 3
    op60                   3, 1
    sound_play_43          0x70
    op61
    op60                   0, 1
    op28                   1, 4
    op28                   2, 4
L1DFC:
    if_var_goto_21         L1E2C, 1, 4
    op63                   0x80, -96, 0x800
    op65
    op100
    branch2_2              L1E3C
L1E2C:
    wait_frames_11         0
    jump_1                 L1CA4
L1E3C:
    exit_0
L1E40:
    draw_68                1, 1, 0xE, 1
    op131                  1, 1, 0, -192
L1E68:
    op29                   2, 2
    if_var_goto_21         L1EA8, 2, 0
    op130                  1, 1, 0, 0, 0x800
    op28                   2, 1
L1EA8:
    if_var_goto_21         L1EB8, 2, 1
L1EB8:
    if_var_goto_21         L1EF8, 2, 2
    op130                  1, 1, 0, 8, 0x333
    op130                  1, 1, 0, 0, 0x333
L1EF8:
    if_var_goto_21         L1F08, 2, 3
L1F08:
    if_var_goto_21         L1F4C, 2, 4
    op130                  1, 1, 0, -64, 0x800
    draw_68                1, 1, -1, 0
    branch2_2              L1F5C
L1F4C:
    wait_frames_11         0
    jump_1                 L1E68
L1F5C:
    exit_0
L1F60:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0xA, 1, 1
L1F8C:
    op29                   3, 3
    if_var_goto_21         L1FA8, 3, 0
L1FA8:
    if_var_goto_21         L1FF0, 3, 1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
L1FF0:
    if_var_goto_21         L2050, 3, 2
    op60                   1, 0
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op28                   3, 4
L2050:
    if_var_goto_21         L20B0, 3, 3
    op60                   1, 0
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op28                   3, 4
L20B0:
    if_var_goto_21         L210C, 3, 4
    op60                   2, 1
    sound_play_43          0x71
    op61
    op63                   0x80, 0xF0, 0x3000
    wait_frames_11         0x1E
    op28                   4, 2
    op65
    op100
    branch2_2              L211C
L210C:
    wait_frames_11         0
    jump_1                 L1F8C
L211C:
    exit_0
L2120:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0x14, 1, 1
L214C:
    op29                   4, 4
    if_var_goto_21         L2168, 4, 0
L2168:
    if_var_goto_21         L21B0, 4, 1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
L21B0:
    if_var_goto_21         L2210, 4, 2
    op60                   1, 0
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op28                   4, 4
L2210:
    if_var_goto_21         L2270, 4, 3
    op60                   1, 0
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op28                   4, 4
L2270:
    if_var_goto_21         L22CC, 4, 4
    op60                   2, 1
    sound_play_43          0x71
    op61
    op63                   0x80, 0xF0, 0x3000
    wait_frames_11         0x1E
    op28                   5, 2
    op65
    op100
    branch2_2              L22DC
L22CC:
    wait_frames_11         0
    jump_1                 L214C
L22DC:
    exit_0
L22E0:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0x1E, 1, 1
L230C:
    op29                   5, 5
    if_var_goto_21         L2328, 5, 0
L2328:
    if_var_goto_21         L2370, 5, 1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
L2370:
    if_var_goto_21         L23D0, 5, 2
    op60                   1, 0
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op28                   5, 4
L23D0:
    if_var_goto_21         L2430, 5, 3
    op60                   1, 0
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op28                   5, 4
L2430:
    if_var_goto_21         L248C, 5, 4
    op60                   2, 1
    sound_play_43          0x71
    op61
    op63                   0x80, 0xF0, 0x3000
    wait_frames_11         0x1E
    op28                   6, 2
    op65
    op100
    branch2_2              L249C
L248C:
    wait_frames_11         0
    jump_1                 L230C
L249C:
    exit_0
L24A0:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0x1E, 1, 1
L24CC:
    op29                   6, 6
    if_var_goto_21         L24E8, 6, 0
L24E8:
    if_var_goto_21         L2530, 6, 1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
L2530:
    if_var_goto_21         L2590, 6, 2
    op60                   1, 0
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op28                   6, 4
L2590:
    if_var_goto_21         L25F0, 6, 3
    op60                   1, 0
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op28                   6, 4
L25F0:
    if_var_goto_21         L264C, 6, 4
    op60                   2, 1
    sound_play_43          0x71
    op61
    op63                   0x80, 0xF0, 0x3000
    wait_frames_11         0x1E
    op28                   7, 2
    op65
    op100
    branch2_2              L265C
L264C:
    wait_frames_11         0
    jump_1                 L24CC
L265C:
    exit_0
L2660:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0x1E, 1, 1
L268C:
    op29                   7, 7
    if_var_goto_21         L26A8, 7, 0
L26A8:
    if_var_goto_21         L26F0, 7, 1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
L26F0:
    if_var_goto_21         L2750, 7, 2
    op60                   1, 0
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op28                   7, 4
L2750:
    if_var_goto_21         L27B0, 7, 3
    op60                   1, 0
    op63                   0x80, 0x8C, 0x333
    op65
    wait_frames_11         1
    op63                   0x80, 0x94, 0x333
    op65
    wait_frames_11         1
    op28                   7, 4
L27B0:
    if_var_goto_21         L27F8, 7, 4
    op60                   2, 1
    sound_play_43          0x71
    op61
    op63                   0x80, 0xF0, 0x3000
    op65
    op100
    branch2_2              L2808
L27F8:
    wait_frames_11         0
    jump_1                 L268C
L2808:
    exit_0
L280C:
    obj_create_59          0, 0x9E0, 0, 0x150, 0x158, 0xE, 0, 0x28, 1, 0
    wait_frames_11         0x46
    exit_0
L2844:
    obj_create_59          0, 0x9E0, 0, 0x140, 0x150, 0xE, 0, 0x3C, 1, 0
    wait_frames_11         0x46
    exit_0
L287C:
    obj_create_59          0, 0x9E0, 0, 0x160, 0x160, 0xE, 0, 0x14, 1, 0
    wait_frames_11         0x46
    exit_0
L28B4:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x83, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         3, L8F0C, 0x16, 0x26C, 5, 1, 7, 2, 0, 0, 0
    flag_set_45            0x4B3
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_spawn_53         0x6B, 0, 9, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, 0, 0xA, 0x181, 7, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x82, 0x1000, 0
    actor_place_77         0xA, -1, 0x84, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x17A
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_set_frame_79     9, 0x28, -1, 0
    actor_set_frame_79     0xA, 0x29, -1, 0
    op80                   8, 0
    op80                   9, 0
    op80                   0xA, 0
    camera_set_72          0x70, 0x118, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 9, 0x182, 0x17B
    textbox_close_92
    textbox_open_90        0, 9, 0
    say_93                 0xA, 0x181, 0x17C
    textbox_close_92
    camera_set_72          0x60, 0x40, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    say_93                 9, 0x182, 0x17D
    textbox_close_92
    textbox_open_90        0, 0, 0
    say_93                 0xA, 0x181, 0x17E
    textbox_close_92
    textbox_open_90        0, 9, 0
    say_93                 9, 0x182, 0x17F
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    op41                   -1
    actor_spawn_53         0x72, 0, 0xB, 0x189, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x88, 0, 0xC, 0x189, 3, 0, 7, 2, 0, 0, 0
    op41                   0x33
    camera_look_at_74      0xB, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0xB, 0
    actor_place_77         0xB, -1, 0x71, 0x2000, 0
    actor_place_77         0xC, -1, 0x89, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xB, -1, 0x70, 0x2000, 0
    actor_place_77         0xC, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xB, -1, 0x7F, 0x2000, 0
    actor_place_77         0xC, -1, 0x8B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_pose_114     0xC, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x180
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         8, -1, 0x86, 0x2000, 0
    actor_place_77         9, -1, 0x85, 0x2000, 0
    actor_place_77         0xA, -1, 0x87, 0x2000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    camera_set_72          0x120, 0xC2, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x181
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x182
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x183
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x184
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x185
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x186
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   0xB, 0, 0
    op81                   0xC, 0, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    op82                   0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x187
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x188
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_set_frame_79     0xB, 0x2C, -1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x189
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x18A
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_place_77         8, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_frame_79     8, 0x32, -1, 0
    wait_frames_11         0x3C
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0xB, -1, 0xC, -1
    op103                  0x27
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    flag_goto_47           L33E4, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4B3
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L33E4:
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4B4
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x18B
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x18C
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x18D
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x18E
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    spawn_slot_22          0, L3C44
    spawn_slot_22          1, L3C7C
    sound_play_43          0x75
    op75                   0xB, 0, -32, -32, 0, 0
    op75                   0xC, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    wait_frames_11         0x1E
    actor_spawn_53         0x7F, 0, 0xD, 0x18A, 3, 0, 0xC, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_spawn_53         0x8B, 0, 0xE, 0x18A, 3, 0, 0xC, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 3, 0
    sound_wait_44          0x75
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x18F
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op26                   0
    op26                   1
    actor_set_frame_79     0xD, 0x28, -1, 0
    actor_set_frame_79     0xE, 0x28, -1, 0
    wait_frames_11         0x3C
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0xD, -1, 0xE, -1
    op103                  0x27
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    draw_68                1, 0, 0x10, 0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_pose_114     0xE, 3, 3, 0
    flag_goto_47           L3804, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x4B3
    flag_clear_46          0x4B4
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L3804:
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4B5
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x190
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x191
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x18A, 0x192
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x18A, 0x193
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    spawn_slot_22          2, L3CB4
    spawn_slot_22          3, L3CEC
    sound_play_43          0x65
    op75                   0xD, 0, -32, -32, 0, 0
    op75                   0xE, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xD, 0
    wait_actor_idle_78     0xE, 0
    sound_wait_44          0x65
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x194
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x195
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x196
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x69, 0x1000, 0
    actor_place_77         0xA, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    op83                   9, 0
    op83                   0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    op83                   0x16, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x17, 0x69, 0
    ret_7
L3C44:
    obj_create_59          0, 0x9E4, 0, 0x190, 0x128, 0xF, 0, 0x5A, 2, 0
    wait_frames_11         0xB4
    exit_0
L3C7C:
    obj_create_59          0, 0x9E4, 0, 0x180, 0x130, 0xF, 0, 0x50, 2, 0
    wait_frames_11         0xB4
    exit_0
L3CB4:
    obj_create_59          0, 0x9E1, 0, 0x190, 0x128, 0xE, 0, 0x5A, 2, 0
    wait_frames_11         0x5A
    exit_0
L3CEC:
    obj_create_59          0, 0x9E1, 0, 0x180, 0x130, 0xE, 0, 0x50, 2, 0
    wait_frames_11         0x5A
    exit_0
L3D24:
    flag_goto_47           L3D50, 0xB9C, 1
    flag_goto_47           L3D50, 0xB9D, 0
    set_handler_55         L3E48
    run_handler_56
L3D50:
    flag_goto_47           L3D6C, 0xB9D, 1
    set_handler_55         L4094
    run_handler_56
L3D6C:
    flag_goto_47           L3D98, 0xBA3, 1
    flag_goto_47           L3D98, 0xBA4, 0
    set_handler_55         L40F4
    run_handler_56
L3D98:
    flag_goto_47           L3DB4, 0xBA4, 1
    set_handler_55         L4340
    run_handler_56
L3DB4:
    flag_goto_47           L3DE0, 0xBAA, 1
    flag_goto_47           L3DE0, 0xBAB, 0
    set_handler_55         L43A0
    run_handler_56
L3DE0:
    flag_goto_47           L3DFC, 0xBAB, 1
    set_handler_55         L45EC
    run_handler_56
L3DFC:
    flag_goto_47           L3E28, 0xBB1, 1
    flag_goto_47           L3E28, 0xBB2, 0
    set_handler_55         L464C
    run_handler_56
L3E28:
    flag_goto_47           L3E44, 0xBB2, 1
    set_handler_55         L4898
    run_handler_56
L3E44:
    exit_0
L3E48:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB1D
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L3ED8, 0x4EA, 0
    op101                  0x180, -1, -1, 0x184, -1
L3ED8:
    flag_goto_47           L3F10, 0x4EA, 1
    flag_goto_47           L3F10, 0x517, 0
    op101                  0x181, -1, -1, 0x185, -1
L3F10:
    flag_goto_47           L3F48, 0x517, 1
    flag_goto_47           L3F48, 0x52A, 0
    op101                  0x182, -1, -1, 0x186, -1
L3F48:
    flag_goto_47           L3F70, 0x52A, 1
    op101                  0x183, -1, -1, 0x187, -1
L3F70:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L4008, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L3FE0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L3FE0:
    flag_goto_47           L4008, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L4008:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB1E
    textbox_close_92
    flag_set_45            0xB9D
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L4094:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB1F
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L40F4:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB29
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L4184, 0x4EA, 0
    op101                  -1, 0x18C, 0x188, 0x190, -1
L4184:
    flag_goto_47           L41BC, 0x4EA, 1
    flag_goto_47           L41BC, 0x517, 0
    op101                  -1, 0x18D, 0x189, 0x191, -1
L41BC:
    flag_goto_47           L41F4, 0x517, 1
    flag_goto_47           L41F4, 0x52A, 0
    op101                  -1, 0x18E, 0x18A, 0x192, -1
L41F4:
    flag_goto_47           L421C, 0x52A, 1
    op101                  -1, 0x18F, 0x18B, 0x193, -1
L421C:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L42B4, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L428C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L428C:
    flag_goto_47           L42B4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L42B4:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB2A
    textbox_close_92
    flag_set_45            0xBA4
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L4340:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB2B
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L43A0:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB35
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L4430, 0x4EA, 0
    op101                  0x198, -1, 0x194, -1, 0x19C
L4430:
    flag_goto_47           L4468, 0x4EA, 1
    flag_goto_47           L4468, 0x517, 0
    op101                  0x199, -1, 0x195, -1, 0x19D
L4468:
    flag_goto_47           L44A0, 0x517, 1
    flag_goto_47           L44A0, 0x52A, 0
    op101                  0x19A, -1, 0x196, -1, 0x19E
L44A0:
    flag_goto_47           L44C8, 0x52A, 1
    op101                  0x19B, -1, 0x197, -1, 0x19F
L44C8:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L4560, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L4538, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L4538:
    flag_goto_47           L4560, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L4560:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB36
    textbox_close_92
    flag_set_45            0xBAB
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L45EC:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB37
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L464C:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB41
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L46DC, 0x4EA, 0
    op101                  -1, 0x1A4, 0x1A0, -1, 0x1A8
L46DC:
    flag_goto_47           L4714, 0x4EA, 1
    flag_goto_47           L4714, 0x517, 0
    op101                  -1, 0x1A5, 0x1A1, -1, 0x1A9
L4714:
    flag_goto_47           L474C, 0x517, 1
    flag_goto_47           L474C, 0x52A, 0
    op101                  -1, 0x1A6, 0x1A2, -1, 0x1AA
L474C:
    flag_goto_47           L4774, 0x52A, 1
    op101                  -1, 0x1A7, 0x1A3, -1, 0x1AB
L4774:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L480C, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L47E4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L47E4:
    flag_goto_47           L480C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L480C:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB42
    textbox_close_92
    flag_set_45            0xBB2
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L4898:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB43
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L48F8:
    flag_goto_47           L4924, 0xB9C, 1
    flag_goto_47           L4924, 0xB9D, 0
    set_handler_55         L4A1C
    run_handler_56
L4924:
    flag_goto_47           L4940, 0xB9D, 1
    set_handler_55         L4C68
    run_handler_56
L4940:
    flag_goto_47           L496C, 0xBA3, 1
    flag_goto_47           L496C, 0xBA4, 0
    set_handler_55         L4CC8
    run_handler_56
L496C:
    flag_goto_47           L4988, 0xBA4, 1
    set_handler_55         L4F14
    run_handler_56
L4988:
    flag_goto_47           L49B4, 0xBAA, 1
    flag_goto_47           L49B4, 0xBAB, 0
    set_handler_55         L4F74
    run_handler_56
L49B4:
    flag_goto_47           L49D0, 0xBAB, 1
    set_handler_55         L51C0
    run_handler_56
L49D0:
    flag_goto_47           L49FC, 0xBB1, 1
    flag_goto_47           L49FC, 0xBB2, 0
    set_handler_55         L5220
    run_handler_56
L49FC:
    flag_goto_47           L4A18, 0xBB2, 1
    set_handler_55         L546C
    run_handler_56
L4A18:
    exit_0
L4A1C:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB20
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L4AAC, 0x4EA, 0
    op101                  0x180, -1, -1, 0x184, -1
L4AAC:
    flag_goto_47           L4AE4, 0x4EA, 1
    flag_goto_47           L4AE4, 0x517, 0
    op101                  0x181, -1, -1, 0x185, -1
L4AE4:
    flag_goto_47           L4B1C, 0x517, 1
    flag_goto_47           L4B1C, 0x52A, 0
    op101                  0x182, -1, -1, 0x186, -1
L4B1C:
    flag_goto_47           L4B44, 0x52A, 1
    op101                  0x183, -1, -1, 0x187, -1
L4B44:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L4BDC, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L4BB4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L4BB4:
    flag_goto_47           L4BDC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L4BDC:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB21
    textbox_close_92
    flag_set_45            0xB9D
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L4C68:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB22
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L4CC8:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB2C
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L4D58, 0x4EA, 0
    op101                  -1, 0x18C, 0x188, 0x190, -1
L4D58:
    flag_goto_47           L4D90, 0x4EA, 1
    flag_goto_47           L4D90, 0x517, 0
    op101                  -1, 0x18D, 0x189, 0x191, -1
L4D90:
    flag_goto_47           L4DC8, 0x517, 1
    flag_goto_47           L4DC8, 0x52A, 0
    op101                  -1, 0x18E, 0x18A, 0x192, -1
L4DC8:
    flag_goto_47           L4DF0, 0x52A, 1
    op101                  -1, 0x18F, 0x18B, 0x193, -1
L4DF0:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L4E88, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L4E60, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L4E60:
    flag_goto_47           L4E88, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L4E88:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB2D
    textbox_close_92
    flag_set_45            0xBA4
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L4F14:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB2E
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L4F74:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB38
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L5004, 0x4EA, 0
    op101                  0x198, -1, 0x194, -1, 0x19C
L5004:
    flag_goto_47           L503C, 0x4EA, 1
    flag_goto_47           L503C, 0x517, 0
    op101                  0x199, -1, 0x195, -1, 0x19D
L503C:
    flag_goto_47           L5074, 0x517, 1
    flag_goto_47           L5074, 0x52A, 0
    op101                  0x19A, -1, 0x196, -1, 0x19E
L5074:
    flag_goto_47           L509C, 0x52A, 1
    op101                  0x19B, -1, 0x197, -1, 0x19F
L509C:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L5134, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L510C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L510C:
    flag_goto_47           L5134, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L5134:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB39
    textbox_close_92
    flag_set_45            0xBAB
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L51C0:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB3A
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L5220:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB44
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA
    op97
    op105
    flag_goto_47           L52B0, 0x4EA, 0
    op101                  -1, 0x1A4, 0x1A0, -1, 0x1A8
L52B0:
    flag_goto_47           L52E8, 0x4EA, 1
    flag_goto_47           L52E8, 0x517, 0
    op101                  -1, 0x1A5, 0x1A1, -1, 0x1A9
L52E8:
    flag_goto_47           L5320, 0x517, 1
    flag_goto_47           L5320, 0x52A, 0
    op101                  -1, 0x1A6, 0x1A2, -1, 0x1AA
L5320:
    flag_goto_47           L5348, 0x52A, 1
    op101                  -1, 0x1A7, 0x1A3, -1, 0x1AB
L5348:
    op103                  0x26
    op104                  0x13
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L53E0, 0x65, 1
    flag_set_45            0x68
    flag_goto_47           L53B8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L53B8:
    flag_goto_47           L53E0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L53E0:
    op98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    op153                  0, 0
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB45
    textbox_close_92
    flag_set_45            0xBB2
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L546C:
    op58
    op106                  0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB46
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L54CC:
    flag_goto_47           L54E8, 0xB7A, 0
    set_handler_55         L559C
    run_handler_56
L54E8:
    flag_goto_47           L5514, 0x44F, 1
    flag_goto_47           L5514, 0xB7A, 1
    set_handler_55         L5604
    run_handler_56
L5514:
    flag_goto_47           L5540, 0x450, 1
    flag_goto_47           L5540, 0xB7A, 1
    set_handler_55         L5664
    run_handler_56
L5540:
    flag_goto_47           L556C, 0x451, 1
    flag_goto_47           L556C, 0xB7A, 1
    set_handler_55         L56C4
    run_handler_56
L556C:
    flag_goto_47           L5598, 0x452, 1
    flag_goto_47           L5598, 0xB7A, 1
    set_handler_55         L5724
    run_handler_56
L5598:
    exit_0
L559C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B4, 0xBF1
    textbox_close_92
    flag_set_45            0xB7A
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5604:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B4, 0xBF2
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5664:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B4, 0xC0B
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L56C4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B4, 0xC81
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5724:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B4, 0xE7F
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5784:
    flag_goto_47           L57A0, 0xB7E, 0
    set_handler_55         L5828
    run_handler_56
L57A0:
    flag_goto_47           L57CC, 0x450, 1
    flag_goto_47           L57CC, 0xB7E, 1
    set_handler_55         L5890
    run_handler_56
L57CC:
    flag_goto_47           L57F8, 0x451, 1
    flag_goto_47           L57F8, 0xB7E, 1
    set_handler_55         L58F0
    run_handler_56
L57F8:
    flag_goto_47           L5824, 0x452, 1
    flag_goto_47           L5824, 0xB7E, 1
    set_handler_55         L5950
    run_handler_56
L5824:
    exit_0
L5828:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1CB, 0xC0C
    textbox_close_92
    flag_set_45            0xB7E
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L5890:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1CB, 0xC0D
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L58F0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1CB, 0xC82
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L5950:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1CB, 0xE80
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L59B0:
    flag_goto_47           L59CC, 0xB83, 0
    set_handler_55         L5A28
    run_handler_56
L59CC:
    flag_goto_47           L59F8, 0x451, 1
    flag_goto_47           L59F8, 0xB83, 1
    set_handler_55         L5A90
    run_handler_56
L59F8:
    flag_goto_47           L5A24, 0x452, 1
    flag_goto_47           L5A24, 0xB83, 1
    set_handler_55         L5AF0
    run_handler_56
L5A24:
    exit_0
L5A28:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1D8, 0xC83
    textbox_close_92
    flag_set_45            0xB83
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L5A90:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1D8, 0xC84
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L5AF0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1D8, 0xE81
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L5B50:
    flag_goto_47           L5B6C, 0xB84, 0
    set_handler_55         L5BC8
    run_handler_56
L5B6C:
    flag_goto_47           L5B98, 0x451, 1
    flag_goto_47           L5B98, 0xB84, 1
    set_handler_55         L5C30
    run_handler_56
L5B98:
    flag_goto_47           L5BC4, 0x452, 1
    flag_goto_47           L5BC4, 0xB84, 1
    set_handler_55         L5C90
    run_handler_56
L5BC4:
    exit_0
L5BC8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1F5, 0xC85
    textbox_close_92
    flag_set_45            0xB84
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5C30:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1F5, 0xC86
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5C90:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1F5, 0xE82
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L5CF0:
    set_handler_55         L5CFC
    exit_0
L5CFC:
    call_6                 L5FF0
    obj_destroy_51         0
    warp_70                0x15, 1, 0
L5D1C:
    set_handler_55         L5D28
    exit_0
L5D28:
    call_6                 L5FF0
    obj_destroy_51         0
    warp_70                0xB, 0, 0
L5D48:
    set_handler_55         L5D54
    exit_0
L5D54:
    call_6                 L5FF0
    obj_destroy_51         0
    warp_70                0x1B, 0, 0
L5D74:
    set_handler_55         L5D80
    exit_0
L5D80:
    call_6                 L5FF0
    obj_destroy_51         0
    warp_70                0x1F, 0, 0
L5DA0:
    op158
    op153                  0, 0
    op176
    op57
L5DB8:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L5E58, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L5E38, 0, 0
    op175                  1
    branch5_5              L5E40
L5E38:
    op175                  0
L5E40:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L5E58:
    wait_frames_11         0
    jump_1                 L5DB8
L5E68:
    set_handler_55         L5E74
    exit_0
L5E74:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L5EB8, 0x77, 1
    goto_10                L5EC8
L5EB8:
    op57
    set_handler_55         0
    ret_7
L5EC8:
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
    spawn_slot_22          0, L8EBC
    wait_frames_11         0x5A
    op26                   0
    call_6                 L5FF0
    flag_goto_47           L5FC8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L5FC8:
    flag_goto_47           L5FF0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L5FF0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L600C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L6040:
    set_handler_55         L604C
    exit_0
L604C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L65DC, 0x65, 1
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
    flag_goto_47           L6514, 0x577, 1
    flag_goto_47           L6514, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L6514:
    flag_goto_47           L65B4, 0x453, 0
    flag_goto_47           L654C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L654C:
    flag_goto_47           L6574, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L6574:
    flag_goto_47           L659C, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L659C:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L65B4:
    flag_goto_47           L65DC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L65DC:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L6600:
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
    if_var_goto_21         L66EC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L66EC:
    if_var_goto_21         L6728, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L6728:
    if_var_goto_21         L6820, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L7844
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L734C
L6820:
    set_handler_55         0
    ret_7
L682C:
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
    if_var_goto_21         L6918, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L6918:
    if_var_goto_21         L6AE8, 0x5000, -1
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
    spawn_slot_22          0, L7884
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L6AB8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L6A90, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6A90:
    flag_goto_47           L6AB8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L6AB8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L734C
L6AE8:
    set_handler_55         0
    ret_7
L6AF4:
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
    if_var_goto_21         L6BE0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L6BE0:
    if_var_goto_21         L6DB0, 0x5000, -1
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
    spawn_slot_22          0, L78C4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L6D80, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L6D58, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6D58:
    flag_goto_47           L6D80, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L6D80:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L734C
L6DB0:
    set_handler_55         0
    ret_7
L6DBC:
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
    if_var_goto_21         L6EA8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L6EA8:
    if_var_goto_21         L7078, 0x5000, -1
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
    spawn_slot_22          0, L7904
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L7048, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L7020, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L7020:
    flag_goto_47           L7048, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L7048:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L734C
L7078:
    set_handler_55         0
    ret_7
L7084:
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
    if_var_goto_21         L7170, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L7170:
    if_var_goto_21         L7340, 0x5000, -1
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
    spawn_slot_22          0, L7904
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L7310, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L72E8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L72E8:
    flag_goto_47           L7310, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L7310:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L734C
L7340:
    set_handler_55         0
    ret_7
L734C:
    op19                   1, 0
    op97
    if_var_goto_21         L7384, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L7384:
    if_var_goto_21         L73AC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L73AC:
    op153                  0, 0
    if_var_goto_21         L73F8, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L73F8:
    if_var_goto_21         L7458, 1, 0
    flag_goto_47           L7430, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L7430:
    flag_goto_47           L7458, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L7458:
    if_var_goto_21         L7480, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L7480:
    if_var_goto_21         L74A8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L74A8:
    if_var_goto_21         L74D0, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L74D0:
    if_var_goto_21         L74F8, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L74F8:
    if_var_goto_21         L7520, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L7520:
    if_var_goto_21         L7548, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L7548:
    if_var_goto_21         L7570, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L7570:
    if_var_goto_21         L7598, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L7598:
    if_var_goto_21         L75C0, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L75C0:
    if_var_goto_21         L75E8, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L75E8:
    if_var_goto_21         L7610, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L7610:
    if_var_goto_21         L7638, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L7638:
    if_var_goto_21         L7660, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L7660:
    if_var_goto_21         L7688, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L7688:
    if_var_goto_21         L76B0, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L76B0:
    if_var_goto_21         L76D8, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L76D8:
    if_var_goto_21         L7700, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L7700:
    if_var_goto_21         L7728, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L7728:
    if_var_goto_21         L7750, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L7750:
    if_var_goto_21         L7778, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L7778:
    if_var_goto_21         L77A0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L77A0:
    if_var_goto_21         L77C8, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L77C8:
    if_var_goto_21         L77F0, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L77F0:
    if_var_goto_21         L7818, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L7818:
    if_var_goto_21         L7840, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L7840:
    ret_7
L7844:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L7884:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L78C4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L7904:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L7944:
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
L7A1C:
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
L7AF4:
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
L7BCC:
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
L7CA4:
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
L7D7C:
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
L7E54:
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
L7F2C:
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
L8004:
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
L80DC:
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
L81B4:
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
L828C:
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
L8364:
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
L84F8:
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
L868C:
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
    spawn_slot_22          0, L8788
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L8788:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L87C4:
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
    spawn_slot_22          0, L88C0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L88C0:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L88FC:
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
    spawn_slot_22          0, L8B64
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L8B64:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L8BA0:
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
    spawn_slot_22          0, L8E08
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L8E08:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L8E44:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L8E80:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L8EBC:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L8F0C:
    exit_0
.data
; data tables
    .word 0x1B00193, 0x1920098, 0x1A00180, 0x700191, 0x1900138, 0x1000280, 0x180008B, 0x890130
    .word 0xC000E0, 0x120008A, 0x880100, 0xA800B0, 0x1C00087, 0x860130, 0x13801B0, 0x1A00085
    .word 0x840140, 0x1500200, 0x2900083, 0x8201A8, 0x16001E0, 0x1A00081, 0x8000B0, 0x1280090
    .word 0xF00075, 0x7A0188, 0x1600160, 0x1400079, 0x780150, 0x1580150, 0x190007F, 0x7C0128
    .word 0x1480170, 0x180007D, 0x7E0140, 0x1380190, 0xD00073, 0x770198, 0x1900100, 0xE00076
    .word 0x740180, 0x19000E0, 0x200006F, 0x6E0100, 0x1100220, 0x1E0006D, 0x6C00F0, 0x11001E0
    .word 0xC00072, 0x7100A0, 0xB800F0, 0x1300070, 0x6B00F8, 0x15801F0, 0x150006A, 0x680108
    .word 0x1080210, 0x1F00067, 0x6500F8, 0xE00200, 0x2400066, 0x640100, 0xF00220, 0x1A00069
    .word 0x130, 0xB000E0, 0x2800001, 0x200C0, 0x1A00280, 0xB00003, 0xFFFF01A8, 0x8F0000
    .word 0xCE00A8, 0xEF0088, 0xAF0098, 0x100B8, 0xA802CF, 0xB802B0, 0xA8028F, 0x9802AF
    .word 0x2D00002, 0x2B101B8, 0x29001C8, 0x2B001B8, 0x301A8, 0x1B800B0, 0x1C80091, 0x1B80070
    .word 0x1A80090
    .byte 0xFF, 0xFF
