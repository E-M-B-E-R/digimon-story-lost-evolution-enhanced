; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x9820, 0x9870, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x104, 0, 0
    op69                   L6778
    call_6                 L0070
    op54                   4, 0, 0
    call_6                 L691C
    goto_10                L66B0
L0070:
    actor_spawn_53         1, L01F4, 0xC, 0x1AA, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         2, L0284, 0xD, 0x1A4, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         3, L0D40, 0xF, 0x196, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         4, L0D7C, 0x12, 0x63, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         9, L3F5C, 0x10, 0x4E, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0xA, L3FC4, 0x11, 0x4F, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0xB, L5B94, 0x14, 0x1B4, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x63, L667C, 0x13, 0x1A6, 5, 1, 7, 2, 0, 0, 0
    ret_7
L01F4:
    set_handler_55         L0200
    exit_0
L0200:
    op58
    flag_goto_47           L0248, 0x97, 1
    textbox_open_90        0, 2, 0
    say_93                 0xC, 0x17D, 0x322
    textbox_close_92
    flag_clear_46          0x97
    branch5_5              L0274
L0248:
    textbox_open_90        0, 9, 0
    say_93                 0xC, 0x17C, 0x323
    textbox_close_92
    flag_set_45            0x97
L0274:
    op57
    set_handler_55         0
    ret_7
L0284:
    set_handler_55         L0290
    exit_0
L0290:
    op58
    op88                   3, 0x1F
    op153                  0, 0
    op147
    op154                  0
    scan_rate_set_142      0x4D, 0x64
    give_digimon_143       0x4D, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    flag_set_45            0xC8
    scan_rate_set_142      0x107, 0x64
    give_digimon_143       0x107, 0x3C
    op156
    flag_set_45            0xC9
    scan_rate_set_142      0x13A, 0x64
    give_digimon_143       0x13A, 0x3C
    op156
    flag_set_45            0xCC
    scan_rate_set_142      0x11F, 0x64
    give_digimon_143       0x11F, 0x3C
    op156
    flag_set_45            0xC9
    scan_rate_set_142      0x108, 0x64
    give_digimon_143       0x108, 0x3C
    op156
    flag_set_45            0xCD
    scan_rate_set_142      0x127, 0x64
    give_digimon_143       0x127, 0x3C
    op156
    flag_set_45            0xCC
    scan_rate_set_142      0x147, 0x64
    give_digimon_143       0x147, 0x3C
    op156
    flag_set_45            0xCA
    scan_rate_set_142      0x137, 0x64
    give_digimon_143       0x137, 0x3C
    op156
    flag_set_45            0xCB
    scan_rate_set_142      0x154, 0x64
    give_digimon_143       0x154, 0x3C
    op156
    flag_set_45            0xCA
    scan_rate_set_142      0x169, 0x64
    give_digimon_143       0x169, 0x3C
    op156
    give_item_121          0xE6, 1
    give_item_121          0xF4, 1
    give_item_121          0xF5, 1
    give_item_121          0xF9, 1
    give_item_121          0x105, 1
    give_item_121          0xFD, 1
    flag_set_45            0x452
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F
    flag_set_45            0x490
    flag_set_45            0x491
    flag_set_45            0x492
    flag_set_45            0x493
    flag_set_45            0x494
    flag_set_45            0x4CB
    flag_set_45            0x495
    flag_set_45            0x496
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9
    flag_set_45            0x4BA
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    flag_set_45            0x4CC
    flag_set_45            0x4C1
    flag_set_45            0x4C2
    flag_set_45            0x4C3
    flag_set_45            0x4C4
    flag_set_45            0x4C5
    flag_set_45            0x4C6
    flag_set_45            0x4C7
    flag_set_45            0x4C8
    flag_set_45            0x4C9
    flag_set_45            0x4CA
    flag_set_45            0x4D2
    flag_set_45            0x4D3
    flag_set_45            0x4D4
    flag_set_45            0x4D5
    flag_set_45            0x4D6
    flag_set_45            0x4D7
    flag_set_45            0x4D8
    flag_set_45            0x4D9
    flag_set_45            0x4DA
    flag_set_45            0x9BB
    flag_set_45            0x4DB
    flag_set_45            0x4DC
    flag_set_45            0x4DD
    flag_set_45            0x4DE
    flag_set_45            0x4DF
    flag_set_45            0x4E0
    flag_set_45            0x4E1
    flag_set_45            0x4E2
    flag_set_45            0x4E3
    flag_set_45            0x4E4
    flag_set_45            0x4E5
    flag_set_45            0x4E6
    flag_set_45            0x4E7
    flag_set_45            0x4E8
    flag_set_45            0x4E9
    flag_set_45            0x4EA
    flag_set_45            0x4F2
    flag_set_45            0x4F3
    flag_set_45            0x4F4
    flag_set_45            0x4F5
    flag_set_45            0x4F6
    flag_set_45            0x4F7
    flag_set_45            0x4F8
    flag_set_45            0x4F9
    flag_set_45            0x91B
    flag_set_45            0x4FA
    flag_set_45            0x4FF
    flag_set_45            0x500
    flag_set_45            0x4FB
    flag_set_45            0x4FC
    flag_set_45            0x4FD
    flag_set_45            0x4FE
    flag_set_45            0x501
    flag_set_45            0x502
    flag_set_45            0x503
    flag_set_45            0x504
    flag_set_45            0x505
    flag_set_45            0x506
    flag_set_45            0x507
    flag_set_45            0x508
    flag_set_45            0x509
    flag_set_45            0x50A
    flag_set_45            0x50B
    flag_set_45            0x50C
    flag_set_45            0x50D
    flag_set_45            0x50E
    flag_set_45            0x50F
    flag_set_45            0x510
    flag_set_45            0x511
    flag_set_45            0x512
    flag_set_45            0x513
    flag_set_45            0x514
    flag_set_45            0x515
    flag_set_45            0x516
    flag_set_45            0x517
    flag_set_45            0x518
    flag_set_45            0x519
    flag_set_45            0x51A
    flag_set_45            0x51B
    flag_set_45            0x51C
    flag_set_45            0x51D
    flag_set_45            0x51E
    flag_set_45            0x51F
    flag_set_45            0x520
    flag_set_45            0x521
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461
    flag_set_45            0x462
    flag_set_45            0x463
    flag_set_45            0x464
    flag_set_45            0x524
    flag_set_45            0x525
    flag_set_45            0x526
    flag_set_45            0x529
    flag_set_45            0x52A
    flag_set_45            0x5E1
    flag_set_45            0x5EC
    flag_set_45            0x5F6
    flag_set_45            0x600
    flag_set_45            0x663
    flag_set_45            0x66D
    flag_set_45            0x679
    flag_set_45            0x684
    flag_set_45            0x6E7
    flag_set_45            0x6F1
    flag_set_45            0x6FB
    flag_set_45            0x707
    give_item_121          0xE2, 1
    give_item_121          0, 2
    give_item_121          1, 2
    give_item_121          5, 3
    give_item_121          0, 2
    give_item_121          2, 2
    give_item_121          6, 2
    give_item_121          0xA, 2
    give_item_121          0x15, 1
    give_item_121          0x18, 1
    give_item_121          0x19, 1
    give_item_121          0x9D, 1
    give_item_121          0x226, 1
    give_item_121          3, 3
    give_item_121          8, 3
    give_item_121          0xA, 2
    give_item_121          0x11, 2
    give_item_121          0xE6, 1
    give_item_121          0x107, 1
    give_item_121          0x269, 1
    op122                  0x16C10
    op123                  0x52D0
    give_item_121          0x35F, 1
    give_item_121          0x360, 1
    give_item_121          0x37C, 1
    flag_set_45            0x7D6
    flag_set_45            0x9BC
    give_item_121          0x37F, 1
    flag_set_45            0x7E8
    flag_set_45            0x9C1
    give_item_121          0x361, 1
    give_item_121          0x3A2, 1
    give_item_121          0x3A3, 1
    give_item_121          0x396, 1
    flag_set_45            0x9D8
    give_item_121          0x225, 1
    give_item_121          0x22A, 1
    give_item_121          0x397, 1
    flag_set_45            0x7EF
    flag_set_45            0x9D9
    give_item_121          0x380, 1
    flag_set_45            0x9BB
    give_item_121          0x3A4, 1
    give_item_121          0x398, 1
    flag_set_45            0x7F2
    flag_set_45            0x9DA
    give_item_121          0x382, 1
    flag_set_45            0x7F4
    flag_set_45            0x9C3
    give_item_121          0x39A, 1
    flag_set_45            0x80C
    flag_set_45            0x9DC
    give_item_121          0x362, 1
    give_item_121          0x363, 1
    give_item_121          0x39E, 1
    give_item_121          0x3A0, 1
    give_item_121          0x3A1, 1
    give_item_121          0x3A5, 1
    give_item_121          0x3A6, 1
    give_item_121          0x39C, 1
    flag_set_45            0x831
    flag_set_45            0x9DE
    give_item_121          0x364, 1
    give_item_121          0x121, 0x64
    give_item_121          0x122, 0x14
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    flag_set_45            0x91A
    flag_set_45            0x18
    textbox_open_90        0, 7, 0
    say_93                 0xD, 0x1A4, 0xBC7
    textbox_close_92
    give_item_121          0x121, 0x64
    op117                  1
    op117                  2
    op118                  1
    op118                  2
    op118                  3
    op118                  4
    op118                  5
    op118                  6
    op118                  7
    op118                  8
    op118                  9
    op118                  0xA
    op118                  0xB
    op118                  0xC
    op118                  0xD
    op118                  0xE
    op118                  0xF
    op118                  0x10
    op118                  0x11
    op118                  0x12
    op118                  0x13
    op118                  0x14
    op118                  0x15
    op118                  0x16
    op118                  0x17
    op118                  0x18
    op118                  0x19
    obj_destroy_51         0
    warp_70                0xD, 0, 0
    op57
    set_handler_55         0
    ret_7
L0D40:
    set_handler_55         L0D4C
    exit_0
L0D4C:
    op58
    op122                  v1
    op123                  v2
    give_item_121          0x14, v3
    op57
    set_handler_55         0
    ret_7
L0D7C:
    set_handler_55         L0D88
    exit_0
L0D88:
    op58
    if_var_goto_21         L0DA4, 1, 0
    flag_set_45            0xC8
L0DA4:
    if_var_goto_21         L0DBC, 1, 1
    flag_set_45            0xC9
L0DBC:
    if_var_goto_21         L0DD4, 1, 2
    flag_set_45            0xCA
L0DD4:
    if_var_goto_21         L0DEC, 1, 3
    flag_set_45            0xCB
L0DEC:
    if_var_goto_21         L0E04, 1, 4
    flag_set_45            0xCC
L0E04:
    if_var_goto_21         L0E1C, 1, 5
    flag_set_45            0xCD
L0E1C:
    if_var_goto_21         L0E44, 3, 0
    scan_rate_set_142      0x36, 0x64
    give_digimon_143       0x36, v2
L0E44:
    if_var_goto_21         L0E6C, 3, 1
    scan_rate_set_142      0x37, 0x64
    give_digimon_143       0x37, v2
L0E6C:
    if_var_goto_21         L0E94, 3, 2
    scan_rate_set_142      0x38, 0x64
    give_digimon_143       0x38, v2
L0E94:
    if_var_goto_21         L0EBC, 3, 3
    scan_rate_set_142      0x39, 0x64
    give_digimon_143       0x39, v2
L0EBC:
    if_var_goto_21         L0EE4, 3, 4
    scan_rate_set_142      0x3A, 0x64
    give_digimon_143       0x3A, v2
L0EE4:
    if_var_goto_21         L0F0C, 3, 5
    scan_rate_set_142      0x3B, 0x64
    give_digimon_143       0x3B, v2
L0F0C:
    if_var_goto_21         L0F34, 3, 6
    scan_rate_set_142      0x3C, 0x64
    give_digimon_143       0x3C, v2
L0F34:
    if_var_goto_21         L0F5C, 3, 7
    scan_rate_set_142      0x3D, 0x64
    give_digimon_143       0x3D, v2
L0F5C:
    if_var_goto_21         L0F84, 3, 8
    scan_rate_set_142      0x3E, 0x64
    give_digimon_143       0x3E, v2
L0F84:
    if_var_goto_21         L0FAC, 3, 9
    scan_rate_set_142      0x3F, 0x64
    give_digimon_143       0x3F, v2
L0FAC:
    if_var_goto_21         L0FD4, 3, 0xA
    scan_rate_set_142      0x40, 0x64
    give_digimon_143       0x40, v2
L0FD4:
    if_var_goto_21         L0FFC, 3, 0xB
    scan_rate_set_142      0x41, 0x64
    give_digimon_143       0x41, v2
L0FFC:
    if_var_goto_21         L1024, 3, 0xC
    scan_rate_set_142      0x42, 0x64
    give_digimon_143       0x42, v2
L1024:
    if_var_goto_21         L104C, 3, 0xD
    scan_rate_set_142      0x43, 0x64
    give_digimon_143       0x43, v2
L104C:
    if_var_goto_21         L1074, 3, 0xE
    scan_rate_set_142      0x44, 0x64
    give_digimon_143       0x44, v2
L1074:
    if_var_goto_21         L109C, 3, 0xF
    scan_rate_set_142      0x45, 0x64
    give_digimon_143       0x45, v2
L109C:
    if_var_goto_21         L10C4, 3, 0x10
    scan_rate_set_142      0x46, 0x64
    give_digimon_143       0x46, v2
L10C4:
    if_var_goto_21         L10EC, 3, 0x11
    scan_rate_set_142      0x47, 0x64
    give_digimon_143       0x47, v2
L10EC:
    if_var_goto_21         L1114, 3, 0x12
    scan_rate_set_142      0x48, 0x64
    give_digimon_143       0x48, v2
L1114:
    if_var_goto_21         L113C, 3, 0x13
    scan_rate_set_142      0x49, 0x64
    give_digimon_143       0x49, v2
L113C:
    if_var_goto_21         L1164, 3, 0x14
    scan_rate_set_142      0x4A, 0x64
    give_digimon_143       0x4A, v2
L1164:
    if_var_goto_21         L118C, 3, 0x15
    scan_rate_set_142      0x4B, 0x64
    give_digimon_143       0x4B, v2
L118C:
    if_var_goto_21         L11B4, 3, 0x16
    scan_rate_set_142      0x4C, 0x64
    give_digimon_143       0x4C, v2
L11B4:
    if_var_goto_21         L11DC, 3, 0x17
    scan_rate_set_142      0x4D, 0x64
    give_digimon_143       0x4D, v2
L11DC:
    if_var_goto_21         L1204, 3, 0x18
    scan_rate_set_142      0x4E, 0x64
    give_digimon_143       0x4E, v2
L1204:
    if_var_goto_21         L122C, 3, 0x19
    scan_rate_set_142      0x4F, 0x64
    give_digimon_143       0x4F, v2
L122C:
    if_var_goto_21         L1254, 3, 0x1A
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, v2
L1254:
    if_var_goto_21         L127C, 3, 0x1B
    scan_rate_set_142      0x51, 0x64
    give_digimon_143       0x51, v2
L127C:
    if_var_goto_21         L12A4, 3, 0x1C
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, v2
L12A4:
    if_var_goto_21         L12CC, 3, 0x1D
    scan_rate_set_142      0x53, 0x64
    give_digimon_143       0x53, v2
L12CC:
    if_var_goto_21         L12F4, 3, 0x1E
    scan_rate_set_142      0x54, 0x64
    give_digimon_143       0x54, v2
L12F4:
    if_var_goto_21         L131C, 3, 0x1F
    scan_rate_set_142      0x55, 0x64
    give_digimon_143       0x55, v2
L131C:
    if_var_goto_21         L1344, 3, 0x20
    scan_rate_set_142      0x56, 0x64
    give_digimon_143       0x56, v2
L1344:
    if_var_goto_21         L136C, 3, 0x21
    scan_rate_set_142      0x57, 0x64
    give_digimon_143       0x57, v2
L136C:
    if_var_goto_21         L1394, 3, 0x22
    scan_rate_set_142      0x58, 0x64
    give_digimon_143       0x58, v2
L1394:
    if_var_goto_21         L13BC, 3, 0x23
    scan_rate_set_142      0x59, 0x64
    give_digimon_143       0x59, v2
L13BC:
    if_var_goto_21         L13E4, 3, 0x24
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, v2
L13E4:
    if_var_goto_21         L140C, 3, 0x25
    scan_rate_set_142      0x5B, 0x64
    give_digimon_143       0x5B, v2
L140C:
    if_var_goto_21         L1434, 3, 0x26
    scan_rate_set_142      0x5C, 0x64
    give_digimon_143       0x5C, v2
L1434:
    if_var_goto_21         L145C, 3, 0x27
    scan_rate_set_142      0x5D, 0x64
    give_digimon_143       0x5D, v2
L145C:
    if_var_goto_21         L1484, 3, 0x28
    scan_rate_set_142      0x5E, 0x64
    give_digimon_143       0x5E, v2
L1484:
    if_var_goto_21         L14AC, 3, 0x29
    scan_rate_set_142      0x5F, 0x64
    give_digimon_143       0x5F, v2
L14AC:
    if_var_goto_21         L14D4, 3, 0x2A
    scan_rate_set_142      0x60, 0x64
    give_digimon_143       0x60, v2
L14D4:
    if_var_goto_21         L14FC, 3, 0x2B
    scan_rate_set_142      0x61, 0x64
    give_digimon_143       0x61, v2
L14FC:
    if_var_goto_21         L1524, 3, 0x2C
    scan_rate_set_142      0x62, 0x64
    give_digimon_143       0x62, v2
L1524:
    if_var_goto_21         L154C, 3, 0x2D
    scan_rate_set_142      0x63, 0x64
    give_digimon_143       0x63, v2
L154C:
    if_var_goto_21         L1574, 3, 0x2E
    scan_rate_set_142      0x64, 0x64
    give_digimon_143       0x64, v2
L1574:
    if_var_goto_21         L159C, 3, 0x2F
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, v2
L159C:
    if_var_goto_21         L15C4, 3, 0x30
    scan_rate_set_142      0x66, 0x64
    give_digimon_143       0x66, v2
L15C4:
    if_var_goto_21         L15EC, 3, 0x31
    scan_rate_set_142      0x67, 0x64
    give_digimon_143       0x67, v2
L15EC:
    if_var_goto_21         L1614, 3, 0x32
    scan_rate_set_142      0x68, 0x64
    give_digimon_143       0x68, v2
L1614:
    if_var_goto_21         L163C, 3, 0x33
    scan_rate_set_142      0x69, 0x64
    give_digimon_143       0x69, v2
L163C:
    if_var_goto_21         L1664, 3, 0x34
    scan_rate_set_142      0x6A, 0x64
    give_digimon_143       0x6A, v2
L1664:
    if_var_goto_21         L168C, 3, 0x35
    scan_rate_set_142      0x6B, 0x64
    give_digimon_143       0x6B, v2
L168C:
    if_var_goto_21         L16B4, 3, 0x36
    scan_rate_set_142      0x6C, 0x64
    give_digimon_143       0x6C, v2
L16B4:
    if_var_goto_21         L16DC, 3, 0x37
    scan_rate_set_142      0x6D, 0x64
    give_digimon_143       0x6D, v2
L16DC:
    if_var_goto_21         L1704, 3, 0x38
    scan_rate_set_142      0x6E, 0x64
    give_digimon_143       0x6E, v2
L1704:
    if_var_goto_21         L172C, 3, 0x39
    scan_rate_set_142      0x6F, 0x64
    give_digimon_143       0x6F, v2
L172C:
    if_var_goto_21         L1754, 3, 0x3A
    scan_rate_set_142      0x70, 0x64
    give_digimon_143       0x70, v2
L1754:
    if_var_goto_21         L177C, 3, 0x3B
    scan_rate_set_142      0x71, 0x64
    give_digimon_143       0x71, v2
L177C:
    if_var_goto_21         L17A4, 3, 0x3C
    scan_rate_set_142      0x72, 0x64
    give_digimon_143       0x72, v2
L17A4:
    if_var_goto_21         L17CC, 3, 0x3D
    scan_rate_set_142      0x73, 0x64
    give_digimon_143       0x73, v2
L17CC:
    if_var_goto_21         L17F4, 3, 0x3E
    scan_rate_set_142      0x74, 0x64
    give_digimon_143       0x74, v2
L17F4:
    if_var_goto_21         L181C, 3, 0x3F
    scan_rate_set_142      0x75, 0x64
    give_digimon_143       0x75, v2
L181C:
    if_var_goto_21         L1844, 3, 0x40
    scan_rate_set_142      0x76, 0x64
    give_digimon_143       0x76, v2
L1844:
    if_var_goto_21         L186C, 3, 0x41
    scan_rate_set_142      0x77, 0x64
    give_digimon_143       0x77, v2
L186C:
    if_var_goto_21         L1894, 3, 0x42
    scan_rate_set_142      0x78, 0x64
    give_digimon_143       0x78, v2
L1894:
    if_var_goto_21         L18BC, 3, 0x43
    scan_rate_set_142      0x79, 0x64
    give_digimon_143       0x79, v2
L18BC:
    if_var_goto_21         L18E4, 3, 0x44
    scan_rate_set_142      0x7A, 0x64
    give_digimon_143       0x7A, v2
L18E4:
    if_var_goto_21         L190C, 3, 0x45
    scan_rate_set_142      0x7B, 0x64
    give_digimon_143       0x7B, v2
L190C:
    if_var_goto_21         L1934, 3, 0x46
    scan_rate_set_142      0x7C, 0x64
    give_digimon_143       0x7C, v2
L1934:
    if_var_goto_21         L195C, 3, 0x47
    scan_rate_set_142      0x7D, 0x64
    give_digimon_143       0x7D, v2
L195C:
    if_var_goto_21         L1984, 3, 0x48
    scan_rate_set_142      0x7E, 0x64
    give_digimon_143       0x7E, v2
L1984:
    if_var_goto_21         L19AC, 3, 0x49
    scan_rate_set_142      0x7F, 0x64
    give_digimon_143       0x7F, v2
L19AC:
    if_var_goto_21         L19D4, 3, 0x4A
    scan_rate_set_142      0x80, 0x64
    give_digimon_143       0x80, v2
L19D4:
    if_var_goto_21         L19FC, 3, 0x4B
    scan_rate_set_142      0x81, 0x64
    give_digimon_143       0x81, v2
L19FC:
    if_var_goto_21         L1A24, 3, 0x4C
    scan_rate_set_142      0x82, 0x64
    give_digimon_143       0x82, v2
L1A24:
    if_var_goto_21         L1A4C, 3, 0x4D
    scan_rate_set_142      0x83, 0x64
    give_digimon_143       0x83, v2
L1A4C:
    if_var_goto_21         L1A74, 3, 0x4E
    scan_rate_set_142      0x84, 0x64
    give_digimon_143       0x84, v2
L1A74:
    if_var_goto_21         L1A9C, 3, 0x4F
    scan_rate_set_142      0x85, 0x64
    give_digimon_143       0x85, v2
L1A9C:
    if_var_goto_21         L1AC4, 3, 0x50
    scan_rate_set_142      0x86, 0x64
    give_digimon_143       0x86, v2
L1AC4:
    if_var_goto_21         L1AEC, 3, 0x51
    scan_rate_set_142      0x87, 0x64
    give_digimon_143       0x87, v2
L1AEC:
    if_var_goto_21         L1B14, 3, 0x52
    scan_rate_set_142      0x88, 0x64
    give_digimon_143       0x88, v2
L1B14:
    if_var_goto_21         L1B3C, 3, 0x53
    scan_rate_set_142      0x89, 0x64
    give_digimon_143       0x89, v2
L1B3C:
    if_var_goto_21         L1B64, 3, 0x54
    scan_rate_set_142      0x8A, 0x64
    give_digimon_143       0x8A, v2
L1B64:
    if_var_goto_21         L1B8C, 3, 0x55
    scan_rate_set_142      0x8B, 0x64
    give_digimon_143       0x8B, v2
L1B8C:
    if_var_goto_21         L1BB4, 3, 0x56
    scan_rate_set_142      0x8C, 0x64
    give_digimon_143       0x8C, v2
L1BB4:
    if_var_goto_21         L1BDC, 3, 0x57
    scan_rate_set_142      0x8D, 0x64
    give_digimon_143       0x8D, v2
L1BDC:
    if_var_goto_21         L1C04, 3, 0x58
    scan_rate_set_142      0x8E, 0x64
    give_digimon_143       0x8E, v2
L1C04:
    if_var_goto_21         L1C2C, 3, 0x59
    scan_rate_set_142      0x8F, 0x64
    give_digimon_143       0x8F, v2
L1C2C:
    if_var_goto_21         L1C54, 3, 0x5A
    scan_rate_set_142      0x90, 0x64
    give_digimon_143       0x90, v2
L1C54:
    if_var_goto_21         L1C7C, 3, 0x5B
    scan_rate_set_142      0x91, 0x64
    give_digimon_143       0x91, v2
L1C7C:
    if_var_goto_21         L1CA4, 3, 0x5C
    scan_rate_set_142      0x92, 0x64
    give_digimon_143       0x92, v2
L1CA4:
    if_var_goto_21         L1CCC, 3, 0x5D
    scan_rate_set_142      0x93, 0x64
    give_digimon_143       0x93, v2
L1CCC:
    if_var_goto_21         L1CF4, 3, 0x5E
    scan_rate_set_142      0x94, 0x64
    give_digimon_143       0x94, v2
L1CF4:
    if_var_goto_21         L1D1C, 3, 0x5F
    scan_rate_set_142      0x95, 0x64
    give_digimon_143       0x95, v2
L1D1C:
    if_var_goto_21         L1D44, 3, 0x60
    scan_rate_set_142      0x96, 0x64
    give_digimon_143       0x96, v2
L1D44:
    if_var_goto_21         L1D6C, 3, 0x61
    scan_rate_set_142      0x97, 0x64
    give_digimon_143       0x97, v2
L1D6C:
    if_var_goto_21         L1D94, 3, 0x62
    scan_rate_set_142      0x98, 0x64
    give_digimon_143       0x98, v2
L1D94:
    if_var_goto_21         L1DBC, 3, 0x63
    scan_rate_set_142      0x99, 0x64
    give_digimon_143       0x99, v2
L1DBC:
    if_var_goto_21         L1DE4, 3, 0x64
    scan_rate_set_142      0x9A, 0x64
    give_digimon_143       0x9A, v2
L1DE4:
    if_var_goto_21         L1E0C, 3, 0x65
    scan_rate_set_142      0x9B, 0x64
    give_digimon_143       0x9B, v2
L1E0C:
    if_var_goto_21         L1E34, 3, 0x66
    scan_rate_set_142      0x9C, 0x64
    give_digimon_143       0x9C, v2
L1E34:
    if_var_goto_21         L1E5C, 3, 0x67
    scan_rate_set_142      0x9D, 0x64
    give_digimon_143       0x9D, v2
L1E5C:
    if_var_goto_21         L1E84, 3, 0x68
    scan_rate_set_142      0x9E, 0x64
    give_digimon_143       0x9E, v2
L1E84:
    if_var_goto_21         L1EAC, 3, 0x69
    scan_rate_set_142      0x9F, 0x64
    give_digimon_143       0x9F, v2
L1EAC:
    if_var_goto_21         L1ED4, 3, 0x6A
    scan_rate_set_142      0xA0, 0x64
    give_digimon_143       0xA0, v2
L1ED4:
    if_var_goto_21         L1EFC, 3, 0x6B
    scan_rate_set_142      0xA1, 0x64
    give_digimon_143       0xA1, v2
L1EFC:
    if_var_goto_21         L1F24, 3, 0x6C
    scan_rate_set_142      0xA2, 0x64
    give_digimon_143       0xA2, v2
L1F24:
    if_var_goto_21         L1F4C, 3, 0x6D
    scan_rate_set_142      0xA3, 0x64
    give_digimon_143       0xA3, v2
L1F4C:
    if_var_goto_21         L1F74, 3, 0x6E
    scan_rate_set_142      0xA4, 0x64
    give_digimon_143       0xA4, v2
L1F74:
    if_var_goto_21         L1F9C, 3, 0x6F
    scan_rate_set_142      0xA5, 0x64
    give_digimon_143       0xA5, v2
L1F9C:
    if_var_goto_21         L1FC4, 3, 0x70
    scan_rate_set_142      0xA6, 0x64
    give_digimon_143       0xA6, v2
L1FC4:
    if_var_goto_21         L1FEC, 3, 0x71
    scan_rate_set_142      0xA7, 0x64
    give_digimon_143       0xA7, v2
L1FEC:
    if_var_goto_21         L2014, 3, 0x72
    scan_rate_set_142      0xA8, 0x64
    give_digimon_143       0xA8, v2
L2014:
    if_var_goto_21         L203C, 3, 0x73
    scan_rate_set_142      0xA9, 0x64
    give_digimon_143       0xA9, v2
L203C:
    if_var_goto_21         L2064, 3, 0x74
    scan_rate_set_142      0xAA, 0x64
    give_digimon_143       0xAA, v2
L2064:
    if_var_goto_21         L208C, 3, 0x75
    scan_rate_set_142      0xAB, 0x64
    give_digimon_143       0xAB, v2
L208C:
    if_var_goto_21         L20B4, 3, 0x76
    scan_rate_set_142      0xAC, 0x64
    give_digimon_143       0xAC, v2
L20B4:
    if_var_goto_21         L20DC, 3, 0x77
    scan_rate_set_142      0xAD, 0x64
    give_digimon_143       0xAD, v2
L20DC:
    if_var_goto_21         L2104, 3, 0x78
    scan_rate_set_142      0xAE, 0x64
    give_digimon_143       0xAE, v2
L2104:
    if_var_goto_21         L212C, 3, 0x79
    scan_rate_set_142      0xAF, 0x64
    give_digimon_143       0xAF, v2
L212C:
    if_var_goto_21         L2154, 3, 0x7A
    scan_rate_set_142      0xB0, 0x64
    give_digimon_143       0xB0, v2
L2154:
    if_var_goto_21         L217C, 3, 0x7B
    scan_rate_set_142      0xB1, 0x64
    give_digimon_143       0xB1, v2
L217C:
    if_var_goto_21         L21A4, 3, 0x7C
    scan_rate_set_142      0xB2, 0x64
    give_digimon_143       0xB2, v2
L21A4:
    if_var_goto_21         L21CC, 3, 0x7D
    scan_rate_set_142      0xB3, 0x64
    give_digimon_143       0xB3, v2
L21CC:
    if_var_goto_21         L21F4, 3, 0x7E
    scan_rate_set_142      0xB4, 0x64
    give_digimon_143       0xB4, v2
L21F4:
    if_var_goto_21         L221C, 3, 0x7F
    scan_rate_set_142      0xB5, 0x64
    give_digimon_143       0xB5, v2
L221C:
    if_var_goto_21         L2244, 3, 0x80
    scan_rate_set_142      0xB6, 0x64
    give_digimon_143       0xB6, v2
L2244:
    if_var_goto_21         L226C, 3, 0x81
    scan_rate_set_142      0xB7, 0x64
    give_digimon_143       0xB7, v2
L226C:
    if_var_goto_21         L2294, 3, 0x82
    scan_rate_set_142      0xB8, 0x64
    give_digimon_143       0xB8, v2
L2294:
    if_var_goto_21         L22BC, 3, 0x83
    scan_rate_set_142      0xB9, 0x64
    give_digimon_143       0xB9, v2
L22BC:
    if_var_goto_21         L22E4, 3, 0x84
    scan_rate_set_142      0xBA, 0x64
    give_digimon_143       0xBA, v2
L22E4:
    if_var_goto_21         L230C, 3, 0x85
    scan_rate_set_142      0xBB, 0x64
    give_digimon_143       0xBB, v2
L230C:
    if_var_goto_21         L2334, 3, 0x86
    scan_rate_set_142      0xBC, 0x64
    give_digimon_143       0xBC, v2
L2334:
    if_var_goto_21         L235C, 3, 0x87
    scan_rate_set_142      0xBD, 0x64
    give_digimon_143       0xBD, v2
L235C:
    if_var_goto_21         L2384, 3, 0x88
    scan_rate_set_142      0xBE, 0x64
    give_digimon_143       0xBE, v2
L2384:
    if_var_goto_21         L23AC, 3, 0x89
    scan_rate_set_142      0xBF, 0x64
    give_digimon_143       0xBF, v2
L23AC:
    if_var_goto_21         L23D4, 3, 0x8A
    scan_rate_set_142      0xC0, 0x64
    give_digimon_143       0xC0, v2
L23D4:
    if_var_goto_21         L23FC, 3, 0x8B
    scan_rate_set_142      0xC1, 0x64
    give_digimon_143       0xC1, v2
L23FC:
    if_var_goto_21         L2424, 3, 0x8C
    scan_rate_set_142      0xC2, 0x64
    give_digimon_143       0xC2, v2
L2424:
    if_var_goto_21         L244C, 3, 0x8D
    scan_rate_set_142      0xC3, 0x64
    give_digimon_143       0xC3, v2
L244C:
    if_var_goto_21         L2474, 3, 0x8E
    scan_rate_set_142      0xC4, 0x64
    give_digimon_143       0xC4, v2
L2474:
    if_var_goto_21         L249C, 3, 0x8F
    scan_rate_set_142      0xC5, 0x64
    give_digimon_143       0xC5, v2
L249C:
    if_var_goto_21         L24C4, 3, 0x90
    scan_rate_set_142      0xC6, 0x64
    give_digimon_143       0xC6, v2
L24C4:
    if_var_goto_21         L24EC, 3, 0x91
    scan_rate_set_142      0xC7, 0x64
    give_digimon_143       0xC7, v2
L24EC:
    if_var_goto_21         L2514, 3, 0x92
    scan_rate_set_142      0xC8, 0x64
    give_digimon_143       0xC8, v2
L2514:
    if_var_goto_21         L253C, 3, 0x93
    scan_rate_set_142      0xC9, 0x64
    give_digimon_143       0xC9, v2
L253C:
    if_var_goto_21         L2564, 3, 0x94
    scan_rate_set_142      0xCA, 0x64
    give_digimon_143       0xCA, v2
L2564:
    if_var_goto_21         L258C, 3, 0x95
    scan_rate_set_142      0xCB, 0x64
    give_digimon_143       0xCB, v2
L258C:
    if_var_goto_21         L25B4, 3, 0x96
    scan_rate_set_142      0xCC, 0x64
    give_digimon_143       0xCC, v2
L25B4:
    if_var_goto_21         L25DC, 3, 0x97
    scan_rate_set_142      0xCD, 0x64
    give_digimon_143       0xCD, v2
L25DC:
    if_var_goto_21         L2604, 3, 0x98
    scan_rate_set_142      0xCE, 0x64
    give_digimon_143       0xCE, v2
L2604:
    if_var_goto_21         L262C, 3, 0x99
    scan_rate_set_142      0xCF, 0x64
    give_digimon_143       0xCF, v2
L262C:
    if_var_goto_21         L2654, 3, 0x9A
    scan_rate_set_142      0xD0, 0x64
    give_digimon_143       0xD0, v2
L2654:
    if_var_goto_21         L267C, 3, 0x9B
    scan_rate_set_142      0xD1, 0x64
    give_digimon_143       0xD1, v2
L267C:
    if_var_goto_21         L26A4, 3, 0x9C
    scan_rate_set_142      0xD2, 0x64
    give_digimon_143       0xD2, v2
L26A4:
    if_var_goto_21         L26CC, 3, 0x9D
    scan_rate_set_142      0xD3, 0x64
    give_digimon_143       0xD3, v2
L26CC:
    if_var_goto_21         L26F4, 3, 0x9E
    scan_rate_set_142      0xD4, 0x64
    give_digimon_143       0xD4, v2
L26F4:
    if_var_goto_21         L271C, 3, 0x9F
    scan_rate_set_142      0xD5, 0x64
    give_digimon_143       0xD5, v2
L271C:
    if_var_goto_21         L2744, 3, 0xA0
    scan_rate_set_142      0xD6, 0x64
    give_digimon_143       0xD6, v2
L2744:
    if_var_goto_21         L276C, 3, 0xA1
    scan_rate_set_142      0xD7, 0x64
    give_digimon_143       0xD7, v2
L276C:
    if_var_goto_21         L2794, 3, 0xA2
    scan_rate_set_142      0xD8, 0x64
    give_digimon_143       0xD8, v2
L2794:
    if_var_goto_21         L27BC, 3, 0xA3
    scan_rate_set_142      0xD9, 0x64
    give_digimon_143       0xD9, v2
L27BC:
    if_var_goto_21         L27E4, 3, 0xA4
    scan_rate_set_142      0xDA, 0x64
    give_digimon_143       0xDA, v2
L27E4:
    if_var_goto_21         L280C, 3, 0xA5
    scan_rate_set_142      0xDB, 0x64
    give_digimon_143       0xDB, v2
L280C:
    if_var_goto_21         L2834, 3, 0xA6
    scan_rate_set_142      0xDC, 0x64
    give_digimon_143       0xDC, v2
L2834:
    if_var_goto_21         L285C, 3, 0xA7
    scan_rate_set_142      0xDD, 0x64
    give_digimon_143       0xDD, v2
L285C:
    if_var_goto_21         L2884, 3, 0xA8
    scan_rate_set_142      0xDE, 0x64
    give_digimon_143       0xDE, v2
L2884:
    if_var_goto_21         L28AC, 3, 0xA9
    scan_rate_set_142      0xDF, 0x64
    give_digimon_143       0xDF, v2
L28AC:
    if_var_goto_21         L28D4, 3, 0xAA
    scan_rate_set_142      0xE0, 0x64
    give_digimon_143       0xE0, v2
L28D4:
    if_var_goto_21         L28FC, 3, 0xAB
    scan_rate_set_142      0xE1, 0x64
    give_digimon_143       0xE1, v2
L28FC:
    if_var_goto_21         L2924, 3, 0xAC
    scan_rate_set_142      0xE2, 0x64
    give_digimon_143       0xE2, v2
L2924:
    if_var_goto_21         L294C, 3, 0xAD
    scan_rate_set_142      0xE3, 0x64
    give_digimon_143       0xE3, v2
L294C:
    if_var_goto_21         L2974, 3, 0xAE
    scan_rate_set_142      0xE4, 0x64
    give_digimon_143       0xE4, v2
L2974:
    if_var_goto_21         L299C, 3, 0xAF
    scan_rate_set_142      0xE5, 0x64
    give_digimon_143       0xE5, v2
L299C:
    if_var_goto_21         L29C4, 3, 0xB0
    scan_rate_set_142      0xE6, 0x64
    give_digimon_143       0xE6, v2
L29C4:
    if_var_goto_21         L29EC, 3, 0xB1
    scan_rate_set_142      0xE7, 0x64
    give_digimon_143       0xE7, v2
L29EC:
    if_var_goto_21         L2A14, 3, 0xB2
    scan_rate_set_142      0xE8, 0x64
    give_digimon_143       0xE8, v2
L2A14:
    if_var_goto_21         L2A3C, 3, 0xB3
    scan_rate_set_142      0xE9, 0x64
    give_digimon_143       0xE9, v2
L2A3C:
    if_var_goto_21         L2A64, 3, 0xB4
    scan_rate_set_142      0xEA, 0x64
    give_digimon_143       0xEA, v2
L2A64:
    if_var_goto_21         L2A8C, 3, 0xB5
    scan_rate_set_142      0xEB, 0x64
    give_digimon_143       0xEB, v2
L2A8C:
    if_var_goto_21         L2AB4, 3, 0xB6
    scan_rate_set_142      0xEC, 0x64
    give_digimon_143       0xEC, v2
L2AB4:
    if_var_goto_21         L2ADC, 3, 0xB7
    scan_rate_set_142      0xED, 0x64
    give_digimon_143       0xED, v2
L2ADC:
    if_var_goto_21         L2B04, 3, 0xB8
    scan_rate_set_142      0xEE, 0x64
    give_digimon_143       0xEE, v2
L2B04:
    if_var_goto_21         L2B2C, 3, 0xB9
    scan_rate_set_142      0xEF, 0x64
    give_digimon_143       0xEF, v2
L2B2C:
    if_var_goto_21         L2B54, 3, 0xBA
    scan_rate_set_142      0xF0, 0x64
    give_digimon_143       0xF0, v2
L2B54:
    if_var_goto_21         L2B7C, 3, 0xBB
    scan_rate_set_142      0xF1, 0x64
    give_digimon_143       0xF1, v2
L2B7C:
    if_var_goto_21         L2BA4, 3, 0xBC
    scan_rate_set_142      0xF2, 0x64
    give_digimon_143       0xF2, v2
L2BA4:
    if_var_goto_21         L2BCC, 3, 0xBD
    scan_rate_set_142      0xF3, 0x64
    give_digimon_143       0xF3, v2
L2BCC:
    if_var_goto_21         L2BF4, 3, 0xBE
    scan_rate_set_142      0xF4, 0x64
    give_digimon_143       0xF4, v2
L2BF4:
    if_var_goto_21         L2C1C, 3, 0xBF
    scan_rate_set_142      0xF5, 0x64
    give_digimon_143       0xF5, v2
L2C1C:
    if_var_goto_21         L2C44, 3, 0xC0
    scan_rate_set_142      0xF6, 0x64
    give_digimon_143       0xF6, v2
L2C44:
    if_var_goto_21         L2C6C, 3, 0xC1
    scan_rate_set_142      0xF7, 0x64
    give_digimon_143       0xF7, v2
L2C6C:
    if_var_goto_21         L2C94, 3, 0xC2
    scan_rate_set_142      0xF8, 0x64
    give_digimon_143       0xF8, v2
L2C94:
    if_var_goto_21         L2CBC, 3, 0xC3
    scan_rate_set_142      0xF9, 0x64
    give_digimon_143       0xF9, v2
L2CBC:
    if_var_goto_21         L2CE4, 3, 0xC4
    scan_rate_set_142      0xFA, 0x64
    give_digimon_143       0xFA, v2
L2CE4:
    if_var_goto_21         L2D0C, 3, 0xC5
    scan_rate_set_142      0xFB, 0x64
    give_digimon_143       0xFB, v2
L2D0C:
    if_var_goto_21         L2D34, 3, 0xC6
    scan_rate_set_142      0xFC, 0x64
    give_digimon_143       0xFC, v2
L2D34:
    if_var_goto_21         L2D5C, 3, 0xC7
    scan_rate_set_142      0xFD, 0x64
    give_digimon_143       0xFD, v2
L2D5C:
    if_var_goto_21         L2D84, 3, 0xC8
    scan_rate_set_142      0xFE, 0x64
    give_digimon_143       0xFE, v2
L2D84:
    if_var_goto_21         L2DAC, 3, 0xC9
    scan_rate_set_142      0xFF, 0x64
    give_digimon_143       0xFF, v2
L2DAC:
    if_var_goto_21         L2DD4, 3, 0xCA
    scan_rate_set_142      0x100, 0x64
    give_digimon_143       0x100, v2
L2DD4:
    if_var_goto_21         L2DFC, 3, 0xCB
    scan_rate_set_142      0x101, 0x64
    give_digimon_143       0x101, v2
L2DFC:
    if_var_goto_21         L2E24, 3, 0xCC
    scan_rate_set_142      0x102, 0x64
    give_digimon_143       0x102, v2
L2E24:
    if_var_goto_21         L2E4C, 3, 0xCD
    scan_rate_set_142      0x103, 0x64
    give_digimon_143       0x103, v2
L2E4C:
    if_var_goto_21         L2E74, 3, 0xCE
    scan_rate_set_142      0x104, 0x64
    give_digimon_143       0x104, v2
L2E74:
    if_var_goto_21         L2E9C, 3, 0xCF
    scan_rate_set_142      0x105, 0x64
    give_digimon_143       0x105, v2
L2E9C:
    if_var_goto_21         L2EC4, 3, 0xD0
    scan_rate_set_142      0x106, 0x64
    give_digimon_143       0x106, v2
L2EC4:
    if_var_goto_21         L2EEC, 3, 0xD1
    scan_rate_set_142      0x107, 0x64
    give_digimon_143       0x107, v2
L2EEC:
    if_var_goto_21         L2F14, 3, 0xD2
    scan_rate_set_142      0x108, 0x64
    give_digimon_143       0x108, v2
L2F14:
    if_var_goto_21         L2F3C, 3, 0xD3
    scan_rate_set_142      0x109, 0x64
    give_digimon_143       0x109, v2
L2F3C:
    if_var_goto_21         L2F64, 3, 0xD4
    scan_rate_set_142      0x10A, 0x64
    give_digimon_143       0x10A, v2
L2F64:
    if_var_goto_21         L2F8C, 3, 0xD5
    scan_rate_set_142      0x10B, 0x64
    give_digimon_143       0x10B, v2
L2F8C:
    if_var_goto_21         L2FB4, 3, 0xD6
    scan_rate_set_142      0x10C, 0x64
    give_digimon_143       0x10C, v2
L2FB4:
    if_var_goto_21         L2FDC, 3, 0xD7
    scan_rate_set_142      0x10D, 0x64
    give_digimon_143       0x10D, v2
L2FDC:
    if_var_goto_21         L3004, 3, 0xD8
    scan_rate_set_142      0x10E, 0x64
    give_digimon_143       0x10E, v2
L3004:
    if_var_goto_21         L302C, 3, 0xD9
    scan_rate_set_142      0x10F, 0x64
    give_digimon_143       0x10F, v2
L302C:
    if_var_goto_21         L3054, 3, 0xDA
    scan_rate_set_142      0x110, 0x64
    give_digimon_143       0x110, v2
L3054:
    if_var_goto_21         L307C, 3, 0xDB
    scan_rate_set_142      0x111, 0x64
    give_digimon_143       0x111, v2
L307C:
    if_var_goto_21         L30A4, 3, 0xDC
    scan_rate_set_142      0x112, 0x64
    give_digimon_143       0x112, v2
L30A4:
    if_var_goto_21         L30CC, 3, 0xDD
    scan_rate_set_142      0x113, 0x64
    give_digimon_143       0x113, v2
L30CC:
    if_var_goto_21         L30F4, 3, 0xDE
    scan_rate_set_142      0x114, 0x64
    give_digimon_143       0x114, v2
L30F4:
    if_var_goto_21         L311C, 3, 0xDF
    scan_rate_set_142      0x115, 0x64
    give_digimon_143       0x115, v2
L311C:
    if_var_goto_21         L3144, 3, 0xE0
    scan_rate_set_142      0x116, 0x64
    give_digimon_143       0x116, v2
L3144:
    if_var_goto_21         L316C, 3, 0xE1
    scan_rate_set_142      0x117, 0x64
    give_digimon_143       0x117, v2
L316C:
    if_var_goto_21         L3194, 3, 0xE2
    scan_rate_set_142      0x118, 0x64
    give_digimon_143       0x118, v2
L3194:
    if_var_goto_21         L31BC, 3, 0xE3
    scan_rate_set_142      0x119, 0x64
    give_digimon_143       0x119, v2
L31BC:
    if_var_goto_21         L31E4, 3, 0xE4
    scan_rate_set_142      0x11A, 0x64
    give_digimon_143       0x11A, v2
L31E4:
    if_var_goto_21         L320C, 3, 0xE5
    scan_rate_set_142      0x11B, 0x64
    give_digimon_143       0x11B, v2
L320C:
    if_var_goto_21         L3234, 3, 0xE6
    scan_rate_set_142      0x11C, 0x64
    give_digimon_143       0x11C, v2
L3234:
    if_var_goto_21         L325C, 3, 0xE7
    scan_rate_set_142      0x11D, 0x64
    give_digimon_143       0x11D, v2
L325C:
    if_var_goto_21         L3284, 3, 0xE8
    scan_rate_set_142      0x11E, 0x64
    give_digimon_143       0x11E, v2
L3284:
    if_var_goto_21         L32AC, 3, 0xE9
    scan_rate_set_142      0x11F, 0x64
    give_digimon_143       0x11F, v2
L32AC:
    if_var_goto_21         L32D4, 3, 0xEA
    scan_rate_set_142      0x120, 0x64
    give_digimon_143       0x120, v2
L32D4:
    if_var_goto_21         L32FC, 3, 0xEB
    scan_rate_set_142      0x121, 0x64
    give_digimon_143       0x121, v2
L32FC:
    if_var_goto_21         L3324, 3, 0xEC
    scan_rate_set_142      0x122, 0x64
    give_digimon_143       0x122, v2
L3324:
    if_var_goto_21         L334C, 3, 0xED
    scan_rate_set_142      0x123, 0x64
    give_digimon_143       0x123, v2
L334C:
    if_var_goto_21         L3374, 3, 0xEE
    scan_rate_set_142      0x124, 0x64
    give_digimon_143       0x124, v2
L3374:
    if_var_goto_21         L339C, 3, 0xEF
    scan_rate_set_142      0x125, 0x64
    give_digimon_143       0x125, v2
L339C:
    if_var_goto_21         L33C4, 3, 0xF0
    scan_rate_set_142      0x126, 0x64
    give_digimon_143       0x126, v2
L33C4:
    if_var_goto_21         L33EC, 3, 0xF1
    scan_rate_set_142      0x127, 0x64
    give_digimon_143       0x127, v2
L33EC:
    if_var_goto_21         L3414, 3, 0xF2
    scan_rate_set_142      0x128, 0x64
    give_digimon_143       0x128, v2
L3414:
    if_var_goto_21         L343C, 3, 0xF3
    scan_rate_set_142      0x129, 0x64
    give_digimon_143       0x129, v2
L343C:
    if_var_goto_21         L3464, 3, 0xF4
    scan_rate_set_142      0x12A, 0x64
    give_digimon_143       0x12A, v2
L3464:
    if_var_goto_21         L348C, 3, 0xF5
    scan_rate_set_142      0x12B, 0x64
    give_digimon_143       0x12B, v2
L348C:
    if_var_goto_21         L34B4, 3, 0xF6
    scan_rate_set_142      0x12C, 0x64
    give_digimon_143       0x12C, v2
L34B4:
    if_var_goto_21         L34DC, 3, 0xF7
    scan_rate_set_142      0x12D, 0x64
    give_digimon_143       0x12D, v2
L34DC:
    if_var_goto_21         L3504, 3, 0xF8
    scan_rate_set_142      0x12E, 0x64
    give_digimon_143       0x12E, v2
L3504:
    if_var_goto_21         L352C, 3, 0xF9
    scan_rate_set_142      0x12F, 0x64
    give_digimon_143       0x12F, v2
L352C:
    if_var_goto_21         L3554, 3, 0xFA
    scan_rate_set_142      0x130, 0x64
    give_digimon_143       0x130, v2
L3554:
    if_var_goto_21         L357C, 3, 0xFB
    scan_rate_set_142      0x131, 0x64
    give_digimon_143       0x131, v2
L357C:
    if_var_goto_21         L35A4, 3, 0xFC
    scan_rate_set_142      0x132, 0x64
    give_digimon_143       0x132, v2
L35A4:
    if_var_goto_21         L35CC, 3, 0xFD
    scan_rate_set_142      0x133, 0x64
    give_digimon_143       0x133, v2
L35CC:
    if_var_goto_21         L35F4, 3, 0xFE
    scan_rate_set_142      0x134, 0x64
    give_digimon_143       0x134, v2
L35F4:
    if_var_goto_21         L361C, 3, 0xFF
    scan_rate_set_142      0x135, 0x64
    give_digimon_143       0x135, v2
L361C:
    if_var_goto_21         L3644, 3, 0x100
    scan_rate_set_142      0x136, 0x64
    give_digimon_143       0x136, v2
L3644:
    if_var_goto_21         L366C, 3, 0x101
    scan_rate_set_142      0x137, 0x64
    give_digimon_143       0x137, v2
L366C:
    if_var_goto_21         L3694, 3, 0x102
    scan_rate_set_142      0x138, 0x64
    give_digimon_143       0x138, v2
L3694:
    if_var_goto_21         L36BC, 3, 0x103
    scan_rate_set_142      0x139, 0x64
    give_digimon_143       0x139, v2
L36BC:
    if_var_goto_21         L36E4, 3, 0x104
    scan_rate_set_142      0x13A, 0x64
    give_digimon_143       0x13A, v2
L36E4:
    if_var_goto_21         L370C, 3, 0x105
    scan_rate_set_142      0x13B, 0x64
    give_digimon_143       0x13B, v2
L370C:
    if_var_goto_21         L3734, 3, 0x106
    scan_rate_set_142      0x13C, 0x64
    give_digimon_143       0x13C, v2
L3734:
    if_var_goto_21         L375C, 3, 0x107
    scan_rate_set_142      0x13D, 0x64
    give_digimon_143       0x13D, v2
L375C:
    if_var_goto_21         L3784, 3, 0x108
    scan_rate_set_142      0x13E, 0x64
    give_digimon_143       0x13E, v2
L3784:
    if_var_goto_21         L37AC, 3, 0x109
    scan_rate_set_142      0x13F, 0x64
    give_digimon_143       0x13F, v2
L37AC:
    if_var_goto_21         L37D4, 3, 0x10A
    scan_rate_set_142      0x140, 0x64
    give_digimon_143       0x140, v2
L37D4:
    if_var_goto_21         L37FC, 3, 0x10B
    scan_rate_set_142      0x141, 0x64
    give_digimon_143       0x141, v2
L37FC:
    if_var_goto_21         L3824, 3, 0x10C
    scan_rate_set_142      0x142, 0x64
    give_digimon_143       0x142, v2
L3824:
    if_var_goto_21         L384C, 3, 0x10D
    scan_rate_set_142      0x143, 0x64
    give_digimon_143       0x143, v2
L384C:
    if_var_goto_21         L3874, 3, 0x10E
    scan_rate_set_142      0x144, 0x64
    give_digimon_143       0x144, v2
L3874:
    if_var_goto_21         L389C, 3, 0x10F
    scan_rate_set_142      0x145, 0x64
    give_digimon_143       0x145, v2
L389C:
    if_var_goto_21         L38C4, 3, 0x110
    scan_rate_set_142      0x146, 0x64
    give_digimon_143       0x146, v2
L38C4:
    if_var_goto_21         L38EC, 3, 0x111
    scan_rate_set_142      0x147, 0x64
    give_digimon_143       0x147, v2
L38EC:
    if_var_goto_21         L3914, 3, 0x112
    scan_rate_set_142      0x148, 0x64
    give_digimon_143       0x148, v2
L3914:
    if_var_goto_21         L393C, 3, 0x113
    scan_rate_set_142      0x149, 0x64
    give_digimon_143       0x149, v2
L393C:
    if_var_goto_21         L3964, 3, 0x114
    scan_rate_set_142      0x14A, 0x64
    give_digimon_143       0x14A, v2
L3964:
    if_var_goto_21         L398C, 3, 0x115
    scan_rate_set_142      0x14B, 0x64
    give_digimon_143       0x14B, v2
L398C:
    if_var_goto_21         L39B4, 3, 0x116
    scan_rate_set_142      0x14C, 0x64
    give_digimon_143       0x14C, v2
L39B4:
    if_var_goto_21         L39DC, 3, 0x117
    scan_rate_set_142      0x14D, 0x64
    give_digimon_143       0x14D, v2
L39DC:
    if_var_goto_21         L3A04, 3, 0x118
    scan_rate_set_142      0x14E, 0x64
    give_digimon_143       0x14E, v2
L3A04:
    if_var_goto_21         L3A2C, 3, 0x119
    scan_rate_set_142      0x14F, 0x64
    give_digimon_143       0x14F, v2
L3A2C:
    if_var_goto_21         L3A54, 3, 0x11A
    scan_rate_set_142      0x150, 0x64
    give_digimon_143       0x150, v2
L3A54:
    if_var_goto_21         L3A7C, 3, 0x11B
    scan_rate_set_142      0x151, 0x64
    give_digimon_143       0x151, v2
L3A7C:
    if_var_goto_21         L3AA4, 3, 0x11C
    scan_rate_set_142      0x152, 0x64
    give_digimon_143       0x152, v2
L3AA4:
    if_var_goto_21         L3ACC, 3, 0x11D
    scan_rate_set_142      0x153, 0x64
    give_digimon_143       0x153, v2
L3ACC:
    if_var_goto_21         L3AF4, 3, 0x11E
    scan_rate_set_142      0x154, 0x64
    give_digimon_143       0x154, v2
L3AF4:
    if_var_goto_21         L3B1C, 3, 0x11F
    scan_rate_set_142      0x155, 0x64
    give_digimon_143       0x155, v2
L3B1C:
    if_var_goto_21         L3B44, 3, 0x120
    scan_rate_set_142      0x156, 0x64
    give_digimon_143       0x156, v2
L3B44:
    if_var_goto_21         L3B6C, 3, 0x121
    scan_rate_set_142      0x157, 0x64
    give_digimon_143       0x157, v2
L3B6C:
    if_var_goto_21         L3B94, 3, 0x122
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, v2
L3B94:
    if_var_goto_21         L3BBC, 3, 0x123
    scan_rate_set_142      0x159, 0x64
    give_digimon_143       0x159, v2
L3BBC:
    if_var_goto_21         L3BE4, 3, 0x124
    scan_rate_set_142      0x15A, 0x64
    give_digimon_143       0x15A, v2
L3BE4:
    if_var_goto_21         L3C0C, 3, 0x125
    scan_rate_set_142      0x15B, 0x64
    give_digimon_143       0x15B, v2
L3C0C:
    if_var_goto_21         L3C34, 3, 0x126
    scan_rate_set_142      0x15C, 0x64
    give_digimon_143       0x15C, v2
L3C34:
    if_var_goto_21         L3C5C, 3, 0x127
    scan_rate_set_142      0x15D, 0x64
    give_digimon_143       0x15D, v2
L3C5C:
    if_var_goto_21         L3C84, 3, 0x128
    scan_rate_set_142      0x15E, 0x64
    give_digimon_143       0x15E, v2
L3C84:
    if_var_goto_21         L3CAC, 3, 0x129
    scan_rate_set_142      0x15F, 0x64
    give_digimon_143       0x15F, v2
L3CAC:
    if_var_goto_21         L3CD4, 3, 0x12A
    scan_rate_set_142      0x160, 0x64
    give_digimon_143       0x160, v2
L3CD4:
    if_var_goto_21         L3CFC, 3, 0x12B
    scan_rate_set_142      0x161, 0x64
    give_digimon_143       0x161, v2
L3CFC:
    if_var_goto_21         L3D24, 3, 0x12C
    scan_rate_set_142      0x162, 0x64
    give_digimon_143       0x162, v2
L3D24:
    if_var_goto_21         L3D4C, 3, 0x12D
    scan_rate_set_142      0x163, 0x64
    give_digimon_143       0x163, v2
L3D4C:
    if_var_goto_21         L3D74, 3, 0x12E
    scan_rate_set_142      0x164, 0x64
    give_digimon_143       0x164, v2
L3D74:
    if_var_goto_21         L3D9C, 3, 0x12F
    scan_rate_set_142      0x165, 0x64
    give_digimon_143       0x165, v2
L3D9C:
    if_var_goto_21         L3DC4, 3, 0x130
    scan_rate_set_142      0x166, 0x64
    give_digimon_143       0x166, v2
L3DC4:
    if_var_goto_21         L3DEC, 3, 0x131
    scan_rate_set_142      0x167, 0x64
    give_digimon_143       0x167, v2
L3DEC:
    if_var_goto_21         L3E14, 3, 0x132
    scan_rate_set_142      0x168, 0x64
    give_digimon_143       0x168, v2
L3E14:
    if_var_goto_21         L3E3C, 3, 0x133
    scan_rate_set_142      0x169, 0x64
    give_digimon_143       0x169, v2
L3E3C:
    if_var_goto_21         L3E64, 3, 0x134
    scan_rate_set_142      0x16A, 0x64
    give_digimon_143       0x16A, v2
L3E64:
    if_var_goto_21         L3E8C, 3, 0x135
    scan_rate_set_142      0x16B, 0x64
    give_digimon_143       0x16B, v2
L3E8C:
    if_var_goto_21         L3EB4, 3, 0x136
    scan_rate_set_142      0x16C, 0x64
    give_digimon_143       0x16C, v2
L3EB4:
    if_var_goto_21         L3EDC, 3, 0x137
    scan_rate_set_142      0x16D, 0x64
    give_digimon_143       0x16D, v2
L3EDC:
    if_var_goto_21         L3F04, 3, 0x138
    scan_rate_set_142      0x16E, 0x64
    give_digimon_143       0x16E, v2
L3F04:
    if_var_goto_21         L3F2C, 3, 0x139
    scan_rate_set_142      0x16F, 0x64
    give_digimon_143       0x16F, v2
L3F2C:
    if_var_goto_21         L3F40, 3, 0x13A
    op147
L3F40:
    op145
    op157                  0x64
    op57
    set_handler_55         0
    ret_7
L3F5C:
    set_handler_55         L3F68
    exit_0
L3F68:
    op58
    op58
    give_item_121          0x31, 0x63
    give_item_121          0x54, 0x63
    give_item_121          0x43, 0x63
    give_item_121          0xA1, 0x63
    give_item_121          0x17, 0x63
    wait_frames_11         0x78
    op57
    set_handler_55         0
    ret_7
L3FC4:
    set_handler_55         L3FD0
    exit_0
L3FD0:
    op58
    op58
    if_var_goto_21         L3FF4, 1, 0
    give_item_121          0x11E, v0
L3FF4:
    if_var_goto_21         L4010, 1, 1
    give_item_121          0x11F, v0
L4010:
    if_var_goto_21         L402C, 1, 2
    give_item_121          0x120, v0
L402C:
    if_var_goto_21         L4048, 1, 3
    give_item_121          0x121, v0
L4048:
    if_var_goto_21         L4064, 1, 4
    give_item_121          0x122, v0
L4064:
    if_var_goto_21         L4080, 1, 5
    give_item_121          0x123, v0
L4080:
    if_var_goto_21         L409C, 1, 6
    give_item_121          0x124, v0
L409C:
    if_var_goto_21         L40B8, 1, 7
    give_item_121          0x125, v0
L40B8:
    if_var_goto_21         L40D4, 1, 8
    give_item_121          0x126, v0
L40D4:
    if_var_goto_21         L40F0, 1, 9
    give_item_121          0x127, v0
L40F0:
    if_var_goto_21         L410C, 1, 0xA
    give_item_121          0x128, v0
L410C:
    if_var_goto_21         L4128, 1, 0xB
    give_item_121          0x129, v0
L4128:
    if_var_goto_21         L4144, 1, 0xC
    give_item_121          0x12A, v0
L4144:
    if_var_goto_21         L4160, 1, 0xD
    give_item_121          0x12B, v0
L4160:
    if_var_goto_21         L417C, 1, 0xE
    give_item_121          0x12C, v0
L417C:
    if_var_goto_21         L4198, 1, 0xF
    give_item_121          0x12D, v0
L4198:
    if_var_goto_21         L41B4, 1, 0x10
    give_item_121          0x12E, v0
L41B4:
    if_var_goto_21         L41D0, 1, 0x11
    give_item_121          0x12F, v0
L41D0:
    if_var_goto_21         L41EC, 1, 0x12
    give_item_121          0x130, v0
L41EC:
    if_var_goto_21         L4208, 1, 0x13
    give_item_121          0x131, v0
L4208:
    if_var_goto_21         L4224, 1, 0x14
    give_item_121          0x132, v0
L4224:
    if_var_goto_21         L4240, 1, 0x15
    give_item_121          0x133, v0
L4240:
    if_var_goto_21         L425C, 1, 0x16
    give_item_121          0x134, v0
L425C:
    if_var_goto_21         L4278, 1, 0x17
    give_item_121          0x135, v0
L4278:
    if_var_goto_21         L4294, 1, 0x18
    give_item_121          0x136, v0
L4294:
    if_var_goto_21         L42B0, 1, 0x19
    give_item_121          0x137, v0
L42B0:
    if_var_goto_21         L42CC, 1, 0x1A
    give_item_121          0x138, v0
L42CC:
    if_var_goto_21         L42E8, 1, 0x1B
    give_item_121          0x139, v0
L42E8:
    if_var_goto_21         L4304, 1, 0x1C
    give_item_121          0x13A, v0
L4304:
    if_var_goto_21         L4320, 1, 0x1D
    give_item_121          0x13B, v0
L4320:
    if_var_goto_21         L433C, 1, 0x1E
    give_item_121          0x13C, v0
L433C:
    if_var_goto_21         L4358, 1, 0x1F
    give_item_121          0x13D, v0
L4358:
    if_var_goto_21         L4374, 1, 0x20
    give_item_121          0x13E, v0
L4374:
    if_var_goto_21         L4390, 1, 0x21
    give_item_121          0x13F, v0
L4390:
    if_var_goto_21         L43AC, 1, 0x22
    give_item_121          0x140, v0
L43AC:
    if_var_goto_21         L43C8, 1, 0x23
    give_item_121          0x141, v0
L43C8:
    if_var_goto_21         L43E4, 1, 0x24
    give_item_121          0x142, v0
L43E4:
    if_var_goto_21         L4400, 1, 0x25
    give_item_121          0x143, v0
L4400:
    if_var_goto_21         L441C, 1, 0x26
    give_item_121          0x144, v0
L441C:
    if_var_goto_21         L4438, 1, 0x27
    give_item_121          0x145, v0
L4438:
    if_var_goto_21         L4454, 1, 0x28
    give_item_121          0x146, v0
L4454:
    if_var_goto_21         L4470, 1, 0x29
    give_item_121          0x147, v0
L4470:
    if_var_goto_21         L448C, 1, 0x2A
    give_item_121          0x148, v0
L448C:
    if_var_goto_21         L44A8, 1, 0x2B
    give_item_121          0x149, v0
L44A8:
    if_var_goto_21         L44C4, 1, 0x2C
    give_item_121          0x14A, v0
L44C4:
    if_var_goto_21         L44E0, 1, 0x2D
    give_item_121          0x14B, v0
L44E0:
    if_var_goto_21         L44FC, 1, 0x2E
    give_item_121          0x14C, v0
L44FC:
    if_var_goto_21         L4518, 1, 0x2F
    give_item_121          0x14D, v0
L4518:
    if_var_goto_21         L4534, 1, 0x30
    give_item_121          0x14E, v0
L4534:
    if_var_goto_21         L4550, 1, 0x31
    give_item_121          0x14F, v0
L4550:
    if_var_goto_21         L456C, 1, 0x32
    give_item_121          0x150, v0
L456C:
    if_var_goto_21         L4588, 1, 0x33
    give_item_121          0x151, v0
L4588:
    if_var_goto_21         L45A4, 1, 0x34
    give_item_121          0x152, v0
L45A4:
    if_var_goto_21         L45C0, 1, 0x35
    give_item_121          0x153, v0
L45C0:
    if_var_goto_21         L45DC, 1, 0x36
    give_item_121          0x154, v0
L45DC:
    if_var_goto_21         L45F8, 1, 0x37
    give_item_121          0x155, v0
L45F8:
    if_var_goto_21         L4614, 1, 0x38
    give_item_121          0x156, v0
L4614:
    if_var_goto_21         L4630, 1, 0x39
    give_item_121          0x157, v0
L4630:
    if_var_goto_21         L464C, 1, 0x3A
    give_item_121          0x158, v0
L464C:
    if_var_goto_21         L4668, 1, 0x3B
    give_item_121          0x159, v0
L4668:
    if_var_goto_21         L4684, 1, 0x3C
    give_item_121          0x15A, v0
L4684:
    if_var_goto_21         L46A0, 1, 0x3D
    give_item_121          0x15B, v0
L46A0:
    if_var_goto_21         L46BC, 1, 0x3E
    give_item_121          0x15C, v0
L46BC:
    if_var_goto_21         L46D8, 1, 0x3F
    give_item_121          0x15D, v0
L46D8:
    if_var_goto_21         L46F4, 1, 0x40
    give_item_121          0x15E, v0
L46F4:
    if_var_goto_21         L4710, 1, 0x41
    give_item_121          0x15F, v0
L4710:
    if_var_goto_21         L472C, 1, 0x42
    give_item_121          0x160, v0
L472C:
    if_var_goto_21         L4748, 1, 0x43
    give_item_121          0x161, v0
L4748:
    if_var_goto_21         L4764, 1, 0x44
    give_item_121          0x162, v0
L4764:
    if_var_goto_21         L4780, 1, 0x45
    give_item_121          0x163, v0
L4780:
    if_var_goto_21         L479C, 1, 0x46
    give_item_121          0x164, v0
L479C:
    if_var_goto_21         L47B8, 1, 0x47
    give_item_121          0x165, v0
L47B8:
    if_var_goto_21         L47D4, 1, 0x48
    give_item_121          0x166, v0
L47D4:
    if_var_goto_21         L47F0, 1, 0x49
    give_item_121          0x167, v0
L47F0:
    if_var_goto_21         L480C, 1, 0x4A
    give_item_121          0x168, v0
L480C:
    if_var_goto_21         L4828, 1, 0x4B
    give_item_121          0x169, v0
L4828:
    if_var_goto_21         L4844, 1, 0x4C
    give_item_121          0x16A, v0
L4844:
    if_var_goto_21         L4860, 1, 0x4D
    give_item_121          0x16B, v0
L4860:
    if_var_goto_21         L487C, 1, 0x4E
    give_item_121          0x16C, v0
L487C:
    if_var_goto_21         L4898, 1, 0x4F
    give_item_121          0x16D, v0
L4898:
    if_var_goto_21         L48B4, 1, 0x50
    give_item_121          0x16E, v0
L48B4:
    if_var_goto_21         L48D0, 1, 0x51
    give_item_121          0x16F, v0
L48D0:
    if_var_goto_21         L48EC, 1, 0x52
    give_item_121          0x170, v0
L48EC:
    if_var_goto_21         L4908, 1, 0x53
    give_item_121          0x171, v0
L4908:
    if_var_goto_21         L4924, 1, 0x54
    give_item_121          0x172, v0
L4924:
    if_var_goto_21         L4940, 1, 0x55
    give_item_121          0x173, v0
L4940:
    if_var_goto_21         L495C, 1, 0x56
    give_item_121          0x174, v0
L495C:
    if_var_goto_21         L4978, 1, 0x57
    give_item_121          0x175, v0
L4978:
    if_var_goto_21         L4994, 1, 0x58
    give_item_121          0x176, v0
L4994:
    if_var_goto_21         L49B0, 1, 0x59
    give_item_121          0x177, v0
L49B0:
    if_var_goto_21         L49CC, 1, 0x5A
    give_item_121          0x178, v0
L49CC:
    if_var_goto_21         L49E8, 1, 0x5B
    give_item_121          0x179, v0
L49E8:
    if_var_goto_21         L4A04, 1, 0x5C
    give_item_121          0x17A, v0
L4A04:
    if_var_goto_21         L4A20, 1, 0x5D
    give_item_121          0x17B, v0
L4A20:
    if_var_goto_21         L4A3C, 1, 0x5E
    give_item_121          0x17C, v0
L4A3C:
    if_var_goto_21         L4A58, 1, 0x5F
    give_item_121          0x17D, v0
L4A58:
    if_var_goto_21         L4A74, 1, 0x60
    give_item_121          0x17E, v0
L4A74:
    if_var_goto_21         L4A90, 1, 0x61
    give_item_121          0x17F, v0
L4A90:
    if_var_goto_21         L4AAC, 1, 0x62
    give_item_121          0x180, v0
L4AAC:
    if_var_goto_21         L4AC8, 1, 0x63
    give_item_121          0x181, v0
L4AC8:
    if_var_goto_21         L4AE4, 1, 0x64
    give_item_121          0x182, v0
L4AE4:
    if_var_goto_21         L4B00, 1, 0x65
    give_item_121          0x183, v0
L4B00:
    if_var_goto_21         L4B1C, 1, 0x66
    give_item_121          0x184, v0
L4B1C:
    if_var_goto_21         L4B38, 1, 0x67
    give_item_121          0x185, v0
L4B38:
    if_var_goto_21         L4B54, 1, 0x68
    give_item_121          0x186, v0
L4B54:
    if_var_goto_21         L4B70, 1, 0x69
    give_item_121          0x187, v0
L4B70:
    if_var_goto_21         L4B8C, 1, 0x6A
    give_item_121          0x188, v0
L4B8C:
    if_var_goto_21         L4BA8, 1, 0x6B
    give_item_121          0x189, v0
L4BA8:
    if_var_goto_21         L4BC4, 1, 0x6C
    give_item_121          0x18A, v0
L4BC4:
    if_var_goto_21         L4BE0, 1, 0x6D
    give_item_121          0x18B, v0
L4BE0:
    if_var_goto_21         L4BFC, 1, 0x6E
    give_item_121          0x18C, v0
L4BFC:
    if_var_goto_21         L4C18, 1, 0x6F
    give_item_121          0x18D, v0
L4C18:
    if_var_goto_21         L4C34, 1, 0x70
    give_item_121          0x18E, v0
L4C34:
    if_var_goto_21         L4C50, 1, 0x71
    give_item_121          0x18F, v0
L4C50:
    if_var_goto_21         L4C6C, 1, 0x72
    give_item_121          0x190, v0
L4C6C:
    if_var_goto_21         L4C88, 1, 0x73
    give_item_121          0x191, v0
L4C88:
    if_var_goto_21         L4CA4, 1, 0x74
    give_item_121          0x192, v0
L4CA4:
    if_var_goto_21         L4CC0, 1, 0x75
    give_item_121          0x193, v0
L4CC0:
    if_var_goto_21         L4CDC, 1, 0x76
    give_item_121          0x194, v0
L4CDC:
    if_var_goto_21         L4CF8, 1, 0x77
    give_item_121          0x195, v0
L4CF8:
    if_var_goto_21         L4D14, 1, 0x78
    give_item_121          0x196, v0
L4D14:
    if_var_goto_21         L4D30, 1, 0x79
    give_item_121          0x197, v0
L4D30:
    if_var_goto_21         L4D4C, 1, 0x7A
    give_item_121          0x198, v0
L4D4C:
    if_var_goto_21         L4D68, 1, 0x7B
    give_item_121          0x199, v0
L4D68:
    if_var_goto_21         L4D84, 1, 0x7C
    give_item_121          0x19A, v0
L4D84:
    if_var_goto_21         L4DA0, 1, 0x7D
    give_item_121          0x19B, v0
L4DA0:
    if_var_goto_21         L4DBC, 1, 0x7E
    give_item_121          0x19C, v0
L4DBC:
    if_var_goto_21         L4DD8, 1, 0x7F
    give_item_121          0x19D, v0
L4DD8:
    if_var_goto_21         L4DF4, 1, 0x80
    give_item_121          0x19E, v0
L4DF4:
    if_var_goto_21         L4E10, 1, 0x81
    give_item_121          0x19F, v0
L4E10:
    if_var_goto_21         L4E2C, 1, 0x82
    give_item_121          0x1A0, v0
L4E2C:
    if_var_goto_21         L4E48, 1, 0x83
    give_item_121          0x1A1, v0
L4E48:
    if_var_goto_21         L4E64, 1, 0x84
    give_item_121          0x1A2, v0
L4E64:
    if_var_goto_21         L4E80, 1, 0x85
    give_item_121          0x1A3, v0
L4E80:
    if_var_goto_21         L4E9C, 1, 0x86
    give_item_121          0x1A4, v0
L4E9C:
    if_var_goto_21         L4EB8, 1, 0x87
    give_item_121          0x1A5, v0
L4EB8:
    if_var_goto_21         L4ED4, 1, 0x88
    give_item_121          0x1A6, v0
L4ED4:
    if_var_goto_21         L4EF0, 1, 0x89
    give_item_121          0x1A7, v0
L4EF0:
    if_var_goto_21         L4F0C, 1, 0x8A
    give_item_121          0x1A8, v0
L4F0C:
    if_var_goto_21         L4F28, 1, 0x8B
    give_item_121          0x1A9, v0
L4F28:
    if_var_goto_21         L4F44, 1, 0x8C
    give_item_121          0x1AA, v0
L4F44:
    if_var_goto_21         L4F60, 1, 0x8D
    give_item_121          0x1AB, v0
L4F60:
    if_var_goto_21         L4F7C, 1, 0x8E
    give_item_121          0x1AC, v0
L4F7C:
    if_var_goto_21         L4F98, 1, 0x8F
    give_item_121          0x1AD, v0
L4F98:
    if_var_goto_21         L4FB4, 1, 0x90
    give_item_121          0x1AE, v0
L4FB4:
    if_var_goto_21         L4FD0, 1, 0x91
    give_item_121          0x1AF, v0
L4FD0:
    if_var_goto_21         L4FEC, 1, 0x92
    give_item_121          0x1B0, v0
L4FEC:
    if_var_goto_21         L5008, 1, 0x93
    give_item_121          0x1B1, v0
L5008:
    if_var_goto_21         L5024, 1, 0x94
    give_item_121          0x1B2, v0
L5024:
    if_var_goto_21         L5040, 1, 0x95
    give_item_121          0x1B3, v0
L5040:
    if_var_goto_21         L505C, 1, 0x96
    give_item_121          0x1B4, v0
L505C:
    if_var_goto_21         L5078, 1, 0x97
    give_item_121          0x1B5, v0
L5078:
    if_var_goto_21         L5094, 1, 0x98
    give_item_121          0x1B6, v0
L5094:
    if_var_goto_21         L50B0, 1, 0x99
    give_item_121          0x1B7, v0
L50B0:
    if_var_goto_21         L50CC, 1, 0x9A
    give_item_121          0x1B8, v0
L50CC:
    if_var_goto_21         L50E8, 1, 0x9B
    give_item_121          0x1B9, v0
L50E8:
    if_var_goto_21         L5104, 1, 0x9C
    give_item_121          0x1BA, v0
L5104:
    if_var_goto_21         L5120, 1, 0x9D
    give_item_121          0x1BB, v0
L5120:
    if_var_goto_21         L513C, 1, 0x9E
    give_item_121          0x1BC, v0
L513C:
    if_var_goto_21         L5158, 1, 0x9F
    give_item_121          0x1BD, v0
L5158:
    if_var_goto_21         L5174, 1, 0xA0
    give_item_121          0x1BE, v0
L5174:
    if_var_goto_21         L5190, 1, 0xA1
    give_item_121          0x1BF, v0
L5190:
    if_var_goto_21         L51AC, 1, 0xA2
    give_item_121          0x1C0, v0
L51AC:
    if_var_goto_21         L51C8, 1, 0xA3
    give_item_121          0x1C1, v0
L51C8:
    if_var_goto_21         L51E4, 1, 0xA4
    give_item_121          0x1C2, v0
L51E4:
    if_var_goto_21         L5200, 1, 0xA5
    give_item_121          0x1C3, v0
L5200:
    if_var_goto_21         L521C, 1, 0xA6
    give_item_121          0x1C4, v0
L521C:
    if_var_goto_21         L5238, 1, 0xA7
    give_item_121          0x1C5, v0
L5238:
    if_var_goto_21         L5254, 1, 0xA8
    give_item_121          0x1C6, v0
L5254:
    if_var_goto_21         L5270, 1, 0xA9
    give_item_121          0x1C7, v0
L5270:
    if_var_goto_21         L528C, 1, 0xAA
    give_item_121          0x1C8, v0
L528C:
    if_var_goto_21         L52A8, 1, 0xAB
    give_item_121          0x1C9, v0
L52A8:
    if_var_goto_21         L52C4, 1, 0xAC
    give_item_121          0x1CA, v0
L52C4:
    if_var_goto_21         L52E0, 1, 0xAD
    give_item_121          0x1CB, v0
L52E0:
    if_var_goto_21         L52FC, 1, 0xAE
    give_item_121          0x1CC, v0
L52FC:
    if_var_goto_21         L5318, 1, 0xAF
    give_item_121          0x1CD, v0
L5318:
    if_var_goto_21         L5334, 1, 0xB0
    give_item_121          0x1CE, v0
L5334:
    if_var_goto_21         L5350, 1, 0xB1
    give_item_121          0x1CF, v0
L5350:
    if_var_goto_21         L536C, 1, 0xB2
    give_item_121          0x1D0, v0
L536C:
    if_var_goto_21         L5388, 1, 0xB3
    give_item_121          0x1D1, v0
L5388:
    if_var_goto_21         L53A4, 1, 0xB4
    give_item_121          0x1D2, v0
L53A4:
    if_var_goto_21         L53C0, 1, 0xB5
    give_item_121          0x1D3, v0
L53C0:
    if_var_goto_21         L53DC, 1, 0xB6
    give_item_121          0x1D4, v0
L53DC:
    if_var_goto_21         L53F8, 1, 0xB7
    give_item_121          0x1D5, v0
L53F8:
    if_var_goto_21         L5414, 1, 0xB8
    give_item_121          0x1D6, v0
L5414:
    if_var_goto_21         L5430, 1, 0xB9
    give_item_121          0x1D7, v0
L5430:
    if_var_goto_21         L544C, 1, 0xBA
    give_item_121          0x1D8, v0
L544C:
    if_var_goto_21         L5468, 1, 0xBB
    give_item_121          0x1D9, v0
L5468:
    if_var_goto_21         L5484, 1, 0xBC
    give_item_121          0x1DA, v0
L5484:
    if_var_goto_21         L54A0, 1, 0xBD
    give_item_121          0x1DB, v0
L54A0:
    if_var_goto_21         L54BC, 1, 0xBE
    give_item_121          0x1DC, v0
L54BC:
    if_var_goto_21         L54D8, 1, 0xBF
    give_item_121          0x1DD, v0
L54D8:
    if_var_goto_21         L54F4, 1, 0xC0
    give_item_121          0x1DE, v0
L54F4:
    if_var_goto_21         L5510, 1, 0xC1
    give_item_121          0x1DF, v0
L5510:
    if_var_goto_21         L552C, 1, 0xC2
    give_item_121          0x1E0, v0
L552C:
    if_var_goto_21         L5548, 1, 0xC3
    give_item_121          0x1E1, v0
L5548:
    if_var_goto_21         L5564, 1, 0xC4
    give_item_121          0x1E2, v0
L5564:
    if_var_goto_21         L5580, 1, 0xC5
    give_item_121          0x1E3, v0
L5580:
    if_var_goto_21         L559C, 1, 0xC6
    give_item_121          0x1E4, v0
L559C:
    if_var_goto_21         L55B8, 1, 0xC7
    give_item_121          0x1E5, v0
L55B8:
    if_var_goto_21         L55D4, 1, 0xC8
    give_item_121          0x1E6, v0
L55D4:
    if_var_goto_21         L55F0, 1, 0xC9
    give_item_121          0x1E7, v0
L55F0:
    if_var_goto_21         L560C, 1, 0xCA
    give_item_121          0x1E8, v0
L560C:
    if_var_goto_21         L5628, 1, 0xCB
    give_item_121          0x1E9, v0
L5628:
    if_var_goto_21         L5644, 1, 0xCC
    give_item_121          0x1EA, v0
L5644:
    if_var_goto_21         L5660, 1, 0xCD
    give_item_121          0x1EB, v0
L5660:
    if_var_goto_21         L567C, 1, 0xCE
    give_item_121          0x1EC, v0
L567C:
    if_var_goto_21         L5698, 1, 0xCF
    give_item_121          0x1ED, v0
L5698:
    if_var_goto_21         L56B4, 1, 0xD0
    give_item_121          0x1EE, v0
L56B4:
    if_var_goto_21         L56D0, 1, 0xD1
    give_item_121          0x1EF, v0
L56D0:
    if_var_goto_21         L56EC, 1, 0xD2
    give_item_121          0x1F0, v0
L56EC:
    if_var_goto_21         L5708, 1, 0xD3
    give_item_121          0x1F1, v0
L5708:
    if_var_goto_21         L5724, 1, 0xD4
    give_item_121          0x1F2, v0
L5724:
    if_var_goto_21         L5740, 1, 0xD5
    give_item_121          0x1F3, v0
L5740:
    if_var_goto_21         L575C, 1, 0xD6
    give_item_121          0x1F4, v0
L575C:
    if_var_goto_21         L5778, 1, 0xD7
    give_item_121          0x1F5, v0
L5778:
    if_var_goto_21         L5794, 1, 0xD8
    give_item_121          0x1F6, v0
L5794:
    if_var_goto_21         L57B0, 1, 0xD9
    give_item_121          0x1F7, v0
L57B0:
    if_var_goto_21         L57CC, 1, 0xDA
    give_item_121          0x1F8, v0
L57CC:
    if_var_goto_21         L57E8, 1, 0xDB
    give_item_121          0x1F9, v0
L57E8:
    if_var_goto_21         L5804, 1, 0xDC
    give_item_121          0x1FA, v0
L5804:
    if_var_goto_21         L5820, 1, 0xDD
    give_item_121          0x1FB, v0
L5820:
    if_var_goto_21         L583C, 1, 0xDE
    give_item_121          0x1FC, v0
L583C:
    if_var_goto_21         L5858, 1, 0xDF
    give_item_121          0x1FD, v0
L5858:
    if_var_goto_21         L5874, 1, 0xE0
    give_item_121          0x1FE, v0
L5874:
    if_var_goto_21         L5890, 1, 0xE1
    give_item_121          0x1FF, v0
L5890:
    if_var_goto_21         L58AC, 1, 0xE2
    give_item_121          0x200, v0
L58AC:
    if_var_goto_21         L58C8, 1, 0xE3
    give_item_121          0x201, v0
L58C8:
    if_var_goto_21         L58E4, 1, 0xE4
    give_item_121          0x202, v0
L58E4:
    if_var_goto_21         L5900, 1, 0xE5
    give_item_121          0x203, v0
L5900:
    if_var_goto_21         L591C, 1, 0xE6
    give_item_121          0x204, v0
L591C:
    if_var_goto_21         L5938, 1, 0xE7
    give_item_121          0x205, v0
L5938:
    if_var_goto_21         L5954, 1, 0xE8
    give_item_121          0x206, v0
L5954:
    if_var_goto_21         L5970, 1, 0xE9
    give_item_121          0x207, v0
L5970:
    if_var_goto_21         L598C, 1, 0xEA
    give_item_121          0x208, v0
L598C:
    if_var_goto_21         L59A8, 1, 0xEB
    give_item_121          0x209, v0
L59A8:
    if_var_goto_21         L59C4, 1, 0xEC
    give_item_121          0x20A, v0
L59C4:
    if_var_goto_21         L59E0, 1, 0xED
    give_item_121          0x20B, v0
L59E0:
    if_var_goto_21         L59FC, 1, 0xEE
    give_item_121          0x20C, v0
L59FC:
    if_var_goto_21         L5A18, 1, 0xEF
    give_item_121          0x20D, v0
L5A18:
    if_var_goto_21         L5A34, 1, 0xF0
    give_item_121          0x20E, v0
L5A34:
    if_var_goto_21         L5A50, 1, 0xF1
    give_item_121          0x20F, v0
L5A50:
    if_var_goto_21         L5A6C, 1, 0xF2
    give_item_121          0x210, v0
L5A6C:
    if_var_goto_21         L5A88, 1, 0xF3
    give_item_121          0x211, v0
L5A88:
    if_var_goto_21         L5AA4, 1, 0xF4
    give_item_121          0x212, v0
L5AA4:
    if_var_goto_21         L5AC0, 1, 0xF5
    give_item_121          0x213, v0
L5AC0:
    if_var_goto_21         L5ADC, 1, 0xF6
    give_item_121          0x214, v0
L5ADC:
    if_var_goto_21         L5AF8, 1, 0xF7
    give_item_121          0x215, v0
L5AF8:
    if_var_goto_21         L5B14, 1, 0xF8
    give_item_121          0x216, v0
L5B14:
    if_var_goto_21         L5B30, 1, 0xF9
    give_item_121          0x217, v0
L5B30:
    if_var_goto_21         L5B4C, 1, 0xFA
    give_item_121          0x218, v0
L5B4C:
    if_var_goto_21         L5B68, 1, 0xFB
    give_item_121          0x219, v0
L5B68:
    if_var_goto_21         L5B84, 1, 0xFC
    give_item_121          0x21A, v0
L5B84:
    op57
    set_handler_55         0
    ret_7
L5B94:
    set_handler_55         L5BA0
    exit_0
L5BA0:
    op58
    op88                   3, 0x1F
    op153                  0, 0
    op147
    op154                  0
    scan_rate_set_142      0x4D, 0x64
    give_digimon_143       0x4D, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    flag_set_45            0xC8
    scan_rate_set_142      0x107, 0x64
    give_digimon_143       0x107, 0x3C
    op156
    flag_set_45            0xC9
    scan_rate_set_142      0x13A, 0x64
    give_digimon_143       0x13A, 0x3C
    op156
    flag_set_45            0xCC
    scan_rate_set_142      0x11F, 0x64
    give_digimon_143       0x11F, 0x3C
    op156
    flag_set_45            0xC9
    scan_rate_set_142      0x108, 0x64
    give_digimon_143       0x108, 0x3C
    op156
    flag_set_45            0xCD
    scan_rate_set_142      0x127, 0x64
    give_digimon_143       0x127, 0x3C
    op156
    flag_set_45            0xCC
    scan_rate_set_142      0x147, 0x64
    give_digimon_143       0x147, 0x3C
    op156
    flag_set_45            0xCA
    scan_rate_set_142      0x137, 0x64
    give_digimon_143       0x137, 0x3C
    op156
    flag_set_45            0xCB
    scan_rate_set_142      0x154, 0x64
    give_digimon_143       0x154, 0x3C
    op156
    flag_set_45            0xCA
    scan_rate_set_142      0x169, 0x64
    give_digimon_143       0x169, 0x3C
    op156
    give_item_121          0xE6, 1
    give_item_121          0xF4, 1
    give_item_121          0xF5, 1
    give_item_121          0xF9, 1
    give_item_121          0x105, 1
    give_item_121          0xFD, 1
    flag_set_45            0x452
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F
    flag_set_45            0x490
    flag_set_45            0x491
    flag_set_45            0x492
    flag_set_45            0x493
    flag_set_45            0x494
    flag_set_45            0x4CB
    flag_set_45            0x495
    flag_set_45            0x496
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9
    flag_set_45            0x4BA
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    flag_set_45            0x4CC
    flag_set_45            0x4C1
    flag_set_45            0x4C2
    flag_set_45            0x4C3
    flag_set_45            0x4C4
    flag_set_45            0x4C5
    flag_set_45            0x4C6
    flag_set_45            0x4C7
    flag_set_45            0x4C8
    flag_set_45            0x4C9
    flag_set_45            0x4CA
    flag_set_45            0x4D2
    flag_set_45            0x4D3
    flag_set_45            0x4D4
    flag_set_45            0x4D5
    flag_set_45            0x4D6
    flag_set_45            0x4D7
    flag_set_45            0x4D8
    flag_set_45            0x4D9
    flag_set_45            0x4DA
    flag_set_45            0x9BB
    flag_set_45            0x4DB
    flag_set_45            0x4DC
    flag_set_45            0x4DD
    flag_set_45            0x4DE
    flag_set_45            0x4DF
    flag_set_45            0x4E0
    flag_set_45            0x4E1
    flag_set_45            0x4E2
    flag_set_45            0x4E3
    flag_set_45            0x4E4
    flag_set_45            0x4E5
    flag_set_45            0x4E6
    flag_set_45            0x4E7
    flag_set_45            0x4E8
    flag_set_45            0x4E9
    flag_set_45            0x4EA
    flag_set_45            0x4F2
    flag_set_45            0x4F3
    flag_set_45            0x4F4
    flag_set_45            0x4F5
    flag_set_45            0x4F6
    flag_set_45            0x4F7
    flag_set_45            0x4F8
    flag_set_45            0x4F9
    flag_set_45            0x91B
    flag_set_45            0x4FA
    flag_set_45            0x4FF
    flag_set_45            0x500
    flag_set_45            0x4FB
    flag_set_45            0x4FC
    flag_set_45            0x4FD
    flag_set_45            0x4FE
    flag_set_45            0x501
    flag_set_45            0x502
    flag_set_45            0x503
    flag_set_45            0x504
    flag_set_45            0x505
    flag_set_45            0x506
    flag_set_45            0x507
    flag_set_45            0x508
    flag_set_45            0x509
    flag_set_45            0x50A
    flag_set_45            0x50B
    flag_set_45            0x50C
    flag_set_45            0x50D
    flag_set_45            0x50E
    flag_set_45            0x50F
    flag_set_45            0x510
    flag_set_45            0x511
    flag_set_45            0x512
    flag_set_45            0x513
    flag_set_45            0x514
    flag_set_45            0x515
    flag_set_45            0x516
    flag_set_45            0x517
    flag_set_45            0x518
    flag_set_45            0x519
    flag_set_45            0x51A
    flag_set_45            0x51B
    flag_set_45            0x51C
    flag_set_45            0x51D
    flag_set_45            0x51E
    flag_set_45            0x51F
    flag_set_45            0x520
    flag_set_45            0x521
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461
    flag_set_45            0x462
    flag_set_45            0x463
    flag_set_45            0x464
    flag_set_45            0x524
    flag_set_45            0x525
    flag_set_45            0x526
    flag_set_45            0x529
    flag_set_45            0x52A
    flag_set_45            0x532
    flag_set_45            0x533
    flag_set_45            0x534
    flag_set_45            0x535
    flag_set_45            0x536
    flag_set_45            0x537
    flag_set_45            0x538
    flag_set_45            0x91F
    flag_set_45            0x920
    flag_set_45            0x539
    flag_set_45            0x5E1
    flag_set_45            0x5EC
    flag_set_45            0x5F6
    flag_set_45            0x600
    flag_set_45            0x663
    flag_set_45            0x66D
    flag_set_45            0x679
    flag_set_45            0x684
    flag_set_45            0x6E7
    flag_set_45            0x6F1
    flag_set_45            0x6FB
    flag_set_45            0x707
    give_item_121          0xE2, 1
    give_item_121          0, 2
    give_item_121          1, 2
    give_item_121          5, 3
    give_item_121          0, 2
    give_item_121          2, 2
    give_item_121          6, 2
    give_item_121          0xA, 2
    give_item_121          0x15, 1
    give_item_121          0x18, 1
    give_item_121          0x19, 1
    give_item_121          0x9D, 1
    give_item_121          0x226, 1
    give_item_121          3, 3
    give_item_121          8, 3
    give_item_121          0xA, 2
    give_item_121          0x11, 2
    give_item_121          0xE6, 1
    give_item_121          0x107, 1
    give_item_121          0x269, 1
    op122                  0x16C10
    op123                  0x52D0
    give_item_121          0x35F, 1
    give_item_121          0x360, 1
    give_item_121          0x37C, 1
    flag_set_45            0x7D6
    flag_set_45            0x9BC
    give_item_121          0x37F, 1
    flag_set_45            0x7E8
    flag_set_45            0x9C1
    give_item_121          0x361, 1
    give_item_121          0x3A2, 1
    give_item_121          0x3A3, 1
    give_item_121          0x396, 1
    flag_set_45            0x9D8
    give_item_121          0x225, 1
    give_item_121          0x22A, 1
    give_item_121          0x397, 1
    flag_set_45            0x7EF
    flag_set_45            0x9D9
    give_item_121          0x380, 1
    flag_set_45            0x9BB
    give_item_121          0x3A4, 1
    give_item_121          0x398, 1
    flag_set_45            0x7F2
    flag_set_45            0x9DA
    give_item_121          0x382, 1
    flag_set_45            0x7F4
    flag_set_45            0x9C3
    give_item_121          0x39A, 1
    flag_set_45            0x80C
    flag_set_45            0x9DC
    give_item_121          0x362, 1
    give_item_121          0x363, 1
    give_item_121          0x39E, 1
    give_item_121          0x3A0, 1
    give_item_121          0x3A1, 1
    give_item_121          0x3A5, 1
    give_item_121          0x3A6, 1
    give_item_121          0x39C, 1
    flag_set_45            0x831
    flag_set_45            0x9DE
    give_item_121          0x364, 1
    give_item_121          0x121, 0x64
    give_item_121          0x122, 0x14
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    flag_set_45            0x91A
    flag_set_45            0x18
    give_item_121          0x121, 0x64
    op117                  1
    op117                  2
    op118                  1
    op118                  2
    op118                  3
    op118                  4
    op118                  5
    op118                  6
    op118                  7
    op118                  8
    op118                  9
    op118                  0xA
    op118                  0xB
    op118                  0xC
    op118                  0xD
    op118                  0xE
    op118                  0xF
    op118                  0x10
    op118                  0x11
    op118                  0x12
    op118                  0x13
    op118                  0x14
    op118                  0x15
    op118                  0x16
    op118                  0x17
    op118                  0x18
    op118                  0x19
    obj_destroy_51         0
    warp_70                0x15E, 0, 0
    op57
    set_handler_55         0
    ret_7
L667C:
    set_handler_55         L6688
    exit_0
L6688:
    op58
    obj_destroy_51         0
    warp_70                4, 0, 0
    set_handler_55         0
    ret_7
L66B0:
    op158
    op153                  0, 0
    op176
    op57
L66C8:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L6768, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L6748, 0, 0
    op175                  1
    branch5_5              L6750
L6748:
    op175                  0
L6750:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L6768:
    wait_frames_11         0
    jump_1                 L66C8
L6778:
    set_handler_55         L6784
    exit_0
L6784:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L67C8, 0x77, 1
    goto_10                L67D8
L67C8:
    op57
    set_handler_55         0
    ret_7
L67D8:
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
    spawn_slot_22          0, L97CC
    wait_frames_11         0x5A
    op26                   0
    call_6                 L6900
    flag_goto_47           L68D8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L68D8:
    flag_goto_47           L6900, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L6900:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L691C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L6950:
    set_handler_55         L695C
    exit_0
L695C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L6EEC, 0x65, 1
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
    flag_goto_47           L6E24, 0x577, 1
    flag_goto_47           L6E24, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L6E24:
    flag_goto_47           L6EC4, 0x453, 0
    flag_goto_47           L6E5C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L6E5C:
    flag_goto_47           L6E84, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L6E84:
    flag_goto_47           L6EAC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L6EAC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L6EC4:
    flag_goto_47           L6EEC, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L6EEC:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L6F10:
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
    if_var_goto_21         L6FFC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L6FFC:
    if_var_goto_21         L7038, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L7038:
    if_var_goto_21         L7130, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L8154
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L7C5C
L7130:
    set_handler_55         0
    ret_7
L713C:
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
    if_var_goto_21         L7228, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L7228:
    if_var_goto_21         L73F8, 0x5000, -1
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
    spawn_slot_22          0, L8194
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L73C8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L73A0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L73A0:
    flag_goto_47           L73C8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L73C8:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L7C5C
L73F8:
    set_handler_55         0
    ret_7
L7404:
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
    if_var_goto_21         L74F0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L74F0:
    if_var_goto_21         L76C0, 0x5000, -1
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
    spawn_slot_22          0, L81D4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L7690, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L7668, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L7668:
    flag_goto_47           L7690, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L7690:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L7C5C
L76C0:
    set_handler_55         0
    ret_7
L76CC:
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
    if_var_goto_21         L77B8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L77B8:
    if_var_goto_21         L7988, 0x5000, -1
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
    spawn_slot_22          0, L8214
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L7958, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L7930, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L7930:
    flag_goto_47           L7958, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L7958:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L7C5C
L7988:
    set_handler_55         0
    ret_7
L7994:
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
    if_var_goto_21         L7A80, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L7A80:
    if_var_goto_21         L7C50, 0x5000, -1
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
    spawn_slot_22          0, L8214
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L7C20, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L7BF8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L7BF8:
    flag_goto_47           L7C20, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L7C20:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L7C5C
L7C50:
    set_handler_55         0
    ret_7
L7C5C:
    op19                   1, 0
    op97
    if_var_goto_21         L7C94, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L7C94:
    if_var_goto_21         L7CBC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L7CBC:
    op153                  0, 0
    if_var_goto_21         L7D08, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L7D08:
    if_var_goto_21         L7D68, 1, 0
    flag_goto_47           L7D40, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L7D40:
    flag_goto_47           L7D68, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L7D68:
    if_var_goto_21         L7D90, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L7D90:
    if_var_goto_21         L7DB8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L7DB8:
    if_var_goto_21         L7DE0, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L7DE0:
    if_var_goto_21         L7E08, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L7E08:
    if_var_goto_21         L7E30, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L7E30:
    if_var_goto_21         L7E58, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L7E58:
    if_var_goto_21         L7E80, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L7E80:
    if_var_goto_21         L7EA8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L7EA8:
    if_var_goto_21         L7ED0, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L7ED0:
    if_var_goto_21         L7EF8, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L7EF8:
    if_var_goto_21         L7F20, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L7F20:
    if_var_goto_21         L7F48, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L7F48:
    if_var_goto_21         L7F70, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L7F70:
    if_var_goto_21         L7F98, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L7F98:
    if_var_goto_21         L7FC0, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L7FC0:
    if_var_goto_21         L7FE8, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L7FE8:
    if_var_goto_21         L8010, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L8010:
    if_var_goto_21         L8038, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L8038:
    if_var_goto_21         L8060, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L8060:
    if_var_goto_21         L8088, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L8088:
    if_var_goto_21         L80B0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L80B0:
    if_var_goto_21         L80D8, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L80D8:
    if_var_goto_21         L8100, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L8100:
    if_var_goto_21         L8128, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L8128:
    if_var_goto_21         L8150, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L8150:
    ret_7
L8154:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L8194:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L81D4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L8214:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L8254:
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
L832C:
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
L8404:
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
L84DC:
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
L85B4:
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
L868C:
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
L8764:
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
L883C:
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
L8914:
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
L89EC:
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
L8AC4:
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
L8B9C:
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
L8C74:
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
L8E08:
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
L8F9C:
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
    spawn_slot_22          0, L9098
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L9098:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L90D4:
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
    spawn_slot_22          0, L91D0
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L91D0:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L920C:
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
    spawn_slot_22          0, L9474
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L9474:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L94B0:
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
    spawn_slot_22          0, L9718
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L9718:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L9754:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L9790:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L97CC:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L981C:
    exit_0
.data
; data tables
    .word 0x3C0063, 0xB0014, 0xC800DC, 0xBE000A, 0x900B4, 0xA000A0, 0x17C0008, 0x700C8
    .word 0xC80104, 0x1540006, 0x500C8, 0xC8012C, 0x820004, 0x3008C, 0x780064, 0x460002
    .word 0x10064, 0x500028, 0x140000, 0xFFFF0014, 0x600000, 0x410030, 0x200040, 0x400030
    .word 0x10020, 0x300280, 0x400261, 0x300240, 0x200260, 0x2F00002, 0x2D100B8, 0x2B000C8
    .word 0x2D000B8, 0x300A8, 0x1C002E0, 0x1D002C1, 0x1C002A0, 0x1B002C0
    .byte 0xFF, 0xFF
