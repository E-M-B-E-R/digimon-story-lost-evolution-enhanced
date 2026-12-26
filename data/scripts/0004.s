; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0xC5D4, 0xC624, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0, 0, 0
    op69                   L952C
    call_6                 L0070
    op54                   4, 0, 0
    call_6                 L96D0
    goto_10                L9464
L0070:
    actor_spawn_53         1, L7634, 8, 0x198, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         2, L76EC, 9, 0x195, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         3, L7890, 0xA, 0x1A5, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         4, L7C54, 0xB, 0x1A7, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         7, L01F4, 0xE, 0x1A1, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         9, L8234, 0x10, 0x19A, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0xA, L8AF8, 0x11, 0x1A3, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x63, L9430, 0x12, 0x1A6, 5, 1, 7, 2, 0, 0, 0
    ret_7
L01F4:
    set_handler_55         L0200
    exit_0
L0200:
    op88                   3, 0x1F
    op153                  0, 0
    scan_rate_set_142      0x4D, 0x64
    give_digimon_143       0x4D, 0x3C
    op145
    op157                  0x64
    if_var_goto_21         L0DA8, 1, 6
    scan_rate_set_142      0x4E, 0x64
    give_digimon_143       0x4E, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x4F, 0x64
    give_digimon_143       0x4F, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x51, 0x64
    give_digimon_143       0x51, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    op154                  6
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0x93E
    obj_destroy_51         0
    warp_70                0xF4, 0, 0
    flag_set_45            0x451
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    flag_set_45            0x5E1
    flag_set_45            0x5EC
    flag_set_45            0x5F6
    flag_set_45            0x600
    flag_set_45            0x663
    flag_set_45            0x66D
    flag_set_45            0x679
    flag_set_45            0x684
    flag_set_45            0x18
    op117                  1
    op117                  2
    op118                  1
    op118                  2
    op118                  0xC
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
    obj_destroy_51         0
    warp_70                0xAC, 0, 0
    flag_set_45            0x4B9
    flag_set_45            0x4FA
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x159, 0x64
    give_digimon_143       0x159, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x16B, 0x64
    give_digimon_143       0x16B, 0x3C
    op145
    op157                  0x64
    op154                  6
    if_var_goto_21         L07EC, 1, 1
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
L07EC:
    if_var_goto_21         L0844, 1, 2
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
L0844:
    if_var_goto_21         L08C0, 1, 3
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
L08C0:
    if_var_goto_21         L0960, 1, 4
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
L0960:
    if_var_goto_21         L0A24, 1, 5
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
L0A24:
    if_var_goto_21         L0B0C, 1, 6
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
L0B0C:
    if_var_goto_21         L0C18, 1, 7
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
L0C18:
    if_var_goto_21         L0D48, 1, 8
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
    flag_set_45            0xC8
    scan_rate_set_142      0x158, 0x64
    give_digimon_143       0x158, 0x3C
    op156
L0D48:
    give_item_121          0xE6, 1
    give_item_121          0xF4, 1
    give_item_121          0xF5, 1
    give_item_121          0xF9, 1
    give_item_121          0x105, 1
    give_item_121          0xFD, 1
    obj_destroy_51         0
    warp_70                9, 0, 0
L0DA8:
    if_var_goto_21         L10A4, 1, 0
    flag_set_45            0x44E
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x18
    if_var_goto_21         L0E28, 0, 1
    obj_destroy_51         0
    warp_70                0x16, 0, 0
L0E28:
    if_var_goto_21         L0E58, 0, 2
    flag_set_45            0x48F
    obj_destroy_51         0
    warp_70                0x15, 0, 0
L0E58:
    if_var_goto_21         L0EBC, 0, 3
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    flag_set_45            0x48F
    flag_set_45            0x490
    flag_set_45            0x491
    obj_destroy_51         0
    warp_70                0x14, 0, 0
L0EBC:
    if_var_goto_21         L0F28, 0, 4
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    flag_set_45            0x48F
    flag_set_45            0x490
    flag_set_45            0x491
    flag_set_45            0x492
    obj_destroy_51         0
    warp_70                7, 0, 0
L0F28:
    if_var_goto_21         L0F9C, 0, 5
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    flag_set_45            0x48F
    flag_set_45            0x490
    flag_set_45            0x491
    flag_set_45            0x492
    flag_set_45            0x493
    obj_destroy_51         0
    warp_70                6, 0, 0
L0F9C:
    if_var_goto_21         L1018, 0, 6
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    flag_set_45            0x48F
    flag_set_45            0x490
    flag_set_45            0x491
    flag_set_45            0x492
    flag_set_45            0x493
    flag_set_45            0x494
    obj_destroy_51         0
    warp_70                6, 0, 0
L1018:
    if_var_goto_21         L10A4, 0, 7
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    op154                  0
    flag_set_45            0x48F
    flag_set_45            0x490
    flag_set_45            0x491
    flag_set_45            0x492
    flag_set_45            0x493
    flag_set_45            0x494
    flag_set_45            0x4CB
    obj_destroy_51         0
    warp_70                0x1D, 0, 0
L10A4:
    if_var_goto_21         L26A4, 1, 1
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    op154                  0
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, 1
    op156
    op157                  0x64
    flag_set_45            0x44F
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
    flag_set_45            0x18
    if_var_goto_21         L1204, 0, 1
    obj_destroy_51         0
    warp_70                0x17, 0, 0
L1204:
    if_var_goto_21         L1234, 0, 2
    flag_set_45            0x4B0
    obj_destroy_51         0
    warp_70                9, 0, 0
L1234:
    if_var_goto_21         L126C, 0, 3
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    obj_destroy_51         0
    warp_70                0x1D, 0, 0
L126C:
    if_var_goto_21         L12AC, 0, 4
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2
    obj_destroy_51         0
    warp_70                0x17, 0, 0
L12AC:
    if_var_goto_21         L1304, 0, 5
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    obj_destroy_51         0
    warp_70                0xB, 0, 0
L1304:
    if_var_goto_21         L1364, 0, 6
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    obj_destroy_51         0
    warp_70                9, 0, 0
L1364:
    if_var_goto_21         L13CC, 0, 7
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    obj_destroy_51         0
    warp_70                0xA, 0, 0
L13CC:
    if_var_goto_21         L143C, 0, 8
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    obj_destroy_51         0
    warp_70                9, 0, 0
L143C:
    if_var_goto_21         L14F0, 0, 9
    give_item_121          0x21E, 1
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    obj_destroy_51         0
    warp_70                9, 0x91, 0
L14F0:
    if_var_goto_21         L15A0, 0, 0xA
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    flag_set_45            0x4BA
    obj_destroy_51         0
    warp_70                0x1F, 0, 0
L15A0:
    if_var_goto_21         L1660, 0, 0xB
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    flag_set_45            0x4BA
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    obj_destroy_51         0
    warp_70                0x22, 0, 0
L1660:
    if_var_goto_21         L1730, 0, 0xC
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    flag_set_45            0x4BA
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    obj_destroy_51         0
    warp_70                0x22, 0, 0
L1730:
    if_var_goto_21         L1808, 0, 0xD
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    flag_set_45            0x4BA
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    obj_destroy_51         0
    warp_70                0x23, 0, 0
L1808:
    if_var_goto_21         L190C, 0, 0xE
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    flag_set_45            0x4BA
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    give_item_121          0x122, 0x64
    flag_set_45            0x4CC
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                0x25, 1, 0
L190C:
    if_var_goto_21         L1A18, 0, 0xF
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    flag_set_45            0x4BA
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    give_item_121          0x122, 0x64
    flag_set_45            0x4CC
    flag_set_45            0x4C1
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                0x25, 4, 0
L1A18:
    if_var_goto_21         L1B24, 0, 0x10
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    flag_set_45            0x4BA
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    give_item_121          0x122, 0x64
    flag_set_45            0x4CC
    flag_set_45            0x4C1
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                0x25, 0x2BE, 0
L1B24:
    if_var_goto_21         L1C38, 0, 0x11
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    flag_set_45            0x4BA
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    give_item_121          0x122, 0x64
    flag_set_45            0x4CC
    flag_set_45            0x4CC
    flag_set_45            0x4C1
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                9, 0, 0
L1C38:
    if_var_goto_21         L1D4C, 0, 0x12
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    flag_set_45            0x4BA
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    give_item_121          0x122, 0x64
    flag_set_45            0x4CC
    flag_set_45            0x4C1
    flag_set_45            0x4C2
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                9, 0, 0
L1D4C:
    if_var_goto_21         L1E64, 0, 0x13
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                9, 0, 0
L1E64:
    if_var_goto_21         L1F84, 0, 0x14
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                0x26, 0, 0
L1F84:
    if_var_goto_21         L20B4, 0, 0x15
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                9, 0, 0
L20B4:
    if_var_goto_21         L21EC, 0, 0x16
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                0xA, 1, 0
L21EC:
    if_var_goto_21         L2324, 0, 0x17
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                0xA, 2, 0
L2324:
    if_var_goto_21         L245C, 0, 0x18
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                0xA, 0, 0
L245C:
    if_var_goto_21         L25B4, 0, 0x19
    flag_set_45            0x5E1
    flag_set_45            0x5EC
    flag_set_45            0x5F6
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    flag_set_45            0x4CA
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                0xA, 1, 0
L25B4:
    if_var_goto_21         L26A4, 0, 0x1A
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    flag_set_45            0x4BA
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    op117                  1
    op118                  1
    obj_destroy_51         0
    warp_70                0xD, 0, 0
L26A4:
    if_var_goto_21         L3164, 1, 2
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    op154                  0
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, 1
    op156
    op157                  0x64
    flag_set_45            0x450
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    flag_set_45            0x5E1
    flag_set_45            0x5EC
    flag_set_45            0x5F6
    op117                  1
    op118                  1
    op118                  2
    flag_set_45            0x18
    if_var_goto_21         L294C, 0, 1
    flag_clear_46          0x18
    obj_destroy_51         0
    warp_70                0x2C, 0, 0
L294C:
    if_var_goto_21         L2974, 0, 2
    obj_destroy_51         0
    warp_70                0x2C, 0, 0
L2974:
    if_var_goto_21         L29A4, 0, 3
    flag_set_45            0x4D2
    obj_destroy_51         0
    warp_70                0x48, 0x322, 0
L29A4:
    if_var_goto_21         L29E4, 0, 4
    flag_set_45            0x4D2
    flag_set_45            0x4D3
    flag_set_45            0x4D4
    obj_destroy_51         0
    warp_70                0x48, 1, 0
L29E4:
    if_var_goto_21         L2A34, 0, 5
    flag_set_45            0x4D2
    flag_set_45            0x4D3
    flag_set_45            0x4D4
    flag_set_45            0x4D5
    flag_set_45            0x4D6
    obj_destroy_51         0
    warp_70                0x4E, 0, 0
L2A34:
    if_var_goto_21         L2A94, 0, 6
    flag_set_45            0x4D2
    flag_set_45            0x4D3
    flag_set_45            0x4D4
    flag_set_45            0x4D5
    flag_set_45            0x4D6
    flag_set_45            0x4D7
    flag_set_45            0x4D8
    obj_destroy_51         0
    warp_70                0x19, 1, 0
L2A94:
    if_var_goto_21         L2AFC, 0, 7
    flag_set_45            0x4D2
    flag_set_45            0x4D3
    flag_set_45            0x4D4
    flag_set_45            0x4D5
    flag_set_45            0x4D6
    flag_set_45            0x4D7
    flag_set_45            0x4D8
    flag_set_45            0x4D9
    obj_destroy_51         0
    warp_70                0x1A, 2, 0
L2AFC:
    if_var_goto_21         L2B74, 0, 8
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
    obj_destroy_51         0
    warp_70                0x50, 2, 0
L2B74:
    if_var_goto_21         L2BF4, 0, 9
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
    obj_destroy_51         0
    warp_70                0x54, 2, 0
L2BF4:
    if_var_goto_21         L2C84, 0, 0xA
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
    obj_destroy_51         0
    warp_70                0x59, 0, 0
L2C84:
    if_var_goto_21         L2D24, 0, 0xB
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
    obj_destroy_51         0
    warp_70                0x5A, 1, 0
L2D24:
    if_var_goto_21         L2DD4, 0, 0xC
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
    obj_destroy_51         0
    warp_70                0x61, 2, 0
L2DD4:
    if_var_goto_21         L2E94, 0, 0xD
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
    obj_destroy_51         0
    warp_70                0x64, 0, 0
L2E94:
    if_var_goto_21         L2F64, 0, 0xE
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
    obj_destroy_51         0
    warp_70                0x65, 0, 0
L2F64:
    if_var_goto_21         L304C, 0, 0xF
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
    obj_destroy_51         0
    warp_70                9, 0, 0
L304C:
    if_var_goto_21         L3164, 0, 0x10
    flag_set_45            0x600
    flag_set_45            0x663
    flag_set_45            0x66D
    flag_set_45            0x679
    flag_set_45            0x684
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
    obj_destroy_51         0
    warp_70                0xA, 1, 0
L3164:
    if_var_goto_21         L65D4, 1, 3
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    op154                  0
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, 1
    op156
    op157                  0x64
    flag_set_45            0x451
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    flag_set_45            0x5E1
    flag_set_45            0x5EC
    flag_set_45            0x5F6
    flag_set_45            0x600
    flag_set_45            0x663
    flag_set_45            0x66D
    flag_set_45            0x679
    flag_set_45            0x684
    flag_set_45            0x18
    op117                  1
    op117                  2
    op118                  1
    op118                  2
    op118                  0xC
    if_var_goto_21         L350C, 0, 1
    obj_destroy_51         0
    warp_70                0x85, 0, 0
L350C:
    if_var_goto_21         L3544, 0, 2
    flag_set_45            0x4F2
    flag_set_45            0x4F3
    obj_destroy_51         0
    warp_70                0x85, 0x70, 0
L3544:
    if_var_goto_21         L3594, 0, 3
    flag_set_45            0x4F2
    flag_set_45            0x4F3
    flag_set_45            0x4F4
    flag_set_45            0x4F5
    flag_set_45            0x4F6
    obj_destroy_51         0
    warp_70                0x85, 0x6A, 0
L3594:
    if_var_goto_21         L35EC, 0, 4
    flag_set_45            0x4F2
    flag_set_45            0x4F3
    flag_set_45            0x4F4
    flag_set_45            0x4F5
    flag_set_45            0x4F6
    flag_set_45            0x4F7
    obj_destroy_51         0
    warp_70                0x85, 0x74, 0
L35EC:
    if_var_goto_21         L3654, 0, 5
    flag_set_45            0x4F2
    flag_set_45            0x4F3
    flag_set_45            0x4F4
    flag_set_45            0x4F5
    flag_set_45            0x4F6
    flag_set_45            0x4F7
    flag_set_45            0x4F8
    flag_set_45            0x4F9
    obj_destroy_51         0
    warp_70                0x87, 1, 0
L3654:
    if_var_goto_21         L36CC, 0, 6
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
    obj_destroy_51         0
    warp_70                0x96, 0, 0
L36CC:
    if_var_goto_21         L3754, 0, 7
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
    obj_destroy_51         0
    warp_70                0x97, 0, 0
L3754:
    if_var_goto_21         L37DC, 0, 8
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
    obj_destroy_51         0
    warp_70                0x9A, 0, 0
L37DC:
    if_var_goto_21         L38A4, 0, 9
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
    obj_destroy_51         0
    warp_70                0x9A, 0, 0
L38A4:
    if_var_goto_21         L397C, 0, 0xA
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
    obj_destroy_51         0
    warp_70                0x9A, 0, 0
L397C:
    if_var_goto_21         L3A54, 0, 0xB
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
    obj_destroy_51         0
    warp_70                0x92, 5, 0
L3A54:
    if_var_goto_21         L3B3C, 0, 0xC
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
    obj_destroy_51         0
    warp_70                0x98, 0, 0
L3B3C:
    if_var_goto_21         L3C34, 0, 0xD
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
    obj_destroy_51         0
    warp_70                0x98, 0x65, 0
L3C34:
    if_var_goto_21         L3D3C, 0, 0xE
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
    obj_destroy_51         0
    warp_70                0xA8, 1, 0
L3D3C:
    if_var_goto_21         L3E4C, 0, 0xF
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
    obj_destroy_51         0
    warp_70                0xA9, 2, 0
L3E4C:
    if_var_goto_21         L3F6C, 0, 0x10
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
    obj_destroy_51         0
    warp_70                0xAC, 0, 0
L3F6C:
    if_var_goto_21         L409C, 0, 0x11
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
    obj_destroy_51         0
    warp_70                0xAC, 0, 0
L409C:
    if_var_goto_21         L41CC, 0, 0x12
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
    obj_destroy_51         0
    warp_70                0xA6, 3, 0
L41CC:
    if_var_goto_21         L430C, 0, 0x13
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
    obj_destroy_51         0
    warp_70                0xAA, 0, 0
L430C:
    if_var_goto_21         L445C, 0, 0x14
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
    obj_destroy_51         0
    warp_70                0xAA, 0x73, 0
L445C:
    if_var_goto_21         L45BC, 0, 0x15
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
    obj_destroy_51         0
    warp_70                0xBD, 0, 0
L45BC:
    if_var_goto_21         L472C, 0, 0x16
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
    obj_destroy_51         0
    warp_70                0xBD, 0x65, 0
L472C:
    if_var_goto_21         L48AC, 0, 0x17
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
    obj_destroy_51         0
    warp_70                0xBD, 0x73, 0
L48AC:
    if_var_goto_21         L4A3C, 0, 0x18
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
    obj_destroy_51         0
    warp_70                0xBD, 0x75, 0
L4A3C:
    if_var_goto_21         L4BCC, 0, 0x19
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
    obj_destroy_51         0
    warp_70                0xBA, 0, 0
L4BCC:
    if_var_goto_21         L4D6C, 0, 0x1A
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
    obj_destroy_51         0
    warp_70                0xBD, 0x75, 0
L4D6C:
    if_var_goto_21         L4F14, 0, 0x1B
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
    obj_destroy_51         0
    warp_70                9, 0, 0
L4F14:
    if_var_goto_21         L50C4, 0, 0x1C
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
    obj_destroy_51         0
    warp_70                0xA, 0, 0
L50C4:
    if_var_goto_21         L5284, 0, 0x1D
    op118                  0x16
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
    obj_destroy_51         0
    warp_70                0xC6, 3, 0
L5284:
    if_var_goto_21         L5454, 0, 0x1E
    op118                  0x16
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
    obj_destroy_51         0
    warp_70                0xC6, 0x7A, 0
L5454:
    if_var_goto_21         L5624, 0, 0x1F
    op118                  0x16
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
    obj_destroy_51         0
    warp_70                0xC8, 1, 0
L5624:
    if_var_goto_21         L57F4, 0, 0x1F
    op118                  0x16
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
    obj_destroy_51         0
    warp_70                0xC8, 1, 0
L57F4:
    if_var_goto_21         L59CC, 0, 0x20
    op118                  0x16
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
    obj_destroy_51         0
    warp_70                0xC8, 1, 0
L59CC:
    if_var_goto_21         L5BAC, 0, 0x21
    op118                  0x16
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
    obj_destroy_51         0
    warp_70                0xC8, 1, 0
L5BAC:
    if_var_goto_21         L5D94, 0, 0x22
    op118                  0x16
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
    obj_destroy_51         0
    warp_70                0xC8, 1, 0
L5D94:
    if_var_goto_21         L5FA4, 0, 0x23
    op118                  0x16
    flag_clear_46          0x451
    flag_set_45            0x453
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
    flag_set_45            0x525
    flag_set_45            0x546
    obj_destroy_51         0
    warp_70                0xC8, 1, 0
L5FA4:
    if_var_goto_21         L619C, 0, 0x24
    op118                  0x16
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
    obj_destroy_51         0
    warp_70                0xC8, 1, 0
L619C:
    if_var_goto_21         L63A4, 0, 0x25
    op118                  0x16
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
    obj_destroy_51         0
    warp_70                9, 0x6E, 0
L63A4:
    if_var_goto_21         L65D4, 0, 0x26
    op118                  0x16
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
    flag_set_45            0x6E7
    flag_set_45            0x6F1
    flag_set_45            0x6FB
    flag_set_45            0x707
    obj_destroy_51         0
    warp_70                0xA, 1, 0
L65D4:
    if_var_goto_21         L6D14, 1, 4
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    op154                  0
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, 1
    op156
    op157                  0x64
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    flag_set_45            0x18
    op117                  1
    op117                  2
    op118                  1
    op118                  2
    op118                  0xC
    op118                  0x16
    op118                  0x17
    if_var_goto_21         L6B94, 0, 1
    obj_destroy_51         0
    warp_70                0xE3, 0, 0
L6B94:
    if_var_goto_21         L6BCC, 0, 2
    flag_set_45            0x532
    flag_set_45            0x533
    obj_destroy_51         0
    warp_70                0xE6, 1, 0
L6BCC:
    if_var_goto_21         L6C14, 0, 3
    flag_set_45            0x532
    flag_set_45            0x533
    flag_set_45            0x534
    flag_set_45            0x535
    obj_destroy_51         0
    warp_70                0xE6, 0x65, 0
L6C14:
    if_var_goto_21         L6C90, 0, 4
    op153                  3, 0
    flag_set_45            0x532
    flag_set_45            0x533
    flag_set_45            0x534
    flag_set_45            0x535
    flag_set_45            0x536
    flag_set_45            0x537
    flag_set_45            0x538
    flag_set_45            0x91F
    flag_set_45            0x920
    obj_destroy_51         0
    warp_70                6, 0, 0
L6C90:
    if_var_goto_21         L6D14, 0, 5
    op153                  3, 0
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
    obj_destroy_51         0
    warp_70                0x11, 0, 0
L6D14:
    if_var_goto_21         L7624, 1, 5
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    op154                  0
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, 1
    op156
    op157                  0x64
    flag_set_45            0x453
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    flag_set_45            0x53A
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
    flag_set_45            0x18
    op117                  1
    op117                  2
    op118                  1
    op118                  2
    op118                  0xC
    op118                  0x16
    op118                  0x17
    if_var_goto_21         L732C, 0, 1
    obj_destroy_51         0
    warp_70                0xC, 0, 0
L732C:
    if_var_goto_21         L735C, 0, 2
    flag_set_45            0x541
    obj_destroy_51         0
    warp_70                7, 0, 0
L735C:
    if_var_goto_21         L7394, 0, 3
    flag_set_45            0x541
    flag_set_45            0x542
    obj_destroy_51         0
    warp_70                6, 0, 0
L7394:
    if_var_goto_21         L73D4, 0, 4
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543
    obj_destroy_51         0
    warp_70                7, 0, 0
L73D4:
    if_var_goto_21         L741C, 0, 5
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543
    flag_set_45            0x544
    obj_destroy_51         0
    warp_70                0xEA, 0x64, 0
L741C:
    if_var_goto_21         L746C, 0, 6
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543
    flag_set_45            0x544
    flag_set_45            0x545
    obj_destroy_51         0
    warp_70                0xEA, 0x64, 0
L746C:
    if_var_goto_21         L74C4, 0, 7
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543
    flag_set_45            0x544
    flag_set_45            0x545
    flag_set_45            0x546
    obj_destroy_51         0
    warp_70                0xEA, 0x64, 0
L74C4:
    if_var_goto_21         L7524, 0, 8
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543
    flag_set_45            0x544
    flag_set_45            0x545
    flag_set_45            0x546
    flag_set_45            0x472
    obj_destroy_51         0
    warp_70                0xEA, 0x64, 0
L7524:
    if_var_goto_21         L75BC, 0, 9
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543
    flag_set_45            0x544
    flag_set_45            0x545
    flag_set_45            0x546
    flag_set_45            0x472
    flag_set_45            0x7B4
    flag_set_45            0x7B5
    flag_set_45            0x7B6
    flag_set_45            0x7B7
    flag_set_45            0x7B8
    flag_set_45            0x7B9
    flag_set_45            0x7BA
    obj_destroy_51         0
    warp_70                0xEA, 0x64, 0
L75BC:
    if_var_goto_21         L7624, 0, 0xA
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543
    flag_set_45            0x544
    flag_set_45            0x545
    flag_set_45            0x546
    flag_set_45            0x472
    flag_set_45            0x7B4
    obj_destroy_51         0
    warp_70                0xEA, 0x64, 0
L7624:
    op57
    set_handler_55         0
    ret_7
L7634:
    set_handler_55         L7640
    exit_0
L7640:
    op88                   3, 0x1F
    op153                  0, 0
    scan_rate_set_142      0x4D, 0x64
    give_digimon_143       0x4D, 0x3C
    op145
    op157                  0x64
    flag_set_45            0x44E
    flag_set_45            0xC0
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    obj_destroy_51         0
    warp_70                0x16, 0, 0
    op57
    set_handler_55         0
    ret_7
L76EC:
    set_handler_55         L76F8
    exit_0
L76F8:
    op88                   3, 0x1F
    op153                  0, 0
    op154                  0
    scan_rate_set_142      0x4D, 0x64
    give_digimon_143       0x4D, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, 1
    op156
    op157                  0x64
    flag_set_45            0x44F
    flag_set_45            0xC0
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
    give_item_121          0x35F, 1
    obj_destroy_51         0
    warp_70                0x17, 0, 0
    op57
    set_handler_55         0
    ret_7
L7890:
    set_handler_55         L789C
    exit_0
L789C:
    op88                   3, 0x1F
    op153                  0, 0
    op154                  0
    scan_rate_set_142      0x4D, 0x64
    give_digimon_143       0x4D, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, 1
    op156
    op157                  0x64
    flag_set_45            0x450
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
    flag_set_45            0x93E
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
    flag_set_45            0x5E1
    flag_set_45            0x5EC
    flag_set_45            0x5F6
    give_item_121          0xE2, 1
    give_item_121          0, 2
    give_item_121          1, 2
    give_item_121          5, 3
    op122                  0x1A2C
    op123                  0x1194
    give_item_121          0x35F, 1
    give_item_121          0x360, 1
    give_item_121          0x37C, 1
    flag_set_45            0x7D6
    flag_set_45            0x9BC
    give_item_121          0x361, 1
    give_item_121          0x3A2, 1
    give_item_121          0x3A3, 1
    give_item_121          0x396, 1
    flag_set_45            0x9D8
    give_item_121          0x225, 1
    give_item_121          0x22A, 1
    give_item_121          0x121, 0x64
    give_item_121          0x122, 0x14
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    op117                  1
    op118                  1
    op118                  2
    op118                  3
    flag_set_45            0x91A
    obj_destroy_51         0
    warp_70                0x2C, 0, 0
    op57
    set_handler_55         0
    ret_7
L7C54:
    set_handler_55         L7C60
    exit_0
L7C60:
    op88                   3, 0x1F
    op153                  0, 0
    op154                  0
    scan_rate_set_142      0x4D, 0x64
    give_digimon_143       0x4D, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, 1
    op156
    op157                  0x64
    flag_set_45            0x451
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
    flag_set_45            0x93E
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
    flag_set_45            0x5E1
    flag_set_45            0x5EC
    flag_set_45            0x5F6
    flag_set_45            0x600
    flag_set_45            0x663
    flag_set_45            0x66D
    flag_set_45            0x679
    flag_set_45            0x684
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
    op122                  0x81B0
    op123                  0x3200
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
    give_item_121          0x121, 0x64
    give_item_121          0x122, 0x14
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
    op117                  1
    op117                  2
    op118                  1
    op118                  2
    op118                  3
    op118                  6
    op118                  7
    op118                  9
    op118                  0xC
    flag_set_45            0x91A
    obj_destroy_51         0
    warp_70                0x85, 0, 0
    op57
    set_handler_55         0
    ret_7
L8234:
    set_handler_55         L8240
    exit_0
L8240:
    op88                   3, 0x1F
    op153                  0, 0
    op154                  0
    scan_rate_set_142      0x4D, 0x64
    give_digimon_143       0x4D, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, 1
    op156
    op157                  0x64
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
    flag_set_45            0x93E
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
    flag_set_45            0x49D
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
    give_item_121          0x374, 1
    give_item_121          0x377, 1
    give_item_121          0x379, 1
    give_item_121          0x37A, 1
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
    give_item_121          0x121, 0x64
    give_item_121          0x122, 0x14
    op117                  1
    op117                  2
    op118                  1
    op118                  2
    op118                  3
    op118                  6
    op118                  7
    op118                  9
    op118                  0xC
    op118                  0x16
    op118                  0x17
    flag_set_45            0x91A
    obj_destroy_51         0
    warp_70                0xE3, 0, 0
    op57
    set_handler_55         0
    ret_7
L8AF8:
    set_handler_55         L8B04
    exit_0
L8B04:
    op88                   3, 0x1F
    op154                  0
    scan_rate_set_142      0x4D, 0x64
    give_digimon_143       0x4D, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x52, 0x64
    give_digimon_143       0x52, 0x3C
    op145
    op157                  0x64
    scan_rate_set_142      0x5A, 0x64
    give_digimon_143       0x5A, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x50, 0x64
    give_digimon_143       0x50, 1
    op156
    op157                  0x64
    scan_rate_set_142      0x65, 0x64
    give_digimon_143       0x65, 1
    op156
    op157                  0x64
    flag_set_45            0x453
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
    flag_set_45            0x93E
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
    flag_set_45            0x49D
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
    flag_set_45            0x53A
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
    op117                  1
    op117                  2
    op118                  1
    op118                  2
    op118                  3
    op118                  6
    op118                  7
    op118                  9
    op118                  0xC
    op118                  0x16
    op118                  0x17
    flag_set_45            0x91A
    obj_destroy_51         0
    warp_70                0xC, 0, 0
    op57
    set_handler_55         0
    ret_7
L9430:
    set_handler_55         L943C
    exit_0
L943C:
    op58
    obj_destroy_51         0
    warp_70                5, 0, 0
    set_handler_55         0
    ret_7
L9464:
    op158
    op153                  0, 0
    op176
    op57
L947C:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L951C, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L94FC, 0, 0
    op175                  1
    branch5_5              L9504
L94FC:
    op175                  0
L9504:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L951C:
    wait_frames_11         0
    jump_1                 L947C
L952C:
    set_handler_55         L9538
    exit_0
L9538:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L957C, 0x77, 1
    goto_10                L958C
L957C:
    op57
    set_handler_55         0
    ret_7
L958C:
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
    spawn_slot_22          0, LC580
    wait_frames_11         0x5A
    op26                   0
    call_6                 L96B4
    flag_goto_47           L968C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L968C:
    flag_goto_47           L96B4, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L96B4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L96D0:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L9704:
    set_handler_55         L9710
    exit_0
L9710:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L9CA0, 0x65, 1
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
    flag_goto_47           L9BD8, 0x577, 1
    flag_goto_47           L9BD8, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L9BD8:
    flag_goto_47           L9C78, 0x453, 0
    flag_goto_47           L9C10, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L9C10:
    flag_goto_47           L9C38, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L9C38:
    flag_goto_47           L9C60, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L9C60:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L9C78:
    flag_goto_47           L9CA0, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L9CA0:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L9CC4:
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
    if_var_goto_21         L9DB0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L9DB0:
    if_var_goto_21         L9DEC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L9DEC:
    if_var_goto_21         L9EE4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, LAF08
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 LAA10
L9EE4:
    set_handler_55         0
    ret_7
L9EF0:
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
    if_var_goto_21         L9FDC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L9FDC:
    if_var_goto_21         LA1AC, 0x5000, -1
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
    spawn_slot_22          0, LAF48
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LA17C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LA154, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LA154:
    flag_goto_47           LA17C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LA17C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LAA10
LA1AC:
    set_handler_55         0
    ret_7
LA1B8:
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
    if_var_goto_21         LA2A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LA2A4:
    if_var_goto_21         LA474, 0x5000, -1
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
    spawn_slot_22          0, LAF88
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LA444, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LA41C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LA41C:
    flag_goto_47           LA444, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LA444:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LAA10
LA474:
    set_handler_55         0
    ret_7
LA480:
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
    if_var_goto_21         LA56C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LA56C:
    if_var_goto_21         LA73C, 0x5000, -1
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
    spawn_slot_22          0, LAFC8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LA70C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LA6E4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LA6E4:
    flag_goto_47           LA70C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LA70C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LAA10
LA73C:
    set_handler_55         0
    ret_7
LA748:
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
    if_var_goto_21         LA834, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
LA834:
    if_var_goto_21         LAA04, 0x5000, -1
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
    spawn_slot_22          0, LAFC8
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         LA9D4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           LA9AC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LA9AC:
    flag_goto_47           LA9D4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LA9D4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 LAA10
LAA04:
    set_handler_55         0
    ret_7
LAA10:
    op19                   1, 0
    op97
    if_var_goto_21         LAA48, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
LAA48:
    if_var_goto_21         LAA70, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
LAA70:
    op153                  0, 0
    if_var_goto_21         LAABC, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
LAABC:
    if_var_goto_21         LAB1C, 1, 0
    flag_goto_47           LAAF4, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
LAAF4:
    flag_goto_47           LAB1C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
LAB1C:
    if_var_goto_21         LAB44, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
LAB44:
    if_var_goto_21         LAB6C, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
LAB6C:
    if_var_goto_21         LAB94, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
LAB94:
    if_var_goto_21         LABBC, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
LABBC:
    if_var_goto_21         LABE4, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
LABE4:
    if_var_goto_21         LAC0C, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
LAC0C:
    if_var_goto_21         LAC34, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
LAC34:
    if_var_goto_21         LAC5C, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
LAC5C:
    if_var_goto_21         LAC84, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
LAC84:
    if_var_goto_21         LACAC, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
LACAC:
    if_var_goto_21         LACD4, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
LACD4:
    if_var_goto_21         LACFC, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
LACFC:
    if_var_goto_21         LAD24, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
LAD24:
    if_var_goto_21         LAD4C, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
LAD4C:
    if_var_goto_21         LAD74, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
LAD74:
    if_var_goto_21         LAD9C, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
LAD9C:
    if_var_goto_21         LADC4, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
LADC4:
    if_var_goto_21         LADEC, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
LADEC:
    if_var_goto_21         LAE14, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
LAE14:
    if_var_goto_21         LAE3C, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
LAE3C:
    if_var_goto_21         LAE64, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
LAE64:
    if_var_goto_21         LAE8C, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
LAE8C:
    if_var_goto_21         LAEB4, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
LAEB4:
    if_var_goto_21         LAEDC, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
LAEDC:
    if_var_goto_21         LAF04, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
LAF04:
    ret_7
LAF08:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LAF48:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LAF88:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LAFC8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LB008:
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
LB0E0:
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
LB1B8:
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
LB290:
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
LB368:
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
LB440:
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
LB518:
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
LB5F0:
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
LB6C8:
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
LB7A0:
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
LB878:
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
LB950:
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
LBA28:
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
LBBBC:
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
LBD50:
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
    spawn_slot_22          0, LBE4C
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
LBE4C:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LBE88:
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
    spawn_slot_22          0, LBF84
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
LBF84:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LBFC0:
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
    spawn_slot_22          0, LC228
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
LC228:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
LC264:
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
    spawn_slot_22          0, LC4CC
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
LC4CC:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
LC508:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
LC544:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
LC580:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
LC5D0:
    exit_0
.data
; data tables
    .word 0x3C0063, 0xB0014, 0xC801A4, 0xBE000A, 0x900B4, 0xA000A0, 0x17C0008, 0x700C8
    .word 0xC80104, 0x1540006, 0x500C8, 0xC8012C, 0x820004, 0x3008C, 0x780064, 0x460002
    .word 0x10064, 0x500028, 0x140000, 0xFFFF0014, 0x600000, 0x410030, 0x200040, 0x400030
    .word 0x10020, 0x300280, 0x400261, 0x300240, 0x200260, 0x2F00002, 0x2D100B8, 0x2B000C8
    .word 0x2D000B8, 0x300A8, 0x1C002E0, 0x1D002C1, 0x1C002A0, 0x1B002C0
    .byte 0xFF, 0xFF
