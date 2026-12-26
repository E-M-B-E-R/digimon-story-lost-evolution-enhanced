; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5984, 0x59EC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x105, 0, 0
    call_6                 L0058
    call_6                 L2A80
    goto_10                L2814
L0058:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x81, 0
    op19                   2, 0
    camera_set_72          0x80, 0x20, 0, 0
    wait_camera_73         0
    wait_frames_11         5
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    op41                   2
    spawn_slot_22          5, L23E8
    wait_frames_11         0x3C
    draw_68                0, 2, 0x8A, 1
    op131                  0, 2, -128, -16
    op34                   0, 4, 0x3B, 0, 0x64
    actor_spawn_53         1, 0, 9, 0x17C, 6, 0, 2, 0, 0, 0, 0
    actor_spawn_53         3, 0, 0xA, 0x17D, 2, 0, 2, 0, 0, 0, 0
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    actor_place_77         9, -1, 4, 0x2000, 0
    actor_place_77         0xA, -1, 5, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    wait_frames_11         0x78
    call_6                 L2150
    draw_68                0, 2, 0x8B, 1
    actor_set_frame_79     9, 0, -1, 0
    actor_set_frame_79     0xA, 0, -1, 0
    call_6                 L1ECC
    wait_frames_11         0x82
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    call_6                 L2150
    draw_68                0, 2, 0x8C, 1
    actor_place_77         9, -1, 1, 0x2000, 0
    actor_place_77         0xA, -1, 3, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    op83                   9, 0
    op83                   0xA, 0
    wait_frames_11         0x96
    call_6                 L2150
    draw_68                0, 2, 0x8D, 1
    actor_spawn_53         1, 0, 9, 0x254, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 3, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    op83                   9, 0
    wait_frames_11         0x96
    call_6                 L2150
    draw_68                0, 2, 0x8E, 1
    actor_spawn_53         1, 0, 9, 0x255, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 3, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    op83                   9, 0
    wait_frames_11         0x78
    call_6                 L2150
    draw_68                0, 2, 0x8F, 1
    actor_spawn_53         3, 0, 9, 0x254, 2, 0, 2, 0, 0, 0, 0
    actor_spawn_53         9, 0, 0xA, 0x255, 2, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 4, 0x2000, 0
    actor_place_77         0xA, -1, 5, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    wait_frames_11         0x78
    call_6                 L2150
    draw_68                0, 2, 0x90, 1
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    call_6                 L1ECC
    op80                   9, 0
    op80                   0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    call_6                 L2150
    draw_68                0, 2, 0x91, 1
    actor_place_77         9, -1, 8, 0x2000, 0
    actor_place_77         0xA, -1, 1, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    op83                   9, 0
    op83                   0xA, 0
    wait_frames_11         0xA
    actor_spawn_53         1, 0, 9, 0x256, 6, 0, 2, 0, 0, 0, 0
    actor_spawn_53         8, 0, 0xA, 0x257, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 9, 0x2000, 0
    actor_place_77         0xA, -1, 3, 0x2000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    op83                   9, 0
    op83                   0xA, 0
    wait_frames_11         0xA
    call_6                 L2150
    draw_68                0, 2, 0x92, 1
    actor_spawn_53         9, 0, 9, 0x256, 2, 0, 2, 0, 0, 0, 0
    actor_spawn_53         3, 0, 0xA, 0x257, 2, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 5, 0x2000, 0
    actor_place_77         0xA, -1, 4, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    wait_frames_11         0x78
    call_6                 L2150
    draw_68                0, 2, 0x93, 1
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    call_6                 L1ECC
    op80                   0xA, 0
    actor_set_pose_114     0xA, 1, 4, 0
    op80                   9, 0
    actor_set_pose_114     9, 1, 4, 0
    call_6                 L2150
    draw_68                0, 2, 0x94, 1
    actor_place_77         9, -1, 1, 0x2000, 0
    actor_place_77         0xA, -1, 8, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    op83                   9, 0
    op83                   0xA, 0
    wait_frames_11         0x96
    call_6                 L2150
    draw_68                0, 2, 0x95, 1
    actor_spawn_53         1, 0, 9, 0x25E, 6, 0, 2, 0, 0, 0, 0
    actor_spawn_53         8, 0, 0xA, 0x267, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 5, 0x2000, 0
    actor_place_77         0xA, -1, 4, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    wait_frames_11         0x96
    call_6                 L2150
    draw_68                0, 2, 0x96, 1
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    call_6                 L1ECC
    op80                   9, 0
    op80                   0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    wait_frames_11         0x3C
    call_6                 L2150
    draw_68                0, 2, 0x97, 1
    actor_place_77         9, -1, 9, 0x2000, 0
    actor_place_77         0xA, -1, 3, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    op83                   9, 0
    op83                   0xA, 0
    actor_spawn_53         1, 0, 9, 0x266, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 3, 0x2000, 0
    wait_actor_idle_78     9, 0
    op83                   9, 0
    wait_frames_11         0x5A
    call_6                 L2150
    draw_68                0, 2, 0x98, 1
    actor_spawn_53         3, 0, 9, 0x266, 2, 0, 2, 0, 0, 0, 0
    actor_spawn_53         9, 0, 0xA, 0x265, 2, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 4, 0x2000, 0
    actor_place_77         0xA, -1, 5, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    wait_frames_11         0x1E
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    op80                   9, 0
    op80                   0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    call_6                 L2150
    draw_68                0, 2, 0x99, 1
    actor_place_77         9, -1, 8, 0x2000, 0
    actor_place_77         0xA, -1, 1, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    op83                   9, 0
    op83                   0xA, 0
    wait_frames_11         0x78
    call_6                 L2150
    draw_68                0, 2, 0x9A, 1
    actor_spawn_53         3, 0, 9, 0x260, 2, 0, 2, 0, 0, 0, 0
    actor_spawn_53         9, 0, 0xA, 0x264, 2, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 4, 0x2000, 0
    actor_place_77         0xA, -1, 5, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    wait_frames_11         0x78
    call_6                 L2150
    draw_68                0, 2, 0x9B, 1
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    call_6                 L1ECC
    op80                   9, 0
    op80                   0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    call_6                 L2150
    draw_68                0, 2, 0x9C, 1
    actor_place_77         9, -1, 8, 0x2000, 0
    actor_place_77         0xA, -1, 1, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    op83                   9, 0
    op83                   0xA, 0
    wait_frames_11         0xB4
    call_6                 L2150
    draw_68                0, 2, 0x9D, 1
    actor_spawn_53         1, 0, 9, 0x262, 6, 0, 2, 0, 0, 0, 0
    actor_spawn_53         8, 0, 0xA, 0x261, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 9, 0x2000, 0
    actor_place_77         0xA, -1, 3, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    op83                   9, 0
    op83                   0xA, 0
    wait_frames_11         0x78
    call_6                 L2150
    draw_68                0, 2, 0x9E, 1
    actor_spawn_53         3, 0, 9, 0x25F, 2, 0, 2, 0, 0, 0, 0
    actor_spawn_53         9, 0, 0xA, 0x263, 2, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 8, 0x2000, 0
    actor_place_77         0xA, -1, 1, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    op83                   9, 0
    op83                   0xA, 0
    wait_frames_11         0x78
    call_6                 L2150
    draw_68                0, 2, 0x9F, 1
    actor_spawn_53         9, 0, 9, 0x262, 2, 0, 2, 0, 0, 0, 0
    actor_spawn_53         3, 0, 0xA, 0x261, 2, 0, 2, 0, 0, 0, 0
    actor_spawn_53         8, 0, 0xB, 0x25F, 6, 0, 2, 0, 0, 0, 0
    actor_spawn_53         1, 0, 0xC, 0x263, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 0xB, 0x2000, 0
    actor_place_77         0xA, -1, 5, 0x2000, 0
    actor_place_77         0xB, -1, 0xA, 0x2000, 0
    actor_place_77         0xC, -1, 4, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    actor_set_pose_114     0xB, 1, 4, 0
    actor_set_pose_114     0xC, 1, 4, 0
    wait_frames_11         0x78
    call_6                 L2150
    draw_68                0, 2, 0xA0, 1
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    actor_set_frame_79     0xB, 0, 4, 0
    actor_set_frame_79     0xC, 0, 4, 0
    call_6                 L1ECC
    op80                   9, 0
    op80                   0xA, 0
    op80                   0xB, 0
    op80                   0xC, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    actor_set_pose_114     0xB, 1, 4, 0
    actor_set_pose_114     0xC, 1, 4, 0
    call_6                 L2150
    draw_68                0, 2, 0xA1, 1
    actor_place_77         9, -1, 0xD, 0x2000, 0
    actor_place_77         0xA, -1, 0xC, 0x2000, 0
    actor_place_77         0xB, -1, 3, 0x2000, 0
    actor_place_77         0xC, -1, 9, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    actor_spawn_53         3, 0, 9, 0x25B, 2, 0, 2, 0, 0, 0, 0
    actor_spawn_53         9, 0, 0xA, 0x25D, 2, 0, 2, 0, 0, 0, 0
    actor_spawn_53         0xC, 0, 0xB, 0x25C, 2, 0, 2, 0, 0, 0, 0
    actor_spawn_53         1, 0, 0xC, 0x25D, 6, 0, 2, 0, 0, 0, 0
    actor_spawn_53         8, 0, 0xD, 0x25C, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 2, 0x2000, 0
    actor_place_77         0xA, -1, 7, 0x2000, 0
    actor_place_77         0xB, -1, 0x10, 0x2000, 0
    actor_place_77         0xC, -1, 6, 0x2000, 0
    actor_place_77         0xD, -1, 0xF, 0x2000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    actor_set_pose_114     0xB, 1, 4, 0
    actor_set_pose_114     0xC, 1, 4, 0
    actor_set_pose_114     0xD, 1, 4, 0
    call_6                 L2150
    draw_68                0, 2, 0xA2, 1
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    actor_set_frame_79     0xB, 0, 4, 0
    actor_set_frame_79     0xC, 0, 4, 0
    actor_set_frame_79     0xD, 0, 4, 0
    call_6                 L1ECC
    op80                   9, 0
    op80                   0xA, 0
    op80                   0xB, 0
    op80                   0xC, 0
    op80                   0xD, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    actor_set_pose_114     0xB, 1, 4, 0
    actor_set_pose_114     0xC, 1, 4, 0
    actor_set_pose_114     0xD, 1, 4, 0
    call_6                 L2150
    draw_68                0, 2, 0xA3, 1
    actor_place_77         9, -1, 3, 0x2000, 0
    actor_place_77         0xA, -1, 3, 0x2000, 0
    actor_place_77         0xB, -1, 3, 0x2000, 0
    actor_place_77         0xC, -1, 3, 0x2000, 0
    actor_place_77         0xD, -1, 3, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xD, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xC, 0
    op83                   0xD, 0
    actor_spawn_53         1, 0, 9, 0x258, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 2, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 4, 0
    wait_frames_11         0x3C
    call_6                 L2150
    draw_68                0, 2, 0xA4, 1
    actor_spawn_53         3, 0, 0xA, 0x259, 2, 0, 2, 0, 0, 0, 0
    actor_place_77         0xA, -1, 0xB, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 4, 0
    actor_spawn_53         1, 0, 0xB, 0x25A, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         0xB, -1, 0xA, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 4, 0
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    actor_set_frame_79     0xB, 0, 4, 0
    op80                   9, 0
    op80                   0xA, 0
    op80                   0xB, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    actor_set_pose_114     0xB, 1, 4, 0
    call_6                 L2150
    draw_68                0, 2, 0xA5, 1
    call_6                 L1ECC
    actor_place_77         9, -1, 8, 0x2000, 0
    actor_place_77         0xA, -1, 1, 0x2000, 0
    actor_place_77         0xB, -1, 0xE, 0x2000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    wait_frames_11         0x78
    call_6                 L2150
    wait_frames_11         0xA
    op19                   2, 1
    op95                   0x78
    wait_frames_11         4
    op95                   0x73
    wait_frames_11         4
    op95                   0x6E
    wait_frames_11         4
    op95                   0x69
    wait_frames_11         4
    op95                   0x64
    wait_frames_11         4
    op95                   0x5F
    wait_frames_11         4
    op95                   0x5A
    wait_frames_11         4
    op95                   0x55
    wait_frames_11         4
    op95                   0x50
    wait_frames_11         4
    op95                   0x4B
    wait_frames_11         4
    op95                   0x46
    wait_frames_11         4
    op95                   0x41
    wait_frames_11         4
    op95                   0x3C
    wait_frames_11         4
    op95                   0x37
    wait_frames_11         4
    op95                   0x32
    wait_frames_11         4
    op95                   0x2D
    wait_frames_11         4
    op95                   0x28
    wait_frames_11         4
    op95                   0x23
    wait_frames_11         4
    op95                   0x1E
    wait_frames_11         4
    op95                   0x19
    wait_frames_11         4
    op95                   0x14
    wait_frames_11         4
    op95                   0xF
    wait_frames_11         4
    op95                   0xA
    wait_frames_11         4
    op95                   5
    wait_frames_11         4
    op95                   0
    op41                   -1
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op35                   0
    draw_68                0, 2, 0x97, 1
    op131                  0, 2, 0, 0
    draw_68                0, 2, -1, 0
    op95                   -1
    op27                   5
    draw_68                1, 0, -1, 0
    op41                   -1
    flag_goto_47           L1EA0, 0x453, 0
    obj_destroy_51         0
    warp_70                0x11, 0, 0
L1EA0:
    flag_goto_47           L1EC8, 0x453, 1
    obj_destroy_51         0
    warp_70                0x14, 0x8C, 0
L1EC8:
    ret_7
L1ECC:
    op34                   0, 4, 0x3B, 5, 0x5F
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0xA, 0x5A
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0xF, 0x55
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x14, 0x50
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x19, 0x4B
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x1E, 0x46
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x23, 0x41
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x28, 0x3C
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x2D, 0x37
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x32, 0x32
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x37, 0x2D
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x3C, 0x28
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x41, 0x23
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x46, 0x1E
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x4B, 0x19
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x50, 0x14
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x55, 0xF
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x5A, 0xA
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x5F, 5
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x64, 0
    wait_frames_11         3
    ret_7
L2150:
    op34                   0, 4, 0x3B, 0x5F, 5
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x5A, 0xA
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x55, 0xF
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x50, 0x14
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x4B, 0x19
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x46, 0x1E
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x41, 0x23
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x3C, 0x28
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x37, 0x2D
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x32, 0x32
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x2D, 0x37
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x28, 0x3C
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x23, 0x41
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x1E, 0x46
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x19, 0x4B
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0x14, 0x50
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0xF, 0x55
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0xA, 0x5A
    wait_frames_11         3
    op34                   0, 4, 0x3B, 5, 0x5F
    wait_frames_11         3
    op34                   0, 4, 0x3B, 0, 0x64
    wait_frames_11         3
    draw_68                0, 2, -1, 0
    ret_7
L23E8:
    op19                   0, 0
    op19                   1, 0
    op29                   2, 2
    if_var_goto_21         L2544, 2, 0
    op12                   0, 4
    if_var_goto_21         L2444, 0, 0
    spawn_slot_22          4, L269C
L2444:
    if_var_goto_21         L248C, 0, 1
    spawn_slot_22          2, L269C
    spawn_slot_22          3, L269C
    wait_frames_11         8
    spawn_slot_22          0, L2570
    spawn_slot_22          1, L2570
L248C:
    if_var_goto_21         L24CC, 0, 2
    spawn_slot_22          0, L269C
    spawn_slot_22          1, L269C
    spawn_slot_22          2, L269C
    spawn_slot_22          3, L269C
L24CC:
    if_var_goto_21         L2508, 0, 3
    spawn_slot_22          3, L269C
    spawn_slot_22          4, L269C
    wait_frames_11         8
    spawn_slot_22          1, L2570
L2508:
    spawn_slot_22          7, L2670
    op27                   0
    op27                   1
    op27                   2
    op27                   3
    op27                   4
    op26                   7
L2544:
    if_var_goto_21         L255C, 2, 1
    branch2_2              L256C
L255C:
    wait_frames_11         0
    jump_1                 L23E8
L256C:
    exit_0
L2570:
    op12                   0, 0x40
    op12                   1, 0x20
    op12                   2, 0x1E
    op17                   2, 0x1E
    wait_frames_11         v2
    op17                   0, 0x60
    op17                   1, 0x48
    obj_create_59          1, 0x9D7, 0, v0, 0xC0, 0xF, 0, 0, 0, 1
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
L2670:
    op85                   1, 0xF, 1, 8, 2
    wait_frames_11         0x10
    jump_1                 L2670
L2698:
    exit_0
L269C:
    op12                   0, 0x80
    op17                   0, 0x40
    op12                   1, 0x3C
    op17                   1, 0x5C
    op12                   2, 0x3C
    wait_frames_11         v2
    obj_create_59          1, 0x9D8, 0, v0, 0xC0, 0xE, 0, 0, 0, 1
    sound_play_43          0x5C
    op63                   v0, v1, 0x2333
    op65
    op18                   1, 0x10
    op63                   v0, v1, 0x800
    op29                   1, 2
    if_var_goto_21         L279C, 2, 0
    op12                   3, 3
    op17                   3, v3
    op85                   1, 0xE, 1, 8, v3
    op28                   1, 1
L279C:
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
L27E8:
    op85                   1, 0xE, 1, 8, 2
    wait_frames_11         8
    jump_1                 L27E8
L2810:
    exit_0
L2814:
    op158
    op153                  0, 0
    op176
    op57
L282C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L28CC, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L28AC, 0, 0
    op175                  1
    branch5_5              L28B4
L28AC:
    op175                  0
L28B4:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L28CC:
    wait_frames_11         0
    jump_1                 L282C
L28DC:
    set_handler_55         L28E8
    exit_0
L28E8:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L292C, 0x77, 1
    goto_10                L293C
L292C:
    op57
    set_handler_55         0
    ret_7
L293C:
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
    spawn_slot_22          0, L5930
    wait_frames_11         0x5A
    op26                   0
    call_6                 L2A64
    flag_goto_47           L2A3C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L2A3C:
    flag_goto_47           L2A64, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L2A64:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2A80:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2AB4:
    set_handler_55         L2AC0
    exit_0
L2AC0:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L3050, 0x65, 1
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
    flag_goto_47           L2F88, 0x577, 1
    flag_goto_47           L2F88, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L2F88:
    flag_goto_47           L3028, 0x453, 0
    flag_goto_47           L2FC0, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L2FC0:
    flag_goto_47           L2FE8, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2FE8:
    flag_goto_47           L3010, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L3010:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L3028:
    flag_goto_47           L3050, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3050:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L3074:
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
    if_var_goto_21         L3160, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3160:
    if_var_goto_21         L319C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L319C:
    if_var_goto_21         L3294, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L42B8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L3DC0
L3294:
    set_handler_55         0
    ret_7
L32A0:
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
    if_var_goto_21         L338C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L338C:
    if_var_goto_21         L355C, 0x5000, -1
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
    spawn_slot_22          0, L42F8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L352C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3504, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3504:
    flag_goto_47           L352C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L352C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3DC0
L355C:
    set_handler_55         0
    ret_7
L3568:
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
    if_var_goto_21         L3654, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3654:
    if_var_goto_21         L3824, 0x5000, -1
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
    spawn_slot_22          0, L4338
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L37F4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L37CC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L37CC:
    flag_goto_47           L37F4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L37F4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3DC0
L3824:
    set_handler_55         0
    ret_7
L3830:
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
    if_var_goto_21         L391C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L391C:
    if_var_goto_21         L3AEC, 0x5000, -1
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
    spawn_slot_22          0, L4378
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3ABC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3A94, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3A94:
    flag_goto_47           L3ABC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3ABC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3DC0
L3AEC:
    set_handler_55         0
    ret_7
L3AF8:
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
    if_var_goto_21         L3BE4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3BE4:
    if_var_goto_21         L3DB4, 0x5000, -1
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
    spawn_slot_22          0, L4378
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3D84, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3D5C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3D5C:
    flag_goto_47           L3D84, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3D84:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3DC0
L3DB4:
    set_handler_55         0
    ret_7
L3DC0:
    op19                   1, 0
    op97
    if_var_goto_21         L3DF8, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3DF8:
    if_var_goto_21         L3E20, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L3E20:
    op153                  0, 0
    if_var_goto_21         L3E6C, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L3E6C:
    if_var_goto_21         L3ECC, 1, 0
    flag_goto_47           L3EA4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3EA4:
    flag_goto_47           L3ECC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3ECC:
    if_var_goto_21         L3EF4, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3EF4:
    if_var_goto_21         L3F1C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L3F1C:
    if_var_goto_21         L3F44, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L3F44:
    if_var_goto_21         L3F6C, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L3F6C:
    if_var_goto_21         L3F94, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L3F94:
    if_var_goto_21         L3FBC, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L3FBC:
    if_var_goto_21         L3FE4, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L3FE4:
    if_var_goto_21         L400C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L400C:
    if_var_goto_21         L4034, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L4034:
    if_var_goto_21         L405C, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L405C:
    if_var_goto_21         L4084, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L4084:
    if_var_goto_21         L40AC, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L40AC:
    if_var_goto_21         L40D4, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L40D4:
    if_var_goto_21         L40FC, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L40FC:
    if_var_goto_21         L4124, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L4124:
    if_var_goto_21         L414C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L414C:
    if_var_goto_21         L4174, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L4174:
    if_var_goto_21         L419C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L419C:
    if_var_goto_21         L41C4, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L41C4:
    if_var_goto_21         L41EC, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L41EC:
    if_var_goto_21         L4214, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L4214:
    if_var_goto_21         L423C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L423C:
    if_var_goto_21         L4264, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L4264:
    if_var_goto_21         L428C, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L428C:
    if_var_goto_21         L42B4, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L42B4:
    ret_7
L42B8:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L42F8:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4338:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4378:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L43B8:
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
L4490:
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
L4568:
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
L4640:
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
L4718:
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
L47F0:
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
L48C8:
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
L49A0:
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
L4A78:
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
L4B50:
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
L4C28:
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
L4D00:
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
L4DD8:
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
L4F6C:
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
L5100:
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
    spawn_slot_22          0, L51FC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L51FC:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5238:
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
    spawn_slot_22          0, L5334
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5334:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5370:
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
    spawn_slot_22          0, L55D8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L55D8:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L5614:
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
    spawn_slot_22          0, L587C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L587C:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L58B8:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L58F4:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L5930:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5980:
    exit_0
.data
; data tables
    .word 0xD00010, 0xF00D0, 0xD00130, 0x1C8000E, 0xD00D0, 0xD00020, 0x38000C, 0xB00D0
    .word 0xD000DC, 0x124000A, 0x900D0, 0xD00050, 0x1B00008, 0x700D0, 0xD000E8, 0x1180006
    .word 0x500D0, 0xD000F4, 0x10C0004, 0x300D0, 0xD00068, 0x1000002, 0x100D0, 0xD00198
    .word 0x800000, 0xFFFF0020
    .byte 0xFF, 0xFF
