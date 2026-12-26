; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x7A18, 0x7A68, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xF, 0, 0
    flags_all_goto_48      L006C, 2, 0x44F, 1, 0x4B7, 0
    op41                   0x2D
    branch5_5              L0074
L006C:
    op41                   8
L0074:
    op69                   L4970
    flag_goto_47           L00B4, 0x44F, 1
    flag_goto_47           L00B4, 0x4B5, 1
    flag_goto_47           L00B4, 0x4B6, 0
    call_6                 L0754
L00B4:
    call_6                 L0728
    call_6                 L00E4
    op54                   4, 0, 0
    call_6                 L4B14
    goto_10                L48A8
L00E4:
    flag_goto_47           L0134, 0x5DE, 1
    flag_goto_47           L0134, 0x5E1, 0
    actor_spawn_53         0x190, L0B64, 0x18, 0x1B4, 5, 1, 7, 2, 0, 0, 0
L0134:
    flag_goto_47           L0184, 0x5E8, 1
    flag_goto_47           L0184, 0x5EC, 0
    actor_spawn_53         0x190, L0F44, 0x18, 0x196, 5, 1, 7, 2, 0, 0, 0
L0184:
    flag_goto_47           L01D4, 0x5F2, 1
    flag_goto_47           L01D4, 0x5F6, 0
    actor_spawn_53         0x190, L1268, 0x18, 0x1A3, 5, 1, 7, 2, 0, 0, 0
L01D4:
    flag_goto_47           L0224, 0x5FC, 1
    flag_goto_47           L0224, 0x600, 0
    actor_spawn_53         0x190, L1624, 0x18, 0x1D6, 5, 1, 7, 2, 0, 0, 0
L0224:
    flag_goto_47           L0274, 0x660, 1
    flag_goto_47           L0274, 0x663, 0
    actor_spawn_53         0x190, L18C0, 0x18, 0x1C7, 5, 1, 7, 2, 0, 0, 0
L0274:
    flag_goto_47           L02C4, 0x66A, 1
    flag_goto_47           L02C4, 0x66D, 0
    actor_spawn_53         0x190, L1B5C, 0x18, 0x1C9, 5, 1, 7, 2, 0, 0, 0
L02C4:
    flag_goto_47           L0314, 0x674, 1
    flag_goto_47           L0314, 0x679, 0
    actor_spawn_53         0x190, L1E04, 0x18, 0x1CB, 5, 1, 7, 2, 0, 0, 0
L0314:
    flag_goto_47           L0364, 0x67E, 1
    flag_goto_47           L0364, 0x680, 0
    actor_spawn_53         0x190, L20AC, 0x18, 0x1D7, 5, 1, 7, 2, 0, 0, 0
L0364:
    flag_goto_47           L03D4, 0x681, 1
    flag_goto_47           L03D4, 0x682, 1
    flag_goto_47           L03D4, 0x683, 1
    flag_goto_47           L03D4, 0x684, 0
    actor_spawn_53         0x190, L20AC, 0x18, 0x1D7, 5, 1, 7, 2, 0, 0, 0
L03D4:
    flag_goto_47           L0424, 0x6E2, 1
    flag_goto_47           L0424, 0x6E4, 0
    actor_spawn_53         0x190, L239C, 0x18, 0x1E6, 5, 1, 7, 2, 0, 0, 0
L0424:
    flag_goto_47           L0474, 0x6E6, 1
    flag_goto_47           L0474, 0x6E7, 0
    actor_spawn_53         0x190, L239C, 0x18, 0x1E6, 5, 1, 7, 2, 0, 0, 0
L0474:
    flag_goto_47           L04C4, 0x6EC, 1
    flag_goto_47           L04C4, 0x6F1, 0
    actor_spawn_53         0x190, L2638, 0x18, 0x1E8, 5, 1, 7, 2, 0, 0, 0
L04C4:
    flag_goto_47           L0514, 0x6F6, 1
    flag_goto_47           L0514, 0x6FB, 0
    actor_spawn_53         0x190, L28D4, 0x18, 0x1AB, 5, 1, 7, 2, 0, 0, 0
L0514:
    flag_goto_47           L0564, 0x700, 1
    flag_goto_47           L0564, 0x707, 0
    actor_spawn_53         0x190, L2B70, 0x18, 0x1ED, 5, 1, 7, 2, 0, 0, 0
L0564:
    flag_goto_47           L05B4, 0xB9B, 1
    flag_goto_47           L05B4, 0xB9F, 0
    actor_spawn_53         0x190, L2E80, 0x18, 0x24B, 5, 1, 7, 2, 0, 0, 0
L05B4:
    flag_goto_47           L0604, 0xBA2, 1
    flag_goto_47           L0604, 0xBA6, 0
    actor_spawn_53         0x190, L31B4, 0x18, 0x24C, 5, 1, 7, 2, 0, 0, 0
L0604:
    flag_goto_47           L0654, 0xBA9, 1
    flag_goto_47           L0654, 0xBAD, 0
    actor_spawn_53         0x190, L34E8, 0x18, 0x24D, 5, 1, 7, 2, 0, 0, 0
L0654:
    flag_goto_47           L06A4, 0xBB0, 1
    flag_goto_47           L06A4, 0xBB4, 0
    actor_spawn_53         0x190, L381C, 0x18, 0x24E, 5, 1, 7, 2, 0, 0, 0
L06A4:
    flag_goto_47           L06E4, 0x4B9, 1
    actor_spawn_53         0x6B, L412C, 0x12, 0x1A6, 1, 1, 7, 2, 0, 0, 0
L06E4:
    flag_goto_47           L0724, 0x4B9, 1
    actor_spawn_53         0x6C, L3B50, 0x13, 0x197, 5, 1, 7, 2, 0, 0, 0
L0724:
    ret_7
L0728:
    op52                   0, L4850, 1, 0
    op52                   1, L487C, 1, 0
    ret_7
L0754:
    op88                   3, 0x1F
    op58
    op153                  3, 0
    op88                   1, 0x1F
    draw_68                1, 0, 0x10, 0
    actor_spawn_53         0, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x1A6, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 1, 0
    flag_set_45            0x4B6
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    op71                   8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x197
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x198
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x66, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x199
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x19A
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    op83                   9, 0
    wait_frames_11         0x1E
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    op83                   8, 0
    op83                   0xA, 0
    draw_68                1, 0, -1, 0
    op153                  0, 0
    obj_destroy_51         0
    warp_70                0xB, 0x69, 0
    ret_7
L0B64:
    flag_goto_47           L0BA0, 0x5DE, 1
    flag_goto_47           L0BA0, 0x5DF, 0
    flag_goto_47           L0BA0, 0x12E, 0
    set_handler_55         L0C54
    run_handler_56
L0BA0:
    flag_goto_47           L0BCC, 0x5DF, 1
    flag_goto_47           L0BCC, 0x5E0, 0
    set_handler_55         L0D40
    run_handler_56
L0BCC:
    flag_goto_47           L0C08, 0x5DE, 1
    flag_goto_47           L0C08, 0x5DF, 0
    flag_goto_47           L0C08, 0x12E, 1
    set_handler_55         L0DA0
    run_handler_56
L0C08:
    flag_goto_47           L0C34, 0x5E0, 1
    flag_goto_47           L0C34, 0x5E1, 0
    set_handler_55         L0E08
    run_handler_56
L0C34:
    flag_goto_47           L0C50, 0x5E1, 1
    set_handler_55         L0EE4
    run_handler_56
L0C50:
    exit_0
L0C54:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1B4, 0x905
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x3A2, 1
    say_93                 0, 0, 0x906
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1B4, 0x907
    textbox_close_92
    flag_set_45            0x5DF
    op118                  2
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0D40:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1B4, 0x908
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0DA0:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1B4, 0x909
    textbox_close_92
    flag_set_45            0x5DF
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0E08:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1B4, 0x90A
    textbox_close_92
    give_item_121          0x318, -1
    flag_set_45            0x5E1
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0EE4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1B4, 0x90C
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0F44:
    flag_goto_47           L0F70, 0x5E8, 1
    flag_goto_47           L0F70, 0x5E9, 0
    set_handler_55         L0FE8
    run_handler_56
L0F70:
    flag_goto_47           L0F9C, 0x5E9, 1
    flag_goto_47           L0F9C, 0x5EB, 0
    set_handler_55         L10CC
    run_handler_56
L0F9C:
    flag_goto_47           L0FC8, 0x5EB, 1
    flag_goto_47           L0FC8, 0x5EC, 0
    set_handler_55         L112C
    run_handler_56
L0FC8:
    flag_goto_47           L0FE4, 0x5EC, 1
    set_handler_55         L1208
    run_handler_56
L0FE4:
    exit_0
L0FE8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x196, 0x90E
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x319, 1
    say_93                 0, 0, 0x90F
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x196, 0x910
    textbox_close_92
    flag_set_45            0x5E9
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L10CC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x196, 0x911
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L112C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x196, 0x912
    textbox_close_92
    give_item_121          0x31A, -1
    flag_set_45            0x5EC
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1208:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x196, 0x914
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1268:
    flag_goto_47           L12A4, 0x5F2, 1
    flag_goto_47           L12A4, 0x5F3, 0
    flag_goto_47           L12A4, 0x12F, 0
    set_handler_55         L1358
    run_handler_56
L12A4:
    flag_goto_47           L12D0, 0x5F3, 1
    flag_goto_47           L12D0, 0x5F5, 0
    set_handler_55         L1420
    run_handler_56
L12D0:
    flag_goto_47           L130C, 0x5F2, 1
    flag_goto_47           L130C, 0x5F3, 0
    flag_goto_47           L130C, 0x12F, 1
    set_handler_55         L1480
    run_handler_56
L130C:
    flag_goto_47           L1338, 0x5F5, 1
    flag_goto_47           L1338, 0x5F6, 0
    set_handler_55         L14E8
    run_handler_56
L1338:
    flag_goto_47           L1354, 0x5F6, 1
    set_handler_55         L15C4
    run_handler_56
L1354:
    exit_0
L1358:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1A3, 0x91B
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x3A3, 1
    say_93                 0, 0, 0x91C
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x5F3
    op118                  3
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1420:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1A3, 0x91D
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1480:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1A3, 0x91E
    textbox_close_92
    flag_set_45            0x5F3
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L14E8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1A3, 0x91F
    textbox_close_92
    give_item_121          0x34E, -1
    flag_set_45            0x5F6
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L15C4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1A3, 0x921
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1624:
    flag_goto_47           L1650, 0x5FC, 1
    flag_goto_47           L1650, 0x5FD, 0
    set_handler_55         L16C8
    run_handler_56
L1650:
    flag_goto_47           L167C, 0x5FD, 1
    flag_goto_47           L167C, 0x5FF, 0
    set_handler_55         L1730
    run_handler_56
L167C:
    flag_goto_47           L16A8, 0x5FF, 1
    flag_goto_47           L16A8, 0x600, 0
    set_handler_55         L1790
    run_handler_56
L16A8:
    flag_goto_47           L16C4, 0x600, 1
    set_handler_55         L1860
    run_handler_56
L16C4:
    exit_0
L16C8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D6, 0x926
    textbox_close_92
    flag_set_45            0x5FD
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1730:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D6, 0x927
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1790:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D6, 0x928
    textbox_close_92
    flag_set_45            0x600
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1860:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D6, 0x929
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L18C0:
    flag_goto_47           L18EC, 0x660, 1
    flag_goto_47           L18EC, 0x661, 0
    set_handler_55         L1964
    run_handler_56
L18EC:
    flag_goto_47           L1918, 0x661, 1
    flag_goto_47           L1918, 0x662, 0
    set_handler_55         L19CC
    run_handler_56
L1918:
    flag_goto_47           L1944, 0x662, 1
    flag_goto_47           L1944, 0x663, 0
    set_handler_55         L1A2C
    run_handler_56
L1944:
    flag_goto_47           L1960, 0x663, 1
    set_handler_55         L1AFC
    run_handler_56
L1960:
    exit_0
L1964:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C7, 0x980
    textbox_close_92
    flag_set_45            0x661
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L19CC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C7, 0x981
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1A2C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C7, 0x982
    textbox_close_92
    flag_set_45            0x663
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1AFC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C7, 0x983
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1B5C:
    flag_goto_47           L1B88, 0x66A, 1
    flag_goto_47           L1B88, 0x66B, 0
    set_handler_55         L1C00
    run_handler_56
L1B88:
    flag_goto_47           L1BB4, 0x66B, 1
    flag_goto_47           L1BB4, 0x66C, 0
    set_handler_55         L1C68
    run_handler_56
L1BB4:
    flag_goto_47           L1BE0, 0x66C, 1
    flag_goto_47           L1BE0, 0x66D, 0
    set_handler_55         L1CC8
    run_handler_56
L1BE0:
    flag_goto_47           L1BFC, 0x66D, 1
    set_handler_55         L1DA4
    run_handler_56
L1BFC:
    exit_0
L1C00:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C9, 0x987
    textbox_close_92
    flag_set_45            0x66B
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1C68:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C9, 0x988
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1CC8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C9, 0x989
    textbox_close_92
    give_item_121          0x321, -1
    flag_set_45            0x66D
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1DA4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C9, 0x98B
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1E04:
    flag_goto_47           L1E30, 0x674, 1
    flag_goto_47           L1E30, 0x675, 0
    set_handler_55         L1EA8
    run_handler_56
L1E30:
    flag_goto_47           L1E5C, 0x675, 1
    flag_goto_47           L1E5C, 0x678, 0
    set_handler_55         L1F10
    run_handler_56
L1E5C:
    flag_goto_47           L1E88, 0x678, 1
    flag_goto_47           L1E88, 0x679, 0
    set_handler_55         L1F70
    run_handler_56
L1E88:
    flag_goto_47           L1EA4, 0x679, 1
    set_handler_55         L204C
    run_handler_56
L1EA4:
    exit_0
L1EA8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1CB, 0x991
    textbox_close_92
    flag_set_45            0x675
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1F10:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1CB, 0x992
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1F70:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1CB, 0x993
    textbox_close_92
    give_item_121          0x322, -1
    flag_set_45            0x679
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L204C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1CB, 0x995
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L20AC:
    flag_goto_47           L20D8, 0x67E, 1
    flag_goto_47           L20D8, 0x67F, 0
    set_handler_55         L2170
    run_handler_56
L20D8:
    flag_goto_47           L2104, 0x67F, 1
    flag_goto_47           L2104, 0x680, 0
    set_handler_55         L21D8
    run_handler_56
L2104:
    flag_goto_47           L2150, 0x681, 1
    flag_goto_47           L2150, 0x682, 1
    flag_goto_47           L2150, 0x683, 1
    flag_goto_47           L2150, 0x684, 0
    set_handler_55         L2238
    run_handler_56
L2150:
    flag_goto_47           L216C, 0x684, 1
    set_handler_55         L233C
    run_handler_56
L216C:
    exit_0
L2170:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D7, 0x99B
    textbox_close_92
    flag_set_45            0x67F
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L21D8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D7, 0x99C
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2238:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D7, 0x99D
    say_93                 0x18, 0x1D7, 0x9A1
    textbox_close_92
    give_item_121          0x323, -1
    give_item_121          0x324, -1
    give_item_121          0x325, -1
    flag_set_45            0x684
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L233C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D7, 0x9A2
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L239C:
    flag_goto_47           L23C8, 0x6E2, 1
    flag_goto_47           L23C8, 0x6E3, 0
    set_handler_55         L2440
    run_handler_56
L23C8:
    flag_goto_47           L23F4, 0x6E3, 1
    flag_goto_47           L23F4, 0x6E4, 0
    set_handler_55         L24A8
    run_handler_56
L23F4:
    flag_goto_47           L2420, 0x6E6, 1
    flag_goto_47           L2420, 0x6E7, 0
    set_handler_55         L2508
    run_handler_56
L2420:
    flag_goto_47           L243C, 0x6E7, 1
    set_handler_55         L25D8
    run_handler_56
L243C:
    exit_0
L2440:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E6, 0xA13
    textbox_close_92
    flag_set_45            0x6E3
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L24A8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E6, 0xA14
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2508:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E6, 0xA15
    textbox_close_92
    flag_set_45            0x6E7
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L25D8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E6, 0xA16
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2638:
    flag_goto_47           L2664, 0x6EC, 1
    flag_goto_47           L2664, 0x6ED, 0
    set_handler_55         L26DC
    run_handler_56
L2664:
    flag_goto_47           L2690, 0x6ED, 1
    flag_goto_47           L2690, 0x6F0, 0
    set_handler_55         L2744
    run_handler_56
L2690:
    flag_goto_47           L26BC, 0x6F0, 1
    flag_goto_47           L26BC, 0x6F1, 0
    set_handler_55         L27A4
    run_handler_56
L26BC:
    flag_goto_47           L26D8, 0x6F1, 1
    set_handler_55         L2874
    run_handler_56
L26D8:
    exit_0
L26DC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E8, 0xA1A
    textbox_close_92
    flag_set_45            0x6ED
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2744:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E8, 0xA1B
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L27A4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E8, 0xA1C
    textbox_close_92
    flag_set_45            0x6F1
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2874:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E8, 0xA1D
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L28D4:
    flag_goto_47           L2900, 0x6F6, 1
    flag_goto_47           L2900, 0x6F7, 0
    set_handler_55         L2978
    run_handler_56
L2900:
    flag_goto_47           L292C, 0x6F7, 1
    flag_goto_47           L292C, 0x6FA, 0
    set_handler_55         L29E0
    run_handler_56
L292C:
    flag_goto_47           L2958, 0x6FA, 1
    flag_goto_47           L2958, 0x6FB, 0
    set_handler_55         L2A40
    run_handler_56
L2958:
    flag_goto_47           L2974, 0x6FB, 1
    set_handler_55         L2B10
    run_handler_56
L2974:
    exit_0
L2978:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1AB, 0xA27
    textbox_close_92
    flag_set_45            0x6F7
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L29E0:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1AB, 0xA28
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2A40:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1AB, 0xA29
    textbox_close_92
    flag_set_45            0x6FB
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2B10:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1AB, 0xA2A
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2B70:
    flag_goto_47           L2B9C, 0x700, 1
    flag_goto_47           L2B9C, 0x701, 0
    set_handler_55         L2C14
    run_handler_56
L2B9C:
    flag_goto_47           L2BC8, 0x701, 1
    flag_goto_47           L2BC8, 0x706, 0
    set_handler_55         L2CD4
    run_handler_56
L2BC8:
    flag_goto_47           L2BF4, 0x706, 1
    flag_goto_47           L2BF4, 0x707, 0
    set_handler_55         L2D34
    run_handler_56
L2BF4:
    flag_goto_47           L2C10, 0x707, 1
    set_handler_55         L2E20
    run_handler_56
L2C10:
    exit_0
L2C14:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1ED, 0xA2F
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x333, 1
    say_93                 0, 0, 0xA30
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    flag_set_45            0x701
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2CD4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1ED, 0xA31
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2D34:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1ED, 0xA32
    give_item_121          0x338, -1
    say_93                 0x18, 0x1ED, 0xA34
    textbox_close_92
    flag_set_45            0x707
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2E20:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1ED, 0xA35
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2E80:
    flag_goto_47           L2EAC, 0xB9B, 1
    flag_goto_47           L2EAC, 0xB9C, 0
    set_handler_55         L2F50
    run_handler_56
L2EAC:
    flag_goto_47           L2ED8, 0xB9C, 1
    flag_goto_47           L2ED8, 0xB9D, 0
    set_handler_55         L2FB8
    run_handler_56
L2ED8:
    flag_goto_47           L2F04, 0xB9D, 1
    flag_goto_47           L2F04, 0xB9E, 0
    set_handler_55         L3018
    run_handler_56
L2F04:
    flag_goto_47           L2F30, 0xB9E, 1
    flag_goto_47           L2F30, 0xB9F, 0
    set_handler_55         L3078
    run_handler_56
L2F30:
    flag_goto_47           L2F4C, 0xB9F, 1
    set_handler_55         L3154
    run_handler_56
L2F4C:
    exit_0
L2F50:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB18
    textbox_close_92
    flag_set_45            0xB9C
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2FB8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB19
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3018:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB1A
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3078:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB1B
    textbox_close_92
    give_item_121          0x34F, -1
    flag_set_45            0xB9F
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3154:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB1C
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L31B4:
    flag_goto_47           L31E0, 0xBA2, 1
    flag_goto_47           L31E0, 0xBA3, 0
    set_handler_55         L3284
    run_handler_56
L31E0:
    flag_goto_47           L320C, 0xBA3, 1
    flag_goto_47           L320C, 0xBA4, 0
    set_handler_55         L32EC
    run_handler_56
L320C:
    flag_goto_47           L3238, 0xBA4, 1
    flag_goto_47           L3238, 0xBA5, 0
    set_handler_55         L334C
    run_handler_56
L3238:
    flag_goto_47           L3264, 0xBA5, 1
    flag_goto_47           L3264, 0xBA6, 0
    set_handler_55         L33AC
    run_handler_56
L3264:
    flag_goto_47           L3280, 0xBA6, 1
    set_handler_55         L3488
    run_handler_56
L3280:
    exit_0
L3284:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB24
    textbox_close_92
    flag_set_45            0xBA3
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L32EC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB25
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L334C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB26
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L33AC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB27
    textbox_close_92
    give_item_121          0x350, -1
    flag_set_45            0xBA6
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3488:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB28
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L34E8:
    flag_goto_47           L3514, 0xBA9, 1
    flag_goto_47           L3514, 0xBAA, 0
    set_handler_55         L35B8
    run_handler_56
L3514:
    flag_goto_47           L3540, 0xBAA, 1
    flag_goto_47           L3540, 0xBAB, 0
    set_handler_55         L3620
    run_handler_56
L3540:
    flag_goto_47           L356C, 0xBAB, 1
    flag_goto_47           L356C, 0xBAC, 0
    set_handler_55         L3680
    run_handler_56
L356C:
    flag_goto_47           L3598, 0xBAC, 1
    flag_goto_47           L3598, 0xBAD, 0
    set_handler_55         L36E0
    run_handler_56
L3598:
    flag_goto_47           L35B4, 0xBAD, 1
    set_handler_55         L37BC
    run_handler_56
L35B4:
    exit_0
L35B8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB30
    textbox_close_92
    flag_set_45            0xBAA
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3620:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB31
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3680:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB32
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L36E0:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB33
    textbox_close_92
    give_item_121          0x351, -1
    flag_set_45            0xBAD
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L37BC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB34
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L381C:
    flag_goto_47           L3848, 0xBB0, 1
    flag_goto_47           L3848, 0xBB1, 0
    set_handler_55         L38EC
    run_handler_56
L3848:
    flag_goto_47           L3874, 0xBB1, 1
    flag_goto_47           L3874, 0xBB2, 0
    set_handler_55         L3954
    run_handler_56
L3874:
    flag_goto_47           L38A0, 0xBB2, 1
    flag_goto_47           L38A0, 0xBB3, 0
    set_handler_55         L39B4
    run_handler_56
L38A0:
    flag_goto_47           L38CC, 0xBB3, 1
    flag_goto_47           L38CC, 0xBB4, 0
    set_handler_55         L3A14
    run_handler_56
L38CC:
    flag_goto_47           L38E8, 0xBB4, 1
    set_handler_55         L3AF0
    run_handler_56
L38E8:
    exit_0
L38EC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB3C
    textbox_close_92
    flag_set_45            0xBB1
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3954:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB3D
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L39B4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB3E
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3A14:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB3F
    textbox_close_92
    give_item_121          0x352, -1
    flag_set_45            0xBB4
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3AF0:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB40
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3B50:
    flag_goto_47           L3B6C, 0x4C0, 0
    set_handler_55         L3D2C
    run_handler_56
L3B6C:
    flag_goto_47           L3B98, 0x4C0, 1
    flag_goto_47           L3B98, 0x4C8, 0
    set_handler_55         L3D8C
    run_handler_56
L3B98:
    flag_goto_47           L3BD4, 0x4C0, 1
    flag_goto_47           L3BD4, 0x4C8, 1
    flag_goto_47           L3BD4, 0xABF, 0
    set_handler_55         L3DEC
    run_handler_56
L3BD4:
    flag_goto_47           L3C10, 0x4C0, 1
    flag_goto_47           L3C10, 0x4C8, 1
    flag_goto_47           L3C10, 0xABF, 1
    set_handler_55         L3E54
    run_handler_56
L3C10:
    flag_goto_47           L3C4C, 0x4C9, 1
    flag_goto_47           L3C4C, 0x4DA, 0
    flag_goto_47           L3C4C, 0xAC0, 0
    set_handler_55         L3EBC
    run_handler_56
L3C4C:
    flag_goto_47           L3C88, 0x4C9, 1
    flag_goto_47           L3C88, 0x4DA, 0
    flag_goto_47           L3C88, 0xAC0, 1
    set_handler_55         L3F24
    run_handler_56
L3C88:
    flag_goto_47           L3CE0, 0x4DA, 1
    flag_goto_47           L3CE0, 0x50D, 0
    flag_goto_47           L3CC4, 0xACF, 0
    set_handler_55         L3F8C
    run_handler_56
L3CC4:
    flag_goto_47           L3CE0, 0xACF, 1
    set_handler_55         L3FF4
    run_handler_56
L3CE0:
    flag_goto_47           L3D28, 0x50D, 1
    flag_goto_47           L3D0C, 0xAFA, 0
    set_handler_55         L405C
    run_handler_56
L3D0C:
    flag_goto_47           L3D28, 0xAFA, 1
    set_handler_55         L40C4
    run_handler_56
L3D28:
    exit_0
L3D2C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE1
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3D8C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE2
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3DEC:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE3
    textbox_close_92
    flag_set_45            0xABF
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3E54:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE4
    textbox_close_92
    flag_clear_46          0xABF
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3EBC:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE5
    textbox_close_92
    flag_set_45            0xAC0
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3F24:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE6
    textbox_close_92
    flag_clear_46          0xAC0
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3F8C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE7
    textbox_close_92
    flag_set_45            0xACF
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L3FF4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE8
    textbox_close_92
    flag_clear_46          0xACF
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L405C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE9
    textbox_close_92
    flag_set_45            0xAFA
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L40C4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBEA
    textbox_close_92
    flag_clear_46          0xAFA
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L412C:
    set_handler_55         L413C
    run_handler_56
    exit_0
L413C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x82C
    textbox_close_92
    op19                   0, 3
    op19                   1, 2
    op19                   2, 3
    op19                   3, 2
L41A8:
    msg_setup_110          v0, 0, 8, 0x82D, 0x82E, 0x852, 0x82F
    if_var_goto_21         L43F0, 0, 0
L41D8:
    msg_setup_110          v1, 1, 4, 0x830, 0x831, 0x832, 0x830
    if_var_goto_21         L42E4, 1, 0
L4208:
    msg_setup_110          v2, 2, 8, 0x836, 0x837, 0x838, 0x839
    if_var_goto_21         L425C, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x846
    textbox_close_92
L425C:
    if_var_goto_21         L4290, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x847
    textbox_close_92
L4290:
    if_var_goto_21         L42C4, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x848
    textbox_close_92
L42C4:
    if_var_goto_21         L42DC, 2, 3
    branch2_2              L42E4
L42DC:
    jump_1                 L4208
L42E4:
    if_var_goto_21         L43D0, 1, 1
L42F4:
    msg_setup_110          v2, 2, 8, 0x83A, 0x83B, 0x83C, 0x83D
    if_var_goto_21         L4348, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x849
    textbox_close_92
L4348:
    if_var_goto_21         L437C, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84A
    textbox_close_92
L437C:
    if_var_goto_21         L43B0, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84B
    textbox_close_92
L43B0:
    if_var_goto_21         L43C8, 2, 3
    branch2_2              L43D0
L43C8:
    jump_1                 L42F4
L43D0:
    if_var_goto_21         L43E8, 1, 2
    branch2_2              L43F0
L43E8:
    jump_1                 L41D8
L43F0:
    if_var_goto_21         L4618, 0, 1
L4400:
    msg_setup_110          v1, 1, 4, 0x833, 0x834, 0x835, 0x833
    if_var_goto_21         L450C, 1, 0
L4430:
    msg_setup_110          v2, 2, 8, 0x83E, 0x83F, 0x840, 0x841
    if_var_goto_21         L4484, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84C
    textbox_close_92
L4484:
    if_var_goto_21         L44B8, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84D
    textbox_close_92
L44B8:
    if_var_goto_21         L44EC, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84E
    textbox_close_92
L44EC:
    if_var_goto_21         L4504, 2, 3
    branch2_2              L450C
L4504:
    jump_1                 L4430
L450C:
    if_var_goto_21         L45F8, 1, 1
L451C:
    msg_setup_110          v2, 2, 8, 0x842, 0x843, 0x844, 0x845
    if_var_goto_21         L4570, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84F
    textbox_close_92
L4570:
    if_var_goto_21         L45A4, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x850
    textbox_close_92
L45A4:
    if_var_goto_21         L45D8, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x851
    textbox_close_92
L45D8:
    if_var_goto_21         L45F0, 2, 3
    branch2_2              L45F8
L45F0:
    jump_1                 L451C
L45F8:
    if_var_goto_21         L4610, 1, 2
    branch2_2              L4618
L4610:
    jump_1                 L4400
L4618:
    if_var_goto_21         L480C, 0, 2
L4628:
    msg_setup_110          v1, 1, 4, 0x853, 0x854, 0x855, 0x853
    if_var_goto_21         L4734, 1, 0
L4658:
    msg_setup_110          v2, 2, 8, 0x856, 0x857, 0x858, 0x859
    if_var_goto_21         L46AC, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x85D
    textbox_close_92
L46AC:
    if_var_goto_21         L46E0, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x85E
    textbox_close_92
L46E0:
    if_var_goto_21         L4714, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x85F
    textbox_close_92
L4714:
    if_var_goto_21         L472C, 2, 3
    branch2_2              L4734
L472C:
    jump_1                 L4658
L4734:
    if_var_goto_21         L47EC, 1, 1
L4744:
    msg_setup_110          v3, 3, 4, 0x85A, 0x85B, 0x85C, 0x85A
    if_var_goto_21         L4798, 3, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x860
    textbox_close_92
L4798:
    if_var_goto_21         L47CC, 3, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x861
    textbox_close_92
L47CC:
    if_var_goto_21         L47E4, 3, 2
    branch2_2              L47EC
L47E4:
    jump_1                 L4744
L47EC:
    if_var_goto_21         L4804, 1, 2
    branch2_2              L480C
L4804:
    jump_1                 L4628
L480C:
    if_var_goto_21         L4824, 0, 3
    branch2_2              L482C
L4824:
    jump_1                 L41A8
L482C:
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L4850:
    set_handler_55         L485C
    exit_0
L485C:
    call_6                 L4AF8
    obj_destroy_51         0
    warp_70                0x17, 0, 0
L487C:
    set_handler_55         L4888
    exit_0
L4888:
    call_6                 L4AF8
    obj_destroy_51         0
    warp_70                9, 3, 0
L48A8:
    op158
    op153                  0, 0
    op176
    op57
L48C0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L4960, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L4940, 0, 0
    op175                  1
    branch5_5              L4948
L4940:
    op175                  0
L4948:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L4960:
    wait_frames_11         0
    jump_1                 L48C0
L4970:
    set_handler_55         L497C
    exit_0
L497C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L49C0, 0x77, 1
    goto_10                L49D0
L49C0:
    op57
    set_handler_55         0
    ret_7
L49D0:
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
    spawn_slot_22          0, L79C4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L4AF8
    flag_goto_47           L4AD0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L4AD0:
    flag_goto_47           L4AF8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L4AF8:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L4B14:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L4B48:
    set_handler_55         L4B54
    exit_0
L4B54:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L50E4, 0x65, 1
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
    flag_goto_47           L501C, 0x577, 1
    flag_goto_47           L501C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L501C:
    flag_goto_47           L50BC, 0x453, 0
    flag_goto_47           L5054, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L5054:
    flag_goto_47           L507C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L507C:
    flag_goto_47           L50A4, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L50A4:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L50BC:
    flag_goto_47           L50E4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L50E4:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L5108:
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
    if_var_goto_21         L51F4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L51F4:
    if_var_goto_21         L5230, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5230:
    if_var_goto_21         L5328, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L634C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L5E54
L5328:
    set_handler_55         0
    ret_7
L5334:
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
    if_var_goto_21         L5420, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5420:
    if_var_goto_21         L55F0, 0x5000, -1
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
    spawn_slot_22          0, L638C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L55C0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5598, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5598:
    flag_goto_47           L55C0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L55C0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L5E54
L55F0:
    set_handler_55         0
    ret_7
L55FC:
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
    if_var_goto_21         L56E8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L56E8:
    if_var_goto_21         L58B8, 0x5000, -1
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
    spawn_slot_22          0, L63CC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5888, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5860, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5860:
    flag_goto_47           L5888, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5888:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L5E54
L58B8:
    set_handler_55         0
    ret_7
L58C4:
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
    if_var_goto_21         L59B0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L59B0:
    if_var_goto_21         L5B80, 0x5000, -1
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
    spawn_slot_22          0, L640C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5B50, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5B28, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5B28:
    flag_goto_47           L5B50, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5B50:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L5E54
L5B80:
    set_handler_55         0
    ret_7
L5B8C:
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
    if_var_goto_21         L5C78, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5C78:
    if_var_goto_21         L5E48, 0x5000, -1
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
    spawn_slot_22          0, L640C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5E18, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5DF0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5DF0:
    flag_goto_47           L5E18, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5E18:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L5E54
L5E48:
    set_handler_55         0
    ret_7
L5E54:
    op19                   1, 0
    op97
    if_var_goto_21         L5E8C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L5E8C:
    if_var_goto_21         L5EB4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L5EB4:
    op153                  0, 0
    if_var_goto_21         L5F00, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L5F00:
    if_var_goto_21         L5F60, 1, 0
    flag_goto_47           L5F38, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5F38:
    flag_goto_47           L5F60, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5F60:
    if_var_goto_21         L5F88, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L5F88:
    if_var_goto_21         L5FB0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L5FB0:
    if_var_goto_21         L5FD8, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L5FD8:
    if_var_goto_21         L6000, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L6000:
    if_var_goto_21         L6028, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L6028:
    if_var_goto_21         L6050, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L6050:
    if_var_goto_21         L6078, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L6078:
    if_var_goto_21         L60A0, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L60A0:
    if_var_goto_21         L60C8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L60C8:
    if_var_goto_21         L60F0, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L60F0:
    if_var_goto_21         L6118, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L6118:
    if_var_goto_21         L6140, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L6140:
    if_var_goto_21         L6168, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L6168:
    if_var_goto_21         L6190, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L6190:
    if_var_goto_21         L61B8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L61B8:
    if_var_goto_21         L61E0, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L61E0:
    if_var_goto_21         L6208, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L6208:
    if_var_goto_21         L6230, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L6230:
    if_var_goto_21         L6258, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L6258:
    if_var_goto_21         L6280, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L6280:
    if_var_goto_21         L62A8, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L62A8:
    if_var_goto_21         L62D0, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L62D0:
    if_var_goto_21         L62F8, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L62F8:
    if_var_goto_21         L6320, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L6320:
    if_var_goto_21         L6348, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L6348:
    ret_7
L634C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L638C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L63CC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L640C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L644C:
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
L6524:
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
L65FC:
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
L66D4:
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
L67AC:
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
L6884:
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
L695C:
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
L6A34:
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
L6B0C:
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
L6BE4:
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
L6CBC:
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
L6D94:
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
L6E6C:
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
L7000:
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
L7194:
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
    spawn_slot_22          0, L7290
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L7290:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L72CC:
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
    spawn_slot_22          0, L73C8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L73C8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L7404:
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
    spawn_slot_22          0, L766C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L766C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L76A8:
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
    spawn_slot_22          0, L7910
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L7910:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L794C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L7988:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L79C4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L7A14:
    exit_0
.data
; data tables
    .word 0x1000190, 0x6C0070, 0xA00140, 0x138006B, 0x6A0084, 0x6F00A0, 0x1000069, 0x6800A0
    .word 0x6700B0, 0x1100067, 0x660098, 0x800150, 0x1400064, 0x650078, 0x7C0148, 0x1500000
    .word 0x100C8, 0x8000C0, 0x1380003, 0xFFFF0084, 0x1600002, 0x1500080, 0x1300088, 0x1400078
    .word 0x70, 0xC0017F, 0xD001A0, 0xF00160, 0xE00140, 0xAF0001, 0xD00058, 0x900068
    .word 0x700088, 0xFFFF0078
