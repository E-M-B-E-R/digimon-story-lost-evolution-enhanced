; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5410, 0x543C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x87, 0, 0
    op41                   0xB
    op69                   L2368
    call_6                 L0174
    call_6                 L0080
    op54                   4, 0, 0
    call_6                 L250C
    goto_10                L22A0
L0080:
    actor_spawn_53         0x64, L01A0, 0x12, 0x1FF, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L0828, 0x13, 0x222, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L0EB0, 0x14, 0x223, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L1538, 0x15, 0x200, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L1BC0, 0x16, 0x201, 1, 1, 7, 2, 0, 0, 0
    ret_7
L0174:
    op52                   0, L2248, 1, 0
    op52                   1, L2274, 1, 0
    ret_7
L01A0:
    flag_goto_47           L01DC, 0x451, 1
    flag_goto_47           L01DC, 0x4FA, 0
    flag_goto_47           L01DC, 0xAD9, 0
    set_handler_55         L03F8
    run_handler_56
L01DC:
    flag_goto_47           L0218, 0x451, 1
    flag_goto_47           L0218, 0x4FA, 0
    flag_goto_47           L0218, 0xAD9, 1
    set_handler_55         L0460
    run_handler_56
L0218:
    flag_goto_47           L0254, 0x451, 1
    flag_goto_47           L0254, 0x4FA, 1
    flag_goto_47           L0254, 0x461, 0
    set_handler_55         L04C0
    run_handler_56
L0254:
    flag_goto_47           L0290, 0x451, 1
    flag_goto_47           L0290, 0x461, 1
    flag_goto_47           L0290, 0x462, 0
    set_handler_55         L0520
    run_handler_56
L0290:
    flag_goto_47           L02CC, 0x451, 1
    flag_goto_47           L02CC, 0x462, 1
    flag_goto_47           L02CC, 0x463, 0
    set_handler_55         L0580
    run_handler_56
L02CC:
    flag_goto_47           L0308, 0x451, 1
    flag_goto_47           L0308, 0x463, 1
    flag_goto_47           L0308, 0x464, 0
    set_handler_55         L05E0
    run_handler_56
L0308:
    flag_goto_47           L0334, 0x451, 1
    flag_goto_47           L0334, 0x464, 1
    set_handler_55         L0640
    run_handler_56
L0334:
    flag_goto_47           L0350, 0x452, 1
    set_handler_55         L06A0
    run_handler_56
L0350:
    flag_goto_47           L038C, 0x453, 1
    flag_goto_47           L038C, 0x465, 0
    flag_goto_47           L038C, 0xB22, 0
    set_handler_55         L0700
    run_handler_56
L038C:
    flag_goto_47           L03C8, 0x453, 1
    flag_goto_47           L03C8, 0x465, 0
    flag_goto_47           L03C8, 0xB22, 1
    set_handler_55         L0768
    run_handler_56
L03C8:
    flag_goto_47           L03F4, 0x453, 1
    flag_goto_47           L03F4, 0x465, 1
    set_handler_55         L07C8
    run_handler_56
L03F4:
    exit_0
L03F8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCAD
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    flag_set_45            0xAD9
    op57
    set_handler_55         0
    ret_7
L0460:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCAE
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L04C0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCAF
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0520:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCB0
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0580:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCB1
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L05E0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCB2
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0640:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCB3
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L06A0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xE8E
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0700:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xF11
    textbox_close_92
    flag_set_45            0xB22
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0768:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xF12
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L07C8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xF13
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0828:
    flag_goto_47           L0864, 0x451, 1
    flag_goto_47           L0864, 0x4FA, 0
    flag_goto_47           L0864, 0xADA, 0
    set_handler_55         L0A80
    run_handler_56
L0864:
    flag_goto_47           L08A0, 0x451, 1
    flag_goto_47           L08A0, 0x4FA, 0
    flag_goto_47           L08A0, 0xADA, 1
    set_handler_55         L0AE8
    run_handler_56
L08A0:
    flag_goto_47           L08DC, 0x451, 1
    flag_goto_47           L08DC, 0x4FA, 1
    flag_goto_47           L08DC, 0x461, 0
    set_handler_55         L0B48
    run_handler_56
L08DC:
    flag_goto_47           L0918, 0x451, 1
    flag_goto_47           L0918, 0x461, 1
    flag_goto_47           L0918, 0x462, 0
    set_handler_55         L0BA8
    run_handler_56
L0918:
    flag_goto_47           L0954, 0x451, 1
    flag_goto_47           L0954, 0x462, 1
    flag_goto_47           L0954, 0x463, 0
    set_handler_55         L0C08
    run_handler_56
L0954:
    flag_goto_47           L0990, 0x451, 1
    flag_goto_47           L0990, 0x463, 1
    flag_goto_47           L0990, 0x464, 0
    set_handler_55         L0C68
    run_handler_56
L0990:
    flag_goto_47           L09BC, 0x451, 1
    flag_goto_47           L09BC, 0x464, 1
    set_handler_55         L0CC8
    run_handler_56
L09BC:
    flag_goto_47           L09D8, 0x452, 1
    set_handler_55         L0D28
    run_handler_56
L09D8:
    flag_goto_47           L0A14, 0x453, 1
    flag_goto_47           L0A14, 0x465, 0
    flag_goto_47           L0A14, 0xB23, 0
    set_handler_55         L0D88
    run_handler_56
L0A14:
    flag_goto_47           L0A50, 0x453, 1
    flag_goto_47           L0A50, 0x465, 0
    flag_goto_47           L0A50, 0xB23, 1
    set_handler_55         L0DF0
    run_handler_56
L0A50:
    flag_goto_47           L0A7C, 0x453, 1
    flag_goto_47           L0A7C, 0x465, 1
    set_handler_55         L0E50
    run_handler_56
L0A7C:
    exit_0
L0A80:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCB4
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    flag_set_45            0xADA
    op57
    set_handler_55         0
    ret_7
L0AE8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCB5
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0B48:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCB6
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0BA8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCB7
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0C08:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCB8
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0C68:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCB9
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0CC8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCBA
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0D28:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xE8F
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0D88:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xF14
    textbox_close_92
    flag_set_45            0xB23
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0DF0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xF15
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0E50:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xF16
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0EB0:
    flag_goto_47           L0EEC, 0x451, 1
    flag_goto_47           L0EEC, 0x4FA, 0
    flag_goto_47           L0EEC, 0xADB, 0
    set_handler_55         L1108
    run_handler_56
L0EEC:
    flag_goto_47           L0F28, 0x451, 1
    flag_goto_47           L0F28, 0x4FA, 0
    flag_goto_47           L0F28, 0xADB, 1
    set_handler_55         L1170
    run_handler_56
L0F28:
    flag_goto_47           L0F64, 0x451, 1
    flag_goto_47           L0F64, 0x4FA, 1
    flag_goto_47           L0F64, 0x461, 0
    set_handler_55         L11D0
    run_handler_56
L0F64:
    flag_goto_47           L0FA0, 0x451, 1
    flag_goto_47           L0FA0, 0x461, 1
    flag_goto_47           L0FA0, 0x462, 0
    set_handler_55         L1230
    run_handler_56
L0FA0:
    flag_goto_47           L0FDC, 0x451, 1
    flag_goto_47           L0FDC, 0x462, 1
    flag_goto_47           L0FDC, 0x463, 0
    set_handler_55         L1290
    run_handler_56
L0FDC:
    flag_goto_47           L1018, 0x451, 1
    flag_goto_47           L1018, 0x463, 1
    flag_goto_47           L1018, 0x464, 0
    set_handler_55         L12F0
    run_handler_56
L1018:
    flag_goto_47           L1044, 0x451, 1
    flag_goto_47           L1044, 0x464, 1
    set_handler_55         L1350
    run_handler_56
L1044:
    flag_goto_47           L1060, 0x452, 1
    set_handler_55         L13B0
    run_handler_56
L1060:
    flag_goto_47           L109C, 0x453, 1
    flag_goto_47           L109C, 0x465, 0
    flag_goto_47           L109C, 0xB24, 0
    set_handler_55         L1410
    run_handler_56
L109C:
    flag_goto_47           L10D8, 0x453, 1
    flag_goto_47           L10D8, 0x465, 0
    flag_goto_47           L10D8, 0xB24, 1
    set_handler_55         L1478
    run_handler_56
L10D8:
    flag_goto_47           L1104, 0x453, 1
    flag_goto_47           L1104, 0x465, 1
    set_handler_55         L14D8
    run_handler_56
L1104:
    exit_0
L1108:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCBB
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    flag_set_45            0xADB
    op57
    set_handler_55         0
    ret_7
L1170:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCBC
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L11D0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCBD
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1230:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCBE
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1290:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCBF
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L12F0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCC0
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1350:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCC1
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L13B0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xE90
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1410:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xF17
    textbox_close_92
    flag_set_45            0xB24
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1478:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xF18
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L14D8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xF19
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1538:
    flag_goto_47           L1574, 0x451, 1
    flag_goto_47           L1574, 0x4FA, 0
    flag_goto_47           L1574, 0xADC, 0
    set_handler_55         L1790
    run_handler_56
L1574:
    flag_goto_47           L15B0, 0x451, 1
    flag_goto_47           L15B0, 0x4FA, 0
    flag_goto_47           L15B0, 0xADC, 1
    set_handler_55         L17F8
    run_handler_56
L15B0:
    flag_goto_47           L15EC, 0x451, 1
    flag_goto_47           L15EC, 0x4FA, 1
    flag_goto_47           L15EC, 0x461, 0
    set_handler_55         L1858
    run_handler_56
L15EC:
    flag_goto_47           L1628, 0x451, 1
    flag_goto_47           L1628, 0x461, 1
    flag_goto_47           L1628, 0x462, 0
    set_handler_55         L18B8
    run_handler_56
L1628:
    flag_goto_47           L1664, 0x451, 1
    flag_goto_47           L1664, 0x462, 1
    flag_goto_47           L1664, 0x463, 0
    set_handler_55         L1918
    run_handler_56
L1664:
    flag_goto_47           L16A0, 0x451, 1
    flag_goto_47           L16A0, 0x463, 1
    flag_goto_47           L16A0, 0x464, 0
    set_handler_55         L1978
    run_handler_56
L16A0:
    flag_goto_47           L16CC, 0x451, 1
    flag_goto_47           L16CC, 0x464, 1
    set_handler_55         L19D8
    run_handler_56
L16CC:
    flag_goto_47           L16E8, 0x452, 1
    set_handler_55         L1A38
    run_handler_56
L16E8:
    flag_goto_47           L1724, 0x453, 1
    flag_goto_47           L1724, 0x465, 0
    flag_goto_47           L1724, 0xB25, 0
    set_handler_55         L1A98
    run_handler_56
L1724:
    flag_goto_47           L1760, 0x453, 1
    flag_goto_47           L1760, 0x465, 0
    flag_goto_47           L1760, 0xB25, 1
    set_handler_55         L1B00
    run_handler_56
L1760:
    flag_goto_47           L178C, 0x453, 1
    flag_goto_47           L178C, 0x465, 1
    set_handler_55         L1B60
    run_handler_56
L178C:
    exit_0
L1790:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC2
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    flag_set_45            0xADC
    op57
    set_handler_55         0
    ret_7
L17F8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC3
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1858:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC4
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L18B8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC5
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1918:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC6
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1978:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC7
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L19D8:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC8
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1A38:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xE91
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1A98:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xF1A
    textbox_close_92
    flag_set_45            0xB25
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1B00:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xF1B
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1B60:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xF1C
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1BC0:
    flag_goto_47           L1BFC, 0x451, 1
    flag_goto_47           L1BFC, 0x4FA, 0
    flag_goto_47           L1BFC, 0xADD, 0
    set_handler_55         L1E18
    run_handler_56
L1BFC:
    flag_goto_47           L1C38, 0x451, 1
    flag_goto_47           L1C38, 0x4FA, 0
    flag_goto_47           L1C38, 0xADD, 1
    set_handler_55         L1E80
    run_handler_56
L1C38:
    flag_goto_47           L1C74, 0x451, 1
    flag_goto_47           L1C74, 0x4FA, 1
    flag_goto_47           L1C74, 0x461, 0
    set_handler_55         L1EE0
    run_handler_56
L1C74:
    flag_goto_47           L1CB0, 0x451, 1
    flag_goto_47           L1CB0, 0x461, 1
    flag_goto_47           L1CB0, 0x462, 0
    set_handler_55         L1F40
    run_handler_56
L1CB0:
    flag_goto_47           L1CEC, 0x451, 1
    flag_goto_47           L1CEC, 0x462, 1
    flag_goto_47           L1CEC, 0x463, 0
    set_handler_55         L1FA0
    run_handler_56
L1CEC:
    flag_goto_47           L1D28, 0x451, 1
    flag_goto_47           L1D28, 0x463, 1
    flag_goto_47           L1D28, 0x464, 0
    set_handler_55         L2000
    run_handler_56
L1D28:
    flag_goto_47           L1D54, 0x451, 1
    flag_goto_47           L1D54, 0x464, 1
    set_handler_55         L2060
    run_handler_56
L1D54:
    flag_goto_47           L1D70, 0x452, 1
    set_handler_55         L20C0
    run_handler_56
L1D70:
    flag_goto_47           L1DAC, 0x453, 1
    flag_goto_47           L1DAC, 0x465, 0
    flag_goto_47           L1DAC, 0xB26, 0
    set_handler_55         L2120
    run_handler_56
L1DAC:
    flag_goto_47           L1DE8, 0x453, 1
    flag_goto_47           L1DE8, 0x465, 0
    flag_goto_47           L1DE8, 0xB26, 1
    set_handler_55         L2188
    run_handler_56
L1DE8:
    flag_goto_47           L1E14, 0x453, 1
    flag_goto_47           L1E14, 0x465, 1
    set_handler_55         L21E8
    run_handler_56
L1E14:
    exit_0
L1E18:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCC9
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    flag_set_45            0xADD
    op57
    set_handler_55         0
    ret_7
L1E80:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCCA
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1EE0:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCCB
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1F40:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCCC
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1FA0:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCCD
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L2000:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCCE
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L2060:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCCF
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L20C0:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xE92
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L2120:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xF1D
    textbox_close_92
    flag_set_45            0xB26
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L2188:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xF1E
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L21E8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xF1F
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L2248:
    set_handler_55         L2254
    exit_0
L2254:
    call_6                 L24F0
    obj_destroy_51         0
    warp_70                0x7E, 3, 0
L2274:
    set_handler_55         L2280
    exit_0
L2280:
    call_6                 L24F0
    obj_destroy_51         0
    warp_70                0x84, 0, 0
L22A0:
    op158
    op153                  0, 0
    op176
    op57
L22B8:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L2358, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L2338, 0, 0
    op175                  1
    branch5_5              L2340
L2338:
    op175                  0
L2340:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L2358:
    wait_frames_11         0
    jump_1                 L22B8
L2368:
    set_handler_55         L2374
    exit_0
L2374:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L23B8, 0x77, 1
    goto_10                L23C8
L23B8:
    op57
    set_handler_55         0
    ret_7
L23C8:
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
    spawn_slot_22          0, L53BC
    wait_frames_11         0x5A
    op26                   0
    call_6                 L24F0
    flag_goto_47           L24C8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L24C8:
    flag_goto_47           L24F0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L24F0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L250C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2540:
    set_handler_55         L254C
    exit_0
L254C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L2ADC, 0x65, 1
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
    flag_goto_47           L2A14, 0x577, 1
    flag_goto_47           L2A14, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L2A14:
    flag_goto_47           L2AB4, 0x453, 0
    flag_goto_47           L2A4C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L2A4C:
    flag_goto_47           L2A74, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2A74:
    flag_goto_47           L2A9C, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L2A9C:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2AB4:
    flag_goto_47           L2ADC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2ADC:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L2B00:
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
    if_var_goto_21         L2BEC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2BEC:
    if_var_goto_21         L2C28, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2C28:
    if_var_goto_21         L2D20, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L3D44
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L384C
L2D20:
    set_handler_55         0
    ret_7
L2D2C:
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
    if_var_goto_21         L2E18, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2E18:
    if_var_goto_21         L2FE8, 0x5000, -1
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
    spawn_slot_22          0, L3D84
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2FB8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2F90, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2F90:
    flag_goto_47           L2FB8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2FB8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L384C
L2FE8:
    set_handler_55         0
    ret_7
L2FF4:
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
    if_var_goto_21         L30E0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L30E0:
    if_var_goto_21         L32B0, 0x5000, -1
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
    spawn_slot_22          0, L3DC4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3280, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3258, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3258:
    flag_goto_47           L3280, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3280:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L384C
L32B0:
    set_handler_55         0
    ret_7
L32BC:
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
    if_var_goto_21         L33A8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L33A8:
    if_var_goto_21         L3578, 0x5000, -1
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
    spawn_slot_22          0, L3E04
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3548, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3520, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3520:
    flag_goto_47           L3548, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3548:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L384C
L3578:
    set_handler_55         0
    ret_7
L3584:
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
    if_var_goto_21         L3670, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3670:
    if_var_goto_21         L3840, 0x5000, -1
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
    spawn_slot_22          0, L3E04
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3810, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L37E8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L37E8:
    flag_goto_47           L3810, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3810:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L384C
L3840:
    set_handler_55         0
    ret_7
L384C:
    op19                   1, 0
    op97
    if_var_goto_21         L3884, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3884:
    if_var_goto_21         L38AC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L38AC:
    op153                  0, 0
    if_var_goto_21         L38F8, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L38F8:
    if_var_goto_21         L3958, 1, 0
    flag_goto_47           L3930, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3930:
    flag_goto_47           L3958, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3958:
    if_var_goto_21         L3980, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3980:
    if_var_goto_21         L39A8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L39A8:
    if_var_goto_21         L39D0, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L39D0:
    if_var_goto_21         L39F8, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L39F8:
    if_var_goto_21         L3A20, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L3A20:
    if_var_goto_21         L3A48, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L3A48:
    if_var_goto_21         L3A70, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L3A70:
    if_var_goto_21         L3A98, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L3A98:
    if_var_goto_21         L3AC0, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L3AC0:
    if_var_goto_21         L3AE8, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L3AE8:
    if_var_goto_21         L3B10, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L3B10:
    if_var_goto_21         L3B38, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L3B38:
    if_var_goto_21         L3B60, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L3B60:
    if_var_goto_21         L3B88, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L3B88:
    if_var_goto_21         L3BB0, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L3BB0:
    if_var_goto_21         L3BD8, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L3BD8:
    if_var_goto_21         L3C00, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L3C00:
    if_var_goto_21         L3C28, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L3C28:
    if_var_goto_21         L3C50, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L3C50:
    if_var_goto_21         L3C78, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L3C78:
    if_var_goto_21         L3CA0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L3CA0:
    if_var_goto_21         L3CC8, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L3CC8:
    if_var_goto_21         L3CF0, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L3CF0:
    if_var_goto_21         L3D18, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L3D18:
    if_var_goto_21         L3D40, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L3D40:
    ret_7
L3D44:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3D84:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3DC4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3E04:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3E44:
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
L3F1C:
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
L3FF4:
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
L40CC:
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
L41A4:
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
L427C:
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
L4354:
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
L442C:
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
L4504:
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
L45DC:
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
L46B4:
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
L478C:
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
L4864:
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
L49F8:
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
L4B8C:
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
    spawn_slot_22          0, L4C88
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4C88:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4CC4:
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
    spawn_slot_22          0, L4DC0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4DC0:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4DFC:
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
    spawn_slot_22          0, L5064
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5064:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L50A0:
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
    spawn_slot_22          0, L5308
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5308:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L5344:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L5380:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L53BC:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L540C:
    exit_0
.data
; data tables
    .word 0x510068, 0x670170, 0xE000B0, 0x1310066, 0x6500B0, 0xA00150, 0x1E10064, 0xE8
    .word 0x880270, 0xF00001, 0xFFFF01B8, 0x2F00000, 0x2D10058, 0x2B00068, 0x2D00058, 0x10048
    .word 0x1B80130, 0x1C80150, 0x1E80110, 0x1D800F0
    .byte 0xFF, 0xFF
