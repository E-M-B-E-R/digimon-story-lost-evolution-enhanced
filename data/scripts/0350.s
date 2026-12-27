; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5984, 0x59EC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x105, 0, 0
    call_6                 L0058
    call_6                 L2A80
    goto_10                L2814
L0058:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x81, 0
    var_set_19             2, 0
    camera_set_72          0x80, 0x20, 0, 0
    wait_camera_73         0
    wait_frames_11         5
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    music_play_41          2    ;= "bm002: Heritage Cape, map 6500"
    spawn_slot_22          5, L23E8
    wait_frames_11         0x3C
    image_show_68          0, 2, 0x8A, 1
    image_set_position_131 0, 2, -128, -16
    blend_set_34           0, 4, 0x3B, 0, 0x64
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
    image_show_68          0, 2, 0x8B, 1
    actor_set_frame_79     9, 0, -1, 0
    actor_set_frame_79     0xA, 0, -1, 0
    call_6                 L1ECC
    wait_frames_11         0x82
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    call_6                 L2150
    image_show_68          0, 2, 0x8C, 1
    actor_place_77         9, -1, 1, 0x2000, 0
    actor_place_77         0xA, -1, 3, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    wait_frames_11         0x96
    call_6                 L2150
    image_show_68          0, 2, 0x8D, 1
    actor_spawn_53         1, 0, 9, 0x254, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 3, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    actor_remove_83        9, 0
    wait_frames_11         0x96
    call_6                 L2150
    image_show_68          0, 2, 0x8E, 1
    actor_spawn_53         1, 0, 9, 0x255, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 3, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    actor_remove_83        9, 0
    wait_frames_11         0x78
    call_6                 L2150
    image_show_68          0, 2, 0x8F, 1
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
    image_show_68          0, 2, 0x90, 1
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    call_6                 L1ECC
    actor_wait_anim_80     9, 0
    actor_wait_anim_80     0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    call_6                 L2150
    image_show_68          0, 2, 0x91, 1
    actor_place_77         9, -1, 8, 0x2000, 0
    actor_place_77         0xA, -1, 1, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    wait_frames_11         0xA
    actor_spawn_53         1, 0, 9, 0x256, 6, 0, 2, 0, 0, 0, 0
    actor_spawn_53         8, 0, 0xA, 0x257, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 9, 0x2000, 0
    actor_place_77         0xA, -1, 3, 0x2000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    wait_frames_11         0xA
    call_6                 L2150
    image_show_68          0, 2, 0x92, 1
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
    image_show_68          0, 2, 0x93, 1
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    call_6                 L1ECC
    actor_wait_anim_80     0xA, 0
    actor_set_pose_114     0xA, 1, 4, 0
    actor_wait_anim_80     9, 0
    actor_set_pose_114     9, 1, 4, 0
    call_6                 L2150
    image_show_68          0, 2, 0x94, 1
    actor_place_77         9, -1, 1, 0x2000, 0
    actor_place_77         0xA, -1, 8, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    wait_frames_11         0x96
    call_6                 L2150
    image_show_68          0, 2, 0x95, 1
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
    image_show_68          0, 2, 0x96, 1
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    call_6                 L1ECC
    actor_wait_anim_80     9, 0
    actor_wait_anim_80     0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    wait_frames_11         0x3C
    call_6                 L2150
    image_show_68          0, 2, 0x97, 1
    actor_place_77         9, -1, 9, 0x2000, 0
    actor_place_77         0xA, -1, 3, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_spawn_53         1, 0, 9, 0x266, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 3, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_remove_83        9, 0
    wait_frames_11         0x5A
    call_6                 L2150
    image_show_68          0, 2, 0x98, 1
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
    actor_wait_anim_80     9, 0
    actor_wait_anim_80     0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    call_6                 L2150
    image_show_68          0, 2, 0x99, 1
    actor_place_77         9, -1, 8, 0x2000, 0
    actor_place_77         0xA, -1, 1, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    wait_frames_11         0x78
    call_6                 L2150
    image_show_68          0, 2, 0x9A, 1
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
    image_show_68          0, 2, 0x9B, 1
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    call_6                 L1ECC
    actor_wait_anim_80     9, 0
    actor_wait_anim_80     0xA, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    call_6                 L2150
    image_show_68          0, 2, 0x9C, 1
    actor_place_77         9, -1, 8, 0x2000, 0
    actor_place_77         0xA, -1, 1, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    wait_frames_11         0xB4
    call_6                 L2150
    image_show_68          0, 2, 0x9D, 1
    actor_spawn_53         1, 0, 9, 0x262, 6, 0, 2, 0, 0, 0, 0
    actor_spawn_53         8, 0, 0xA, 0x261, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 9, 0x2000, 0
    actor_place_77         0xA, -1, 3, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    wait_frames_11         0x78
    call_6                 L2150
    image_show_68          0, 2, 0x9E, 1
    actor_spawn_53         3, 0, 9, 0x25F, 2, 0, 2, 0, 0, 0, 0
    actor_spawn_53         9, 0, 0xA, 0x263, 2, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 8, 0x2000, 0
    actor_place_77         0xA, -1, 1, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    wait_frames_11         0x78
    call_6                 L2150
    image_show_68          0, 2, 0x9F, 1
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
    image_show_68          0, 2, 0xA0, 1
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    actor_set_frame_79     0xB, 0, 4, 0
    actor_set_frame_79     0xC, 0, 4, 0
    call_6                 L1ECC
    actor_wait_anim_80     9, 0
    actor_wait_anim_80     0xA, 0
    actor_wait_anim_80     0xB, 0
    actor_wait_anim_80     0xC, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    actor_set_pose_114     0xB, 1, 4, 0
    actor_set_pose_114     0xC, 1, 4, 0
    call_6                 L2150
    image_show_68          0, 2, 0xA1, 1
    actor_place_77         9, -1, 0xD, 0x2000, 0
    actor_place_77         0xA, -1, 0xC, 0x2000, 0
    actor_place_77         0xB, -1, 3, 0x2000, 0
    actor_place_77         0xC, -1, 9, 0x2000, 0
    call_6                 L1ECC
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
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
    image_show_68          0, 2, 0xA2, 1
    actor_set_frame_79     9, 0, 4, 0
    actor_set_frame_79     0xA, 0, 4, 0
    actor_set_frame_79     0xB, 0, 4, 0
    actor_set_frame_79     0xC, 0, 4, 0
    actor_set_frame_79     0xD, 0, 4, 0
    call_6                 L1ECC
    actor_wait_anim_80     9, 0
    actor_wait_anim_80     0xA, 0
    actor_wait_anim_80     0xB, 0
    actor_wait_anim_80     0xC, 0
    actor_wait_anim_80     0xD, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    actor_set_pose_114     0xB, 1, 4, 0
    actor_set_pose_114     0xC, 1, 4, 0
    actor_set_pose_114     0xD, 1, 4, 0
    call_6                 L2150
    image_show_68          0, 2, 0xA3, 1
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
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_spawn_53         1, 0, 9, 0x258, 6, 0, 2, 0, 0, 0, 0
    actor_place_77         9, -1, 2, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 4, 0
    wait_frames_11         0x3C
    call_6                 L2150
    image_show_68          0, 2, 0xA4, 1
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
    actor_wait_anim_80     9, 0
    actor_wait_anim_80     0xA, 0
    actor_wait_anim_80     0xB, 0
    actor_set_pose_114     9, 1, 4, 0
    actor_set_pose_114     0xA, 1, 4, 0
    actor_set_pose_114     0xB, 1, 4, 0
    call_6                 L2150
    image_show_68          0, 2, 0xA5, 1
    call_6                 L1ECC
    actor_place_77         9, -1, 8, 0x2000, 0
    actor_place_77         0xA, -1, 1, 0x2000, 0
    actor_place_77         0xB, -1, 0xE, 0x2000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    wait_frames_11         0x78
    call_6                 L2150
    wait_frames_11         0xA
    var_set_19             2, 1
    music_volume_95        0x78
    wait_frames_11         4
    music_volume_95        0x73
    wait_frames_11         4
    music_volume_95        0x6E
    wait_frames_11         4
    music_volume_95        0x69
    wait_frames_11         4
    music_volume_95        0x64
    wait_frames_11         4
    music_volume_95        0x5F
    wait_frames_11         4
    music_volume_95        0x5A
    wait_frames_11         4
    music_volume_95        0x55
    wait_frames_11         4
    music_volume_95        0x50
    wait_frames_11         4
    music_volume_95        0x4B
    wait_frames_11         4
    music_volume_95        0x46
    wait_frames_11         4
    music_volume_95        0x41
    wait_frames_11         4
    music_volume_95        0x3C
    wait_frames_11         4
    music_volume_95        0x37
    wait_frames_11         4
    music_volume_95        0x32
    wait_frames_11         4
    music_volume_95        0x2D
    wait_frames_11         4
    music_volume_95        0x28
    wait_frames_11         4
    music_volume_95        0x23
    wait_frames_11         4
    music_volume_95        0x1E
    wait_frames_11         4
    music_volume_95        0x19
    wait_frames_11         4
    music_volume_95        0x14
    wait_frames_11         4
    music_volume_95        0xF
    wait_frames_11         4
    music_volume_95        0xA
    wait_frames_11         4
    music_volume_95        5
    wait_frames_11         4
    music_volume_95        0
    music_play_41          -1    ;= "stop"
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    blend_off_35           0
    image_show_68          0, 2, 0x97, 1
    image_set_position_131 0, 2, 0, 0
    image_show_68          0, 2, -1, 0
    music_volume_95        -1
    slot_wait_27           5
    image_show_68          1, 0, -1, 0
    music_play_41          -1    ;= "stop"
    if_flag_47             L1EA0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0x11, 0, 0    ;= "map 1043"
L1EA0:
    if_flag_47             L1EC8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0x14, 0x8C, 0    ;= "Digibase Front, map 1100"
L1EC8:
    ret_7
L1ECC:
    blend_set_34           0, 4, 0x3B, 5, 0x5F
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0xA, 0x5A
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0xF, 0x55
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x14, 0x50
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x19, 0x4B
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x1E, 0x46
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x23, 0x41
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x28, 0x3C
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x2D, 0x37
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x32, 0x32
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x37, 0x2D
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x3C, 0x28
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x41, 0x23
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x46, 0x1E
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x4B, 0x19
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x50, 0x14
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x55, 0xF
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x5A, 0xA
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x5F, 5
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x64, 0
    wait_frames_11         3
    ret_7
L2150:
    blend_set_34           0, 4, 0x3B, 0x5F, 5
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x5A, 0xA
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x55, 0xF
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x50, 0x14
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x4B, 0x19
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x46, 0x1E
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x41, 0x23
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x3C, 0x28
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x37, 0x2D
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x32, 0x32
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x2D, 0x37
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x28, 0x3C
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x23, 0x41
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x1E, 0x46
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x19, 0x4B
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0x14, 0x50
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0xF, 0x55
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0xA, 0x5A
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 5, 0x5F
    wait_frames_11         3
    blend_set_34           0, 4, 0x3B, 0, 0x64
    wait_frames_11         3
    image_show_68          0, 2, -1, 0
    ret_7
L23E8:
    var_set_19             0, 0
    var_set_19             1, 0
    parent_var_get_29      2, 2
    if_var_21              L2544, 2, 0
    var_random_12          0, 4
    if_var_21              L2444, 0, 0
    spawn_slot_22          4, L269C
L2444:
    if_var_21              L248C, 0, 1
    spawn_slot_22          2, L269C
    spawn_slot_22          3, L269C
    wait_frames_11         8
    spawn_slot_22          0, L2570
    spawn_slot_22          1, L2570
L248C:
    if_var_21              L24CC, 0, 2
    spawn_slot_22          0, L269C
    spawn_slot_22          1, L269C
    spawn_slot_22          2, L269C
    spawn_slot_22          3, L269C
L24CC:
    if_var_21              L2508, 0, 3
    spawn_slot_22          3, L269C
    spawn_slot_22          4, L269C
    wait_frames_11         8
    spawn_slot_22          1, L2570
L2508:
    spawn_slot_22          7, L2670
    slot_wait_27           0
    slot_wait_27           1
    slot_wait_27           2
    slot_wait_27           3
    slot_wait_27           4
    slot_stop_26           7
L2544:
    if_var_21              L255C, 2, 1
    jump_2                 L256C
L255C:
    wait_frames_11         0
    jump_1                 L23E8
L256C:
    exit_0
L2570:
    var_random_12          0, 0x40
    var_random_12          1, 0x20
    var_random_12          2, 0x1E
    var_add_17             2, 0x1E
    wait_frames_11         v2
    var_add_17             0, 0x60
    var_add_17             1, 0x48
    obj_create_59          1, 0x9D7, 0, v0, 0xC0, 0xF, 0, 0, 0, 1
    sound_play_43          0x5C    ;= "se324"
    obj_move_63            v0, v1, 0x1B33
    obj_wait_move_65
    var_sub_18             1, 0x10
    obj_move_63            v0, v1, 0x800
    obj_set_anim_60        1, 1
    obj_wait_anim_61
    wait_frames_11         0x28
    obj_set_anim_60        2, 1
    wait_frames_11         0x1E
    sound_play_43          0x5D    ;= "se325"
    wait_frames_11         0x28
    sound_play_43          0x66    ;= "se334"
    obj_wait_anim_61
    exit_0
L2670:
    palette_rotate_85      1, 0xF, 1, 8, 2
    wait_frames_11         0x10
    jump_1                 L2670
L2698:
    exit_0
L269C:
    var_random_12          0, 0x80
    var_add_17             0, 0x40
    var_random_12          1, 0x3C
    var_add_17             1, 0x5C
    var_random_12          2, 0x3C
    wait_frames_11         v2
    obj_create_59          1, 0x9D8, 0, v0, 0xC0, 0xE, 0, 0, 0, 1
    sound_play_43          0x5C    ;= "se324"
    obj_move_63            v0, v1, 0x2333
    obj_wait_move_65
    var_sub_18             1, 0x10
    obj_move_63            v0, v1, 0x800
    parent_var_get_29      1, 2
    if_var_21              L279C, 2, 0
    var_random_12          3, 3
    var_add_17             3, v3
    palette_rotate_85      1, 0xE, 1, 8, v3
    parent_var_set_28      1, 1
L279C:
    obj_set_anim_60        1, 1
    obj_wait_anim_61
    wait_frames_11         0x28
    obj_set_anim_60        2, 1
    wait_frames_11         0x1E
    sound_play_43          0x5D    ;= "se325"
    wait_frames_11         0x28
    sound_play_43          0x66    ;= "se334"
    obj_wait_anim_61
    exit_0
L27E8:
    palette_rotate_85      1, 0xE, 1, 8, 2
    wait_frames_11         8
    jump_1                 L27E8
L2810:
    exit_0
L2814:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L282C:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L28CC, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L28AC, 0, 0
    digireport_175         1
    jump_5                 L28B4
L28AC:
    digireport_175         0
L28B4:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L28CC:
    wait_frames_11         0
    jump_1                 L282C
L28DC:
    set_handler_55         L28E8
    exit_0
L28E8:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L292C, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L293C
L292C:
    control_on_57
    set_handler_55         0
    ret_7
L293C:
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    spawn_slot_22          0, L5930
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L2A64
    if_flag_47             L2A3C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L2A3C:
    if_flag_47             L2A64, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L2A64:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2A80:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2AB4:
    set_handler_55         L2AC0
    exit_0
L2AC0:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L3050, 0x65, 1    ;= "battle lost"
    image_show_68          1, 0, 0x10, 0
    party_actors_remove_126
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x18, 0, 0
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    actor_set_frame_79     0, 0x35, -1, 0
    actor_shadow_134       0, 0, 0
    screen_fade_86         0, 1, 0x10
    fade_on_player_109
    wait_frames_11         0x1E
    sound_play_43          0x8A    ;= "se370"
    sound_wait_44          0x8A    ;= "se370"
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x16, 0, 1
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x14, 0, 2
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x12, 0, 3
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0x10, 0, 4
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0xE, 0, 5
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0xC, 0, 6
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 0xA, 0, 7
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 8, 0, 8
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 6, 0, 9
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 4, 0, 0xA
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    image_show_part_89     0, 0, -1, 0, 0, 0, 0x20, 2, 0, 0xB
    wait_frames_11         4
    image_show_68          0, 0, 0x12, 0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    image_show_68          0, 0, -1, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    image_show_68          1, 0, -1, 0
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L2F88, 0x577, 1
    if_flag_47             L2F88, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L2F88:
    if_flag_47             L3028, 0x453, 0    ;= "story finished"
    if_flag_47             L2FC0, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L2FC0:
    if_flag_47             L2FE8, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2FE8:
    if_flag_47             L3010, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L3010:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L3028:
    if_flag_47             L3050, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3050:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L3074:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L3160, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3160:
    if_var_21              L319C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L319C:
    if_var_21              L3294, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L42B8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L3DC0
L3294:
    set_handler_55         0
    ret_7
L32A0:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L338C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L338C:
    if_var_21              L355C, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    obj_create_59          0, 0x9D9, 0, 0x1F2, 0x28, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F    ;= "se343"
    obj_move_63            0x170, 0x6A, 0x2000
    obj_set_anim_60        1, 1
    obj_wait_move_65
    obj_set_anim_60        0, 0
    sound_play_43          0x277F    ;= "stop se343"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L42F8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L352C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3504, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3504:
    if_flag_47             L352C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L352C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3DC0
L355C:
    set_handler_55         0
    ret_7
L3568:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L3654, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3654:
    if_var_21              L3824, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    obj_create_59          0, 0x9D9, 0, 0x140, 0x10, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F    ;= "se343"
    obj_move_63            0x92, 0x6A, 0x2000
    obj_set_anim_60        1, 1
    obj_wait_move_65
    obj_set_anim_60        0, 0
    sound_play_43          0x277F    ;= "stop se343"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L4338
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L37F4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L37CC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L37CC:
    if_flag_47             L37F4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L37F4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3DC0
L3824:
    set_handler_55         0
    ret_7
L3830:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L391C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L391C:
    if_var_21              L3AEC, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    obj_create_59          0, 0x9D9, 0, 0x1E6, 0x18, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F    ;= "se343"
    obj_move_63            0x150, 0x6A, 0x2000
    obj_set_anim_60        1, 1
    obj_wait_move_65
    obj_set_anim_60        0, 0
    sound_play_43          0x277F    ;= "stop se343"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L4378
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3ABC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3A94, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3A94:
    if_flag_47             L3ABC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3ABC:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3DC0
L3AEC:
    set_handler_55         0
    ret_7
L3AF8:
    control_off_58
    var_set_19             0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    world_menu_119         0
    if_var_21              L3BE4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3BE4:
    if_var_21              L3DB4, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    obj_create_59          0, 0x9D9, 0, 0x1C0, 0x30, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F    ;= "se343"
    obj_move_63            0x150, 0x6A, 0x2000
    obj_set_anim_60        1, 1
    obj_wait_move_65
    obj_set_anim_60        0, 0
    sound_play_43          0x277F    ;= "stop se343"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L4378
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3D84, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3D5C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3D5C:
    if_flag_47             L3D84, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3D84:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3DC0
L3DB4:
    set_handler_55         0
    ret_7
L3DC0:
    var_set_19             1, 0
    music_save_97
    if_var_21              L3DF8, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L3DF8:
    if_var_21              L3E20, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L3E20:
    field_screen_153       0, 0
    if_var_21              L3E6C, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L3E6C:
    if_var_21              L3ECC, 1, 0
    if_flag_47             L3EA4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3EA4:
    if_flag_47             L3ECC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3ECC:
    if_var_21              L3EF4, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L3EF4:
    if_var_21              L3F1C, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L3F1C:
    if_var_21              L3F44, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L3F44:
    if_var_21              L3F6C, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L3F6C:
    if_var_21              L3F94, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L3F94:
    if_var_21              L3FBC, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L3FBC:
    if_var_21              L3FE4, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L3FE4:
    if_var_21              L400C, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L400C:
    if_var_21              L4034, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L4034:
    if_var_21              L405C, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L405C:
    if_var_21              L4084, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L4084:
    if_var_21              L40AC, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L40AC:
    if_var_21              L40D4, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L40D4:
    if_var_21              L40FC, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L40FC:
    if_var_21              L4124, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L4124:
    if_var_21              L414C, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L414C:
    if_var_21              L4174, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L4174:
    if_var_21              L419C, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L419C:
    if_var_21              L41C4, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L41C4:
    if_var_21              L41EC, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L41EC:
    if_var_21              L4214, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L4214:
    if_var_21              L423C, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L423C:
    if_var_21              L4264, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L4264:
    if_var_21              L428C, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L428C:
    if_var_21              L42B4, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L42B4:
    ret_7
L42B8:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L42F8:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4338:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4378:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L43B8:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4490:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4568:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4640:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4718:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -32, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L47F0:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x20, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L48C8:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -64, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L49A0:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x40, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4A78:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x2A, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4B50:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4C28:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4D00:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x2A, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4DD8:
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0, 0x2C, -1, 0
    actor_wait_anim_80     0, 0
    actor_shadow_134       0, 0, 0
    sound_play_43          0x1C    ;= "se105: jump (inferred)"
    actor_move_rel_76      0, -1, 8, -4, 0x2000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 8, 4, 0x2000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 0, 0x38, 0x3000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_set_frame_79     0, 0x2F, 1, 0
    actor_wait_anim_80     0, 0
    actor_move_rel_76      0, -1, 0x10, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4F6C:
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0, 0x2D, -1, 0
    actor_wait_anim_80     0, 0
    actor_shadow_134       0, 0, 0
    sound_play_43          0x1C    ;= "se105: jump (inferred)"
    actor_move_rel_76      0, -1, -8, -4, 0x2000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, -8, 4, 0x2000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 0, 0x38, 0x3000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_shadow_134       0, 0, 1
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_set_frame_79     0, 0x30, 1, 0
    actor_wait_anim_80     0, 0
    actor_move_rel_76      0, -1, -16, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L5100:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x384, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L51FC
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L51FC:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5238:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x385, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L5334
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5334:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5370:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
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
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L55D8:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L5614:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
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
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L587C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L58B8:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L58F4:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L5930:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5980:
    exit_0
.data
.points  ; id, x, y
    .point 16, 208, 208
    .point 15, 304, 208
    .point 14, 456, 208
    .point 13, 32, 208
    .point 12, 56, 208
    .point 11, 220, 208
    .point 10, 292, 208
    .point 9, 80, 208
    .point 8, 432, 208
    .point 7, 232, 208
    .point 6, 280, 208
    .point 5, 244, 208
    .point 4, 268, 208
    .point 3, 104, 208
    .point 2, 256, 208
    .point 1, 408, 208
    .point 0, 128, 32
.areas  ; id, then the x, y of 4 corners, clockwise
