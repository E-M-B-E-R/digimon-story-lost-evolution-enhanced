; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6200, 0x6244, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x88, 0, 0
    op41                   0xB
    op69                   L3158
    call_6                 L01D4
    call_6                 L0080
    op54                   4, 0, 0
    call_6                 L32FC
    goto_10                L3090
L0080:
    actor_spawn_53         0x64, L0228, 0x12, 0x1F5, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L08B0, 0x13, 0x202, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L0F38, 0x14, 0x1E9, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L15C0, 0x15, 0x203, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L1C48, 0x16, 0x224, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, L22D0, 0x17, 0x225, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, L2958, 0x18, 0x226, 3, 1, 7, 2, 0, 0, 0
    ret_7
L01D4:
    op52                   0, L2FE0, 1, 0
    op52                   1, L300C, 1, 0
    op52                   2, L3038, 1, 0
    op52                   3, L3064, 1, 0
    ret_7
L0228:
    flag_goto_47           L0264, 0x451, 1
    flag_goto_47           L0264, 0x4FA, 0
    flag_goto_47           L0264, 0xADE, 0
    set_handler_55         L0480
    run_handler_56
L0264:
    flag_goto_47           L02A0, 0x451, 1
    flag_goto_47           L02A0, 0x4FA, 0
    flag_goto_47           L02A0, 0xADE, 1
    set_handler_55         L04E8
    run_handler_56
L02A0:
    flag_goto_47           L02DC, 0x451, 1
    flag_goto_47           L02DC, 0x4FA, 1
    flag_goto_47           L02DC, 0x461, 0
    set_handler_55         L0548
    run_handler_56
L02DC:
    flag_goto_47           L0318, 0x451, 1
    flag_goto_47           L0318, 0x461, 1
    flag_goto_47           L0318, 0x462, 0
    set_handler_55         L05A8
    run_handler_56
L0318:
    flag_goto_47           L0354, 0x451, 1
    flag_goto_47           L0354, 0x462, 1
    flag_goto_47           L0354, 0x463, 0
    set_handler_55         L0608
    run_handler_56
L0354:
    flag_goto_47           L0390, 0x451, 1
    flag_goto_47           L0390, 0x463, 1
    flag_goto_47           L0390, 0x464, 0
    set_handler_55         L0668
    run_handler_56
L0390:
    flag_goto_47           L03BC, 0x451, 1
    flag_goto_47           L03BC, 0x464, 1
    set_handler_55         L06C8
    run_handler_56
L03BC:
    flag_goto_47           L03D8, 0x452, 1
    set_handler_55         L0728
    run_handler_56
L03D8:
    flag_goto_47           L0414, 0x453, 1
    flag_goto_47           L0414, 0x465, 0
    flag_goto_47           L0414, 0xB27, 0
    set_handler_55         L0788
    run_handler_56
L0414:
    flag_goto_47           L0450, 0x453, 1
    flag_goto_47           L0450, 0x465, 0
    flag_goto_47           L0450, 0xB27, 1
    set_handler_55         L07F0
    run_handler_56
L0450:
    flag_goto_47           L047C, 0x453, 1
    flag_goto_47           L047C, 0x465, 1
    set_handler_55         L0850
    run_handler_56
L047C:
    exit_0
L0480:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD0
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    flag_set_45            0xADE
    op57
    set_handler_55         0
    ret_7
L04E8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD1
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0548:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD2
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L05A8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD3
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0608:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD4
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0668:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD5
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L06C8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD6
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0728:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xE93
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0788:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xF20
    textbox_close_92
    flag_set_45            0xB27
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L07F0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xF21
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0850:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xF22
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L08B0:
    flag_goto_47           L08EC, 0x451, 1
    flag_goto_47           L08EC, 0x4FA, 0
    flag_goto_47           L08EC, 0xADF, 0
    set_handler_55         L0B08
    run_handler_56
L08EC:
    flag_goto_47           L0928, 0x451, 1
    flag_goto_47           L0928, 0x4FA, 0
    flag_goto_47           L0928, 0xADF, 1
    set_handler_55         L0B70
    run_handler_56
L0928:
    flag_goto_47           L0964, 0x451, 1
    flag_goto_47           L0964, 0x4FA, 1
    flag_goto_47           L0964, 0x461, 0
    set_handler_55         L0BD0
    run_handler_56
L0964:
    flag_goto_47           L09A0, 0x451, 1
    flag_goto_47           L09A0, 0x461, 1
    flag_goto_47           L09A0, 0x462, 0
    set_handler_55         L0C30
    run_handler_56
L09A0:
    flag_goto_47           L09DC, 0x451, 1
    flag_goto_47           L09DC, 0x462, 1
    flag_goto_47           L09DC, 0x463, 0
    set_handler_55         L0C90
    run_handler_56
L09DC:
    flag_goto_47           L0A18, 0x451, 1
    flag_goto_47           L0A18, 0x463, 1
    flag_goto_47           L0A18, 0x464, 0
    set_handler_55         L0CF0
    run_handler_56
L0A18:
    flag_goto_47           L0A44, 0x451, 1
    flag_goto_47           L0A44, 0x464, 1
    set_handler_55         L0D50
    run_handler_56
L0A44:
    flag_goto_47           L0A60, 0x452, 1
    set_handler_55         L0DB0
    run_handler_56
L0A60:
    flag_goto_47           L0A9C, 0x453, 1
    flag_goto_47           L0A9C, 0x465, 0
    flag_goto_47           L0A9C, 0xB28, 0
    set_handler_55         L0E10
    run_handler_56
L0A9C:
    flag_goto_47           L0AD8, 0x453, 1
    flag_goto_47           L0AD8, 0x465, 0
    flag_goto_47           L0AD8, 0xB28, 1
    set_handler_55         L0E78
    run_handler_56
L0AD8:
    flag_goto_47           L0B04, 0x453, 1
    flag_goto_47           L0B04, 0x465, 1
    set_handler_55         L0ED8
    run_handler_56
L0B04:
    exit_0
L0B08:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCD7
    textbox_close_92
    flag_set_45            0xADF
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0B70:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCD8
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0BD0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCD9
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0C30:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCDA
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0C90:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCDB
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0CF0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCDC
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0D50:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCDD
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0DB0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xE94
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0E10:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xF23
    textbox_close_92
    flag_set_45            0xB28
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0E78:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xF24
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0ED8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xF25
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0F38:
    flag_goto_47           L0F74, 0x451, 1
    flag_goto_47           L0F74, 0x4FA, 0
    flag_goto_47           L0F74, 0xAE0, 0
    set_handler_55         L1190
    run_handler_56
L0F74:
    flag_goto_47           L0FB0, 0x451, 1
    flag_goto_47           L0FB0, 0x4FA, 0
    flag_goto_47           L0FB0, 0xAE0, 1
    set_handler_55         L11F8
    run_handler_56
L0FB0:
    flag_goto_47           L0FEC, 0x451, 1
    flag_goto_47           L0FEC, 0x4FA, 1
    flag_goto_47           L0FEC, 0x461, 0
    set_handler_55         L1258
    run_handler_56
L0FEC:
    flag_goto_47           L1028, 0x451, 1
    flag_goto_47           L1028, 0x461, 1
    flag_goto_47           L1028, 0x462, 0
    set_handler_55         L12B8
    run_handler_56
L1028:
    flag_goto_47           L1064, 0x451, 1
    flag_goto_47           L1064, 0x462, 1
    flag_goto_47           L1064, 0x463, 0
    set_handler_55         L1318
    run_handler_56
L1064:
    flag_goto_47           L10A0, 0x451, 1
    flag_goto_47           L10A0, 0x463, 1
    flag_goto_47           L10A0, 0x464, 0
    set_handler_55         L1378
    run_handler_56
L10A0:
    flag_goto_47           L10CC, 0x451, 1
    flag_goto_47           L10CC, 0x464, 1
    set_handler_55         L13D8
    run_handler_56
L10CC:
    flag_goto_47           L10E8, 0x452, 1
    set_handler_55         L1438
    run_handler_56
L10E8:
    flag_goto_47           L1124, 0x453, 1
    flag_goto_47           L1124, 0x465, 0
    flag_goto_47           L1124, 0xB29, 0
    set_handler_55         L1498
    run_handler_56
L1124:
    flag_goto_47           L1160, 0x453, 1
    flag_goto_47           L1160, 0x465, 0
    flag_goto_47           L1160, 0xB29, 1
    set_handler_55         L1500
    run_handler_56
L1160:
    flag_goto_47           L118C, 0x453, 1
    flag_goto_47           L118C, 0x465, 1
    set_handler_55         L1560
    run_handler_56
L118C:
    exit_0
L1190:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCDE
    textbox_close_92
    flag_set_45            0xAE0
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L11F8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCDF
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1258:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCE0
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L12B8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCE1
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1318:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCE2
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1378:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCE3
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L13D8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCE4
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1438:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xE95
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1498:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xF26
    textbox_close_92
    flag_set_45            0xB29
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1500:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xF27
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1560:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xF28
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L15C0:
    flag_goto_47           L15FC, 0x451, 1
    flag_goto_47           L15FC, 0x4FA, 0
    flag_goto_47           L15FC, 0xAE1, 0
    set_handler_55         L1818
    run_handler_56
L15FC:
    flag_goto_47           L1638, 0x451, 1
    flag_goto_47           L1638, 0x4FA, 0
    flag_goto_47           L1638, 0xAE1, 1
    set_handler_55         L1880
    run_handler_56
L1638:
    flag_goto_47           L1674, 0x451, 1
    flag_goto_47           L1674, 0x4FA, 1
    flag_goto_47           L1674, 0x461, 0
    set_handler_55         L18E0
    run_handler_56
L1674:
    flag_goto_47           L16B0, 0x451, 1
    flag_goto_47           L16B0, 0x461, 1
    flag_goto_47           L16B0, 0x462, 0
    set_handler_55         L1940
    run_handler_56
L16B0:
    flag_goto_47           L16EC, 0x451, 1
    flag_goto_47           L16EC, 0x462, 1
    flag_goto_47           L16EC, 0x463, 0
    set_handler_55         L19A0
    run_handler_56
L16EC:
    flag_goto_47           L1728, 0x451, 1
    flag_goto_47           L1728, 0x463, 1
    flag_goto_47           L1728, 0x464, 0
    set_handler_55         L1A00
    run_handler_56
L1728:
    flag_goto_47           L1754, 0x451, 1
    flag_goto_47           L1754, 0x464, 1
    set_handler_55         L1A60
    run_handler_56
L1754:
    flag_goto_47           L1770, 0x452, 1
    set_handler_55         L1AC0
    run_handler_56
L1770:
    flag_goto_47           L17AC, 0x453, 1
    flag_goto_47           L17AC, 0x465, 0
    flag_goto_47           L17AC, 0xB2A, 0
    set_handler_55         L1B20
    run_handler_56
L17AC:
    flag_goto_47           L17E8, 0x453, 1
    flag_goto_47           L17E8, 0x465, 0
    flag_goto_47           L17E8, 0xB2A, 1
    set_handler_55         L1B88
    run_handler_56
L17E8:
    flag_goto_47           L1814, 0x453, 1
    flag_goto_47           L1814, 0x465, 1
    set_handler_55         L1BE8
    run_handler_56
L1814:
    exit_0
L1818:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCE5
    textbox_close_92
    flag_set_45            0xAE1
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1880:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCE6
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L18E0:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCE7
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1940:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCE8
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L19A0:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCE9
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1A00:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCEA
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1A60:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCEB
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1AC0:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xE96
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1B20:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xF29
    textbox_close_92
    flag_set_45            0xB2A
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1B88:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xF2A
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1BE8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xF2B
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1C48:
    flag_goto_47           L1C84, 0x451, 1
    flag_goto_47           L1C84, 0x4FA, 0
    flag_goto_47           L1C84, 0xAE2, 0
    set_handler_55         L1EA0
    run_handler_56
L1C84:
    flag_goto_47           L1CC0, 0x451, 1
    flag_goto_47           L1CC0, 0x4FA, 0
    flag_goto_47           L1CC0, 0xAE2, 1
    set_handler_55         L1F08
    run_handler_56
L1CC0:
    flag_goto_47           L1CFC, 0x451, 1
    flag_goto_47           L1CFC, 0x4FA, 1
    flag_goto_47           L1CFC, 0x461, 0
    set_handler_55         L1F68
    run_handler_56
L1CFC:
    flag_goto_47           L1D38, 0x451, 1
    flag_goto_47           L1D38, 0x461, 1
    flag_goto_47           L1D38, 0x462, 0
    set_handler_55         L1FC8
    run_handler_56
L1D38:
    flag_goto_47           L1D74, 0x451, 1
    flag_goto_47           L1D74, 0x462, 1
    flag_goto_47           L1D74, 0x463, 0
    set_handler_55         L2028
    run_handler_56
L1D74:
    flag_goto_47           L1DB0, 0x451, 1
    flag_goto_47           L1DB0, 0x463, 1
    flag_goto_47           L1DB0, 0x464, 0
    set_handler_55         L2088
    run_handler_56
L1DB0:
    flag_goto_47           L1DDC, 0x451, 1
    flag_goto_47           L1DDC, 0x464, 1
    set_handler_55         L20E8
    run_handler_56
L1DDC:
    flag_goto_47           L1DF8, 0x452, 1
    set_handler_55         L2148
    run_handler_56
L1DF8:
    flag_goto_47           L1E34, 0x453, 1
    flag_goto_47           L1E34, 0x465, 0
    flag_goto_47           L1E34, 0xB2B, 0
    set_handler_55         L21A8
    run_handler_56
L1E34:
    flag_goto_47           L1E70, 0x453, 1
    flag_goto_47           L1E70, 0x465, 0
    flag_goto_47           L1E70, 0xB2B, 1
    set_handler_55         L2210
    run_handler_56
L1E70:
    flag_goto_47           L1E9C, 0x453, 1
    flag_goto_47           L1E9C, 0x465, 1
    set_handler_55         L2270
    run_handler_56
L1E9C:
    exit_0
L1EA0:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCEC
    textbox_close_92
    flag_set_45            0xAE2
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1F08:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCED
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1F68:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCEE
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1FC8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCEF
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2028:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCF0
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2088:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCF1
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L20E8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCF2
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2148:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xE97
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L21A8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xF2C
    textbox_close_92
    flag_set_45            0xB2B
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2210:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xF2D
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L2270:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xF2E
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L22D0:
    flag_goto_47           L230C, 0x451, 1
    flag_goto_47           L230C, 0x4FA, 0
    flag_goto_47           L230C, 0xAE3, 0
    set_handler_55         L2528
    run_handler_56
L230C:
    flag_goto_47           L2348, 0x451, 1
    flag_goto_47           L2348, 0x4FA, 0
    flag_goto_47           L2348, 0xAE3, 1
    set_handler_55         L2590
    run_handler_56
L2348:
    flag_goto_47           L2384, 0x451, 1
    flag_goto_47           L2384, 0x4FA, 1
    flag_goto_47           L2384, 0x461, 0
    set_handler_55         L25F0
    run_handler_56
L2384:
    flag_goto_47           L23C0, 0x451, 1
    flag_goto_47           L23C0, 0x461, 1
    flag_goto_47           L23C0, 0x462, 0
    set_handler_55         L2650
    run_handler_56
L23C0:
    flag_goto_47           L23FC, 0x451, 1
    flag_goto_47           L23FC, 0x462, 1
    flag_goto_47           L23FC, 0x463, 0
    set_handler_55         L26B0
    run_handler_56
L23FC:
    flag_goto_47           L2438, 0x451, 1
    flag_goto_47           L2438, 0x463, 1
    flag_goto_47           L2438, 0x464, 0
    set_handler_55         L2710
    run_handler_56
L2438:
    flag_goto_47           L2464, 0x451, 1
    flag_goto_47           L2464, 0x464, 1
    set_handler_55         L2770
    run_handler_56
L2464:
    flag_goto_47           L2480, 0x452, 1
    set_handler_55         L27D0
    run_handler_56
L2480:
    flag_goto_47           L24BC, 0x453, 1
    flag_goto_47           L24BC, 0x465, 0
    flag_goto_47           L24BC, 0xB2C, 0
    set_handler_55         L2830
    run_handler_56
L24BC:
    flag_goto_47           L24F8, 0x453, 1
    flag_goto_47           L24F8, 0x465, 0
    flag_goto_47           L24F8, 0xB2C, 1
    set_handler_55         L2898
    run_handler_56
L24F8:
    flag_goto_47           L2524, 0x453, 1
    flag_goto_47           L2524, 0x465, 1
    set_handler_55         L28F8
    run_handler_56
L2524:
    exit_0
L2528:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF3
    textbox_close_92
    flag_set_45            0xAE3
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2590:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF4
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L25F0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF5
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2650:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF6
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L26B0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF7
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2710:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF8
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2770:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF9
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L27D0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xE98
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2830:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xF2F
    textbox_close_92
    flag_set_45            0xB2C
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2898:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xF30
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L28F8:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xF31
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L2958:
    flag_goto_47           L2994, 0x451, 1
    flag_goto_47           L2994, 0x4FA, 0
    flag_goto_47           L2994, 0xAE4, 0
    set_handler_55         L2BB0
    run_handler_56
L2994:
    flag_goto_47           L29D0, 0x451, 1
    flag_goto_47           L29D0, 0x4FA, 0
    flag_goto_47           L29D0, 0xAE4, 1
    set_handler_55         L2C18
    run_handler_56
L29D0:
    flag_goto_47           L2A0C, 0x451, 1
    flag_goto_47           L2A0C, 0x4FA, 1
    flag_goto_47           L2A0C, 0x461, 0
    set_handler_55         L2C78
    run_handler_56
L2A0C:
    flag_goto_47           L2A48, 0x451, 1
    flag_goto_47           L2A48, 0x461, 1
    flag_goto_47           L2A48, 0x462, 0
    set_handler_55         L2CD8
    run_handler_56
L2A48:
    flag_goto_47           L2A84, 0x451, 1
    flag_goto_47           L2A84, 0x462, 1
    flag_goto_47           L2A84, 0x463, 0
    set_handler_55         L2D38
    run_handler_56
L2A84:
    flag_goto_47           L2AC0, 0x451, 1
    flag_goto_47           L2AC0, 0x463, 1
    flag_goto_47           L2AC0, 0x464, 0
    set_handler_55         L2D98
    run_handler_56
L2AC0:
    flag_goto_47           L2AEC, 0x451, 1
    flag_goto_47           L2AEC, 0x464, 1
    set_handler_55         L2DF8
    run_handler_56
L2AEC:
    flag_goto_47           L2B08, 0x452, 1
    set_handler_55         L2E58
    run_handler_56
L2B08:
    flag_goto_47           L2B44, 0x453, 1
    flag_goto_47           L2B44, 0x465, 0
    flag_goto_47           L2B44, 0xB2D, 0
    set_handler_55         L2EB8
    run_handler_56
L2B44:
    flag_goto_47           L2B80, 0x453, 1
    flag_goto_47           L2B80, 0x465, 0
    flag_goto_47           L2B80, 0xB2D, 1
    set_handler_55         L2F20
    run_handler_56
L2B80:
    flag_goto_47           L2BAC, 0x453, 1
    flag_goto_47           L2BAC, 0x465, 1
    set_handler_55         L2F80
    run_handler_56
L2BAC:
    exit_0
L2BB0:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xCFA
    textbox_close_92
    flag_set_45            0xAE4
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2C18:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xCFB
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2C78:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xCFC
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2CD8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xCFD
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2D38:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xCFE
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2D98:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xCFF
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2DF8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xD00
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2E58:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xE99
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2EB8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xF32
    textbox_close_92
    flag_set_45            0xB2D
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2F20:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xF33
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2F80:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xF34
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L2FE0:
    set_handler_55         L2FEC
    exit_0
L2FEC:
    call_6                 L32E0
    obj_destroy_51         0
    warp_70                0x83, 1, 0
L300C:
    set_handler_55         L3018
    exit_0
L3018:
    call_6                 L32E0
    obj_destroy_51         0
    warp_70                0x87, 0, 0
L3038:
    set_handler_55         L3044
    exit_0
L3044:
    call_6                 L32E0
    obj_destroy_51         0
    warp_70                0x7F, 4, 0
L3064:
    set_handler_55         L3070
    exit_0
L3070:
    call_6                 L32E0
    obj_destroy_51         0
    warp_70                0x88, 0, 0
L3090:
    op158
    op153                  0, 0
    op176
    op57
L30A8:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L3148, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L3128, 0, 0
    op175                  1
    branch5_5              L3130
L3128:
    op175                  0
L3130:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L3148:
    wait_frames_11         0
    jump_1                 L30A8
L3158:
    set_handler_55         L3164
    exit_0
L3164:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L31A8, 0x77, 1
    goto_10                L31B8
L31A8:
    op57
    set_handler_55         0
    ret_7
L31B8:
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
    spawn_slot_22          0, L61AC
    wait_frames_11         0x5A
    op26                   0
    call_6                 L32E0
    flag_goto_47           L32B8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L32B8:
    flag_goto_47           L32E0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L32E0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L32FC:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3330:
    set_handler_55         L333C
    exit_0
L333C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L38CC, 0x65, 1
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
    flag_goto_47           L3804, 0x577, 1
    flag_goto_47           L3804, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L3804:
    flag_goto_47           L38A4, 0x453, 0
    flag_goto_47           L383C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L383C:
    flag_goto_47           L3864, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L3864:
    flag_goto_47           L388C, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L388C:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L38A4:
    flag_goto_47           L38CC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L38CC:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L38F0:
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
    if_var_goto_21         L39DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L39DC:
    if_var_goto_21         L3A18, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3A18:
    if_var_goto_21         L3B10, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4B34
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L463C
L3B10:
    set_handler_55         0
    ret_7
L3B1C:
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
    if_var_goto_21         L3C08, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3C08:
    if_var_goto_21         L3DD8, 0x5000, -1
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
    spawn_slot_22          0, L4B74
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3DA8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3D80, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3D80:
    flag_goto_47           L3DA8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3DA8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L463C
L3DD8:
    set_handler_55         0
    ret_7
L3DE4:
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
    if_var_goto_21         L3ED0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3ED0:
    if_var_goto_21         L40A0, 0x5000, -1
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
    spawn_slot_22          0, L4BB4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4070, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4048, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4048:
    flag_goto_47           L4070, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4070:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L463C
L40A0:
    set_handler_55         0
    ret_7
L40AC:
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
    if_var_goto_21         L4198, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4198:
    if_var_goto_21         L4368, 0x5000, -1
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
    spawn_slot_22          0, L4BF4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4338, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L4310, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4310:
    flag_goto_47           L4338, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4338:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L463C
L4368:
    set_handler_55         0
    ret_7
L4374:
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
    if_var_goto_21         L4460, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L4460:
    if_var_goto_21         L4630, 0x5000, -1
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
    spawn_slot_22          0, L4BF4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L4600, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L45D8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L45D8:
    flag_goto_47           L4600, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4600:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L463C
L4630:
    set_handler_55         0
    ret_7
L463C:
    op19                   1, 0
    op97
    if_var_goto_21         L4674, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L4674:
    if_var_goto_21         L469C, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L469C:
    op153                  0, 0
    if_var_goto_21         L46E8, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L46E8:
    if_var_goto_21         L4748, 1, 0
    flag_goto_47           L4720, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L4720:
    flag_goto_47           L4748, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L4748:
    if_var_goto_21         L4770, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L4770:
    if_var_goto_21         L4798, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L4798:
    if_var_goto_21         L47C0, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L47C0:
    if_var_goto_21         L47E8, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L47E8:
    if_var_goto_21         L4810, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L4810:
    if_var_goto_21         L4838, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L4838:
    if_var_goto_21         L4860, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L4860:
    if_var_goto_21         L4888, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L4888:
    if_var_goto_21         L48B0, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L48B0:
    if_var_goto_21         L48D8, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L48D8:
    if_var_goto_21         L4900, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L4900:
    if_var_goto_21         L4928, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L4928:
    if_var_goto_21         L4950, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L4950:
    if_var_goto_21         L4978, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L4978:
    if_var_goto_21         L49A0, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L49A0:
    if_var_goto_21         L49C8, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L49C8:
    if_var_goto_21         L49F0, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L49F0:
    if_var_goto_21         L4A18, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L4A18:
    if_var_goto_21         L4A40, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L4A40:
    if_var_goto_21         L4A68, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L4A68:
    if_var_goto_21         L4A90, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L4A90:
    if_var_goto_21         L4AB8, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L4AB8:
    if_var_goto_21         L4AE0, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L4AE0:
    if_var_goto_21         L4B08, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L4B08:
    if_var_goto_21         L4B30, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L4B30:
    ret_7
L4B34:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4B74:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4BB4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4BF4:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4C34:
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
L4D0C:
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
L4DE4:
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
L4EBC:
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
L4F94:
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
L506C:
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
L5144:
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
L521C:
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
L52F4:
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
L53CC:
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
L54A4:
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
L557C:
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
L5654:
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
L57E8:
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
L597C:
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
    spawn_slot_22          0, L5A78
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5A78:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5AB4:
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
    spawn_slot_22          0, L5BB0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5BB0:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5BEC:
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
    spawn_slot_22          0, L5E54
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5E54:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L5E90:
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
    spawn_slot_22          0, L60F8
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L60F8:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L6134:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L6170:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L61AC:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L61FC:
    exit_0
.data
; data tables
    .word 0x120006A, 0x690228, 0x2200090, 0x2400067, 0x680198, 0x1A80220, 0xD00066, 0x640150
    .word 0xE00170, 0x2300065, 0xF0, 0x5000E0, 0x2A00001, 0x20110, 0x24002A0, 0x1E00003
    .word 0xFFFF00D0, 0xE00000, 0xA00030, 0x800050, 0xC00040, 0x10020, 0xF802F0, 0x10802D1
    .word 0xF802B0, 0xE802D0, 0x2900002, 0x2D00258, 0x2F00238, 0x2B00248, 0x30268, 0xA801F0
    .word 0x980210, 0xB80250, 0xC80230
    .byte 0xFF, 0xFF
