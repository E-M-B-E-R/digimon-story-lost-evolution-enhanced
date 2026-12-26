; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6534, 0x6584, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xC, 0, 0
    op41                   8
    op69                   L348C
    call_6                 L05D4
    call_6                 L0080
    op54                   4, 0, 0
    call_6                 L3630
    goto_10                L33C4
L0080:
    flag_goto_47           L00D0, 0x5FC, 1
    flag_goto_47           L00D0, 0x600, 0
    actor_spawn_53         0x190, L0600, 0x18, 0x1D6, 5, 1, 7, 2, 0, 0, 0
L00D0:
    flag_goto_47           L0120, 0x660, 1
    flag_goto_47           L0120, 0x663, 0
    actor_spawn_53         0x190, L089C, 0x18, 0x1C7, 5, 1, 7, 2, 0, 0, 0
L0120:
    flag_goto_47           L0170, 0x66A, 1
    flag_goto_47           L0170, 0x66D, 0
    actor_spawn_53         0x190, L0B38, 0x18, 0x1C9, 5, 1, 7, 2, 0, 0, 0
L0170:
    flag_goto_47           L01C0, 0x674, 1
    flag_goto_47           L01C0, 0x679, 0
    actor_spawn_53         0x190, L0DE0, 0x18, 0x1CB, 5, 1, 7, 2, 0, 0, 0
L01C0:
    flag_goto_47           L0210, 0x67E, 1
    flag_goto_47           L0210, 0x680, 0
    actor_spawn_53         0x190, L1088, 0x18, 0x1D7, 5, 1, 7, 2, 0, 0, 0
L0210:
    flag_goto_47           L0280, 0x681, 1
    flag_goto_47           L0280, 0x682, 1
    flag_goto_47           L0280, 0x683, 1
    flag_goto_47           L0280, 0x684, 0
    actor_spawn_53         0x190, L1088, 0x18, 0x1D7, 5, 1, 7, 2, 0, 0, 0
L0280:
    flag_goto_47           L02D0, 0x6E2, 1
    flag_goto_47           L02D0, 0x6E4, 0
    actor_spawn_53         0x190, L1378, 0x18, 0x1E6, 5, 1, 7, 2, 0, 0, 0
L02D0:
    flag_goto_47           L0320, 0x6E6, 1
    flag_goto_47           L0320, 0x6E7, 0
    actor_spawn_53         0x190, L1378, 0x18, 0x1E6, 5, 1, 7, 2, 0, 0, 0
L0320:
    flag_goto_47           L0370, 0x6EC, 1
    flag_goto_47           L0370, 0x6F1, 0
    actor_spawn_53         0x190, L1614, 0x18, 0x1E8, 5, 1, 7, 2, 0, 0, 0
L0370:
    flag_goto_47           L03C0, 0x6F6, 1
    flag_goto_47           L03C0, 0x6FB, 0
    actor_spawn_53         0x190, L18B0, 0x18, 0x1AB, 5, 1, 7, 2, 0, 0, 0
L03C0:
    flag_goto_47           L0410, 0x700, 1
    flag_goto_47           L0410, 0x707, 0
    actor_spawn_53         0x190, L1B4C, 0x18, 0x1ED, 5, 1, 7, 2, 0, 0, 0
L0410:
    flag_goto_47           L0460, 0xB9B, 1
    flag_goto_47           L0460, 0xB9F, 0
    actor_spawn_53         0x190, L1E5C, 0x18, 0x24B, 5, 1, 7, 2, 0, 0, 0
L0460:
    flag_goto_47           L04B0, 0xBA2, 1
    flag_goto_47           L04B0, 0xBA6, 0
    actor_spawn_53         0x190, L2190, 0x18, 0x24C, 5, 1, 7, 2, 0, 0, 0
L04B0:
    flag_goto_47           L0500, 0xBA9, 1
    flag_goto_47           L0500, 0xBAD, 0
    actor_spawn_53         0x190, L24C4, 0x18, 0x24D, 5, 1, 7, 2, 0, 0, 0
L0500:
    flag_goto_47           L0550, 0xBB0, 1
    flag_goto_47           L0550, 0xBB4, 0
    actor_spawn_53         0x190, L27F8, 0x18, 0x24E, 5, 1, 7, 2, 0, 0, 0
L0550:
    flag_goto_47           L0590, 0x4B9, 1
    actor_spawn_53         0x6C, L2B2C, 0x13, 0x197, 5, 1, 7, 2, 0, 0, 0
L0590:
    flag_goto_47           L05D0, 0x44E, 0
    actor_spawn_53         0x6B, L2C48, 0x12, 0x1A6, 1, 1, 7, 2, 0, 0, 0
L05D0:
    ret_7
L05D4:
    op52                   0, L336C, 1, 0
    op52                   1, L3398, 1, 0
    ret_7
L0600:
    flag_goto_47           L062C, 0x5FC, 1
    flag_goto_47           L062C, 0x5FD, 0
    set_handler_55         L06A4
    run_handler_56
L062C:
    flag_goto_47           L0658, 0x5FD, 1
    flag_goto_47           L0658, 0x5FF, 0
    set_handler_55         L070C
    run_handler_56
L0658:
    flag_goto_47           L0684, 0x5FF, 1
    flag_goto_47           L0684, 0x600, 0
    set_handler_55         L076C
    run_handler_56
L0684:
    flag_goto_47           L06A0, 0x600, 1
    set_handler_55         L083C
    run_handler_56
L06A0:
    exit_0
L06A4:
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
L070C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D6, 0x927
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L076C:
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
L083C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D6, 0x929
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L089C:
    flag_goto_47           L08C8, 0x660, 1
    flag_goto_47           L08C8, 0x661, 0
    set_handler_55         L0940
    run_handler_56
L08C8:
    flag_goto_47           L08F4, 0x661, 1
    flag_goto_47           L08F4, 0x662, 0
    set_handler_55         L09A8
    run_handler_56
L08F4:
    flag_goto_47           L0920, 0x662, 1
    flag_goto_47           L0920, 0x663, 0
    set_handler_55         L0A08
    run_handler_56
L0920:
    flag_goto_47           L093C, 0x663, 1
    set_handler_55         L0AD8
    run_handler_56
L093C:
    exit_0
L0940:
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
L09A8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C7, 0x981
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0A08:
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
L0AD8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C7, 0x983
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0B38:
    flag_goto_47           L0B64, 0x66A, 1
    flag_goto_47           L0B64, 0x66B, 0
    set_handler_55         L0BDC
    run_handler_56
L0B64:
    flag_goto_47           L0B90, 0x66B, 1
    flag_goto_47           L0B90, 0x66C, 0
    set_handler_55         L0C44
    run_handler_56
L0B90:
    flag_goto_47           L0BBC, 0x66C, 1
    flag_goto_47           L0BBC, 0x66D, 0
    set_handler_55         L0CA4
    run_handler_56
L0BBC:
    flag_goto_47           L0BD8, 0x66D, 1
    set_handler_55         L0D80
    run_handler_56
L0BD8:
    exit_0
L0BDC:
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
L0C44:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C9, 0x988
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0CA4:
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
L0D80:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C9, 0x98B
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0DE0:
    flag_goto_47           L0E0C, 0x674, 1
    flag_goto_47           L0E0C, 0x675, 0
    set_handler_55         L0E84
    run_handler_56
L0E0C:
    flag_goto_47           L0E38, 0x675, 1
    flag_goto_47           L0E38, 0x678, 0
    set_handler_55         L0EEC
    run_handler_56
L0E38:
    flag_goto_47           L0E64, 0x678, 1
    flag_goto_47           L0E64, 0x679, 0
    set_handler_55         L0F4C
    run_handler_56
L0E64:
    flag_goto_47           L0E80, 0x679, 1
    set_handler_55         L1028
    run_handler_56
L0E80:
    exit_0
L0E84:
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
L0EEC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1CB, 0x992
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0F4C:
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
L1028:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1CB, 0x995
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1088:
    flag_goto_47           L10B4, 0x67E, 1
    flag_goto_47           L10B4, 0x67F, 0
    set_handler_55         L114C
    run_handler_56
L10B4:
    flag_goto_47           L10E0, 0x67F, 1
    flag_goto_47           L10E0, 0x680, 0
    set_handler_55         L11B4
    run_handler_56
L10E0:
    flag_goto_47           L112C, 0x681, 1
    flag_goto_47           L112C, 0x682, 1
    flag_goto_47           L112C, 0x683, 1
    flag_goto_47           L112C, 0x684, 0
    set_handler_55         L1214
    run_handler_56
L112C:
    flag_goto_47           L1148, 0x684, 1
    set_handler_55         L1318
    run_handler_56
L1148:
    exit_0
L114C:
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
L11B4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D7, 0x99C
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1214:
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
L1318:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D7, 0x9A2
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1378:
    flag_goto_47           L13A4, 0x6E2, 1
    flag_goto_47           L13A4, 0x6E3, 0
    set_handler_55         L141C
    run_handler_56
L13A4:
    flag_goto_47           L13D0, 0x6E3, 1
    flag_goto_47           L13D0, 0x6E4, 0
    set_handler_55         L1484
    run_handler_56
L13D0:
    flag_goto_47           L13FC, 0x6E6, 1
    flag_goto_47           L13FC, 0x6E7, 0
    set_handler_55         L14E4
    run_handler_56
L13FC:
    flag_goto_47           L1418, 0x6E7, 1
    set_handler_55         L15B4
    run_handler_56
L1418:
    exit_0
L141C:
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
L1484:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E6, 0xA14
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L14E4:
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
L15B4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E6, 0xA16
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1614:
    flag_goto_47           L1640, 0x6EC, 1
    flag_goto_47           L1640, 0x6ED, 0
    set_handler_55         L16B8
    run_handler_56
L1640:
    flag_goto_47           L166C, 0x6ED, 1
    flag_goto_47           L166C, 0x6F0, 0
    set_handler_55         L1720
    run_handler_56
L166C:
    flag_goto_47           L1698, 0x6F0, 1
    flag_goto_47           L1698, 0x6F1, 0
    set_handler_55         L1780
    run_handler_56
L1698:
    flag_goto_47           L16B4, 0x6F1, 1
    set_handler_55         L1850
    run_handler_56
L16B4:
    exit_0
L16B8:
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
L1720:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E8, 0xA1B
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1780:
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
L1850:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E8, 0xA1D
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L18B0:
    flag_goto_47           L18DC, 0x6F6, 1
    flag_goto_47           L18DC, 0x6F7, 0
    set_handler_55         L1954
    run_handler_56
L18DC:
    flag_goto_47           L1908, 0x6F7, 1
    flag_goto_47           L1908, 0x6FA, 0
    set_handler_55         L19BC
    run_handler_56
L1908:
    flag_goto_47           L1934, 0x6FA, 1
    flag_goto_47           L1934, 0x6FB, 0
    set_handler_55         L1A1C
    run_handler_56
L1934:
    flag_goto_47           L1950, 0x6FB, 1
    set_handler_55         L1AEC
    run_handler_56
L1950:
    exit_0
L1954:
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
L19BC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1AB, 0xA28
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1A1C:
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
L1AEC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1AB, 0xA2A
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1B4C:
    flag_goto_47           L1B78, 0x700, 1
    flag_goto_47           L1B78, 0x701, 0
    set_handler_55         L1BF0
    run_handler_56
L1B78:
    flag_goto_47           L1BA4, 0x701, 1
    flag_goto_47           L1BA4, 0x706, 0
    set_handler_55         L1CB0
    run_handler_56
L1BA4:
    flag_goto_47           L1BD0, 0x706, 1
    flag_goto_47           L1BD0, 0x707, 0
    set_handler_55         L1D10
    run_handler_56
L1BD0:
    flag_goto_47           L1BEC, 0x707, 1
    set_handler_55         L1DFC
    run_handler_56
L1BEC:
    exit_0
L1BF0:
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
L1CB0:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1ED, 0xA31
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1D10:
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
L1DFC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1ED, 0xA35
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1E5C:
    flag_goto_47           L1E88, 0xB9B, 1
    flag_goto_47           L1E88, 0xB9C, 0
    set_handler_55         L1F2C
    run_handler_56
L1E88:
    flag_goto_47           L1EB4, 0xB9C, 1
    flag_goto_47           L1EB4, 0xB9D, 0
    set_handler_55         L1F94
    run_handler_56
L1EB4:
    flag_goto_47           L1EE0, 0xB9D, 1
    flag_goto_47           L1EE0, 0xB9E, 0
    set_handler_55         L1FF4
    run_handler_56
L1EE0:
    flag_goto_47           L1F0C, 0xB9E, 1
    flag_goto_47           L1F0C, 0xB9F, 0
    set_handler_55         L2054
    run_handler_56
L1F0C:
    flag_goto_47           L1F28, 0xB9F, 1
    set_handler_55         L2130
    run_handler_56
L1F28:
    exit_0
L1F2C:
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
L1F94:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB19
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1FF4:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB1A
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2054:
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
L2130:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB1C
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2190:
    flag_goto_47           L21BC, 0xBA2, 1
    flag_goto_47           L21BC, 0xBA3, 0
    set_handler_55         L2260
    run_handler_56
L21BC:
    flag_goto_47           L21E8, 0xBA3, 1
    flag_goto_47           L21E8, 0xBA4, 0
    set_handler_55         L22C8
    run_handler_56
L21E8:
    flag_goto_47           L2214, 0xBA4, 1
    flag_goto_47           L2214, 0xBA5, 0
    set_handler_55         L2328
    run_handler_56
L2214:
    flag_goto_47           L2240, 0xBA5, 1
    flag_goto_47           L2240, 0xBA6, 0
    set_handler_55         L2388
    run_handler_56
L2240:
    flag_goto_47           L225C, 0xBA6, 1
    set_handler_55         L2464
    run_handler_56
L225C:
    exit_0
L2260:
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
L22C8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB25
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2328:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB26
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2388:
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
L2464:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB28
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L24C4:
    flag_goto_47           L24F0, 0xBA9, 1
    flag_goto_47           L24F0, 0xBAA, 0
    set_handler_55         L2594
    run_handler_56
L24F0:
    flag_goto_47           L251C, 0xBAA, 1
    flag_goto_47           L251C, 0xBAB, 0
    set_handler_55         L25FC
    run_handler_56
L251C:
    flag_goto_47           L2548, 0xBAB, 1
    flag_goto_47           L2548, 0xBAC, 0
    set_handler_55         L265C
    run_handler_56
L2548:
    flag_goto_47           L2574, 0xBAC, 1
    flag_goto_47           L2574, 0xBAD, 0
    set_handler_55         L26BC
    run_handler_56
L2574:
    flag_goto_47           L2590, 0xBAD, 1
    set_handler_55         L2798
    run_handler_56
L2590:
    exit_0
L2594:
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
L25FC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB31
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L265C:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB32
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L26BC:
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
L2798:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB34
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L27F8:
    flag_goto_47           L2824, 0xBB0, 1
    flag_goto_47           L2824, 0xBB1, 0
    set_handler_55         L28C8
    run_handler_56
L2824:
    flag_goto_47           L2850, 0xBB1, 1
    flag_goto_47           L2850, 0xBB2, 0
    set_handler_55         L2930
    run_handler_56
L2850:
    flag_goto_47           L287C, 0xBB2, 1
    flag_goto_47           L287C, 0xBB3, 0
    set_handler_55         L2990
    run_handler_56
L287C:
    flag_goto_47           L28A8, 0xBB3, 1
    flag_goto_47           L28A8, 0xBB4, 0
    set_handler_55         L29F0
    run_handler_56
L28A8:
    flag_goto_47           L28C4, 0xBB4, 1
    set_handler_55         L2ACC
    run_handler_56
L28C4:
    exit_0
L28C8:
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
L2930:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB3D
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2990:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB3E
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L29F0:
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
L2ACC:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB40
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2B2C:
    flag_goto_47           L2B74, 0x453, 1
    flag_goto_47           L2B58, 0xB67, 0
    set_handler_55         L2B78
    run_handler_56
L2B58:
    flag_goto_47           L2B74, 0xB67, 1
    set_handler_55         L2BE0
    run_handler_56
L2B74:
    exit_0
L2B78:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xEE1
    textbox_close_92
    flag_set_45            0xB67
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2BE0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xEE2
    textbox_close_92
    flag_clear_46          0xB67
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2C48:
    set_handler_55         L2C58
    run_handler_56
    exit_0
L2C58:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x82C
    textbox_close_92
    op19                   0, 3
    op19                   1, 2
    op19                   2, 3
    op19                   3, 2
L2CC4:
    msg_setup_110          v0, 0, 8, 0x82D, 0x82E, 0x852, 0x82F
    if_var_goto_21         L2F0C, 0, 0
L2CF4:
    msg_setup_110          v1, 1, 4, 0x830, 0x831, 0x832, 0x830
    if_var_goto_21         L2E00, 1, 0
L2D24:
    msg_setup_110          v2, 2, 8, 0x836, 0x837, 0x838, 0x839
    if_var_goto_21         L2D78, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x846
    textbox_close_92
L2D78:
    if_var_goto_21         L2DAC, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x847
    textbox_close_92
L2DAC:
    if_var_goto_21         L2DE0, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x848
    textbox_close_92
L2DE0:
    if_var_goto_21         L2DF8, 2, 3
    branch2_2              L2E00
L2DF8:
    jump_1                 L2D24
L2E00:
    if_var_goto_21         L2EEC, 1, 1
L2E10:
    msg_setup_110          v2, 2, 8, 0x83A, 0x83B, 0x83C, 0x83D
    if_var_goto_21         L2E64, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x849
    textbox_close_92
L2E64:
    if_var_goto_21         L2E98, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84A
    textbox_close_92
L2E98:
    if_var_goto_21         L2ECC, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84B
    textbox_close_92
L2ECC:
    if_var_goto_21         L2EE4, 2, 3
    branch2_2              L2EEC
L2EE4:
    jump_1                 L2E10
L2EEC:
    if_var_goto_21         L2F04, 1, 2
    branch2_2              L2F0C
L2F04:
    jump_1                 L2CF4
L2F0C:
    if_var_goto_21         L3134, 0, 1
L2F1C:
    msg_setup_110          v1, 1, 4, 0x833, 0x834, 0x835, 0x833
    if_var_goto_21         L3028, 1, 0
L2F4C:
    msg_setup_110          v2, 2, 8, 0x83E, 0x83F, 0x840, 0x841
    if_var_goto_21         L2FA0, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84C
    textbox_close_92
L2FA0:
    if_var_goto_21         L2FD4, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84D
    textbox_close_92
L2FD4:
    if_var_goto_21         L3008, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84E
    textbox_close_92
L3008:
    if_var_goto_21         L3020, 2, 3
    branch2_2              L3028
L3020:
    jump_1                 L2F4C
L3028:
    if_var_goto_21         L3114, 1, 1
L3038:
    msg_setup_110          v2, 2, 8, 0x842, 0x843, 0x844, 0x845
    if_var_goto_21         L308C, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84F
    textbox_close_92
L308C:
    if_var_goto_21         L30C0, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x850
    textbox_close_92
L30C0:
    if_var_goto_21         L30F4, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x851
    textbox_close_92
L30F4:
    if_var_goto_21         L310C, 2, 3
    branch2_2              L3114
L310C:
    jump_1                 L3038
L3114:
    if_var_goto_21         L312C, 1, 2
    branch2_2              L3134
L312C:
    jump_1                 L2F1C
L3134:
    if_var_goto_21         L3328, 0, 2
L3144:
    msg_setup_110          v1, 1, 4, 0x853, 0x854, 0x855, 0x853
    if_var_goto_21         L3250, 1, 0
L3174:
    msg_setup_110          v2, 2, 8, 0x856, 0x857, 0x858, 0x859
    if_var_goto_21         L31C8, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x85D
    textbox_close_92
L31C8:
    if_var_goto_21         L31FC, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x85E
    textbox_close_92
L31FC:
    if_var_goto_21         L3230, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x85F
    textbox_close_92
L3230:
    if_var_goto_21         L3248, 2, 3
    branch2_2              L3250
L3248:
    jump_1                 L3174
L3250:
    if_var_goto_21         L3308, 1, 1
L3260:
    msg_setup_110          v3, 3, 4, 0x85A, 0x85B, 0x85C, 0x85A
    if_var_goto_21         L32B4, 3, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x860
    textbox_close_92
L32B4:
    if_var_goto_21         L32E8, 3, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x861
    textbox_close_92
L32E8:
    if_var_goto_21         L3300, 3, 2
    branch2_2              L3308
L3300:
    jump_1                 L3260
L3308:
    if_var_goto_21         L3320, 1, 2
    branch2_2              L3328
L3320:
    jump_1                 L3144
L3328:
    if_var_goto_21         L3340, 0, 3
    branch2_2              L3348
L3340:
    jump_1                 L2CC4
L3348:
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L336C:
    set_handler_55         L3378
    exit_0
L3378:
    call_6                 L3614
    obj_destroy_51         0
    warp_70                0x14, 0, 0
L3398:
    set_handler_55         L33A4
    exit_0
L33A4:
    call_6                 L3614
    obj_destroy_51         0
    warp_70                6, 3, 0
L33C4:
    op158
    op153                  0, 0
    op176
    op57
L33DC:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L347C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L345C, 0, 0
    op175                  1
    branch5_5              L3464
L345C:
    op175                  0
L3464:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L347C:
    wait_frames_11         0
    jump_1                 L33DC
L348C:
    set_handler_55         L3498
    exit_0
L3498:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L34DC, 0x77, 1
    goto_10                L34EC
L34DC:
    op57
    set_handler_55         0
    ret_7
L34EC:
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
    spawn_slot_22          0, L64E0
    wait_frames_11         0x5A
    op26                   0
    call_6                 L3614
    flag_goto_47           L35EC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L35EC:
    flag_goto_47           L3614, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L3614:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L3630:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3664:
    set_handler_55         L3670
    exit_0
L3670:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L3C00, 0x65, 1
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
    flag_goto_47           L3B38, 0x577, 1
    flag_goto_47           L3B38, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L3B38:
    flag_goto_47           L3BD8, 0x453, 0
    flag_goto_47           L3B70, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L3B70:
    flag_goto_47           L3B98, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3B98:
    flag_goto_47           L3BC0, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L3BC0:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L3BD8:
    flag_goto_47           L3C00, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3C00:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L3C24:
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
    if_var_goto_21         L3D10, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3D10:
    if_var_goto_21         L3D4C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3D4C:
    if_var_goto_21         L3E44, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4E68
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L4970
L3E44:
    set_handler_55         0
    ret_7
L3E50:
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
    if_var_goto_21         L3F3C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3F3C:
    if_var_goto_21         L410C, 0x5000, -1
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
    spawn_slot_22          0, L4EA8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L40DC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L40B4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L40B4:
    flag_goto_47           L40DC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L40DC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4970
L410C:
    set_handler_55         0
    ret_7
L4118:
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
    if_var_goto_21         L4204, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4204:
    if_var_goto_21         L43D4, 0x5000, -1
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
    spawn_slot_22          0, L4EE8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L43A4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L437C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L437C:
    flag_goto_47           L43A4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L43A4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4970
L43D4:
    set_handler_55         0
    ret_7
L43E0:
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
    if_var_goto_21         L44CC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L44CC:
    if_var_goto_21         L469C, 0x5000, -1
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
    spawn_slot_22          0, L4F28
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L466C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4644, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4644:
    flag_goto_47           L466C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L466C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4970
L469C:
    set_handler_55         0
    ret_7
L46A8:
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
    if_var_goto_21         L4794, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4794:
    if_var_goto_21         L4964, 0x5000, -1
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
    spawn_slot_22          0, L4F28
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4934, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L490C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L490C:
    flag_goto_47           L4934, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4934:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L4970
L4964:
    set_handler_55         0
    ret_7
L4970:
    op19                   1, 0
    op97
    if_var_goto_21         L49A8, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L49A8:
    if_var_goto_21         L49D0, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L49D0:
    op153                  0, 0
    if_var_goto_21         L4A1C, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L4A1C:
    if_var_goto_21         L4A7C, 1, 0
    flag_goto_47           L4A54, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4A54:
    flag_goto_47           L4A7C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4A7C:
    if_var_goto_21         L4AA4, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L4AA4:
    if_var_goto_21         L4ACC, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L4ACC:
    if_var_goto_21         L4AF4, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L4AF4:
    if_var_goto_21         L4B1C, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L4B1C:
    if_var_goto_21         L4B44, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L4B44:
    if_var_goto_21         L4B6C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L4B6C:
    if_var_goto_21         L4B94, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L4B94:
    if_var_goto_21         L4BBC, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L4BBC:
    if_var_goto_21         L4BE4, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L4BE4:
    if_var_goto_21         L4C0C, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L4C0C:
    if_var_goto_21         L4C34, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L4C34:
    if_var_goto_21         L4C5C, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L4C5C:
    if_var_goto_21         L4C84, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L4C84:
    if_var_goto_21         L4CAC, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L4CAC:
    if_var_goto_21         L4CD4, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L4CD4:
    if_var_goto_21         L4CFC, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L4CFC:
    if_var_goto_21         L4D24, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L4D24:
    if_var_goto_21         L4D4C, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L4D4C:
    if_var_goto_21         L4D74, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L4D74:
    if_var_goto_21         L4D9C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L4D9C:
    if_var_goto_21         L4DC4, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L4DC4:
    if_var_goto_21         L4DEC, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L4DEC:
    if_var_goto_21         L4E14, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L4E14:
    if_var_goto_21         L4E3C, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L4E3C:
    if_var_goto_21         L4E64, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L4E64:
    ret_7
L4E68:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4EA8:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4EE8:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4F28:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4F68:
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
L5040:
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
L5118:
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
L51F0:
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
L52C8:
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
L53A0:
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
L5478:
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
L5550:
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
L5628:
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
L5700:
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
L57D8:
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
L58B0:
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
L5988:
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
L5B1C:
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
L5CB0:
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
    spawn_slot_22          0, L5DAC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5DAC:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5DE8:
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
    spawn_slot_22          0, L5EE4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5EE4:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5F20:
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
    spawn_slot_22          0, L6188
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L6188:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L61C4:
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
    spawn_slot_22          0, L642C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L642C:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L6468:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L64A4:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L64E0:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6530:
    exit_0
.data
; data tables
    .word 0x1000190, 0x6C0070, 0xA00140, 0x138006B, 0x6A0084, 0x7000A0, 0x1000069, 0x6800A0
    .word 0x6800B0, 0x1100067, 0x660098, 0x840158, 0x1380064, 0x650074, 0x7C0148, 0x1500000
    .word 0x100C8, 0x8000C0, 0x1380002, 0xFFFF0084, 0x1400002, 0x1600070, 0x1500080, 0x1300088
    .word 0x10078, 0x5800AF, 0x6800D0, 0x880090, 0x780070, 0x17F0000, 0x1A000C0, 0x16000D0
    .word 0x14000F0, 0xFFFF00E0
