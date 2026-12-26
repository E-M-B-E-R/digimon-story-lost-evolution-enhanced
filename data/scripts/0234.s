; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x8818, 0x88AA, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xEE, 0, 0
    op41                   0x10
    op69                   L5770
    flag_goto_47           L0088, 0x452, 1
    flag_goto_47           L0088, 0x535, 1
    flag_goto_47           L0088, 0x536, 0
    call_6                 L01BC
L0088:
    flag_goto_47           L0178, 0x453, 1
    flag_goto_47           L00C0, 0x544, 1
    flag_goto_47           L00C0, 0x545, 0
    call_6                 L2F5C
L00C0:
    flag_goto_47           L00E8, 0x545, 1
    flag_goto_47           L00E8, 0x546, 0
    call_6                 L3FF4
L00E8:
    flag_goto_47           L0110, 0x546, 1
    flag_goto_47           L0110, 0x472, 0
    call_6                 L48E4
L0110:
    flag_goto_47           L0178, 0x472, 1
    flag_goto_47           L0138, 0x7B4, 0
    call_6                 L4E04
L0138:
    flag_goto_47           L0150, 0x7BA, 1
    call_6                 L4E04
L0150:
    flag_goto_47           L0178, 0x7B4, 1
    flag_goto_47           L0178, 0x7BA, 0
    call_6                 L52E0
L0178:
    stage_trigger_99       -1, L5948
    call_6                 L01B8
    call_6                 L01B4
    op54                   4, 0, 0
    call_6                 L5914
    goto_10                L56A8
L01B4:
    ret_7
L01B8:
    ret_7
L01BC:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xE, 0x18B, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, 0, 0xF, 0x249, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xF, 3, -1, 0
    op19                   0, 0
    op19                   1, 0
    op19                   2, 0
    op19                   3, 0
    spawn_slot_22          0, L2924
    flag_set_45            0x536
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2F, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0, 0x20, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x18B, 0x633
    textbox_close_92
    actor_set_pose_114     0xE, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x249, 0x634
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    actor_place_77         0xE, -1, 0x6D, 0x1000, 0
    actor_place_77         0xF, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    op83                   0xE, 0
    wait_actor_idle_78     0xF, 0
    op83                   0xF, 0
    spawn_slot_22          1, L29C4
    sound_play_43          0x82
    wait_frames_11         0x1E
    spawn_slot_22          2, L29FC
    wait_frames_11         0x1E
    spawn_slot_22          3, L2A34
    wait_frames_11         0x1E
    spawn_slot_22          4, L2A6C
    wait_frames_11         0x1E
    spawn_slot_22          5, L2AA4
    wait_frames_11         0xC8
    actor_set_pose_114     8, 1, 1, 0
    sound_wait_44          0x82
    op19                   0, 1
    wait_frames_11         0x5A
    op26                   0
    op26                   1
    op26                   2
    op26                   3
    op26                   4
    op26                   5
    actor_spawn_53         0x6F, 0, 0xD, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         0xD, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x189, 0x635
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_place_77         0xD, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 1, 5, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L2ADC
    op83                   0xD, 0
    op27                   0
    wait_frames_11         0xF
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0, 0x188, 0x636
    textbox_close_92
    wait_frames_11         0xF
    spawn_slot_22          0, L2B18
    actor_spawn_53         0x73, 0, 9, 0x188, 5, 0, 7, 2, 0, 0, 0
    op27                   0
    wait_frames_11         0xF
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         8, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x637
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x38, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x638
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 3, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    say_93                 0, 0x185, 0x639
    textbox_close_92
    camera_set_72          0, 0x40, 0x1800, 0
    wait_camera_73         0
    spawn_slot_22          0, L2ADC
    actor_spawn_53         0x64, 0, 0xA, 0x185, 7, 0, 7, 2, 0, 0, 0
    op27                   0
    actor_set_pose_114     8, 1, 5, 0
    actor_place_77         0xA, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 1, 0
    spawn_slot_22          0, L2ADC
    actor_spawn_53         0x64, 0, 0xB, 0x186, 7, 0, 7, 2, 0, 0, 0
    op27                   0
    actor_place_77         0xB, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 1, 0
    spawn_slot_22          0, L2ADC
    actor_spawn_53         0x64, 0, 0xC, 0x187, 7, 0, 7, 2, 0, 0, 0
    op27                   0
    actor_place_77         0xC, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 1, 0
    camera_set_72          0, 0x20, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x63A
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x63B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x89
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    draw_68                1, 0, -1, 0
    draw_68                1, 3, 0xB, 0
    draw_68                1, 2, 0xC, 0
    draw_68                1, 1, 0xD, 0
    op193                  0, 1, 4, 0x6A, 3, 1, 0x10000, 0
    op193                  1, 1, 4, 0x55, 5, 1, 0x18000, 0
    op193                  2, 1, 4, 0x6D, 3, 1, 0x10000, 0
    spawn_slot_22          0, L2B54
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    sound_wait_44          0x89
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x63C
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x63D
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x63E
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x63F
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   9, 3, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x640
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x641
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x642
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x643
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x644
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op19                   1, 1
    wait_frames_11         0x78
    spawn_slot_22          1, L2E8C
    spawn_slot_22          2, L2EC0
    spawn_slot_22          3, L2EF4
    sound_play_43          0x84
    wait_frames_11         0x5A
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op27                   1
    op27                   2
    op27                   3
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x645
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    op81                   8, 3, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x3A, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x646
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    op19                   1, 2
    sound_play_43          0x85
    wait_frames_11         0xB4
    spawn_slot_22          1, L2C4C
    op19                   2, 1
    wait_frames_11         0xF0
    sound_play_43          0x2795
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x647
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op19                   2, 2
    sound_play_43          0x83
    sound_wait_44          0x83
    wait_frames_11         0x2D
    spawn_slot_22          2, L2F28
    sound_play_43          0x84
    op83                   9, 0
    sound_wait_44          0x84
    op27                   2
    wait_frames_11         0xF
    op19                   2, 3
    sound_play_43          0x85
    wait_frames_11         0xB4
    sound_play_43          0x2795
    wait_frames_11         0x3C
    op19                   2, 5
    sound_play_43          0x86
    actor_spawn_53         0x73, 0, 9, 0x1CF, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    sound_wait_44          0x86
    op27                   1
    op27                   2
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1CF, 0x648
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    op194                  0
    op194                  1
    op194                  2
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x175, -1, -1, -1
    op103                  0x28
    op104                  0x17
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L1474, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x536
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L1474:
    draw_68                1, 3, 0xB, 0
    draw_68                1, 2, 0xC, 0
    draw_68                1, 1, 0xD, 0
    op193                  0, 1, 4, 0x6A, 3, 1, 0x10000, 0
    op193                  1, 1, 4, 0x55, 5, 1, 0x18000, 0
    op193                  2, 1, 4, 0x6D, 3, 1, 0x10000, 0
    actor_set_pose_114     8, 1, 1, 0
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x537
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1CF, 0x649
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    spawn_slot_22          0, L2DA8
    sound_play_43          0x87
    wait_frames_11         0x3C
    op83                   9, 0
    wait_frames_11         0x78
    op19                   3, 1
    wait_frames_11         0x3C
    op19                   3, 2
    sound_play_43          0x86
    actor_spawn_53         0x73, 0, 9, 0x1D0, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    sound_wait_44          0x86
    wait_frames_11         0xF
    op27                   0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1D0, 0x64A
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x64B
    textbox_close_92
    textbox_open_90        0, 2, 0
    say_93                 0, 0x186, 0x64C
    textbox_close_92
    textbox_open_90        0, 2, 0
    say_93                 0, 0x187, 0x64D
    textbox_close_92
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1D0, 0x64E
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x64F
    textbox_close_92
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x3A, -1, 0
    wait_frames_11         0xF
    op194                  0
    op194                  1
    op194                  2
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x176, -1, -1, -1
    op103                  0x28
    op104                  0x17
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    flag_goto_47           L18D0, 0x65, 1
    flag_set_45            0x68
    flag_clear_46          0x536
    flag_clear_46          0x537
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L18D0:
    draw_68                1, 0, 0x10, 0
    op19                   3, 0
    actor_set_pose_114     8, 1, 1, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x538
    flag_set_45            0x91F
    flag_set_45            0x920
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1D0, 0x650
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    spawn_slot_22          0, L2DA8
    sound_play_43          0x87
    wait_frames_11         0x3C
    op83                   9, 0
    wait_frames_11         0x78
    op19                   3, 1
    wait_frames_11         0x3C
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x651
    textbox_close_92
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x652
    textbox_close_92
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    sound_play_43          0x54
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x20, 0x8000, 0
    wait_camera_73         0
    sound_play_43          0x2764
    textbox_open_90        0, 2, 0
    say_93                 0, 0x186, 0x653
    textbox_close_92
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x187, 0x654
    textbox_close_92
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_frame_79     8, 0x38, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    op124                  4, 0x20000000
    say_93                 0, 0x185, 0x655
    textbox_close_92
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x656
    textbox_close_92
    textbox_open_90        0, 2, 0
    say_93                 0, 0x186, 0x657
    textbox_close_92
    textbox_open_90        0, 2, 0
    say_93                 0, 0x187, 0x658
    textbox_close_92
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    sound_play_43          0x54
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x20, 0x8000, 0
    wait_camera_73         0
    sound_play_43          0x2764
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x659
    textbox_close_92
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    camera_set_72          0, 0x40, 0x1800, 0
    wait_camera_73         0
    actor_place_77         8, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2ADC
    op83                   8, 0
    op27                   1
    camera_set_72          0, 0x20, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x65A
    textbox_close_92
    textbox_open_90        0, 7, 0
    say_93                 0, 0x186, 0x65B
    textbox_close_92
    textbox_open_90        0, 2, 0
    say_93                 0, 0x187, 0x65C
    textbox_close_92
    op19                   3, 3
    sound_play_43          0x88
    screen_fade_86         3, 0, 0x14
    wait_fade_87           0
    screen_fade_86         2, 0, 0x14
    wait_fade_87           0
    screen_fade_86         3, 0, 0x14
    wait_fade_87           0
    screen_fade_86         2, 0, 0x14
    wait_fade_87           0
    screen_fade_86         3, 0, 0x14
    wait_fade_87           0
    screen_fade_86         2, 0, 0x14
    wait_fade_87           0
    sound_wait_44          0x88
    op27                   0
    sound_play_43          0x54
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x20, 0x8000, 0
    wait_camera_73         0
    sound_play_43          0x2764
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xB4
    draw_68                1, 0, -1, 0
    op41                   -1
    obj_destroy_51         0
    warp_70                6, 0x64, 0
    ret_7
L2924:
    obj_create_128         0, 0x9F0, 0, 0x6E, 0xF, 0, 0, 0, 0
L294C:
    op29                   0, 0
    if_var_goto_21         L2968, 0, 0
L2968:
    if_var_goto_21         L29B0, 0, 1
    op60                   2, 1
    sound_play_43          0x61
    op61
    sound_wait_44          0x61
    op60                   1, 1
    op28                   0, 0
L29B0:
    wait_frames_11         0
    jump_1                 L294C
L29C0:
    exit_0
L29C4:
    obj_create_59          0, 0x9EF, 0, 0x38, 0x50, 0xE, 0, 0, 0, 0
    wait_frames_11         0x12C
    exit_0
L29FC:
    obj_create_59          0, 0x9EF, 0, 0x60, 0x44, 0xE, 0, 0, 0, 0
    wait_frames_11         0x12C
    exit_0
L2A34:
    obj_create_59          0, 0x9EF, 0, 0x90, 0x48, 0xE, 0, 0, 0, 0
    wait_frames_11         0x12C
    exit_0
L2A6C:
    obj_create_59          0, 0x9EF, 0, 0xB0, 0x5C, 0xE, 0, 0, 0, 0
    wait_frames_11         0x12C
    exit_0
L2AA4:
    obj_create_59          0, 0x9EF, 0, 0xD0, 0x60, 0xE, 0, 0, 0, 0
    wait_frames_11         0x12C
    exit_0
L2ADC:
    obj_create_128         0, 0x9D5, 0, 0x64, 0xD, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2B18:
    obj_create_128         0, 0x9D5, 0, 0x73, 0xD, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L2B54:
    obj_create_59          1, 0x9EC, 0, 0x80, 0x73, 0xC, 0, 0, 0, 1
L2B80:
    op29                   1, 1
    if_var_goto_21         L2B9C, 1, 0
L2B9C:
    if_var_goto_21         L2BE4, 1, 1
    op60                   1, 1
    sound_play_43          0x83
    op61
    sound_wait_44          0x83
    op60                   0, -1
    op28                   1, 0
L2BE4:
    if_var_goto_21         L2C0C, 1, 2
    op60                   2, -1
    op28                   1, 3
L2C0C:
    if_var_goto_21         L2C38, 1, 3
    op63                   0x80, 0x100, 0x800
    op65
    branch2_2              L2C48
L2C38:
    wait_frames_11         0
    jump_1                 L2B80
L2C48:
    exit_0
L2C4C:
    obj_create_59          0, 0x9EC, 2, 0x80, -32, 0xC, 0, 0x14, 2, 0
L2C78:
    op29                   2, 2
    if_var_goto_21         L2C94, 2, 0
L2C94:
    if_var_goto_21         L2CD0, 2, 1
    op63                   0x80, 0x44, 0x800
    op65
    op60                   0, -1
    op28                   2, 0
L2CD0:
    if_var_goto_21         L2D08, 2, 2
    op60                   1, 1
    op61
    op60                   0, -1
    op28                   2, 0
L2D08:
    if_var_goto_21         L2D30, 2, 3
    op60                   2, -1
    op28                   2, 4
L2D30:
    if_var_goto_21         L2D6C, 2, 4
    op63                   0x80, 0x7C, 0x800
    op65
    op60                   0, -1
    op28                   2, 0
L2D6C:
    if_var_goto_21         L2D94, 2, 5
    op60                   3, 1
    op61
    branch2_2              L2DA4
L2D94:
    wait_frames_11         0
    jump_1                 L2C78
L2DA4:
    exit_0
L2DA8:
    obj_create_59          0, 0x9ED, 1, 0x80, 0x7C, 0xC, 0, 0x14, 2, 0
    op61
    op60                   0, 0
L2DE4:
    op29                   3, 3
    if_var_goto_21         L2E00, 3, 0
L2E00:
    if_var_goto_21         L2E28, 3, 1
    op60                   0, 0
    op28                   3, 0
L2E28:
    if_var_goto_21         L2E50, 3, 2
    op60                   2, 1
    op61
    branch2_2              L2E88
L2E50:
    if_var_goto_21         L2E78, 3, 3
    op60                   3, 1
    op61
    branch2_2              L2E88
L2E78:
    wait_frames_11         0
    jump_1                 L2DE4
L2E88:
    exit_0
L2E8C:
    obj_create_128         0, 0x9EE, 0, 0x67, 0xB, 0, 0x50, 1, 0
    wait_frames_11         0xD2
    exit_0
L2EC0:
    obj_create_128         0, 0x9EE, 0, 0x68, 0xB, 0, 0x28, 1, 0
    wait_frames_11         0xD2
    exit_0
L2EF4:
    obj_create_128         0, 0x9EE, 0, 0x69, 0xB, 0, 0x3C, 1, 0
    wait_frames_11         0xD2
    exit_0
L2F28:
    obj_create_128         0, 0x9EE, 0, 0x73, 0xB, 0, 0, 0, 0
    wait_frames_11         0xD2
    exit_0
L2F5C:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 9, 0x188, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xA, 0x185, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 0xB, 0x186, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 0xC, 0x187, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xD, 0x199, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    actor_spawn_53         0x79, 0, 0xE, 0x23F, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, -1, 0
    op19                   0, 0
    spawn_slot_22          0, L2924
    flag_set_45            0x545
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_set_72          0, 0x20, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x6DD
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xB, 3, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6DE
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6DF
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x6E0
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6E1
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     9, 1, 4, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_frame_79     9, 0x28, -1, 0
    say_93                 9, 0x188, 0x6E2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xA, 2, 0
    op81                   0xB, 2, 0
    op81                   0xC, 2, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    actor_set_frame_79     0xA, 0x28, -1, 0
    wait_frames_11         0x2D
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x185, 0x6E3
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6E4
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0xF
    op81                   0xA, 3, 0
    op81                   0xB, 3, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x6E5
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    op81                   0xA, 1, 0
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6E6
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6E7
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     0xB, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x6E8
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6E9
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   0xA, 3, 0
    op81                   0xB, 3, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x23F, 0x6EA
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_place_77         0xD, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x199, 0x6EB
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xC, 1, 7, 0
    op81                   0xB, 4, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    sound_play_43          0x82
    op81                   0xC, 4, 0
    op81                   0xD, 4, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    op82                   0xD, 0
    op83                   0xD, 0
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 1, 0
    op81                   0xB, 2, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    spawn_slot_22          1, L29C4
    sound_play_43          0x82
    wait_frames_11         0x1E
    spawn_slot_22          2, L29FC
    wait_frames_11         0x1E
    spawn_slot_22          3, L2A34
    wait_frames_11         0x1E
    spawn_slot_22          4, L2A6C
    wait_frames_11         0x1E
    spawn_slot_22          5, L2AA4
    wait_frames_11         0xC8
    actor_spawn_53         0x6F, 0, 0xD, 0x199, 0x28, 2, 7, 2, 0, 0, 0
    op19                   0, 1
    wait_frames_11         0x5A
    op26                   0
    op26                   1
    op26                   2
    op26                   3
    op26                   4
    op26                   5
    actor_spawn_53         0x6F, 0, 0xD, 0x199, 0x28, 2, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_place_77         0xC, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    wait_frames_11         0xF
    op81                   0xE, 4, 0
    sound_play_43          0x6A
    op82                   0xE, 0
    wait_frames_11         0xF
    actor_place_77         0xE, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xE, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x23F, 0x6EC
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    op81                   0xE, 1, 0
    sound_play_43          0x6A
    op82                   0xE, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x23F, 0x6ED
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    op81                   9, 2, 0
    op81                   0xA, 2, 0
    op81                   0xB, 2, 0
    op81                   0xC, 2, 0
    sound_play_43          0x6A
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x6EE
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    op81                   0xA, 2, 0
    op81                   0xB, 2, 0
    op81                   0xC, 2, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x6EF
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2ADC
    op83                   8, 0
    op27                   1
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    op41                   -1
    obj_destroy_51         0
    warp_70                0xE6, 3, 0
    ret_7
L3FF4:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 9, 0x188, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xA, 0x185, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 0xB, 0x186, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, 0, 0xC, 0x187, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xD, 0x199, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    actor_spawn_53         0x79, 0, 0xE, 0x23F, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, -1, 0
    op19                   0, 0
    spawn_slot_22          0, L2924
    flag_set_45            0x546
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_set_72          0, 0x20, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x6F0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xB, 3, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6F1
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   0xC, 1, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    wait_frames_11         0x3C
    op81                   0xC, 4, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    actor_place_77         0xC, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x6F2
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_set_pose_114     0xA, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6F3
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x6F4
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    op81                   0xA, 6, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6F5
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6F6
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xB, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6F7
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6F8
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    op81                   0xB, 0, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6F9
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     0xB, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6FA
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2ADC
    op83                   8, 0
    op27                   1
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op26                   0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    op41                   -1
    obj_destroy_51         0
    warp_70                0xE6, 3, 0
    ret_7
L48E4:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 9, 0x188, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xA, 0x185, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 0xB, 0x186, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xC, 0x187, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xD, 0x199, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    actor_spawn_53         0x79, 0, 0xE, 0x23F, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, -1, 0
    op19                   0, 0
    spawn_slot_22          0, L2924
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_set_72          0, 0x20, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x6FB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xB, 3, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6FC
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xB, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6FD
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 1, 1, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2ADC
    op83                   8, 0
    op27                   1
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op26                   0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    op41                   -1
    obj_destroy_51         0
    warp_70                0xE6, 3, 0
    ret_7
L4E04:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 9, 0x185, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 0xA, 0x186, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xB, 0x187, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xC, 0x199, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, -1, 0
    actor_spawn_53         0x79, 0, 0xD, 0x23F, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    op19                   0, 0
    spawn_slot_22          0, L2924
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_set_72          0, 0x20, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     0xA, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x186, 0x6FE
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x6FF
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x187, 0x700
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2ADC
    op83                   8, 0
    op27                   1
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op26                   0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op41                   -1
    obj_destroy_51         0
    warp_70                0xE6, 3, 0
    ret_7
L52E0:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 9, 0x199, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_spawn_53         0x79, 0, 0xA, 0x23F, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xA, 3, -1, 0
    op19                   0, 0
    spawn_slot_22          0, L2924
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_set_72          0, 0x20, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x199, 0x701
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23F, 0x702
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2ADC
    op83                   8, 0
    op27                   1
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op26                   0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    op83                   9, 0
    op83                   0xA, 0
    op41                   -1
    obj_destroy_51         0
    warp_70                0xE6, 3, 0
    ret_7
L56A8:
    op158
    op153                  0, 0
    op176
    op57
L56C0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L5760, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L5740, 0, 0
    op175                  1
    branch5_5              L5748
L5740:
    op175                  0
L5748:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L5760:
    wait_frames_11         0
    jump_1                 L56C0
L5770:
    set_handler_55         L577C
    exit_0
L577C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L57C0, 0x77, 1
    goto_10                L57D0
L57C0:
    op57
    set_handler_55         0
    ret_7
L57D0:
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
    spawn_slot_22          0, L87C4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L58F8
    flag_goto_47           L58D0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L58D0:
    flag_goto_47           L58F8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L58F8:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L5914:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L5948:
    set_handler_55         L5954
    exit_0
L5954:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L5EE4, 0x65, 1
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
    flag_goto_47           L5E1C, 0x577, 1
    flag_goto_47           L5E1C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L5E1C:
    flag_goto_47           L5EBC, 0x453, 0
    flag_goto_47           L5E54, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L5E54:
    flag_goto_47           L5E7C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L5E7C:
    flag_goto_47           L5EA4, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L5EA4:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L5EBC:
    flag_goto_47           L5EE4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L5EE4:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L5F08:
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
    if_var_goto_21         L5FF4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5FF4:
    if_var_goto_21         L6030, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L6030:
    if_var_goto_21         L6128, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L714C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L6C54
L6128:
    set_handler_55         0
    ret_7
L6134:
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
    if_var_goto_21         L6220, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L6220:
    if_var_goto_21         L63F0, 0x5000, -1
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
    spawn_slot_22          0, L718C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L63C0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L6398, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6398:
    flag_goto_47           L63C0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L63C0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L6C54
L63F0:
    set_handler_55         0
    ret_7
L63FC:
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
    if_var_goto_21         L64E8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L64E8:
    if_var_goto_21         L66B8, 0x5000, -1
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
    spawn_slot_22          0, L71CC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L6688, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L6660, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6660:
    flag_goto_47           L6688, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L6688:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L6C54
L66B8:
    set_handler_55         0
    ret_7
L66C4:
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
    if_var_goto_21         L67B0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L67B0:
    if_var_goto_21         L6980, 0x5000, -1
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
    spawn_slot_22          0, L720C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L6950, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L6928, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6928:
    flag_goto_47           L6950, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L6950:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L6C54
L6980:
    set_handler_55         0
    ret_7
L698C:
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
    if_var_goto_21         L6A78, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L6A78:
    if_var_goto_21         L6C48, 0x5000, -1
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
    spawn_slot_22          0, L720C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L6C18, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L6BF0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6BF0:
    flag_goto_47           L6C18, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L6C18:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L6C54
L6C48:
    set_handler_55         0
    ret_7
L6C54:
    op19                   1, 0
    op97
    if_var_goto_21         L6C8C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L6C8C:
    if_var_goto_21         L6CB4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L6CB4:
    op153                  0, 0
    if_var_goto_21         L6D00, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L6D00:
    if_var_goto_21         L6D60, 1, 0
    flag_goto_47           L6D38, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6D38:
    flag_goto_47           L6D60, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L6D60:
    if_var_goto_21         L6D88, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L6D88:
    if_var_goto_21         L6DB0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L6DB0:
    if_var_goto_21         L6DD8, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L6DD8:
    if_var_goto_21         L6E00, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L6E00:
    if_var_goto_21         L6E28, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L6E28:
    if_var_goto_21         L6E50, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L6E50:
    if_var_goto_21         L6E78, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L6E78:
    if_var_goto_21         L6EA0, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L6EA0:
    if_var_goto_21         L6EC8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L6EC8:
    if_var_goto_21         L6EF0, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L6EF0:
    if_var_goto_21         L6F18, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L6F18:
    if_var_goto_21         L6F40, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L6F40:
    if_var_goto_21         L6F68, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L6F68:
    if_var_goto_21         L6F90, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L6F90:
    if_var_goto_21         L6FB8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L6FB8:
    if_var_goto_21         L6FE0, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L6FE0:
    if_var_goto_21         L7008, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L7008:
    if_var_goto_21         L7030, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L7030:
    if_var_goto_21         L7058, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L7058:
    if_var_goto_21         L7080, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L7080:
    if_var_goto_21         L70A8, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L70A8:
    if_var_goto_21         L70D0, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L70D0:
    if_var_goto_21         L70F8, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L70F8:
    if_var_goto_21         L7120, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L7120:
    if_var_goto_21         L7148, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L7148:
    ret_7
L714C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L718C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L71CC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L720C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L724C:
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
L7324:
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
L73FC:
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
L74D4:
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
L75AC:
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
L7684:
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
L775C:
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
L7834:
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
L790C:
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
L79E4:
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
L7ABC:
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
L7B94:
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
L7C6C:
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
L7E00:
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
L7F94:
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
    spawn_slot_22          0, L8090
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L8090:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L80CC:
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
    spawn_slot_22          0, L81C8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L81C8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L8204:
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
    spawn_slot_22          0, L846C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L846C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L84A8:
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
    spawn_slot_22          0, L8710
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L8710:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L874C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L8788:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L87C4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L8814:
    exit_0
.data
; data tables
    .word 0x60007A, 0x7900D0, 0xB800B0, 0x300078, 0x7700B8, 0x900070, 0x900076, 0x750090
    .word 0x480080, 0x800074, 0x7300B0, 0x900080, 0x800072, 0x710000, 0xD80070, 0xC00070
    .word 0x6F00B0, 0xA400D8, 0xD8006E, 0x6D0098, 0x940028, 0x18006C, 0x6B009C, 0xA40008
    .word 0x20006A, 0x6900B0, 0xBC0038, 0x480068, 0x6700C4, 0xB80050, 0x600066, 0x6500B0
    .word 0xC00040, 0x780064, 0xDC, 0xDC0078, 0xFFFFFFFF
