; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5098, 0x50C4, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0xBF, 0, 0
    op41                   0xE
    op69                   L1FF0
    stage_trigger_99       -1, L21C8
    call_6                 L0180
    call_6                 L008C
    op54                   4, 0, 0
    call_6                 L2194
    goto_10                L1F28
L008C:
    actor_spawn_53         0x64, L01AC, 0x12, 0x20A, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L0780, 0x13, 0x22D, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L0D54, 0x14, 0x22E, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L1328, 0x15, 0x20B, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L18FC, 0x16, 0x22F, 7, 1, 7, 2, 0, 0, 0
    ret_7
L0180:
    op52                   0, L1ED0, 1, 0
    op52                   1, L1EFC, 1, 0
    ret_7
L01AC:
    flag_goto_47           L01D8, 0x451, 1
    flag_goto_47           L01D8, 0x522, 0
    set_handler_55         L03B8
    run_handler_56
L01D8:
    flag_goto_47           L0214, 0x451, 1
    flag_goto_47           L0214, 0x522, 1
    flag_goto_47           L0214, 0x461, 0
    set_handler_55         L0418
    run_handler_56
L0214:
    flag_goto_47           L0250, 0x451, 1
    flag_goto_47           L0250, 0x461, 1
    flag_goto_47           L0250, 0x462, 0
    set_handler_55         L0478
    run_handler_56
L0250:
    flag_goto_47           L028C, 0x451, 1
    flag_goto_47           L028C, 0x462, 1
    flag_goto_47           L028C, 0x463, 0
    set_handler_55         L04D8
    run_handler_56
L028C:
    flag_goto_47           L02C8, 0x451, 1
    flag_goto_47           L02C8, 0x463, 1
    flag_goto_47           L02C8, 0x464, 0
    set_handler_55         L0538
    run_handler_56
L02C8:
    flag_goto_47           L02F4, 0x451, 1
    flag_goto_47           L02F4, 0x464, 1
    set_handler_55         L0598
    run_handler_56
L02F4:
    flag_goto_47           L0310, 0x452, 1
    set_handler_55         L05F8
    run_handler_56
L0310:
    flag_goto_47           L034C, 0x453, 1
    flag_goto_47           L034C, 0x465, 0
    flag_goto_47           L034C, 0xB4E, 0
    set_handler_55         L0658
    run_handler_56
L034C:
    flag_goto_47           L0388, 0x453, 1
    flag_goto_47           L0388, 0x465, 0
    flag_goto_47           L0388, 0xB4E, 1
    set_handler_55         L06C0
    run_handler_56
L0388:
    flag_goto_47           L03B4, 0x453, 1
    flag_goto_47           L03B4, 0x465, 1
    set_handler_55         L0720
    run_handler_56
L03B4:
    exit_0
L03B8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xDE4
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0418:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xDE5
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0478:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xDE6
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L04D8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xDE7
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0538:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xDE8
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0598:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xDE9
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L05F8:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xEBD
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0658:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xF97
    textbox_close_92
    flag_set_45            0xB4E
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L06C0:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xF98
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0720:
    op58
    op106                  0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xF99
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L0780:
    flag_goto_47           L07AC, 0x451, 1
    flag_goto_47           L07AC, 0x522, 0
    set_handler_55         L098C
    run_handler_56
L07AC:
    flag_goto_47           L07E8, 0x451, 1
    flag_goto_47           L07E8, 0x522, 1
    flag_goto_47           L07E8, 0x461, 0
    set_handler_55         L09EC
    run_handler_56
L07E8:
    flag_goto_47           L0824, 0x451, 1
    flag_goto_47           L0824, 0x461, 1
    flag_goto_47           L0824, 0x462, 0
    set_handler_55         L0A4C
    run_handler_56
L0824:
    flag_goto_47           L0860, 0x451, 1
    flag_goto_47           L0860, 0x462, 1
    flag_goto_47           L0860, 0x463, 0
    set_handler_55         L0AAC
    run_handler_56
L0860:
    flag_goto_47           L089C, 0x451, 1
    flag_goto_47           L089C, 0x463, 1
    flag_goto_47           L089C, 0x464, 0
    set_handler_55         L0B0C
    run_handler_56
L089C:
    flag_goto_47           L08C8, 0x451, 1
    flag_goto_47           L08C8, 0x464, 1
    set_handler_55         L0B6C
    run_handler_56
L08C8:
    flag_goto_47           L08E4, 0x452, 1
    set_handler_55         L0BCC
    run_handler_56
L08E4:
    flag_goto_47           L0920, 0x453, 1
    flag_goto_47           L0920, 0x465, 0
    flag_goto_47           L0920, 0xB4F, 0
    set_handler_55         L0C2C
    run_handler_56
L0920:
    flag_goto_47           L095C, 0x453, 1
    flag_goto_47           L095C, 0x465, 0
    flag_goto_47           L095C, 0xB4F, 1
    set_handler_55         L0C94
    run_handler_56
L095C:
    flag_goto_47           L0988, 0x453, 1
    flag_goto_47           L0988, 0x465, 1
    set_handler_55         L0CF4
    run_handler_56
L0988:
    exit_0
L098C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xDEA
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L09EC:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xDEB
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0A4C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xDEC
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0AAC:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xDED
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0B0C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xDEE
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0B6C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xDEF
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0BCC:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xEBE
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0C2C:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xF9A
    textbox_close_92
    flag_set_45            0xB4F
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0C94:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xF9B
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0CF4:
    op58
    op106                  0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xF9C
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    op57
    set_handler_55         0
    ret_7
L0D54:
    flag_goto_47           L0D80, 0x451, 1
    flag_goto_47           L0D80, 0x522, 0
    set_handler_55         L0F60
    run_handler_56
L0D80:
    flag_goto_47           L0DBC, 0x451, 1
    flag_goto_47           L0DBC, 0x522, 1
    flag_goto_47           L0DBC, 0x461, 0
    set_handler_55         L0FC0
    run_handler_56
L0DBC:
    flag_goto_47           L0DF8, 0x451, 1
    flag_goto_47           L0DF8, 0x461, 1
    flag_goto_47           L0DF8, 0x462, 0
    set_handler_55         L1020
    run_handler_56
L0DF8:
    flag_goto_47           L0E34, 0x451, 1
    flag_goto_47           L0E34, 0x462, 1
    flag_goto_47           L0E34, 0x463, 0
    set_handler_55         L1080
    run_handler_56
L0E34:
    flag_goto_47           L0E70, 0x451, 1
    flag_goto_47           L0E70, 0x463, 1
    flag_goto_47           L0E70, 0x464, 0
    set_handler_55         L10E0
    run_handler_56
L0E70:
    flag_goto_47           L0E9C, 0x451, 1
    flag_goto_47           L0E9C, 0x464, 1
    set_handler_55         L1140
    run_handler_56
L0E9C:
    flag_goto_47           L0EB8, 0x452, 1
    set_handler_55         L11A0
    run_handler_56
L0EB8:
    flag_goto_47           L0EF4, 0x453, 1
    flag_goto_47           L0EF4, 0x465, 0
    flag_goto_47           L0EF4, 0xB50, 0
    set_handler_55         L1200
    run_handler_56
L0EF4:
    flag_goto_47           L0F30, 0x453, 1
    flag_goto_47           L0F30, 0x465, 0
    flag_goto_47           L0F30, 0xB50, 1
    set_handler_55         L1268
    run_handler_56
L0F30:
    flag_goto_47           L0F5C, 0x453, 1
    flag_goto_47           L0F5C, 0x465, 1
    set_handler_55         L12C8
    run_handler_56
L0F5C:
    exit_0
L0F60:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xDF0
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L0FC0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xDF1
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1020:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xDF2
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1080:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xDF3
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L10E0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xDF4
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1140:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xDF5
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L11A0:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xEBF
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1200:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xF9D
    textbox_close_92
    flag_set_45            0xB50
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1268:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xF9E
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L12C8:
    op58
    op106                  0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xF9F
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    op57
    set_handler_55         0
    ret_7
L1328:
    flag_goto_47           L1354, 0x451, 1
    flag_goto_47           L1354, 0x522, 0
    set_handler_55         L1534
    run_handler_56
L1354:
    flag_goto_47           L1390, 0x451, 1
    flag_goto_47           L1390, 0x522, 1
    flag_goto_47           L1390, 0x461, 0
    set_handler_55         L1594
    run_handler_56
L1390:
    flag_goto_47           L13CC, 0x451, 1
    flag_goto_47           L13CC, 0x461, 1
    flag_goto_47           L13CC, 0x462, 0
    set_handler_55         L15F4
    run_handler_56
L13CC:
    flag_goto_47           L1408, 0x451, 1
    flag_goto_47           L1408, 0x462, 1
    flag_goto_47           L1408, 0x463, 0
    set_handler_55         L1654
    run_handler_56
L1408:
    flag_goto_47           L1444, 0x451, 1
    flag_goto_47           L1444, 0x463, 1
    flag_goto_47           L1444, 0x464, 0
    set_handler_55         L16B4
    run_handler_56
L1444:
    flag_goto_47           L1470, 0x451, 1
    flag_goto_47           L1470, 0x464, 1
    set_handler_55         L1714
    run_handler_56
L1470:
    flag_goto_47           L148C, 0x452, 1
    set_handler_55         L1774
    run_handler_56
L148C:
    flag_goto_47           L14C8, 0x453, 1
    flag_goto_47           L14C8, 0x465, 0
    flag_goto_47           L14C8, 0xB51, 0
    set_handler_55         L17D4
    run_handler_56
L14C8:
    flag_goto_47           L1504, 0x453, 1
    flag_goto_47           L1504, 0x465, 0
    flag_goto_47           L1504, 0xB51, 1
    set_handler_55         L183C
    run_handler_56
L1504:
    flag_goto_47           L1530, 0x453, 1
    flag_goto_47           L1530, 0x465, 1
    set_handler_55         L189C
    run_handler_56
L1530:
    exit_0
L1534:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xDF6
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1594:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xDF7
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L15F4:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xDF8
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1654:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xDF9
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L16B4:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xDFA
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1714:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xDFB
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L1774:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xEC0
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L17D4:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xFA0
    textbox_close_92
    flag_set_45            0xB51
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L183C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xFA1
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L189C:
    op58
    op106                  0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xFA2
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    op57
    set_handler_55         0
    ret_7
L18FC:
    flag_goto_47           L1928, 0x451, 1
    flag_goto_47           L1928, 0x522, 0
    set_handler_55         L1B08
    run_handler_56
L1928:
    flag_goto_47           L1964, 0x451, 1
    flag_goto_47           L1964, 0x522, 1
    flag_goto_47           L1964, 0x461, 0
    set_handler_55         L1B68
    run_handler_56
L1964:
    flag_goto_47           L19A0, 0x451, 1
    flag_goto_47           L19A0, 0x461, 1
    flag_goto_47           L19A0, 0x462, 0
    set_handler_55         L1BC8
    run_handler_56
L19A0:
    flag_goto_47           L19DC, 0x451, 1
    flag_goto_47           L19DC, 0x462, 1
    flag_goto_47           L19DC, 0x463, 0
    set_handler_55         L1C28
    run_handler_56
L19DC:
    flag_goto_47           L1A18, 0x451, 1
    flag_goto_47           L1A18, 0x463, 1
    flag_goto_47           L1A18, 0x464, 0
    set_handler_55         L1C88
    run_handler_56
L1A18:
    flag_goto_47           L1A44, 0x451, 1
    flag_goto_47           L1A44, 0x464, 1
    set_handler_55         L1CE8
    run_handler_56
L1A44:
    flag_goto_47           L1A60, 0x452, 1
    set_handler_55         L1D48
    run_handler_56
L1A60:
    flag_goto_47           L1A9C, 0x453, 1
    flag_goto_47           L1A9C, 0x465, 0
    flag_goto_47           L1A9C, 0xB52, 0
    set_handler_55         L1DA8
    run_handler_56
L1A9C:
    flag_goto_47           L1AD8, 0x453, 1
    flag_goto_47           L1AD8, 0x465, 0
    flag_goto_47           L1AD8, 0xB52, 1
    set_handler_55         L1E10
    run_handler_56
L1AD8:
    flag_goto_47           L1B04, 0x453, 1
    flag_goto_47           L1B04, 0x465, 1
    set_handler_55         L1E70
    run_handler_56
L1B04:
    exit_0
L1B08:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xDFC
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1B68:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xDFD
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1BC8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xDFE
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1C28:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xDFF
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1C88:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xE00
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1CE8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xE01
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1D48:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xEC1
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1DA8:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xFA3
    textbox_close_92
    flag_set_45            0xB52
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1E10:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xFA4
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1E70:
    op58
    op106                  0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xFA5
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    op57
    set_handler_55         0
    ret_7
L1ED0:
    set_handler_55         L1EDC
    exit_0
L1EDC:
    call_6                 L2178
    obj_destroy_51         0
    warp_70                0xBC, 1, 0
L1EFC:
    set_handler_55         L1F08
    exit_0
L1F08:
    call_6                 L2178
    obj_destroy_51         0
    warp_70                0xB5, 0, 0
L1F28:
    op158
    op153                  0, 0
    op176
    op57
L1F40:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1FE0, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1FC0, 0, 0
    op175                  1
    branch5_5              L1FC8
L1FC0:
    op175                  0
L1FC8:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1FE0:
    wait_frames_11         0
    jump_1                 L1F40
L1FF0:
    set_handler_55         L1FFC
    exit_0
L1FFC:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L2040, 0x77, 1
    goto_10                L2050
L2040:
    op57
    set_handler_55         0
    ret_7
L2050:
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
    spawn_slot_22          0, L5044
    wait_frames_11         0x5A
    op26                   0
    call_6                 L2178
    flag_goto_47           L2150, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L2150:
    flag_goto_47           L2178, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L2178:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2194:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L21C8:
    set_handler_55         L21D4
    exit_0
L21D4:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L2764, 0x65, 1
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
    flag_goto_47           L269C, 0x577, 1
    flag_goto_47           L269C, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L269C:
    flag_goto_47           L273C, 0x453, 0
    flag_goto_47           L26D4, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L26D4:
    flag_goto_47           L26FC, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L26FC:
    flag_goto_47           L2724, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L2724:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L273C:
    flag_goto_47           L2764, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2764:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L2788:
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
    if_var_goto_21         L2874, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2874:
    if_var_goto_21         L28B0, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L28B0:
    if_var_goto_21         L29A8, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L39CC
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L34D4
L29A8:
    set_handler_55         0
    ret_7
L29B4:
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
    if_var_goto_21         L2AA0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2AA0:
    if_var_goto_21         L2C70, 0x5000, -1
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
    spawn_slot_22          0, L3A0C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2C40, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2C18, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2C18:
    flag_goto_47           L2C40, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2C40:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L34D4
L2C70:
    set_handler_55         0
    ret_7
L2C7C:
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
    if_var_goto_21         L2D68, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2D68:
    if_var_goto_21         L2F38, 0x5000, -1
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
    spawn_slot_22          0, L3A4C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2F08, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2EE0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2EE0:
    flag_goto_47           L2F08, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2F08:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L34D4
L2F38:
    set_handler_55         0
    ret_7
L2F44:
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
    if_var_goto_21         L3030, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3030:
    if_var_goto_21         L3200, 0x5000, -1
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
    spawn_slot_22          0, L3A8C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L31D0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L31A8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L31A8:
    flag_goto_47           L31D0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L31D0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L34D4
L3200:
    set_handler_55         0
    ret_7
L320C:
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
    if_var_goto_21         L32F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L32F8:
    if_var_goto_21         L34C8, 0x5000, -1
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
    spawn_slot_22          0, L3A8C
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3498, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3470, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3470:
    flag_goto_47           L3498, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3498:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L34D4
L34C8:
    set_handler_55         0
    ret_7
L34D4:
    op19                   1, 0
    op97
    if_var_goto_21         L350C, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L350C:
    if_var_goto_21         L3534, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L3534:
    op153                  0, 0
    if_var_goto_21         L3580, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L3580:
    if_var_goto_21         L35E0, 1, 0
    flag_goto_47           L35B8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L35B8:
    flag_goto_47           L35E0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L35E0:
    if_var_goto_21         L3608, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3608:
    if_var_goto_21         L3630, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L3630:
    if_var_goto_21         L3658, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L3658:
    if_var_goto_21         L3680, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L3680:
    if_var_goto_21         L36A8, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L36A8:
    if_var_goto_21         L36D0, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L36D0:
    if_var_goto_21         L36F8, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L36F8:
    if_var_goto_21         L3720, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L3720:
    if_var_goto_21         L3748, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L3748:
    if_var_goto_21         L3770, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L3770:
    if_var_goto_21         L3798, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L3798:
    if_var_goto_21         L37C0, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L37C0:
    if_var_goto_21         L37E8, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L37E8:
    if_var_goto_21         L3810, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L3810:
    if_var_goto_21         L3838, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L3838:
    if_var_goto_21         L3860, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L3860:
    if_var_goto_21         L3888, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L3888:
    if_var_goto_21         L38B0, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L38B0:
    if_var_goto_21         L38D8, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L38D8:
    if_var_goto_21         L3900, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L3900:
    if_var_goto_21         L3928, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L3928:
    if_var_goto_21         L3950, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L3950:
    if_var_goto_21         L3978, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L3978:
    if_var_goto_21         L39A0, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L39A0:
    if_var_goto_21         L39C8, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L39C8:
    ret_7
L39CC:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A0C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A4C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3A8C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3ACC:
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
L3BA4:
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
L3C7C:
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
L3D54:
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
L3E2C:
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
L3F04:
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
L3FDC:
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
L40B4:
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
L418C:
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
L4264:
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
L433C:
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
L4414:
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
L44EC:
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
L4680:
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
L4814:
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
    spawn_slot_22          0, L4910
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4910:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L494C:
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
    spawn_slot_22          0, L4A48
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L4A48:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4A84:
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
    spawn_slot_22          0, L4CEC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4CEC:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L4D28:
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
    spawn_slot_22          0, L4F90
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4F90:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4FCC:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L5008:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L5044:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5094:
    exit_0
.data
; data tables
    .word 0x1C00068, 0x6701C0, 0x1280190, 0x1200066, 0x6500F0, 0xF00080, 0x1A00064, 0xB0
    .word 0x5000E0, 0x700001, 0xFFFF02A8, 0xE00000, 0xA00030, 0x800050, 0xC00040, 0x10020
    .word 0x2B80010, 0x2A80030, 0x2C80070, 0x2D80050
    .byte 0xFF, 0xFF
