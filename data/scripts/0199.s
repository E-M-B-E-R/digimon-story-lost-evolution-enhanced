; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5018, 0x5056, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xCB, 0, 0
    op41                   0x12
    op69                   L1F70
    call_6                 L0504
    call_6                 L0080
    op54                   4, 0, 0
    call_6                 L2114
    goto_10                L1EA8
L0080:
    flag_goto_47           L00D0, 0x451, 1
    flag_goto_47           L00D0, 0x529, 0
    actor_spawn_53         0x64, L0530, 0x12, 0x191, 3, 1, 7, 2, 0, 0, 0
L00D0:
    flag_goto_47           L0110, 0x453, 1
    actor_spawn_53         0x64, L0530, 0x12, 0x191, 3, 1, 7, 2, 0, 0, 0
L0110:
    flag_goto_47           L0160, 0x451, 1
    flag_goto_47           L0160, 0x529, 0
    actor_spawn_53         0x65, L0960, 0x13, 0x18B, 3, 1, 7, 2, 0, 0, 0
L0160:
    flag_goto_47           L01A0, 0x453, 1
    actor_spawn_53         0x65, L0960, 0x13, 0x18B, 3, 1, 7, 2, 0, 0, 0
L01A0:
    flag_goto_47           L01F0, 0x451, 1
    flag_goto_47           L01F0, 0x529, 0
    actor_spawn_53         0x66, L0D90, 0x14, 0x190, 3, 1, 7, 2, 0, 0, 0
L01F0:
    flag_goto_47           L0230, 0x453, 1
    actor_spawn_53         0x66, L0D90, 0x14, 0x190, 3, 1, 7, 2, 0, 0, 0
L0230:
    flag_goto_47           L0280, 0x451, 1
    flag_goto_47           L0280, 0x529, 0
    actor_spawn_53         0x67, L5014, 0x15, 0x1EA, 3, 1, 7, 2, 0, 0, 0
L0280:
    flag_goto_47           L02C0, 0x453, 1
    actor_spawn_53         0x67, L5014, 0x15, 0x1EA, 3, 1, 7, 2, 0, 0, 0
L02C0:
    flag_goto_47           L0310, 0x451, 1
    flag_goto_47           L0310, 0x529, 0
    actor_spawn_53         0x68, L11C0, 0x16, 0x216, 5, 1, 7, 2, 0, 0, 0
L0310:
    flag_goto_47           L0350, 0x453, 1
    actor_spawn_53         0x68, L11C0, 0x16, 0x216, 5, 1, 7, 2, 0, 0, 0
L0350:
    flag_goto_47           L03A0, 0x451, 1
    flag_goto_47           L03A0, 0x529, 0
    actor_spawn_53         0x69, L15F0, 0x17, 0x18C, 5, 1, 7, 2, 0, 0, 0
L03A0:
    flag_goto_47           L03E0, 0x453, 1
    actor_spawn_53         0x69, L15F0, 0x17, 0x18C, 5, 1, 7, 2, 0, 0, 0
L03E0:
    flag_goto_47           L0430, 0x451, 1
    flag_goto_47           L0430, 0x529, 0
    actor_spawn_53         0x6A, L1A20, 0x18, 0x194, 5, 1, 7, 2, 0, 0, 0
L0430:
    flag_goto_47           L0470, 0x453, 1
    actor_spawn_53         0x6A, L1A20, 0x18, 0x194, 5, 1, 7, 2, 0, 0, 0
L0470:
    flag_goto_47           L04C0, 0x451, 1
    flag_goto_47           L04C0, 0x529, 0
    actor_spawn_53         0x6B, L5014, 0x19, 0x1F3, 5, 1, 7, 2, 0, 0, 0
L04C0:
    flag_goto_47           L0500, 0x453, 1
    actor_spawn_53         0x6B, L5014, 0x19, 0x1F3, 5, 1, 7, 2, 0, 0, 0
L0500:
    ret_7
L0504:
    op52                   0, L1E50, 1, 0
    op52                   1, L1E7C, 1, 0
    ret_7
L0530:
    flag_goto_47           L055C, 0x451, 1
    flag_goto_47           L055C, 0x461, 0
    set_handler_55         L06B8
    run_handler_56
L055C:
    flag_goto_47           L0598, 0x451, 1
    flag_goto_47           L0598, 0x461, 1
    flag_goto_47           L0598, 0x462, 0
    set_handler_55         L0718
    run_handler_56
L0598:
    flag_goto_47           L05D4, 0x451, 1
    flag_goto_47           L05D4, 0x462, 1
    flag_goto_47           L05D4, 0x463, 0
    set_handler_55         L0778
    run_handler_56
L05D4:
    flag_goto_47           L0610, 0x451, 1
    flag_goto_47           L0610, 0x463, 1
    flag_goto_47           L0610, 0x464, 0
    set_handler_55         L07D8
    run_handler_56
L0610:
    flag_goto_47           L064C, 0x453, 1
    flag_goto_47           L064C, 0x465, 0
    flag_goto_47           L064C, 0xB5D, 0
    set_handler_55         L0838
    run_handler_56
L064C:
    flag_goto_47           L0688, 0x453, 1
    flag_goto_47           L0688, 0x465, 0
    flag_goto_47           L0688, 0xB5D, 1
    set_handler_55         L08A0
    run_handler_56
L0688:
    flag_goto_47           L06B4, 0x453, 1
    flag_goto_47           L06B4, 0x465, 1
    set_handler_55         L0900
    run_handler_56
L06B4:
    exit_0
L06B8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xE41
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0718:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xE42
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0778:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xE43
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L07D8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xE44
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0838:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xFC4
    textbox_close_92
    flag_set_45            0xB5D
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L08A0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xFC5
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0900:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xFC6
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0960:
    flag_goto_47           L098C, 0x451, 1
    flag_goto_47           L098C, 0x461, 0
    set_handler_55         L0AE8
    run_handler_56
L098C:
    flag_goto_47           L09C8, 0x451, 1
    flag_goto_47           L09C8, 0x461, 1
    flag_goto_47           L09C8, 0x462, 0
    set_handler_55         L0B48
    run_handler_56
L09C8:
    flag_goto_47           L0A04, 0x451, 1
    flag_goto_47           L0A04, 0x462, 1
    flag_goto_47           L0A04, 0x463, 0
    set_handler_55         L0BA8
    run_handler_56
L0A04:
    flag_goto_47           L0A40, 0x451, 1
    flag_goto_47           L0A40, 0x463, 1
    flag_goto_47           L0A40, 0x464, 0
    set_handler_55         L0C08
    run_handler_56
L0A40:
    flag_goto_47           L0A7C, 0x453, 1
    flag_goto_47           L0A7C, 0x465, 0
    flag_goto_47           L0A7C, 0xB5E, 0
    set_handler_55         L0C68
    run_handler_56
L0A7C:
    flag_goto_47           L0AB8, 0x453, 1
    flag_goto_47           L0AB8, 0x465, 0
    flag_goto_47           L0AB8, 0xB5E, 1
    set_handler_55         L0CD0
    run_handler_56
L0AB8:
    flag_goto_47           L0AE4, 0x453, 1
    flag_goto_47           L0AE4, 0x465, 1
    set_handler_55         L0D30
    run_handler_56
L0AE4:
    exit_0
L0AE8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xE45
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0B48:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xE46
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0BA8:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xE47
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0C08:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xE48
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0C68:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xFC7
    textbox_close_92
    flag_set_45            0xB5E
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0CD0:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xFC8
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0D30:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xFC9
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0D90:
    flag_goto_47           L0DBC, 0x451, 1
    flag_goto_47           L0DBC, 0x461, 0
    set_handler_55         L0F18
    run_handler_56
L0DBC:
    flag_goto_47           L0DF8, 0x451, 1
    flag_goto_47           L0DF8, 0x461, 1
    flag_goto_47           L0DF8, 0x462, 0
    set_handler_55         L0F78
    run_handler_56
L0DF8:
    flag_goto_47           L0E34, 0x451, 1
    flag_goto_47           L0E34, 0x462, 1
    flag_goto_47           L0E34, 0x463, 0
    set_handler_55         L0FD8
    run_handler_56
L0E34:
    flag_goto_47           L0E70, 0x451, 1
    flag_goto_47           L0E70, 0x463, 1
    flag_goto_47           L0E70, 0x464, 0
    set_handler_55         L1038
    run_handler_56
L0E70:
    flag_goto_47           L0EAC, 0x453, 1
    flag_goto_47           L0EAC, 0x465, 0
    flag_goto_47           L0EAC, 0xB5F, 0
    set_handler_55         L1098
    run_handler_56
L0EAC:
    flag_goto_47           L0EE8, 0x453, 1
    flag_goto_47           L0EE8, 0x465, 0
    flag_goto_47           L0EE8, 0xB5F, 1
    set_handler_55         L1100
    run_handler_56
L0EE8:
    flag_goto_47           L0F14, 0x453, 1
    flag_goto_47           L0F14, 0x465, 1
    set_handler_55         L1160
    run_handler_56
L0F14:
    exit_0
L0F18:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xE49
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0F78:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xE4A
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0FD8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xE4B
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1038:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xE4C
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1098:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xFCA
    textbox_close_92
    flag_set_45            0xB5F
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1100:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xFCB
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L1160:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xFCC
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L11C0:
    flag_goto_47           L11EC, 0x451, 1
    flag_goto_47           L11EC, 0x461, 0
    set_handler_55         L1348
    run_handler_56
L11EC:
    flag_goto_47           L1228, 0x451, 1
    flag_goto_47           L1228, 0x461, 1
    flag_goto_47           L1228, 0x462, 0
    set_handler_55         L13A8
    run_handler_56
L1228:
    flag_goto_47           L1264, 0x451, 1
    flag_goto_47           L1264, 0x462, 1
    flag_goto_47           L1264, 0x463, 0
    set_handler_55         L1408
    run_handler_56
L1264:
    flag_goto_47           L12A0, 0x451, 1
    flag_goto_47           L12A0, 0x463, 1
    flag_goto_47           L12A0, 0x464, 0
    set_handler_55         L1468
    run_handler_56
L12A0:
    flag_goto_47           L12DC, 0x453, 1
    flag_goto_47           L12DC, 0x465, 0
    flag_goto_47           L12DC, 0xB61, 0
    set_handler_55         L14C8
    run_handler_56
L12DC:
    flag_goto_47           L1318, 0x453, 1
    flag_goto_47           L1318, 0x465, 0
    flag_goto_47           L1318, 0xB61, 1
    set_handler_55         L1530
    run_handler_56
L1318:
    flag_goto_47           L1344, 0x453, 1
    flag_goto_47           L1344, 0x465, 1
    set_handler_55         L1590
    run_handler_56
L1344:
    exit_0
L1348:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xE4D
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L13A8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xE4E
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1408:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xE4F
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1468:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xE50
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L14C8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xFCD
    textbox_close_92
    flag_set_45            0xB61
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1530:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xFCE
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1590:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xFCF
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L15F0:
    flag_goto_47           L161C, 0x451, 1
    flag_goto_47           L161C, 0x461, 0
    set_handler_55         L1778
    run_handler_56
L161C:
    flag_goto_47           L1658, 0x451, 1
    flag_goto_47           L1658, 0x461, 1
    flag_goto_47           L1658, 0x462, 0
    set_handler_55         L17D8
    run_handler_56
L1658:
    flag_goto_47           L1694, 0x451, 1
    flag_goto_47           L1694, 0x462, 1
    flag_goto_47           L1694, 0x463, 0
    set_handler_55         L1838
    run_handler_56
L1694:
    flag_goto_47           L16D0, 0x451, 1
    flag_goto_47           L16D0, 0x463, 1
    flag_goto_47           L16D0, 0x464, 0
    set_handler_55         L1898
    run_handler_56
L16D0:
    flag_goto_47           L170C, 0x453, 1
    flag_goto_47           L170C, 0x465, 0
    flag_goto_47           L170C, 0xB62, 0
    set_handler_55         L18F8
    run_handler_56
L170C:
    flag_goto_47           L1748, 0x453, 1
    flag_goto_47           L1748, 0x465, 0
    flag_goto_47           L1748, 0xB62, 1
    set_handler_55         L1960
    run_handler_56
L1748:
    flag_goto_47           L1774, 0x453, 1
    flag_goto_47           L1774, 0x465, 1
    set_handler_55         L19C0
    run_handler_56
L1774:
    exit_0
L1778:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xE51
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L17D8:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xE52
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1838:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xE53
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1898:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xE54
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L18F8:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xFD0
    textbox_close_92
    flag_set_45            0xB62
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1960:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xFD1
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L19C0:
    op58
    op106                  0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xFD2
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1A20:
    flag_goto_47           L1A4C, 0x451, 1
    flag_goto_47           L1A4C, 0x461, 0
    set_handler_55         L1BA8
    run_handler_56
L1A4C:
    flag_goto_47           L1A88, 0x451, 1
    flag_goto_47           L1A88, 0x461, 1
    flag_goto_47           L1A88, 0x462, 0
    set_handler_55         L1C08
    run_handler_56
L1A88:
    flag_goto_47           L1AC4, 0x451, 1
    flag_goto_47           L1AC4, 0x462, 1
    flag_goto_47           L1AC4, 0x463, 0
    set_handler_55         L1C68
    run_handler_56
L1AC4:
    flag_goto_47           L1B00, 0x451, 1
    flag_goto_47           L1B00, 0x463, 1
    flag_goto_47           L1B00, 0x464, 0
    set_handler_55         L1CC8
    run_handler_56
L1B00:
    flag_goto_47           L1B3C, 0x453, 1
    flag_goto_47           L1B3C, 0x465, 0
    flag_goto_47           L1B3C, 0xB63, 0
    set_handler_55         L1D28
    run_handler_56
L1B3C:
    flag_goto_47           L1B78, 0x453, 1
    flag_goto_47           L1B78, 0x465, 0
    flag_goto_47           L1B78, 0xB63, 1
    set_handler_55         L1D90
    run_handler_56
L1B78:
    flag_goto_47           L1BA4, 0x453, 1
    flag_goto_47           L1BA4, 0x465, 1
    set_handler_55         L1DF0
    run_handler_56
L1BA4:
    exit_0
L1BA8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xE55
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1C08:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xE56
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1C68:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xE57
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1CC8:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xE58
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1D28:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xFD3
    textbox_close_92
    flag_set_45            0xB63
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1D90:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xFD4
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1DF0:
    op58
    op106                  0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xFD5
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1E50:
    set_handler_55         L1E5C
    exit_0
L1E5C:
    call_6                 L20F8
    obj_destroy_51         0
    warp_70                0xC6, 1, 0
L1E7C:
    set_handler_55         L1E88
    exit_0
L1E88:
    call_6                 L20F8
    obj_destroy_51         0
    warp_70                0xC6, 0, 0
L1EA8:
    op158
    op153                  0, 0
    op176
    op57
L1EC0:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1F60, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1F40, 0, 0
    op175                  1
    branch5_5              L1F48
L1F40:
    op175                  0
L1F48:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1F60:
    wait_frames_11         0
    jump_1                 L1EC0
L1F70:
    set_handler_55         L1F7C
    exit_0
L1F7C:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1FC0, 0x77, 1
    goto_10                L1FD0
L1FC0:
    op57
    set_handler_55         0
    ret_7
L1FD0:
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
    spawn_slot_22          0, L4FC4
    wait_frames_11         0x5A
    op26                   0
    call_6                 L20F8
    flag_goto_47           L20D0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L20D0:
    flag_goto_47           L20F8, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L20F8:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2114:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2148:
    set_handler_55         L2154
    exit_0
L2154:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L26E4, 0x65, 1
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
    flag_goto_47           L261C, 0x577, 1
    flag_goto_47           L261C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L261C:
    flag_goto_47           L26BC, 0x453, 0
    flag_goto_47           L2654, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L2654:
    flag_goto_47           L267C, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L267C:
    flag_goto_47           L26A4, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L26A4:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L26BC:
    flag_goto_47           L26E4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L26E4:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L2708:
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
    if_var_goto_21         L27F4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L27F4:
    if_var_goto_21         L2830, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2830:
    if_var_goto_21         L2928, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L394C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L3454
L2928:
    set_handler_55         0
    ret_7
L2934:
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
    if_var_goto_21         L2A20, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2A20:
    if_var_goto_21         L2BF0, 0x5000, -1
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
    spawn_slot_22          0, L398C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2BC0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2B98, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2B98:
    flag_goto_47           L2BC0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2BC0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3454
L2BF0:
    set_handler_55         0
    ret_7
L2BFC:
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
    if_var_goto_21         L2CE8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2CE8:
    if_var_goto_21         L2EB8, 0x5000, -1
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
    spawn_slot_22          0, L39CC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2E88, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2E60, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2E60:
    flag_goto_47           L2E88, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2E88:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3454
L2EB8:
    set_handler_55         0
    ret_7
L2EC4:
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
    if_var_goto_21         L2FB0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2FB0:
    if_var_goto_21         L3180, 0x5000, -1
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
    spawn_slot_22          0, L3A0C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3150, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3128, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3128:
    flag_goto_47           L3150, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3150:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3454
L3180:
    set_handler_55         0
    ret_7
L318C:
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
    if_var_goto_21         L3278, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3278:
    if_var_goto_21         L3448, 0x5000, -1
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
    spawn_slot_22          0, L3A0C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3418, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L33F0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L33F0:
    flag_goto_47           L3418, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3418:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3454
L3448:
    set_handler_55         0
    ret_7
L3454:
    op19                   1, 0
    op97
    if_var_goto_21         L348C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L348C:
    if_var_goto_21         L34B4, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L34B4:
    op153                  0, 0
    if_var_goto_21         L3500, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L3500:
    if_var_goto_21         L3560, 1, 0
    flag_goto_47           L3538, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3538:
    flag_goto_47           L3560, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3560:
    if_var_goto_21         L3588, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3588:
    if_var_goto_21         L35B0, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L35B0:
    if_var_goto_21         L35D8, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L35D8:
    if_var_goto_21         L3600, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L3600:
    if_var_goto_21         L3628, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L3628:
    if_var_goto_21         L3650, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L3650:
    if_var_goto_21         L3678, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L3678:
    if_var_goto_21         L36A0, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L36A0:
    if_var_goto_21         L36C8, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L36C8:
    if_var_goto_21         L36F0, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L36F0:
    if_var_goto_21         L3718, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L3718:
    if_var_goto_21         L3740, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L3740:
    if_var_goto_21         L3768, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L3768:
    if_var_goto_21         L3790, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L3790:
    if_var_goto_21         L37B8, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L37B8:
    if_var_goto_21         L37E0, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L37E0:
    if_var_goto_21         L3808, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L3808:
    if_var_goto_21         L3830, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L3830:
    if_var_goto_21         L3858, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L3858:
    if_var_goto_21         L3880, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L3880:
    if_var_goto_21         L38A8, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L38A8:
    if_var_goto_21         L38D0, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L38D0:
    if_var_goto_21         L38F8, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L38F8:
    if_var_goto_21         L3920, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L3920:
    if_var_goto_21         L3948, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L3948:
    ret_7
L394C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L398C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L39CC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A0C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A4C:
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
L3B24:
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
L3BFC:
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
L3CD4:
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
L3DAC:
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
L3E84:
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
L3F5C:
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
L4034:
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
L410C:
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
L41E4:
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
L42BC:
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
L4394:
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
L446C:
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
L4600:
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
L4794:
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
    spawn_slot_22          0, L4890
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4890:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L48CC:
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
    spawn_slot_22          0, L49C8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L49C8:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4A04:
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
    spawn_slot_22          0, L4C6C
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4C6C:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4CA8:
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
    spawn_slot_22          0, L4F10
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4F10:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4F4C:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4F88:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4FC4:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5014:
    exit_0
.data
; data tables
    .word 0x258006B, 0x6A0060, 0x980268, 0x2180069, 0x670070, 0x4800E8, 0x1280066, 0x650058
    .word 0x8000D8, 0xA80064, 0x680098, 0x5801E8, 0x1680000, 0x10168, 0xD80048, 0xFFFF
    .word 0x1780128, 0x1680148, 0x1780168, 0x1880148, 0x80001, 0x2800E8, 0x4800D8, 0x2800E8
    .word 0xFFFF00F8
