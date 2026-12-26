; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0xBC4C, 0xBCCC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xCC, 0, 0
    op41                   0x13
    op69                   L8BA4
    flag_goto_47           L0068, 0x461, 0
    call_6                 L0188
L0068:
    flag_goto_47           L0090, 0x461, 1
    flag_goto_47           L0090, 0x462, 0
    call_6                 L0E3C
L0090:
    flag_goto_47           L00B8, 0x462, 1
    flag_goto_47           L00B8, 0x463, 0
    call_6                 L1AF0
L00B8:
    flag_goto_47           L00E0, 0x463, 1
    flag_goto_47           L00E0, 0x464, 0
    call_6                 L3200
L00E0:
    flag_goto_47           L0118, 0x464, 1
    flag_goto_47           L0118, 0x525, 1
    flag_goto_47           L0118, 0x465, 0
    call_6                 L5348
L0118:
    flag_goto_47           L0150, 0x451, 1
    flag_goto_47           L0150, 0x524, 1
    flag_goto_47           L0150, 0x525, 0
    call_6                 L743C
L0150:
    call_6                 L0184
    call_6                 L0180
    op54                   4, 0, 0
    call_6                 L8D48
    goto_10                L8ADC
L0180:
    ret_7
L0184:
    ret_7
L0188:
    op88                   3, 0x1F
    op58
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x232, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xA, 0x191, 3, 0, 7, 2, 0, 0, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x575
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x576
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x44
    sound_wait_44          0x44
    wait_frames_11         0xF
    flag_goto_47           L0404, 0x47B, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x191, 0x577
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L0404:
    flag_goto_47           L0460, 0x47B, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x191, 0x578
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L0460:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x579
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x57A
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43
    op80                   9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43
    sound_play_43          0x44
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x15D, 0x15C, -1, 0x15E
    op103                  0x29
    op104                  0xE
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    op98
    draw_68                1, 0, 0x10, 0
    flag_goto_47           L0A90, 0x64, 1
    flag_set_45            0x461
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x57B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    draw_68                0, 0, 0x57, 0xD
    op193                  0, 0, 4, 0xD6, 4, -1, 0x8000, 0
    op193                  1, 0, 4, 0xEB, 5, 1, 0x8000, 0
    sound_play_43          0x46
    actor_set_frame_79     8, 0, -1, 0
    sound_wait_44          0x46
    sound_play_43          0x45
    wait_frames_11         0x5A
    sound_play_43          0x2755
    op194                  0
    op194                  1
    draw_68                0, 0, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0x1E
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x191, 0x57C
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x57D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
L0A90:
    flag_goto_47           L0DD0, 0x65, 1
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x57E
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L0BFC, 0x47B, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x191, 0x57F
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L0BFC:
    flag_goto_47           L0C58, 0x47B, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x191, 0x580
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L0C58:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x581
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
    flag_set_45            0x47B
L0DD0:
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    op83                   0xA, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xC6, 2, 0
    ret_7
L0E3C:
    op88                   3, 0x1F
    op58
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x232, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xA, 0x190, 3, 0, 7, 2, 0, 0, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x582
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x583
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x44
    sound_wait_44          0x44
    wait_frames_11         0xF
    flag_goto_47           L10B8, 0x47C, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x190, 0x584
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L10B8:
    flag_goto_47           L1114, 0x47C, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x190, 0x585
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L1114:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x586
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x587
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43
    op80                   9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43
    sound_play_43          0x44
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754
    sound_play_43          0xA
    op97
    op105
    op101                  0x15F, -1, 0x161, -1, 0x160
    op103                  0x29
    op104                  0xE
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    op98
    draw_68                1, 0, 0x10, 0
    flag_goto_47           L1744, 0x64, 1
    flag_set_45            0x462
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x588
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    draw_68                0, 0, 0x58, 0xD
    op193                  0, 0, 4, 0xD6, 4, -1, 0x8000, 0
    op193                  1, 0, 4, 0xEB, 5, 1, 0x8000, 0
    sound_play_43          0x46
    actor_set_frame_79     8, 0, -1, 0
    sound_wait_44          0x46
    sound_play_43          0x45
    wait_frames_11         0x5A
    sound_play_43          0x2755
    op194                  0
    op194                  1
    draw_68                0, 0, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0x1E
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x190, 0x589
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x58A
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
L1744:
    flag_goto_47           L1A84, 0x65, 1
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x58B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L18B0, 0x47C, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x190, 0x58C
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L18B0:
    flag_goto_47           L190C, 0x47C, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x190, 0x58D
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L190C:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x58E
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
    flag_set_45            0x47C
L1A84:
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    op83                   0xA, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xC6, 2, 0
    ret_7
L1AF0:
    op88                   3, 0x1F
    op58
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x232, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xA, 0x194, 3, 0, 7, 2, 0, 0, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x58F
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x590
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x44
    sound_wait_44          0x44
    wait_frames_11         0xF
    flag_goto_47           L1D6C, 0x47D, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x194, 0x591
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L1D6C:
    flag_goto_47           L1DC8, 0x47D, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x194, 0x592
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L1DC8:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x593
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x594
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43
    op80                   9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43
    sound_play_43          0x44
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754
    sound_play_43          0xA
    op97
    op105
    op101                  0x162, -1, -1, 0x164, 0x163
    op103                  0x29
    op104                  0xE
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    op98
    draw_68                1, 0, 0x10, 0
    flag_goto_47           L2DE0, 0x64, 1
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x595
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L2160, 0x47E, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x194, 0x596
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L2160:
    flag_goto_47           L21BC, 0x47E, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x194, 0x597
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L21BC:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6A, 0, 0
    wait_actor_idle_78     0xA, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x598
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          8, 0, 0x3000, 0
    wait_camera_73         0
    spawn_slot_22          0, L877C
    wait_frames_11         0xF
    actor_spawn_53         0x66, 0, 0xB, 0x18B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0x5A
    camera_look_at_74      0xB, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0xB, 0
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    camera_set_72          0xE8, 0x64, 0x1000, 0
    wait_camera_73         0
    flag_goto_47           L23E0, 0x47E, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18B, 0x599
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L23E0:
    flag_goto_47           L243C, 0x47E, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18B, 0x59A
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L243C:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x59B
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x59C
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43
    op80                   9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43
    sound_play_43          0x44
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754
    sound_play_43          0xA
    op97
    op105
    op101                  0x167, -1, 0x165, -1, 0x244
    op103                  0x29
    op104                  0xE
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    op98
    draw_68                1, 0, 0x10, 0
    flag_goto_47           L2A64, 0x64, 1
    flag_set_45            0x463
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A1
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    draw_68                0, 0, 0x59, 0xD
    op193                  0, 0, 4, 0xD6, 4, -1, 0x8000, 0
    op193                  1, 0, 4, 0xEB, 5, 1, 0x8000, 0
    sound_play_43          0x46
    actor_set_frame_79     8, 0, -1, 0
    sound_wait_44          0x46
    sound_play_43          0x45
    wait_frames_11         0x5A
    sound_play_43          0x2755
    op194                  0
    op194                  1
    draw_68                0, 0, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18B, 0x5A2
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xB, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A3
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
L2A64:
    flag_goto_47           L2DE0, 0x65, 1
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L2B98, 0x47E, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18B, 0x5A5
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L2B98:
    flag_goto_47           L2BF4, 0x47E, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18B, 0x5A6
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L2BF4:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A7
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
    flag_set_45            0x47E
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xC6, 2, 0
L2DE0:
    flag_goto_47           L3188, 0x65, 1
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x59D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L2F4C, 0x47D, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x194, 0x59E
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L2F4C:
    flag_goto_47           L2FA8, 0x47D, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x194, 0x59F
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L2FA8:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
    flag_set_45            0x47D
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    op83                   0xA, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xC6, 2, 0
L3188:
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xC6, 2, 0
    ret_7
L3200:
    op88                   3, 0x1F
    op58
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x232, 5, 0, 7, 2, 0, 0, 0
    flag_goto_47           L32D8, 0x97, 1
    actor_spawn_53         0x67, 0, 0xA, 0x17D, 3, 0, 7, 2, 0, 0, 0
    branch5_5              L3308
L32D8:
    actor_spawn_53         0x67, 0, 0xA, 0x17C, 3, 0, 7, 2, 0, 0, 0
L3308:
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A8
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A9
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x44
    sound_wait_44          0x44
    wait_frames_11         0xF
    flag_goto_47           L3528, 0x47F, 0
    flag_goto_47           L34DC, 0x97, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17D, 0x5AB
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    branch5_5              L3528
L34DC:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17C, 0x5AA
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L3528:
    flag_goto_47           L35E8, 0x47F, 1
    flag_goto_47           L359C, 0x97, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17D, 0x5AD
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    branch5_5              L35E8
L359C:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17C, 0x5AC
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L35E8:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5AE
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x594
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43
    op80                   9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43
    sound_play_43          0x44
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x16A, 0x169, -1, 0x168
    op103                  0x29
    op104                  0xE
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    op98
    draw_68                1, 0, 0x10, 0
    flag_goto_47           L4E14, 0x64, 1
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5B0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L39E4, 0x480, 0
    flag_goto_47           L3998, 0x97, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17D, 0x5B2
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    branch5_5              L39E4
L3998:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17C, 0x5B1
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L39E4:
    flag_goto_47           L3AA4, 0x480, 1
    flag_goto_47           L3A58, 0x97, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17D, 0x5B4
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    branch5_5              L3AA4
L3A58:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17C, 0x5B3
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L3AA4:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    op83                   0xA, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5B5
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          8, 0, 0x3000, 0
    wait_camera_73         0
    spawn_slot_22          0, L877C
    wait_frames_11         0xF
    actor_spawn_53         0x66, 0, 0xB, 0x185, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0x5A
    camera_look_at_74      0xB, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0xB, 0
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    camera_set_72          0xE8, 0x64, 0x1000, 0
    wait_camera_73         0
    flag_goto_47           L3CB0, 0x480, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x185, 0x5B6
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L3CB0:
    flag_goto_47           L3D0C, 0x480, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x185, 0x5B7
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L3D0C:
    actor_spawn_53         0x6E, 0, 0xC, 0x186, 3, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_spawn_53         0x6E, 0, 0xD, 0x187, 3, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    wait_frames_11         0xF
    actor_place_77         0xD, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 1, 3, 0
    flag_goto_47           L3EB0, 0x480, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x186, 0x5B8
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
L3EB0:
    flag_goto_47           L3F0C, 0x480, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x186, 0x5B9
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
L3F0C:
    wait_frames_11         0xF
    flag_goto_47           L3F70, 0x480, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x187, 0x5BA
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
L3F70:
    flag_goto_47           L3FCC, 0x480, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x187, 0x5BB
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
L3FCC:
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5BC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xB, 1, 1, 0
    flag_goto_47           L4090, 0x480, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x185, 0x5BD
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L4090:
    flag_goto_47           L40EC, 0x480, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x185, 0x5BE
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L40EC:
    actor_set_pose_114     0xB, 1, 3, 0
    wait_frames_11         0x5A
    spawn_slot_22          0, L87B8
    spawn_slot_22          1, L8820
    spawn_slot_22          2, L87EC
    sound_play_43          0x75
    wait_frames_11         0x1E
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    actor_spawn_53         0x67, 0, 0xB, 0x1D1, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_spawn_53         0x71, 0, 0xC, 0x1D2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 3, 0
    actor_spawn_53         0x70, 0, 0xD, 0x1D3, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 3, 0
    sound_wait_44          0x75
    op27                   0
    op27                   1
    op27                   2
    op41                   -1
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5BF
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    flag_goto_47           L4350, 0x480, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1D1, 0x5C0
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L4350:
    flag_goto_47           L43AC, 0x480, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1D1, 0x5C1
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L43AC:
    spawn_slot_22          0, L87B8
    spawn_slot_22          1, L8820
    spawn_slot_22          2, L87EC
    sound_play_43          0x75
    wait_frames_11         0x1E
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    sound_wait_44          0x75
    op27                   0
    op27                   1
    op27                   2
    op41                   0x2D
    spawn_slot_22          3, L8854
    wait_frames_11         0x3C
    actor_spawn_53         0x6F, 0, 0xE, 0x1D4, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 3, 0
    op27                   3
    flag_goto_47           L44E8, 0x480, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1D4, 0x5C2
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
L44E8:
    flag_goto_47           L4544, 0x480, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1D4, 0x5C3
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
L4544:
    actor_place_77         0xE, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xE, 3, 3, 0
    sound_play_43          0x43
    sound_wait_44          0x43
    sound_play_43          0x44
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x16B, -1, -1, -1
    op103                  0x27
    op104                  0xE
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    op41                   0x13
    draw_68                1, 0, 0x10, 0
    flag_goto_47           L4A94, 0x64, 1
    flag_set_45            0x524
    flag_set_45            0x464
    flag_clear_46          0x45F
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5CB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    draw_68                0, 0, 0x5A, 0xD
    op193                  0, 0, 4, 0xD6, 4, -1, 0x8000, 0
    op193                  1, 0, 4, 0xEB, 5, 1, 0x8000, 0
    sound_play_43          0x46
    actor_set_frame_79     8, 0, -1, 0
    sound_wait_44          0x46
    sound_play_43          0x45
    wait_frames_11         0x5A
    sound_play_43          0x2755
    op194                  0
    op194                  1
    draw_68                0, 0, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1D4, 0x5CC
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xE, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xE, 3, 3, 0
    camera_look_at_74      0xE, 0, 0, 0x3000, 0
    wait_camera_73         0
    op71                   0xE, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1D4, 0x5CD
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    wait_frames_11         0xF
    actor_place_77         0xE, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    camera_look_at_74      0xE, 0, 0, 0x1800, 0
    wait_camera_73         0
    actor_set_pose_114     0xE, 3, 3, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L877C
    op83                   0xE, 0
    op27                   0
    camera_set_72          0xE8, 0x64, 0x3000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5CE
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
L4A94:
    flag_goto_47           L4E14, 0x65, 1
    flag_clear_46          0x45F
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5CF
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L4BD8, 0x480, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1D4, 0x5D0
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
L4BD8:
    flag_goto_47           L4C34, 0x480, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1D4, 0x5D1
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
L4C34:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5D2
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
    flag_set_45            0x480
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    op83                   0xE, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xC6, 2, 0
L4E14:
    flag_goto_47           L52E8, 0x65, 1
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    flag_goto_47           L4F20, 0x97, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5C5
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    branch5_5              L4F6C
L4F20:
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5C4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L4F6C:
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L5048, 0x47F, 0
    flag_goto_47           L4FFC, 0x97, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17D, 0x5C7
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    branch5_5              L5048
L4FFC:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17C, 0x5C6
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L5048:
    flag_goto_47           L5108, 0x47F, 1
    flag_goto_47           L50BC, 0x97, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17D, 0x5C9
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    branch5_5              L5108
L50BC:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17C, 0x5C8
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L5108:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5CA
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
    flag_set_45            0x47F
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    op83                   0xA, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xC6, 2, 0
L52E8:
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                0xC8, 0x65, 0
    ret_7
L5348:
    op88                   3, 0x1F
    op58
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x232, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xA, 0x247, 3, 0, 7, 2, 0, 0, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5D3
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5D4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x44
    sound_wait_44          0x44
    wait_frames_11         0xF
    flag_goto_47           L55C4, 0x481, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x247, 0x5D5
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L55C4:
    flag_goto_47           L5620, 0x481, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x247, 0x5D6
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L5620:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5D7
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x594
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43
    op80                   9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43
    sound_play_43          0x44
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x177, -1, 0x179, 0x178
    op103                  0x29
    op104                  0xE
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    op98
    draw_68                1, 0, 0x10, 0
    flag_goto_47           L7028, 0x64, 1
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5D9
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L59B8, 0x482, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x247, 0x5DA
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L59B8:
    flag_goto_47           L5A14, 0x482, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x247, 0x5DB
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L5A14:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    op83                   0xA, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5DC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          8, 0, 0x3000, 0
    wait_camera_73         0
    spawn_slot_22          0, L877C
    wait_frames_11         0xF
    actor_spawn_53         0x66, 0, 0xB, 0x248, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0x5A
    camera_look_at_74      0xB, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0xB, 0
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    camera_set_72          0xE8, 0x64, 0x1000, 0
    wait_camera_73         0
    flag_goto_47           L5C20, 0x482, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x248, 0x5DD
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L5C20:
    flag_goto_47           L5C7C, 0x482, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x248, 0x5DE
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L5C7C:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5DF
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x594
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43
    op80                   9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43
    sound_play_43          0x44
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x17B, 0x17A, 0x17C, -1
    op103                  0x29
    op104                  0xE
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    op98
    draw_68                1, 0, 0x10, 0
    flag_goto_47           L6C80, 0x64, 1
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5E5
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L6000, 0x483, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x248, 0x5E6
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L6000:
    flag_goto_47           L605C, 0x483, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x248, 0x5E7
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L605C:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xB, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    op83                   0xB, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5E8
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          8, 0, 0x3000, 0
    wait_camera_73         0
    spawn_slot_22          0, L877C
    wait_frames_11         0xF
    actor_spawn_53         0x66, 0, 0xC, 0x188, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0x5A
    camera_look_at_74      0xC, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0xC, 0
    actor_place_77         0xC, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    flag_goto_47           L624C, 0x483, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x188, 0x5E9
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
L624C:
    flag_goto_47           L62A8, 0x483, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x188, 0x5EA
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
L62A8:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5EB
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5EC
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43
    op80                   9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43
    sound_play_43          0x44
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754
    sound_play_43          0xA
    op97
    op105
    op101                  0x17F, -1, 0x17D, -1, 0x17E
    op103                  0x29
    op104                  0xE
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    op98
    draw_68                1, 0, 0x10, 0
    flag_goto_47           L68D8, 0x64, 1
    flag_set_45            0x465
    flag_clear_46          0x45F
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5F1
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    draw_68                0, 0, 0x5B, 0xC
    op193                  0, 0, 4, 0xC6, 4, -1, 0x8000, 0
    op193                  1, 0, 4, 0xDB, 5, 1, 0x8000, 0
    sound_play_43          0x46
    actor_set_frame_79     8, 0, -1, 0
    sound_wait_44          0x46
    sound_play_43          0x45
    wait_frames_11         0x5A
    sound_play_43          0x2755
    op194                  0
    op194                  1
    draw_68                0, 0, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x188, 0x5F2
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    op83                   0xC, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5F3
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
L68D8:
    flag_goto_47           L6C80, 0x65, 1
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5F4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L6A44, 0x483, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x188, 0x5F5
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
L6A44:
    flag_goto_47           L6AA0, 0x483, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x188, 0x5F6
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
L6AA0:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5F7
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
    flag_set_45            0x483
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    op83                   0xC, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xC6, 2, 0
L6C80:
    flag_goto_47           L7028, 0x65, 1
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5ED
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L6DEC, 0x482, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x248, 0x5EE
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L6DEC:
    flag_goto_47           L6E48, 0x482, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x248, 0x5EF
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L6E48:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5F0
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
    flag_set_45            0x482
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xC6, 2, 0
L7028:
    flag_goto_47           L73D0, 0x65, 1
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    op71                   9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5E1
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    flag_goto_47           L7194, 0x481, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x247, 0x5E2
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L7194:
    flag_goto_47           L71F0, 0x481, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x247, 0x5E3
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L71F0:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5E4
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
    flag_set_45            0x481
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    op83                   0xA, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xC6, 2, 0
L73D0:
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xC6, 2, 0
    ret_7
L743C:
    op88                   3, 0x1F
    op58
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x65, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6D, 0, 9, 0x188, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 1, 4, 0
    flag_set_45            0x525
    camera_look_at_74      9, 0, 0, 0, 0
    wait_camera_73         0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 2, 0
    actor_set_frame_79     9, 0x28, -1, 0
    say_93                 9, 0x188, 0x5F8
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x44
    wait_frames_11         0x78
    sound_play_43          0x2754
    textbox_open_90        0, 2, 0
    actor_set_frame_79     9, 0x28, -1, 0
    say_93                 9, 0x188, 0x5F9
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op41                   -1
    actor_spawn_53         0x66, 0, 0xA, 0x189, 3, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    op41                   0x33
    camera_look_at_74      0xA, 0, 0, 0x3000, 0
    wait_camera_73         0
    op71                   0xA, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x189, 0x5FA
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    op81                   8, 0, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_place_77         0xA, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_spawn_53         0x6E, 0, 0xB, 0x189, 3, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    actor_place_77         0xB, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x71, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_spawn_53         0x6E, 0, 0xC, 0x189, 3, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    actor_place_77         0xC, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_spawn_53         0x75, 0, 0xD, 0x189, 7, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    actor_place_77         0xD, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x73, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 1, 7, 0
    actor_spawn_53         0x75, 0, 0xE, 0x189, 7, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    actor_place_77         0xE, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0x74, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xE, 1, 7, 0
    actor_spawn_53         0x75, 0, 0xF, 0x189, 7, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    actor_place_77         0xF, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xF, 0
    actor_set_pose_114     0xF, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x5FB
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x189, 0x5FC
    textbox_close_92
    actor_set_pose_114     0xF, 1, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x5FD
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x5FE
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     0xA, 0x2C, -1, 0
    actor_set_frame_79     0xB, 0x2C, -1, 0
    actor_set_frame_79     0xC, 0x2C, -1, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0xC, 0x2E, -1, 0
    sound_play_43          0x74
    wait_frames_11         0x3C
    spawn_slot_22          0, L8898
    sound_play_43          0x75
    wait_frames_11         0xF
    op27                   0
    spawn_slot_22          1, L88CC
    wait_frames_11         0x14
    op83                   9, 0
    op27                   1
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x5FF
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_place_77         0xF, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0xF, 0
    actor_set_pose_114     0xF, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x189, 0x600
    textbox_close_92
    actor_set_pose_114     0xF, 1, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    spawn_slot_22          2, L8908
    spawn_slot_22          3, L893C
    spawn_slot_22          4, L8970
    op83                   0xD, 0
    op83                   0xE, 0
    op83                   0xF, 0
    sound_play_43          0x75
    wait_frames_11         0x1E
    actor_spawn_53         0x73, 0, 0xD, 0x18A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_spawn_53         0x74, 0, 0xE, 0x18A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 7, 0
    actor_spawn_53         0x65, 0, 0xF, 0x18A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xF, 3, 7, 0
    sound_wait_44          0x75
    wait_frames_11         0xF
    op27                   2
    op27                   3
    op27                   4
    sound_wait_44          0x75
    sound_play_43          0xA
    op97
    op105
    op101                  -1, 0x16D, 0x16C, 0x16E, -1
    op103                  0x26
    op104                  0xE
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    draw_68                1, 0, 0x10, 0
    flag_goto_47           L86AC, 0x64, 1
    flag_set_45            0x526
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    op81                   0xF, 1, 0
    sound_play_43          0x6A
    op82                   0xF, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x189, 0x601
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x602
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x18A, 0x603
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L89A4
    spawn_slot_22          1, L89D8
    spawn_slot_22          2, L8A0C
    spawn_slot_22          3, L8A40
    spawn_slot_22          4, L8A74
    spawn_slot_22          5, L8AA8
    sound_play_43          0x65
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    op83                   0xF, 0
    sound_wait_44          0x65
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0x5A
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    op71                   8, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    actor_spawn_53         0x6B, 0, 9, 0x232, 5, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    op81                   8, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    op41                   0x2D
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         9, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6D, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x604
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x605
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x606
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    op83                   8, 0
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   9, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                9, 0x6E, 0
L86AC:
    flag_goto_47           L873C, 0x65, 1
    op83                   8, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    op83                   0xE, 0
    op83                   0xF, 0
    draw_68                1, 0, -1, 0
    obj_destroy_51         0
    warp_70                0xA, 0x6C, 0
L873C:
    ret_7
L8740:
    obj_create_128         0, 0x9D5, 0, 0x64, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L877C:
    obj_create_128         0, 0x9D5, 0, 0x66, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L87B8:
    obj_create_128         0, 0x9E4, 0, 0x67, 0xE, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L87EC:
    obj_create_128         0, 0x9E4, 0, 0x71, 0xE, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8820:
    obj_create_128         0, 0x9E4, 0, 0x70, 0xE, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8854:
    obj_create_128         0, 0x9EB, 0, 0x6F, 0xD, 0, 0, 0, 0
    sound_play_43          0x79
    sound_wait_44          0x79
    wait_frames_11         0xB4
    exit_0
L8898:
    obj_create_128         0, 0x9E0, 0, 0x67, 0xC, 0, 0, 0, 0
    wait_frames_11         0x46
    exit_0
L88CC:
    obj_create_128         0, 0x9D5, 0, 0x67, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L8908:
    obj_create_128         0, 0x9E4, 0, 0x65, 0xE, 0, 0x3C, 2, 0
    wait_frames_11         0x5A
    exit_0
L893C:
    obj_create_128         0, 0x9E4, 0, 0x73, 0xE, 0, 0x32, 2, 0
    wait_frames_11         0x5A
    exit_0
L8970:
    obj_create_128         0, 0x9E4, 0, 0x74, 0xE, 0, 0x28, 2, 0
    wait_frames_11         0x5A
    exit_0
L89A4:
    obj_create_128         0, 0x9E1, 0, 0x6F, 0xC, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L89D8:
    obj_create_128         0, 0x9E1, 0, 0x70, 0xC, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8A0C:
    obj_create_128         0, 0x9E1, 0, 0x71, 0xC, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8A40:
    obj_create_128         0, 0x9E1, 0, 0x65, 0xC, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8A74:
    obj_create_128         0, 0x9E1, 0, 0x73, 0xC, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8AA8:
    obj_create_128         0, 0x9E1, 0, 0x74, 0xC, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8ADC:
    op158
    op153                  0, 0
    op176
    op57
L8AF4:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L8B94, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L8B74, 0, 0
    op175                  1
    branch5_5              L8B7C
L8B74:
    op175                  0
L8B7C:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L8B94:
    wait_frames_11         0
    jump_1                 L8AF4
L8BA4:
    set_handler_55         L8BB0
    exit_0
L8BB0:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L8BF4, 0x77, 1
    goto_10                L8C04
L8BF4:
    op57
    set_handler_55         0
    ret_7
L8C04:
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
    spawn_slot_22          0, LBBF8
    wait_frames_11         0x5A
    op26                   0
    call_6                 L8D2C
    flag_goto_47           L8D04, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L8D04:
    flag_goto_47           L8D2C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L8D2C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L8D48:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L8D7C:
    set_handler_55         L8D88
    exit_0
L8D88:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L9318, 0x65, 1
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
    flag_goto_47           L9250, 0x577, 1
    flag_goto_47           L9250, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L9250:
    flag_goto_47           L92F0, 0x453, 0
    flag_goto_47           L9288, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L9288:
    flag_goto_47           L92B0, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L92B0:
    flag_goto_47           L92D8, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L92D8:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L92F0:
    flag_goto_47           L9318, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L9318:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L933C:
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
    if_var_goto_21         L9428, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L9428:
    if_var_goto_21         L9464, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L9464:
    if_var_goto_21         L955C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, LA580
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 LA088
L955C:
    set_handler_55         0
    ret_7
L9568:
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
    if_var_goto_21         L9654, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L9654:
    if_var_goto_21         L9824, 0x5000, -1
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
    spawn_slot_22          0, LA5C0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L97F4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L97CC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L97CC:
    flag_goto_47           L97F4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L97F4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LA088
L9824:
    set_handler_55         0
    ret_7
L9830:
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
    if_var_goto_21         L991C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L991C:
    if_var_goto_21         L9AEC, 0x5000, -1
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
    spawn_slot_22          0, LA600
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L9ABC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L9A94, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L9A94:
    flag_goto_47           L9ABC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L9ABC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LA088
L9AEC:
    set_handler_55         0
    ret_7
L9AF8:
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
    if_var_goto_21         L9BE4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L9BE4:
    if_var_goto_21         L9DB4, 0x5000, -1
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
    spawn_slot_22          0, LA640
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L9D84, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L9D5C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L9D5C:
    flag_goto_47           L9D84, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L9D84:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LA088
L9DB4:
    set_handler_55         0
    ret_7
L9DC0:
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
    if_var_goto_21         L9EAC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L9EAC:
    if_var_goto_21         LA07C, 0x5000, -1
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
    spawn_slot_22          0, LA640
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LA04C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LA024, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LA024:
    flag_goto_47           LA04C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LA04C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LA088
LA07C:
    set_handler_55         0
    ret_7
LA088:
    op19                   1, 0
    op97
    if_var_goto_21         LA0C0, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
LA0C0:
    if_var_goto_21         LA0E8, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
LA0E8:
    op153                  0, 0
    if_var_goto_21         LA134, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
LA134:
    if_var_goto_21         LA194, 1, 0
    flag_goto_47           LA16C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LA16C:
    flag_goto_47           LA194, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LA194:
    if_var_goto_21         LA1BC, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
LA1BC:
    if_var_goto_21         LA1E4, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
LA1E4:
    if_var_goto_21         LA20C, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
LA20C:
    if_var_goto_21         LA234, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
LA234:
    if_var_goto_21         LA25C, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
LA25C:
    if_var_goto_21         LA284, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
LA284:
    if_var_goto_21         LA2AC, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
LA2AC:
    if_var_goto_21         LA2D4, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
LA2D4:
    if_var_goto_21         LA2FC, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
LA2FC:
    if_var_goto_21         LA324, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
LA324:
    if_var_goto_21         LA34C, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
LA34C:
    if_var_goto_21         LA374, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
LA374:
    if_var_goto_21         LA39C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
LA39C:
    if_var_goto_21         LA3C4, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
LA3C4:
    if_var_goto_21         LA3EC, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
LA3EC:
    if_var_goto_21         LA414, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
LA414:
    if_var_goto_21         LA43C, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
LA43C:
    if_var_goto_21         LA464, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
LA464:
    if_var_goto_21         LA48C, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
LA48C:
    if_var_goto_21         LA4B4, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
LA4B4:
    if_var_goto_21         LA4DC, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
LA4DC:
    if_var_goto_21         LA504, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
LA504:
    if_var_goto_21         LA52C, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
LA52C:
    if_var_goto_21         LA554, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
LA554:
    if_var_goto_21         LA57C, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
LA57C:
    ret_7
LA580:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LA5C0:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LA600:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LA640:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LA680:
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
LA758:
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
LA830:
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
LA908:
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
LA9E0:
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
LAAB8:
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
LAB90:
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
LAC68:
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
LAD40:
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
LAE18:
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
LAEF0:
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
LAFC8:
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
LB0A0:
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
LB234:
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
LB3C8:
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
    spawn_slot_22          0, LB4C4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
LB4C4:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LB500:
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
    spawn_slot_22          0, LB5FC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
LB5FC:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LB638:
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
    spawn_slot_22          0, LB8A0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
LB8A0:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
LB8DC:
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
    spawn_slot_22          0, LBB44
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
LBB44:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
LBB80:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
LBBBC:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
LBBF8:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LBC48:
    exit_0
.data
; data tables
    .word 0x2080075, 0x740120, 0xD801A8, 0x1780073, 0x7200F0, 0xE40190, 0x1580071, 0x7000B0
    .word 0xC90128, 0x140006F, 0x6E00BC, 0x7800B8, 0x168006D, 0x6C00D0, 0x9001E8, 0x208006B
    .word 0x6A006F, 0x480258, 0x1A80069, 0x6800B0, 0xC00188, 0x1580067, 0x6600C8, 0x600088
    .word 0x1780065, 0x6400D8, 0x1410249, 0xA80000, 0x10070, 0x1300228, 0x2280002, 0xFFFF0060
    .byte 0xFF, 0xFF
