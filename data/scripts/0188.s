; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x50D8, 0x510A, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xC0, 0, 0
    op41                   0xE
    op69                   L2030
    stage_trigger_99       -1, L2208
    call_6                 L0180
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L21D4
    goto_10                L1F68
L008C:
    actor_spawn_53         0x64, L01C0, 0x12, 0x20C, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L0794, 0x13, 0x20D, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L0D68, 0x14, 0x20E, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L133C, 0x15, 0x20F, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L1910, 0x16, 0x22B, 1, 1, 7, 2, 0, 0, 0
    ret_7
L0180:
    op52                   0, L1EE4, 1, 0
    op52                   1, L1F10, 1, 0
    op52                   2, L1F3C, 1, 0
    ret_7
L01C0:
    flag_goto_47           L01EC, 0x451, 1
    flag_goto_47           L01EC, 0x522, 0
    set_handler_55         L03CC
    run_handler_56
L01EC:
    flag_goto_47           L0228, 0x451, 1
    flag_goto_47           L0228, 0x522, 1
    flag_goto_47           L0228, 0x461, 0
    set_handler_55         L042C
    run_handler_56
L0228:
    flag_goto_47           L0264, 0x451, 1
    flag_goto_47           L0264, 0x461, 1
    flag_goto_47           L0264, 0x462, 0
    set_handler_55         L048C
    run_handler_56
L0264:
    flag_goto_47           L02A0, 0x451, 1
    flag_goto_47           L02A0, 0x462, 1
    flag_goto_47           L02A0, 0x463, 0
    set_handler_55         L04EC
    run_handler_56
L02A0:
    flag_goto_47           L02DC, 0x451, 1
    flag_goto_47           L02DC, 0x463, 1
    flag_goto_47           L02DC, 0x464, 0
    set_handler_55         L054C
    run_handler_56
L02DC:
    flag_goto_47           L0308, 0x451, 1
    flag_goto_47           L0308, 0x464, 1
    set_handler_55         L05AC
    run_handler_56
L0308:
    flag_goto_47           L0324, 0x452, 1
    set_handler_55         L060C
    run_handler_56
L0324:
    flag_goto_47           L0360, 0x453, 1
    flag_goto_47           L0360, 0x465, 0
    flag_goto_47           L0360, 0xB53, 0
    set_handler_55         L066C
    run_handler_56
L0360:
    flag_goto_47           L039C, 0x453, 1
    flag_goto_47           L039C, 0x465, 0
    flag_goto_47           L039C, 0xB53, 1
    set_handler_55         L06D4
    run_handler_56
L039C:
    flag_goto_47           L03C8, 0x453, 1
    flag_goto_47           L03C8, 0x465, 1
    set_handler_55         L0734
    run_handler_56
L03C8:
    exit_0
L03CC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xE02
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L042C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xE03
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L048C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xE04
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L04EC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xE05
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L054C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xE06
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L05AC:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xE07
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L060C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xEC2
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L066C:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xFA6
    textbox_close_92
    flag_set_45            0xB53
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L06D4:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xFA7
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0734:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x20C, 0xFA8
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0794:
    flag_goto_47           L07C0, 0x451, 1
    flag_goto_47           L07C0, 0x522, 0
    set_handler_55         L09A0
    run_handler_56
L07C0:
    flag_goto_47           L07FC, 0x451, 1
    flag_goto_47           L07FC, 0x522, 1
    flag_goto_47           L07FC, 0x461, 0
    set_handler_55         L0A00
    run_handler_56
L07FC:
    flag_goto_47           L0838, 0x451, 1
    flag_goto_47           L0838, 0x461, 1
    flag_goto_47           L0838, 0x462, 0
    set_handler_55         L0A60
    run_handler_56
L0838:
    flag_goto_47           L0874, 0x451, 1
    flag_goto_47           L0874, 0x462, 1
    flag_goto_47           L0874, 0x463, 0
    set_handler_55         L0AC0
    run_handler_56
L0874:
    flag_goto_47           L08B0, 0x451, 1
    flag_goto_47           L08B0, 0x463, 1
    flag_goto_47           L08B0, 0x464, 0
    set_handler_55         L0B20
    run_handler_56
L08B0:
    flag_goto_47           L08DC, 0x451, 1
    flag_goto_47           L08DC, 0x464, 1
    set_handler_55         L0B80
    run_handler_56
L08DC:
    flag_goto_47           L08F8, 0x452, 1
    set_handler_55         L0BE0
    run_handler_56
L08F8:
    flag_goto_47           L0934, 0x453, 1
    flag_goto_47           L0934, 0x465, 0
    flag_goto_47           L0934, 0xB54, 0
    set_handler_55         L0C40
    run_handler_56
L0934:
    flag_goto_47           L0970, 0x453, 1
    flag_goto_47           L0970, 0x465, 0
    flag_goto_47           L0970, 0xB54, 1
    set_handler_55         L0CA8
    run_handler_56
L0970:
    flag_goto_47           L099C, 0x453, 1
    flag_goto_47           L099C, 0x465, 1
    set_handler_55         L0D08
    run_handler_56
L099C:
    exit_0
L09A0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xE08
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0A00:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xE09
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0A60:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xE0A
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0AC0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xE0B
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0B20:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xE0C
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0B80:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xE0D
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0BE0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xEC3
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0C40:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xFA9
    textbox_close_92
    flag_set_45            0xB54
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0CA8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xFAA
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0D08:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x20D, 0xFAB
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0D68:
    flag_goto_47           L0D94, 0x451, 1
    flag_goto_47           L0D94, 0x522, 0
    set_handler_55         L0F74
    run_handler_56
L0D94:
    flag_goto_47           L0DD0, 0x451, 1
    flag_goto_47           L0DD0, 0x522, 1
    flag_goto_47           L0DD0, 0x461, 0
    set_handler_55         L0FD4
    run_handler_56
L0DD0:
    flag_goto_47           L0E0C, 0x451, 1
    flag_goto_47           L0E0C, 0x461, 1
    flag_goto_47           L0E0C, 0x462, 0
    set_handler_55         L1034
    run_handler_56
L0E0C:
    flag_goto_47           L0E48, 0x451, 1
    flag_goto_47           L0E48, 0x462, 1
    flag_goto_47           L0E48, 0x463, 0
    set_handler_55         L1094
    run_handler_56
L0E48:
    flag_goto_47           L0E84, 0x451, 1
    flag_goto_47           L0E84, 0x463, 1
    flag_goto_47           L0E84, 0x464, 0
    set_handler_55         L10F4
    run_handler_56
L0E84:
    flag_goto_47           L0EB0, 0x451, 1
    flag_goto_47           L0EB0, 0x464, 1
    set_handler_55         L1154
    run_handler_56
L0EB0:
    flag_goto_47           L0ECC, 0x452, 1
    set_handler_55         L11B4
    run_handler_56
L0ECC:
    flag_goto_47           L0F08, 0x453, 1
    flag_goto_47           L0F08, 0x465, 0
    flag_goto_47           L0F08, 0xB55, 0
    set_handler_55         L1214
    run_handler_56
L0F08:
    flag_goto_47           L0F44, 0x453, 1
    flag_goto_47           L0F44, 0x465, 0
    flag_goto_47           L0F44, 0xB55, 1
    set_handler_55         L127C
    run_handler_56
L0F44:
    flag_goto_47           L0F70, 0x453, 1
    flag_goto_47           L0F70, 0x465, 1
    set_handler_55         L12DC
    run_handler_56
L0F70:
    exit_0
L0F74:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xE0E
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0FD4:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xE0F
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1034:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xE10
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1094:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xE11
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L10F4:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xE12
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1154:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xE13
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L11B4:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xEC4
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1214:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xFAC
    textbox_close_92
    flag_set_45            0xB55
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L127C:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xFAD
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L12DC:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x20E, 0xFAE
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L133C:
    flag_goto_47           L1368, 0x451, 1
    flag_goto_47           L1368, 0x522, 0
    set_handler_55         L1548
    run_handler_56
L1368:
    flag_goto_47           L13A4, 0x451, 1
    flag_goto_47           L13A4, 0x522, 1
    flag_goto_47           L13A4, 0x461, 0
    set_handler_55         L15A8
    run_handler_56
L13A4:
    flag_goto_47           L13E0, 0x451, 1
    flag_goto_47           L13E0, 0x461, 1
    flag_goto_47           L13E0, 0x462, 0
    set_handler_55         L1608
    run_handler_56
L13E0:
    flag_goto_47           L141C, 0x451, 1
    flag_goto_47           L141C, 0x462, 1
    flag_goto_47           L141C, 0x463, 0
    set_handler_55         L1668
    run_handler_56
L141C:
    flag_goto_47           L1458, 0x451, 1
    flag_goto_47           L1458, 0x463, 1
    flag_goto_47           L1458, 0x464, 0
    set_handler_55         L16C8
    run_handler_56
L1458:
    flag_goto_47           L1484, 0x451, 1
    flag_goto_47           L1484, 0x464, 1
    set_handler_55         L1728
    run_handler_56
L1484:
    flag_goto_47           L14A0, 0x452, 1
    set_handler_55         L1788
    run_handler_56
L14A0:
    flag_goto_47           L14DC, 0x453, 1
    flag_goto_47           L14DC, 0x465, 0
    flag_goto_47           L14DC, 0xB56, 0
    set_handler_55         L17E8
    run_handler_56
L14DC:
    flag_goto_47           L1518, 0x453, 1
    flag_goto_47           L1518, 0x465, 0
    flag_goto_47           L1518, 0xB56, 1
    set_handler_55         L1850
    run_handler_56
L1518:
    flag_goto_47           L1544, 0x453, 1
    flag_goto_47           L1544, 0x465, 1
    set_handler_55         L18B0
    run_handler_56
L1544:
    exit_0
L1548:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xE14
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L15A8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xE15
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1608:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xE16
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1668:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xE17
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L16C8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xE18
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1728:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xE19
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1788:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xEC5
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L17E8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xFAF
    textbox_close_92
    flag_set_45            0xB56
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1850:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xFB0
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L18B0:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20F, 0xFB1
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1910:
    flag_goto_47           L193C, 0x451, 1
    flag_goto_47           L193C, 0x522, 0
    set_handler_55         L1B1C
    run_handler_56
L193C:
    flag_goto_47           L1978, 0x451, 1
    flag_goto_47           L1978, 0x522, 1
    flag_goto_47           L1978, 0x461, 0
    set_handler_55         L1B7C
    run_handler_56
L1978:
    flag_goto_47           L19B4, 0x451, 1
    flag_goto_47           L19B4, 0x461, 1
    flag_goto_47           L19B4, 0x462, 0
    set_handler_55         L1BDC
    run_handler_56
L19B4:
    flag_goto_47           L19F0, 0x451, 1
    flag_goto_47           L19F0, 0x462, 1
    flag_goto_47           L19F0, 0x463, 0
    set_handler_55         L1C3C
    run_handler_56
L19F0:
    flag_goto_47           L1A2C, 0x451, 1
    flag_goto_47           L1A2C, 0x463, 1
    flag_goto_47           L1A2C, 0x464, 0
    set_handler_55         L1C9C
    run_handler_56
L1A2C:
    flag_goto_47           L1A58, 0x451, 1
    flag_goto_47           L1A58, 0x464, 1
    set_handler_55         L1CFC
    run_handler_56
L1A58:
    flag_goto_47           L1A74, 0x452, 1
    set_handler_55         L1D5C
    run_handler_56
L1A74:
    flag_goto_47           L1AB0, 0x453, 1
    flag_goto_47           L1AB0, 0x465, 0
    flag_goto_47           L1AB0, 0xB57, 0
    set_handler_55         L1DBC
    run_handler_56
L1AB0:
    flag_goto_47           L1AEC, 0x453, 1
    flag_goto_47           L1AEC, 0x465, 0
    flag_goto_47           L1AEC, 0xB57, 1
    set_handler_55         L1E24
    run_handler_56
L1AEC:
    flag_goto_47           L1B18, 0x453, 1
    flag_goto_47           L1B18, 0x465, 1
    set_handler_55         L1E84
    run_handler_56
L1B18:
    exit_0
L1B1C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xE1A
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1B7C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xE1B
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1BDC:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xE1C
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1C3C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xE1D
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1C9C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xE1E
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1CFC:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xE1F
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1D5C:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xEC6
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1DBC:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xFB2
    textbox_close_92
    flag_set_45            0xB57
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1E24:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xFB3
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1E84:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22B, 0xFB4
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1EE4:
    set_handler_55         L1EF0
    exit_0
L1EF0:
    call_6                 L21B8
    obj_destroy_51         0
    warp_70                0xBF, 0, 0
L1F10:
    set_handler_55         L1F1C
    exit_0
L1F1C:
    call_6                 L21B8
    obj_destroy_51         0
    warp_70                0xBB, 0, 0
L1F3C:
    set_handler_55         L1F48
    exit_0
L1F48:
    call_6                 L21B8
    obj_destroy_51         0
    warp_70                0xB6, 0, 0
L1F68:
    op158
    op153                  0, 0
    op176
    op57
L1F80:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L2020, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L2000, 0, 0
    op175                  1
    branch5_5              L2008
L2000:
    op175                  0
L2008:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L2020:
    wait_frames_11         0
    jump_1                 L1F80
L2030:
    set_handler_55         L203C
    exit_0
L203C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L2080, 0x77, 1
    goto_10                L2090
L2080:
    op57
    set_handler_55         0
    ret_7
L2090:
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
    spawn_slot_22          0, L5084
    wait_frames_11         0x5A
    op26                   0
    call_6                 L21B8
    flag_goto_47           L2190, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L2190:
    flag_goto_47           L21B8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L21B8:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L21D4:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2208:
    set_handler_55         L2214
    exit_0
L2214:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L27A4, 0x65, 1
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
    flag_goto_47           L26DC, 0x577, 1
    flag_goto_47           L26DC, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L26DC:
    flag_goto_47           L277C, 0x453, 0
    flag_goto_47           L2714, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L2714:
    flag_goto_47           L273C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L273C:
    flag_goto_47           L2764, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L2764:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L277C:
    flag_goto_47           L27A4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L27A4:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L27C8:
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
    if_var_goto_21         L28B4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L28B4:
    if_var_goto_21         L28F0, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L28F0:
    if_var_goto_21         L29E8, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L3A0C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L3514
L29E8:
    set_handler_55         0
    ret_7
L29F4:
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
    if_var_goto_21         L2AE0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2AE0:
    if_var_goto_21         L2CB0, 0x5000, -1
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
    spawn_slot_22          0, L3A4C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2C80, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2C58, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2C58:
    flag_goto_47           L2C80, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2C80:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3514
L2CB0:
    set_handler_55         0
    ret_7
L2CBC:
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
    if_var_goto_21         L2DA8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2DA8:
    if_var_goto_21         L2F78, 0x5000, -1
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
    spawn_slot_22          0, L3A8C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2F48, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2F20, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2F20:
    flag_goto_47           L2F48, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2F48:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3514
L2F78:
    set_handler_55         0
    ret_7
L2F84:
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
    if_var_goto_21         L3070, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3070:
    if_var_goto_21         L3240, 0x5000, -1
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
    spawn_slot_22          0, L3ACC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3210, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L31E8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L31E8:
    flag_goto_47           L3210, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3210:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3514
L3240:
    set_handler_55         0
    ret_7
L324C:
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
    if_var_goto_21         L3338, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3338:
    if_var_goto_21         L3508, 0x5000, -1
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
    spawn_slot_22          0, L3ACC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L34D8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L34B0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L34B0:
    flag_goto_47           L34D8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L34D8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3514
L3508:
    set_handler_55         0
    ret_7
L3514:
    op19                   1, 0
    op97
    if_var_goto_21         L354C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L354C:
    if_var_goto_21         L3574, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L3574:
    op153                  0, 0
    if_var_goto_21         L35C0, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L35C0:
    if_var_goto_21         L3620, 1, 0
    flag_goto_47           L35F8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L35F8:
    flag_goto_47           L3620, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3620:
    if_var_goto_21         L3648, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3648:
    if_var_goto_21         L3670, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L3670:
    if_var_goto_21         L3698, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L3698:
    if_var_goto_21         L36C0, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L36C0:
    if_var_goto_21         L36E8, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L36E8:
    if_var_goto_21         L3710, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L3710:
    if_var_goto_21         L3738, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L3738:
    if_var_goto_21         L3760, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L3760:
    if_var_goto_21         L3788, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L3788:
    if_var_goto_21         L37B0, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L37B0:
    if_var_goto_21         L37D8, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L37D8:
    if_var_goto_21         L3800, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L3800:
    if_var_goto_21         L3828, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L3828:
    if_var_goto_21         L3850, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L3850:
    if_var_goto_21         L3878, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L3878:
    if_var_goto_21         L38A0, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L38A0:
    if_var_goto_21         L38C8, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L38C8:
    if_var_goto_21         L38F0, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L38F0:
    if_var_goto_21         L3918, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L3918:
    if_var_goto_21         L3940, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L3940:
    if_var_goto_21         L3968, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L3968:
    if_var_goto_21         L3990, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L3990:
    if_var_goto_21         L39B8, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L39B8:
    if_var_goto_21         L39E0, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L39E0:
    if_var_goto_21         L3A08, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L3A08:
    ret_7
L3A0C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A4C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A8C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3ACC:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3B0C:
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
L3BE4:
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
L3CBC:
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
L3D94:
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
L3E6C:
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
L3F44:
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
L401C:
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
L40F4:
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
L41CC:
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
L42A4:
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
L437C:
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
L4454:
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
L452C:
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
L46C0:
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
L4854:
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
    spawn_slot_22          0, L4950
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4950:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L498C:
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
    spawn_slot_22          0, L4A88
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4A88:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4AC4:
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
    spawn_slot_22          0, L4D2C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4D2C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4D68:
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
    spawn_slot_22          0, L4FD0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4FD0:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L500C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L5048:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L5084:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L50D4:
    exit_0
.data
; data tables
    .word 0x1800068, 0x670230, 0x1E800B0, 0x1400066, 0x650160, 0x1480210, 0x2000064, 0x80
    .word 0x980290, 0x2000001, 0x202B0, 0x2580070, 0xFFFF, 0x780290, 0x6802B0, 0x8802F0
    .word 0x9802D0, 0x2600001, 0x22002C0, 0x20002E0, 0x24002D0, 0x202B0, 0x2680010, 0x2580030
    .word 0x2780070, 0x2880050
    .byte 0xFF, 0xFF
