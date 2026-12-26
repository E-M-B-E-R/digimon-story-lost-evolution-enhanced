; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x59D4, 0x5A00, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x1A, 0, 0
    flag_goto_47           L0058, 0x48F, 1
    op41                   0x14
L0058:
    op69                   L292C
    flag_goto_47           L0088, 0x48F, 0
    flag_goto_47           L0088, 0x44E, 1
    call_6                 L01C8
L0088:
    flag_goto_47           L00A0, 0x68, 1
    call_6                 L1900
L00A0:
    stage_trigger_99       -1, L2B04
    call_6                 L01B0
    call_6                 L00DC
    op54                   4, 0x67, 0
    call_6                 L2AD0
    goto_10                L2864
L00DC:
    flag_goto_47           L011C, 0x600, 1
    actor_spawn_53         0x190, L1F4C, 0x13, 0x1B8, 5, 1, 7, 2, 0, 0, 0
L011C:
    flag_goto_47           L015C, 0x6C7, 1
    actor_spawn_53         0x191, L2204, 0x14, 0x1DD, 3, 1, 7, 2, 0, 0, 0
L015C:
    flag_goto_47           L01AC, 0x7AB, 1
    flag_goto_47           L01AC, 0x7B2, 0
    actor_spawn_53         0x64, L24BC, 0x12, 0x1A9, 3, 1, 7, 2, 0, 0, 0
L01AC:
    ret_7
L01B0:
    op52                   0, L2838, 1, 0
    ret_7
L01C8:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 0xA, 0x182, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xB, 0x196, 3, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xB, 0x14, -1, 0
    flag_set_45            0x48F
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op19                   0, 0
    spawn_slot_22          0, L1C3C
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0x78
    textbox_open_90        0, 2, 0
    say_93                 0, 0x182, 0x71
    textbox_close_92
    wait_frames_11         0x3C
    textbox_open_90        0, 2, 0
    say_93                 0, 0x182, 0x72
    textbox_close_92
    wait_frames_11         0x3C
    textbox_open_90        0, 2, 0
    say_93                 0, 0x182, 0x73
    textbox_close_92
    wait_frames_11         0xF
    sound_play_43          0x6C
    sound_wait_44          0x6C
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x182, 0x74
    textbox_close_92
    wait_frames_11         0xF
    sound_play_43          0x6D
    sound_wait_44          0x6D
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x182, 0x75
    textbox_close_92
    wait_frames_11         0xF
    sound_play_43          0x59
    wait_frames_11         0xD2
    sound_play_43          0x2769
    wait_frames_11         0xF
    textbox_open_90        0, 0xA, 1, 0, 0x12
    say_93                 0, 0, 0x76
    textbox_close_92
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    op124                  4, 0x20000000
    say_93                 0, 0x182, 0x77
    textbox_close_92
    wait_frames_11         0xF
    sound_play_43          0x67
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
    wait_frames_11         0x3C
    textbox_open_90        0, 0, 0
    say_93                 0, 0x196, 0x78
    textbox_close_92
    textbox_open_90        0, 9, 0
    say_93                 0, 0x181, 0x79
    textbox_close_92
    textbox_open_90        0, 7, 0
    say_93                 0, 0x182, 0x7A
    textbox_close_92
    textbox_open_90        0, 0, 0
    say_93                 0, 0x196, 0x7B
    textbox_close_92
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x33, -1, 0
    wait_frames_11         5
    op19                   0, 1
    op41                   0x14
    op80                   8, 0
    op26                   0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0x1E
    actor_set_frame_79     8, 0x2E, -1, 0
    op80                   8, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x7C
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x7D
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x7E
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    op81                   9, 2, 0
    sound_play_43          0x6A
    op82                   9, 0
    op81                   8, 1, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x7F
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x80
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    op81                   8, 2, 0
    op81                   0xA, 3, 0
    op81                   0xB, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    op82                   0xB, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x81
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x82
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x83
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x84
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x85
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    op81                   8, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x86
    actor_set_pose_114     8, 1, 7, 0
    say_93                 0xB, 0x196, 0x87
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x88
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x89
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 1, 0
    op81                   0xA, 3, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x8A
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x8B
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x8C
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    op81                   8, 6, 0
    op81                   9, 6, 0
    op81                   0xA, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x8D
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x8E
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x8F
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x90
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x91
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    op81                   8, 4, 0
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x92
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x93
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x94
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    op81                   0xB, 0, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x95
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     8, 1, 4, 0
    spawn_slot_22          1, L1F14
    sound_play_43          0x109
    sound_wait_44          0x109
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x35F, 1
    say_93                 0, 0, 0x96
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x97
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x98
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x99
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_frame_79     8, 0x2B, 1, 0
    op80                   8, 0
    wait_frames_11         0xF
    op144                  0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x9A
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_frame_79     8, 0x2B, 1, 0
    op80                   8, 0
    wait_frames_11         0x3C
    op81                   0xA, 4, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x9C
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    op81                   9, 6, 0
    sound_play_43          0x6A
    op82                   9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x9D
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x9E
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x9F
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0xA0
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0xA1
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_set_frame_79     9, 0x29, -1, 0
    actor_set_frame_79     0xA, 0x2A, -1, 0
    op80                   8, 0
    op80                   9, 0
    op80                   0xA, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x64, 0x1000, 0
    actor_place_77         0xA, -1, 0x64, 0x1000, 0
    actor_place_77         0xB, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    op75                   9, 0, -32, -32, 0, 0
    op75                   0xA, 0, -32, -32, 0, 0
    op75                   0xB, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 4, -1, 0
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
    ret_7
L1900:
    op88                   3, 0x1F
    op41                   -1
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 9, 0x196, 3, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     9, 0x14, -1, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op19                   0, 0
    spawn_slot_22          0, L1C3C
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 0, 0
    say_93                 9, 0x196, 0x703
    say_93                 9, 0x196, 0x704
    textbox_close_92
    wait_frames_11         0xF
    op41                   0x14
    op19                   0, 1
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0x3C
    op26                   0
    actor_set_frame_79     8, 0x2E, -1, 0
    op80                   8, 0
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x196, 0x705
    textbox_close_92
    actor_set_frame_79     9, 0x14, -1, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    op138
    actor_place_77         9, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     9, 0
    op75                   9, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    flag_clear_46          0x68
    op83                   8, 0
    op83                   9, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
    ret_7
L1C3C:
    draw_68                0, 1, 0x12, 0
L1C50:
    op29                   0, 0
    if_var_goto_21         L1C6C, 0, 0
L1C6C:
    if_var_goto_21         L1F00, 0, 1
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
L1F00:
    wait_frames_11         0
    jump_1                 L1C50
L1F10:
    exit_0
L1F14:
    obj_create_59          0, 0x9DF, 0, 0xB0, 0x7C, 0xF, 0, 0xF, 1, 0
    wait_frames_11         0x3C
    exit_0
L1F4C:
    flag_goto_47           L1F68, 0xB79, 0
    set_handler_55         L201C
    run_handler_56
L1F68:
    flag_goto_47           L1F94, 0x450, 1
    flag_goto_47           L1F94, 0xB79, 1
    set_handler_55         L2084
    run_handler_56
L1F94:
    flag_goto_47           L1FC0, 0x451, 1
    flag_goto_47           L1FC0, 0xB79, 1
    set_handler_55         L20E4
    run_handler_56
L1FC0:
    flag_goto_47           L1FEC, 0x452, 1
    flag_goto_47           L1FEC, 0xB79, 1
    set_handler_55         L2144
    run_handler_56
L1FEC:
    flag_goto_47           L2018, 0x453, 1
    flag_goto_47           L2018, 0xB79, 1
    set_handler_55         L21A4
    run_handler_56
L2018:
    exit_0
L201C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1B8, 0xC07
    textbox_close_92
    flag_set_45            0xB79
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2084:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1B8, 0xC08
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L20E4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1B8, 0xC7F
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2144:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1B8, 0xE7D
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L21A4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1B8, 0xEF7
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2204:
    flag_goto_47           L2220, 0xB7D, 0
    set_handler_55         L22D4
    run_handler_56
L2220:
    flag_goto_47           L224C, 0x450, 1
    flag_goto_47           L224C, 0xB7D, 1
    set_handler_55         L233C
    run_handler_56
L224C:
    flag_goto_47           L2278, 0x451, 1
    flag_goto_47           L2278, 0xB7D, 1
    set_handler_55         L239C
    run_handler_56
L2278:
    flag_goto_47           L22A4, 0x452, 1
    flag_goto_47           L22A4, 0xB7D, 1
    set_handler_55         L23FC
    run_handler_56
L22A4:
    flag_goto_47           L22D0, 0x453, 1
    flag_goto_47           L22D0, 0xB7D, 1
    set_handler_55         L245C
    run_handler_56
L22D0:
    exit_0
L22D4:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1DD, 0xC09
    textbox_close_92
    flag_set_45            0xB7D
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L233C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1DD, 0xC0A
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L239C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1DD, 0xC80
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L23FC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1DD, 0xE7E
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L245C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1DD, 0xEF8
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L24BC:
    flag_goto_47           L24E8, 0x7AB, 1
    flag_goto_47           L24E8, 0x7AC, 0
    set_handler_55         L25BC
    run_handler_56
L24E8:
    flag_goto_47           L2530, 0x7AC, 1
    flags_any_goto_49      L2530, 4, 0x7AD, 0, 0x7AE, 0, 0x7AF, 0, 0x7B0, 0
    set_handler_55         L267C
    run_handler_56
L2530:
    flag_goto_47           L258C, 0x7AD, 1
    flag_goto_47           L258C, 0x7AE, 1
    flag_goto_47           L258C, 0x7AF, 1
    flag_goto_47           L258C, 0x7B0, 1
    flag_goto_47           L258C, 0x7B1, 0
    set_handler_55         L26DC
    run_handler_56
L258C:
    flag_goto_47           L25B8, 0x7B1, 1
    flag_goto_47           L25B8, 0x7B2, 0
    set_handler_55         L27D8
    run_handler_56
L25B8:
    exit_0
L25BC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A9, 0xAFF
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x348, 1
    say_93                 0, 0, 0xB00
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7AC
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L267C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A9, 0xB01
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L26DC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A9, 0xB02
    textbox_close_92
    give_item_121          0x348, -1
    give_item_121          0x349, -1
    give_item_121          0x34A, -1
    give_item_121          0x34B, -1
    give_item_121          0x34C, -1
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x34D, 1
    say_93                 0, 0, 0xB08
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x7B1
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L27D8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A9, 0xB09
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2838:
    set_handler_55         L2844
    exit_0
L2844:
    call_6                 L2AB4
    obj_destroy_51         0
    warp_70                0x15, 0, 0
L2864:
    op158
    op153                  0, 0
    op176
    op57
L287C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L291C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L28FC, 0, 0
    op175                  1
    branch5_5              L2904
L28FC:
    op175                  0
L2904:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L291C:
    wait_frames_11         0
    jump_1                 L287C
L292C:
    set_handler_55         L2938
    exit_0
L2938:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L297C, 0x77, 1
    goto_10                L298C
L297C:
    op57
    set_handler_55         0
    ret_7
L298C:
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
    spawn_slot_22          0, L5980
    wait_frames_11         0x5A
    op26                   0
    call_6                 L2AB4
    flag_goto_47           L2A8C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L2A8C:
    flag_goto_47           L2AB4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L2AB4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2AD0:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2B04:
    set_handler_55         L2B10
    exit_0
L2B10:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L30A0, 0x65, 1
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
    flag_goto_47           L2FD8, 0x577, 1
    flag_goto_47           L2FD8, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L2FD8:
    flag_goto_47           L3078, 0x453, 0
    flag_goto_47           L3010, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L3010:
    flag_goto_47           L3038, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3038:
    flag_goto_47           L3060, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L3060:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L3078:
    flag_goto_47           L30A0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L30A0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L30C4:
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
    if_var_goto_21         L31B0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L31B0:
    if_var_goto_21         L31EC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L31EC:
    if_var_goto_21         L32E4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4308
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L3E10
L32E4:
    set_handler_55         0
    ret_7
L32F0:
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
    if_var_goto_21         L33DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L33DC:
    if_var_goto_21         L35AC, 0x5000, -1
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
    spawn_slot_22          0, L4348
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L357C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3554, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3554:
    flag_goto_47           L357C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L357C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3E10
L35AC:
    set_handler_55         0
    ret_7
L35B8:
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
    if_var_goto_21         L36A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L36A4:
    if_var_goto_21         L3874, 0x5000, -1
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
    spawn_slot_22          0, L4388
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3844, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L381C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L381C:
    flag_goto_47           L3844, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3844:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3E10
L3874:
    set_handler_55         0
    ret_7
L3880:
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
    if_var_goto_21         L396C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L396C:
    if_var_goto_21         L3B3C, 0x5000, -1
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
    spawn_slot_22          0, L43C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3B0C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3AE4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3AE4:
    flag_goto_47           L3B0C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3B0C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3E10
L3B3C:
    set_handler_55         0
    ret_7
L3B48:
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
    if_var_goto_21         L3C34, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3C34:
    if_var_goto_21         L3E04, 0x5000, -1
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
    spawn_slot_22          0, L43C8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3DD4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3DAC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3DAC:
    flag_goto_47           L3DD4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3DD4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3E10
L3E04:
    set_handler_55         0
    ret_7
L3E10:
    op19                   1, 0
    op97
    if_var_goto_21         L3E48, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3E48:
    if_var_goto_21         L3E70, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L3E70:
    op153                  0, 0
    if_var_goto_21         L3EBC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L3EBC:
    if_var_goto_21         L3F1C, 1, 0
    flag_goto_47           L3EF4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3EF4:
    flag_goto_47           L3F1C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3F1C:
    if_var_goto_21         L3F44, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3F44:
    if_var_goto_21         L3F6C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L3F6C:
    if_var_goto_21         L3F94, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L3F94:
    if_var_goto_21         L3FBC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L3FBC:
    if_var_goto_21         L3FE4, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L3FE4:
    if_var_goto_21         L400C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L400C:
    if_var_goto_21         L4034, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L4034:
    if_var_goto_21         L405C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L405C:
    if_var_goto_21         L4084, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L4084:
    if_var_goto_21         L40AC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L40AC:
    if_var_goto_21         L40D4, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L40D4:
    if_var_goto_21         L40FC, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L40FC:
    if_var_goto_21         L4124, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L4124:
    if_var_goto_21         L414C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L414C:
    if_var_goto_21         L4174, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L4174:
    if_var_goto_21         L419C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L419C:
    if_var_goto_21         L41C4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L41C4:
    if_var_goto_21         L41EC, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L41EC:
    if_var_goto_21         L4214, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L4214:
    if_var_goto_21         L423C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L423C:
    if_var_goto_21         L4264, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L4264:
    if_var_goto_21         L428C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L428C:
    if_var_goto_21         L42B4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L42B4:
    if_var_goto_21         L42DC, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L42DC:
    if_var_goto_21         L4304, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L4304:
    ret_7
L4308:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4348:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4388:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L43C8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4408:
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
L44E0:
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
L45B8:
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
L4690:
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
L4768:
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
L4840:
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
L4918:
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
L49F0:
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
L4AC8:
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
L4BA0:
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
L4C78:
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
L4D50:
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
L4E28:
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
L4FBC:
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
L5150:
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
    spawn_slot_22          0, L524C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L524C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5288:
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
    spawn_slot_22          0, L5384
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5384:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L53C0:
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
    spawn_slot_22          0, L5628
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5628:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L5664:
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
    spawn_slot_22          0, L58CC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L58CC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L5908:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L5944:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L5980:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L59D0:
    exit_0
.data
; data tables
    .word 0x700191, 0x1900118, 0x15801B0, 0xC00066, 0x650080, 0x9000A0, 0xA00067, 0x640080
    .word 0x8800B0, 0x800000, 0xFFFF01A0, 0x700000, 0x5101B8, 0x3001C8, 0x5001B8, 0xFFFF01A8
