; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0xC5D4, 0xC624, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0, 0, 0
    menu_script_69         L952C
    call_6                 L0070
    player_place_54        4, 0, 0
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
    layers_show_88         3, 0x1F
    field_screen_153       0, 0
    scan_rate_set_142      0x4D, 0x64    ;= "Agumon"
    give_digimon_143       0x4D, 0x3C    ;= "Agumon"
    party_add_145
    digimon_set_level_157  0x64
    if_var_21              L0DA8, 1, 6
    scan_rate_set_142      0x4E, 0x64    ;= "Veemon"
    give_digimon_143       0x4E, 0x3C    ;= "Veemon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x4F, 0x64    ;= "Guilmon"
    give_digimon_143       0x4F, 0x3C    ;= "Guilmon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 0x3C    ;= "Dorumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x51, 0x64    ;= "Betamon"
    give_digimon_143       0x51, 0x3C    ;= "Betamon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    farm_create_154        6
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0x93E
    map_unload_51          0
    warp_70                0xF4, 0, 0    ;= "Class Desert, map 2583"
    flag_set_45            0x451    ;= "story part 4"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F    ;= "got: Digivice"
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
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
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
    flag_set_45            0x5E1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    flag_set_45            0x5EC    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    flag_set_45            0x5F6    ;= "quest 1 finished: Gomamon's Test of Strength."
    flag_set_45            0x600    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    flag_set_45            0x663    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    flag_set_45            0x66D    ;= "quest 14 finished: Rival or friend?"
    flag_set_45            0x679    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    flag_set_45            0x684    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    flag_set_45            0x18
    world_unlock_117       1
    world_unlock_117       2
    area_unlock_118        1
    area_unlock_118        2
    area_unlock_118        0xC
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
    map_unload_51          0
    warp_70                0xAC, 0, 0    ;= "West City, map 2397"
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    flag_set_45            0x4FA
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x159, 0x64    ;= "IPDramon FM"
    give_digimon_143       0x159, 0x3C    ;= "IPDramon FM"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x16B, 0x64    ;= "Azulongmon"
    give_digimon_143       0x16B, 0x3C    ;= "Azulongmon"
    party_add_145
    digimon_set_level_157  0x64
    farm_create_154        6
    if_var_21              L07EC, 1, 1
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
L07EC:
    if_var_21              L0844, 1, 2
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
L0844:
    if_var_21              L08C0, 1, 3
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
L08C0:
    if_var_21              L0960, 1, 4
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
L0960:
    if_var_21              L0A24, 1, 5
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
L0A24:
    if_var_21              L0B0C, 1, 6
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
L0B0C:
    if_var_21              L0C18, 1, 7
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
L0C18:
    if_var_21              L0D48, 1, 8
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, 0x3C    ;= "Omnimon"
    farm_add_digimon_156
L0D48:
    give_item_121          0xE6, 1    ;= "Tarot Cards"
    give_item_121          0xF4, 1    ;= "Fiery Road"
    give_item_121          0xF5, 1    ;= "Flaming Wheel"
    give_item_121          0xF9, 1    ;= "Circus Tent"
    give_item_121          0x105, 1    ;= "Large Waterfall"
    give_item_121          0xFD, 1    ;= "Mysterious Jar"
    map_unload_51          0
    warp_70                9, 0, 0    ;= "Entrance Room, map 1006"
L0DA8:
    if_var_21              L10A4, 1, 0
    flag_set_45            0x44E    ;= "story part 1"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x18
    if_var_21              L0E28, 0, 1
    map_unload_51          0
    warp_70                0x16, 0, 0    ;= "Heritage Cape, map 1102"
L0E28:
    if_var_21              L0E58, 0, 2
    flag_set_45            0x48F    ;= "got: Digivice"
    map_unload_51          0
    warp_70                0x15, 0, 0    ;= "Heritage Cape, map 1101"
L0E58:
    if_var_21              L0EBC, 0, 3
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    flag_set_45            0x48F    ;= "got: Digivice"
    flag_set_45            0x490
    flag_set_45            0x491
    map_unload_51          0
    warp_70                0x14, 0, 0    ;= "Digibase Front, map 1100"
L0EBC:
    if_var_21              L0F28, 0, 4
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    flag_set_45            0x48F    ;= "got: Digivice"
    flag_set_45            0x490
    flag_set_45            0x491
    flag_set_45            0x492
    map_unload_51          0
    warp_70                7, 0, 0    ;= "Private Room, map 1001"
L0F28:
    if_var_21              L0F9C, 0, 5
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    flag_set_45            0x48F    ;= "got: Digivice"
    flag_set_45            0x490
    flag_set_45            0x491
    flag_set_45            0x492
    flag_set_45            0x493
    map_unload_51          0
    warp_70                6, 0, 0    ;= "Entrance Room, map 1000"
L0F9C:
    if_var_21              L1018, 0, 6
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    flag_set_45            0x48F    ;= "got: Digivice"
    flag_set_45            0x490
    flag_set_45            0x491
    flag_set_45            0x492
    flag_set_45            0x493
    flag_set_45            0x494
    map_unload_51          0
    warp_70                6, 0, 0    ;= "Entrance Room, map 1000"
L1018:
    if_var_21              L10A4, 0, 7
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    farm_create_154        0
    flag_set_45            0x48F    ;= "got: Digivice"
    flag_set_45            0x490
    flag_set_45            0x491
    flag_set_45            0x492
    flag_set_45            0x493
    flag_set_45            0x494
    flag_set_45            0x4CB
    map_unload_51          0
    warp_70                0x1D, 0, 0    ;= "Patch Prairie, map 2002"
L10A4:
    if_var_21              L26A4, 1, 1
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    farm_create_154        0
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, 1    ;= "ToyAgumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 1    ;= "Dorumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, 1    ;= "Falcomon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    flag_set_45            0x44F    ;= "story part 2"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F    ;= "got: Digivice"
    flag_set_45            0x490
    flag_set_45            0x491
    flag_set_45            0x492
    flag_set_45            0x493
    flag_set_45            0x494
    flag_set_45            0x4CB
    flag_set_45            0x495
    flag_set_45            0x496
    flag_set_45            0x18
    if_var_21              L1204, 0, 1
    map_unload_51          0
    warp_70                0x17, 0, 0    ;= "Digibase Front, map 1103"
L1204:
    if_var_21              L1234, 0, 2
    flag_set_45            0x4B0
    map_unload_51          0
    warp_70                9, 0, 0    ;= "Entrance Room, map 1006"
L1234:
    if_var_21              L126C, 0, 3
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    map_unload_51          0
    warp_70                0x1D, 0, 0    ;= "Patch Prairie, map 2002"
L126C:
    if_var_21              L12AC, 0, 4
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    map_unload_51          0
    warp_70                0x17, 0, 0    ;= "Digibase Front, map 1103"
L12AC:
    if_var_21              L1304, 0, 5
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    map_unload_51          0
    warp_70                0xB, 0, 0    ;= "Yggdrasil Room, map 1008"
L1304:
    if_var_21              L1364, 0, 6
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    map_unload_51          0
    warp_70                9, 0, 0    ;= "Entrance Room, map 1006"
L1364:
    if_var_21              L13CC, 0, 7
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    map_unload_51          0
    warp_70                0xA, 0, 0    ;= "Private Room, map 1007"
L13CC:
    if_var_21              L143C, 0, 8
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    map_unload_51          0
    warp_70                9, 0, 0    ;= "Entrance Room, map 1006"
L143C:
    if_var_21              L14F0, 0, 9
    give_item_121          0x21E, 1    ;= "Greymon"
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    map_unload_51          0
    warp_70                9, 0x91, 0    ;= "Entrance Room, map 1006"
L14F0:
    if_var_21              L15A0, 0, 0xA
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
    map_unload_51          0
    warp_70                0x1F, 0, 0    ;= "Packet Coast, map 2020"
L15A0:
    if_var_21              L1660, 0, 0xB
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    map_unload_51          0
    warp_70                0x22, 0, 0    ;= "Packet Coast, map 2023"
L1660:
    if_var_21              L1730, 0, 0xC
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    map_unload_51          0
    warp_70                0x22, 0, 0    ;= "Packet Coast, map 2023"
L1730:
    if_var_21              L1808, 0, 0xD
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    map_unload_51          0
    warp_70                0x23, 0, 0    ;= "Login Mountain Port, map 2024"
L1808:
    if_var_21              L190C, 0, 0xE
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    give_item_121          0x122, 0x64    ;= "Devimon"
    flag_set_45            0x4CC
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                0x25, 1, 0    ;= "Login Mountain, map 2041"
L190C:
    if_var_21              L1A18, 0, 0xF
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    give_item_121          0x122, 0x64    ;= "Devimon"
    flag_set_45            0x4CC
    flag_set_45            0x4C1
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                0x25, 4, 0    ;= "Login Mountain, map 2041"
L1A18:
    if_var_21              L1B24, 0, 0x10
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    give_item_121          0x122, 0x64    ;= "Devimon"
    flag_set_45            0x4CC
    flag_set_45            0x4C1
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                0x25, 0x2BE, 0    ;= "Login Mountain, map 2041"
L1B24:
    if_var_21              L1C38, 0, 0x11
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    give_item_121          0x122, 0x64    ;= "Devimon"
    flag_set_45            0x4CC
    flag_set_45            0x4CC
    flag_set_45            0x4C1
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                9, 0, 0    ;= "Entrance Room, map 1006"
L1C38:
    if_var_21              L1D4C, 0, 0x12
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    give_item_121          0x122, 0x64    ;= "Devimon"
    flag_set_45            0x4CC
    flag_set_45            0x4C1
    flag_set_45            0x4C2
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                9, 0, 0    ;= "Entrance Room, map 1006"
L1D4C:
    if_var_21              L1E64, 0, 0x13
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                9, 0, 0    ;= "Entrance Room, map 1006"
L1E64:
    if_var_21              L1F84, 0, 0x14
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                0x26, 0, 0    ;= "Login Mountain, map 2042"
L1F84:
    if_var_21              L20B4, 0, 0x15
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                9, 0, 0    ;= "Entrance Room, map 1006"
L20B4:
    if_var_21              L21EC, 0, 0x16
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                0xA, 1, 0    ;= "Private Room, map 1007"
L21EC:
    if_var_21              L2324, 0, 0x17
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                0xA, 2, 0    ;= "Private Room, map 1007"
L2324:
    if_var_21              L245C, 0, 0x18
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                0xA, 0, 0    ;= "Private Room, map 1007"
L245C:
    if_var_21              L25B4, 0, 0x19
    flag_set_45            0x5E1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    flag_set_45            0x5EC    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    flag_set_45            0x5F6    ;= "quest 1 finished: Gomamon's Test of Strength."
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
    flag_set_45            0x4CA
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                0xA, 1, 0    ;= "Private Room, map 1007"
L25B4:
    if_var_21              L26A4, 0, 0x1A
    flag_set_45            0x4B0
    flag_set_45            0x4B1
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
    flag_set_45            0x4BB
    flag_set_45            0x4BC
    flag_set_45            0x4BD
    flag_set_45            0x4BE
    flag_set_45            0x4BF
    flag_set_45            0x4C0
    world_unlock_117       1
    area_unlock_118        1
    map_unload_51          0
    warp_70                0xD, 0, 0    ;= "Digibase Port, map 1013"
L26A4:
    if_var_21              L3164, 1, 2
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    farm_create_154        0
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, 1    ;= "ToyAgumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 1    ;= "Dorumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, 1    ;= "Falcomon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    flag_set_45            0x450    ;= "story part 3"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F    ;= "got: Digivice"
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
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
    flag_set_45            0x4C9
    flag_set_45            0x4CA
    flag_set_45            0x5E1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    flag_set_45            0x5EC    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    flag_set_45            0x5F6    ;= "quest 1 finished: Gomamon's Test of Strength."
    world_unlock_117       1
    area_unlock_118        1
    area_unlock_118        2
    flag_set_45            0x18
    if_var_21              L294C, 0, 1
    flag_clear_46          0x18
    map_unload_51          0
    warp_70                0x2C, 0, 0    ;= "Chip Forest, map 2063"
L294C:
    if_var_21              L2974, 0, 2
    map_unload_51          0
    warp_70                0x2C, 0, 0    ;= "Chip Forest, map 2063"
L2974:
    if_var_21              L29A4, 0, 3
    flag_set_45            0x4D2
    map_unload_51          0
    warp_70                0x48, 0x322, 0    ;= "Pallet Amazon, map 2181"
L29A4:
    if_var_21              L29E4, 0, 4
    flag_set_45            0x4D2
    flag_set_45            0x4D3
    flag_set_45            0x4D4
    map_unload_51          0
    warp_70                0x48, 1, 0    ;= "Pallet Amazon, map 2181"
L29E4:
    if_var_21              L2A34, 0, 5
    flag_set_45            0x4D2
    flag_set_45            0x4D3
    flag_set_45            0x4D4
    flag_set_45            0x4D5
    flag_set_45            0x4D6
    map_unload_51          0
    warp_70                0x4E, 0, 0    ;= "Pallet Amazon, map 2187"
L2A34:
    if_var_21              L2A94, 0, 6
    flag_set_45            0x4D2
    flag_set_45            0x4D3
    flag_set_45            0x4D4
    flag_set_45            0x4D5
    flag_set_45            0x4D6
    flag_set_45            0x4D7
    flag_set_45            0x4D8
    map_unload_51          0
    warp_70                0x19, 1, 0    ;= "Tamer Town, map 1201"
L2A94:
    if_var_21              L2AFC, 0, 7
    flag_set_45            0x4D2
    flag_set_45            0x4D3
    flag_set_45            0x4D4
    flag_set_45            0x4D5
    flag_set_45            0x4D6
    flag_set_45            0x4D7
    flag_set_45            0x4D8
    flag_set_45            0x4D9
    map_unload_51          0
    warp_70                0x1A, 2, 0    ;= "Tamer Town, map 1202"
L2AFC:
    if_var_21              L2B74, 0, 8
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
    map_unload_51          0
    warp_70                0x50, 2, 0    ;= "Register Jungle, map 2201"
L2B74:
    if_var_21              L2BF4, 0, 9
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
    map_unload_51          0
    warp_70                0x54, 2, 0    ;= "Register Jungle, map 2205"
L2BF4:
    if_var_21              L2C84, 0, 0xA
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
    map_unload_51          0
    warp_70                0x59, 0, 0    ;= "Limit Valley, map 2223"
L2C84:
    if_var_21              L2D24, 0, 0xB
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
    map_unload_51          0
    warp_70                0x5A, 1, 0    ;= "Limit Valley, map 2224"
L2D24:
    if_var_21              L2DD4, 0, 0xC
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
    map_unload_51          0
    warp_70                0x61, 2, 0    ;= "Palace Laboratory, map 2244"
L2DD4:
    if_var_21              L2E94, 0, 0xD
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
    map_unload_51          0
    warp_70                0x64, 0, 0    ;= "Palace Laboratory, map 2247"
L2E94:
    if_var_21              L2F64, 0, 0xE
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
    map_unload_51          0
    warp_70                0x65, 0, 0    ;= "Union Room, map 2248"
L2F64:
    if_var_21              L304C, 0, 0xF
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
    map_unload_51          0
    warp_70                9, 0, 0    ;= "Entrance Room, map 1006"
L304C:
    if_var_21              L3164, 0, 0x10
    flag_set_45            0x600    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    flag_set_45            0x663    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    flag_set_45            0x66D    ;= "quest 14 finished: Rival or friend?"
    flag_set_45            0x679    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    flag_set_45            0x684    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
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
    map_unload_51          0
    warp_70                0xA, 1, 0    ;= "Private Room, map 1007"
L3164:
    if_var_21              L65D4, 1, 3
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    farm_create_154        0
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, 1    ;= "ToyAgumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 1    ;= "Dorumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, 1    ;= "Falcomon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    flag_set_45            0x451    ;= "story part 4"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F    ;= "got: Digivice"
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
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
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
    flag_set_45            0x5E1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    flag_set_45            0x5EC    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    flag_set_45            0x5F6    ;= "quest 1 finished: Gomamon's Test of Strength."
    flag_set_45            0x600    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    flag_set_45            0x663    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    flag_set_45            0x66D    ;= "quest 14 finished: Rival or friend?"
    flag_set_45            0x679    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    flag_set_45            0x684    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    flag_set_45            0x18
    world_unlock_117       1
    world_unlock_117       2
    area_unlock_118        1
    area_unlock_118        2
    area_unlock_118        0xC
    if_var_21              L350C, 0, 1
    map_unload_51          0
    warp_70                0x85, 0, 0    ;= "East Leader Room, map 2355"
L350C:
    if_var_21              L3544, 0, 2
    flag_set_45            0x4F2
    flag_set_45            0x4F3
    map_unload_51          0
    warp_70                0x85, 0x70, 0    ;= "East Leader Room, map 2355"
L3544:
    if_var_21              L3594, 0, 3
    flag_set_45            0x4F2
    flag_set_45            0x4F3
    flag_set_45            0x4F4
    flag_set_45            0x4F5
    flag_set_45            0x4F6
    map_unload_51          0
    warp_70                0x85, 0x6A, 0    ;= "East Leader Room, map 2355"
L3594:
    if_var_21              L35EC, 0, 4
    flag_set_45            0x4F2
    flag_set_45            0x4F3
    flag_set_45            0x4F4
    flag_set_45            0x4F5
    flag_set_45            0x4F6
    flag_set_45            0x4F7
    map_unload_51          0
    warp_70                0x85, 0x74, 0    ;= "East Leader Room, map 2355"
L35EC:
    if_var_21              L3654, 0, 5
    flag_set_45            0x4F2
    flag_set_45            0x4F3
    flag_set_45            0x4F4
    flag_set_45            0x4F5
    flag_set_45            0x4F6
    flag_set_45            0x4F7
    flag_set_45            0x4F8
    flag_set_45            0x4F9
    map_unload_51          0
    warp_70                0x87, 1, 0    ;= "East City, map 2357"
L3654:
    if_var_21              L36CC, 0, 6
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
    map_unload_51          0
    warp_70                0x96, 0, 0    ;= "South City, map 2373"
L36CC:
    if_var_21              L3754, 0, 7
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
    map_unload_51          0
    warp_70                0x97, 0, 0    ;= "South City, map 2374"
L3754:
    if_var_21              L37DC, 0, 8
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
    map_unload_51          0
    warp_70                0x9A, 0, 0    ;= "South City, map 2377"
L37DC:
    if_var_21              L38A4, 0, 9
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
    map_unload_51          0
    warp_70                0x9A, 0, 0    ;= "South City, map 2377"
L38A4:
    if_var_21              L397C, 0, 0xA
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
    map_unload_51          0
    warp_70                0x9A, 0, 0    ;= "South City, map 2377"
L397C:
    if_var_21              L3A54, 0, 0xB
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
    map_unload_51          0
    warp_70                0x92, 5, 0    ;= "Thriller Ruins, map 2369"
L3A54:
    if_var_21              L3B3C, 0, 0xC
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
    map_unload_51          0
    warp_70                0x98, 0, 0    ;= "South Leader Room, map 2375"
L3B3C:
    if_var_21              L3C34, 0, 0xD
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
    map_unload_51          0
    warp_70                0x98, 0x65, 0    ;= "South Leader Room, map 2375"
L3C34:
    if_var_21              L3D3C, 0, 0xE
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
    map_unload_51          0
    warp_70                0xA8, 1, 0    ;= "West City, map 2393"
L3D3C:
    if_var_21              L3E4C, 0, 0xF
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
    map_unload_51          0
    warp_70                0xA9, 2, 0    ;= "West City, map 2394"
L3E4C:
    if_var_21              L3F6C, 0, 0x10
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
    map_unload_51          0
    warp_70                0xAC, 0, 0    ;= "West City, map 2397"
L3F6C:
    if_var_21              L409C, 0, 0x11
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
    map_unload_51          0
    warp_70                0xAC, 0, 0    ;= "West City, map 2397"
L409C:
    if_var_21              L41CC, 0, 0x12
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
    map_unload_51          0
    warp_70                0xA6, 3, 0    ;= "Access Glacier, map 2391"
L41CC:
    if_var_21              L430C, 0, 0x13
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
    map_unload_51          0
    warp_70                0xAA, 0, 0    ;= "West Leader Room, map 2395"
L430C:
    if_var_21              L445C, 0, 0x14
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
    map_unload_51          0
    warp_70                0xAA, 0x73, 0    ;= "West Leader Room, map 2395"
L445C:
    if_var_21              L45BC, 0, 0x15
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
    map_unload_51          0
    warp_70                0xBD, 0, 0    ;= "North Leader Room, map 2415"
L45BC:
    if_var_21              L472C, 0, 0x16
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
    map_unload_51          0
    warp_70                0xBD, 0x65, 0    ;= "North Leader Room, map 2415"
L472C:
    if_var_21              L48AC, 0, 0x17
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
    map_unload_51          0
    warp_70                0xBD, 0x73, 0    ;= "North Leader Room, map 2415"
L48AC:
    if_var_21              L4A3C, 0, 0x18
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
    map_unload_51          0
    warp_70                0xBD, 0x75, 0    ;= "North Leader Room, map 2415"
L4A3C:
    if_var_21              L4BCC, 0, 0x19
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
    map_unload_51          0
    warp_70                0xBA, 0, 0    ;= "Proxy Island, map 2412"
L4BCC:
    if_var_21              L4D6C, 0, 0x1A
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
    map_unload_51          0
    warp_70                0xBD, 0x75, 0    ;= "North Leader Room, map 2415"
L4D6C:
    if_var_21              L4F14, 0, 0x1B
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
    map_unload_51          0
    warp_70                9, 0, 0    ;= "Entrance Room, map 1006"
L4F14:
    if_var_21              L50C4, 0, 0x1C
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    map_unload_51          0
    warp_70                0xA, 0, 0    ;= "Private Room, map 1007"
L50C4:
    if_var_21              L5284, 0, 0x1D
    area_unlock_118        0x16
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    map_unload_51          0
    warp_70                0xC6, 3, 0    ;= "Colosseum Lobby, map 2427"
L5284:
    if_var_21              L5454, 0, 0x1E
    area_unlock_118        0x16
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    map_unload_51          0
    warp_70                0xC6, 0x7A, 0    ;= "Colosseum Lobby, map 2427"
L5454:
    if_var_21              L5624, 0, 0x1F
    area_unlock_118        0x16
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    map_unload_51          0
    warp_70                0xC8, 1, 0    ;= "Battle Stage, map 2429"
L5624:
    if_var_21              L57F4, 0, 0x1F
    area_unlock_118        0x16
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    map_unload_51          0
    warp_70                0xC8, 1, 0    ;= "Battle Stage, map 2429"
L57F4:
    if_var_21              L59CC, 0, 0x20
    area_unlock_118        0x16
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461    ;= "Tamer Rank 1"
    map_unload_51          0
    warp_70                0xC8, 1, 0    ;= "Battle Stage, map 2429"
L59CC:
    if_var_21              L5BAC, 0, 0x21
    area_unlock_118        0x16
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461    ;= "Tamer Rank 1"
    flag_set_45            0x462    ;= "Tamer Rank 2"
    map_unload_51          0
    warp_70                0xC8, 1, 0    ;= "Battle Stage, map 2429"
L5BAC:
    if_var_21              L5D94, 0, 0x22
    area_unlock_118        0x16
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461    ;= "Tamer Rank 1"
    flag_set_45            0x462    ;= "Tamer Rank 2"
    flag_set_45            0x463    ;= "Tamer Rank 3"
    map_unload_51          0
    warp_70                0xC8, 1, 0    ;= "Battle Stage, map 2429"
L5D94:
    if_var_21              L5FA4, 0, 0x23
    area_unlock_118        0x16
    flag_clear_46          0x451    ;= "story part 4"
    flag_set_45            0x453    ;= "story finished"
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461    ;= "Tamer Rank 1"
    flag_set_45            0x462    ;= "Tamer Rank 2"
    flag_set_45            0x463    ;= "Tamer Rank 3"
    flag_set_45            0x464    ;= "Tamer Rank 4"
    flag_set_45            0x525
    flag_set_45            0x546
    map_unload_51          0
    warp_70                0xC8, 1, 0    ;= "Battle Stage, map 2429"
L5FA4:
    if_var_21              L619C, 0, 0x24
    area_unlock_118        0x16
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461    ;= "Tamer Rank 1"
    flag_set_45            0x462    ;= "Tamer Rank 2"
    flag_set_45            0x463    ;= "Tamer Rank 3"
    flag_set_45            0x464    ;= "Tamer Rank 4"
    flag_set_45            0x524
    map_unload_51          0
    warp_70                0xC8, 1, 0    ;= "Battle Stage, map 2429"
L619C:
    if_var_21              L63A4, 0, 0x25
    area_unlock_118        0x16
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461    ;= "Tamer Rank 1"
    flag_set_45            0x462    ;= "Tamer Rank 2"
    flag_set_45            0x463    ;= "Tamer Rank 3"
    flag_set_45            0x464    ;= "Tamer Rank 4"
    flag_set_45            0x524
    flag_set_45            0x525
    flag_set_45            0x526
    map_unload_51          0
    warp_70                9, 0x6E, 0    ;= "Entrance Room, map 1006"
L63A4:
    if_var_21              L65D4, 0, 0x26
    area_unlock_118        0x16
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461    ;= "Tamer Rank 1"
    flag_set_45            0x462    ;= "Tamer Rank 2"
    flag_set_45            0x463    ;= "Tamer Rank 3"
    flag_set_45            0x464    ;= "Tamer Rank 4"
    flag_set_45            0x524
    flag_set_45            0x525
    flag_set_45            0x526
    flag_set_45            0x529
    flag_set_45            0x6E7    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    flag_set_45            0x6F1    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    flag_set_45            0x6FB    ;= "quest 28 finished: The adorable pairs big fight?!"
    flag_set_45            0x707    ;= "quest 29 finished: What's the important matter? The three's letter."
    map_unload_51          0
    warp_70                0xA, 1, 0    ;= "Private Room, map 1007"
L65D4:
    if_var_21              L6D14, 1, 4
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    farm_create_154        0
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, 1    ;= "ToyAgumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 1    ;= "Dorumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, 1    ;= "Falcomon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    flag_set_45            0x452    ;= "story part 5"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F    ;= "got: Digivice"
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
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461    ;= "Tamer Rank 1"
    flag_set_45            0x462    ;= "Tamer Rank 2"
    flag_set_45            0x463    ;= "Tamer Rank 3"
    flag_set_45            0x464    ;= "Tamer Rank 4"
    flag_set_45            0x524
    flag_set_45            0x525
    flag_set_45            0x526
    flag_set_45            0x529
    flag_set_45            0x52A
    flag_set_45            0x5E1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    flag_set_45            0x5EC    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    flag_set_45            0x5F6    ;= "quest 1 finished: Gomamon's Test of Strength."
    flag_set_45            0x600    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    flag_set_45            0x663    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    flag_set_45            0x66D    ;= "quest 14 finished: Rival or friend?"
    flag_set_45            0x679    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    flag_set_45            0x684    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    flag_set_45            0x6E7    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    flag_set_45            0x6F1    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    flag_set_45            0x6FB    ;= "quest 28 finished: The adorable pairs big fight?!"
    flag_set_45            0x707    ;= "quest 29 finished: What's the important matter? The three's letter."
    flag_set_45            0x18
    world_unlock_117       1
    world_unlock_117       2
    area_unlock_118        1
    area_unlock_118        2
    area_unlock_118        0xC
    area_unlock_118        0x16
    area_unlock_118        0x17
    if_var_21              L6B94, 0, 1
    map_unload_51          0
    warp_70                0xE3, 0, 0    ;= "Risk Factory, map 2521"
L6B94:
    if_var_21              L6BCC, 0, 2
    flag_set_45            0x532
    flag_set_45            0x533
    map_unload_51          0
    warp_70                0xE6, 1, 0    ;= "Risk Factory, map 2524"
L6BCC:
    if_var_21              L6C14, 0, 3
    flag_set_45            0x532
    flag_set_45            0x533
    flag_set_45            0x534
    flag_set_45            0x535
    map_unload_51          0
    warp_70                0xE6, 0x65, 0    ;= "Risk Factory, map 2524"
L6C14:
    if_var_21              L6C90, 0, 4
    field_screen_153       3, 0
    flag_set_45            0x532
    flag_set_45            0x533
    flag_set_45            0x534
    flag_set_45            0x535
    flag_set_45            0x536
    flag_set_45            0x537
    flag_set_45            0x538
    flag_set_45            0x91F
    flag_set_45            0x920
    map_unload_51          0
    warp_70                6, 0, 0    ;= "Entrance Room, map 1000"
L6C90:
    if_var_21              L6D14, 0, 5
    field_screen_153       3, 0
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
    map_unload_51          0
    warp_70                0x11, 0, 0    ;= "map 1043"
L6D14:
    if_var_21              L7624, 1, 5
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    farm_create_154        0
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, 1    ;= "ToyAgumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 1    ;= "Dorumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, 1    ;= "Falcomon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    flag_set_45            0x453    ;= "story finished"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F    ;= "got: Digivice"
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
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461    ;= "Tamer Rank 1"
    flag_set_45            0x462    ;= "Tamer Rank 2"
    flag_set_45            0x463    ;= "Tamer Rank 3"
    flag_set_45            0x464    ;= "Tamer Rank 4"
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
    flag_set_45            0x5E1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    flag_set_45            0x5EC    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    flag_set_45            0x5F6    ;= "quest 1 finished: Gomamon's Test of Strength."
    flag_set_45            0x600    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    flag_set_45            0x663    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    flag_set_45            0x66D    ;= "quest 14 finished: Rival or friend?"
    flag_set_45            0x679    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    flag_set_45            0x684    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    flag_set_45            0x6E7    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    flag_set_45            0x6F1    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    flag_set_45            0x6FB    ;= "quest 28 finished: The adorable pairs big fight?!"
    flag_set_45            0x707    ;= "quest 29 finished: What's the important matter? The three's letter."
    flag_set_45            0x18
    world_unlock_117       1
    world_unlock_117       2
    area_unlock_118        1
    area_unlock_118        2
    area_unlock_118        0xC
    area_unlock_118        0x16
    area_unlock_118        0x17
    if_var_21              L732C, 0, 1
    map_unload_51          0
    warp_70                0xC, 0, 0    ;= "Digibase Port, map 1012"
L732C:
    if_var_21              L735C, 0, 2
    flag_set_45            0x541
    map_unload_51          0
    warp_70                7, 0, 0    ;= "Private Room, map 1001"
L735C:
    if_var_21              L7394, 0, 3
    flag_set_45            0x541
    flag_set_45            0x542
    map_unload_51          0
    warp_70                6, 0, 0    ;= "Entrance Room, map 1000"
L7394:
    if_var_21              L73D4, 0, 4
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543    ;= "got: Peacemaker"
    map_unload_51          0
    warp_70                7, 0, 0    ;= "Private Room, map 1001"
L73D4:
    if_var_21              L741C, 0, 5
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543    ;= "got: Peacemaker"
    flag_set_45            0x544
    map_unload_51          0
    warp_70                0xEA, 0x64, 0    ;= "Risk Factory, map 2528"
L741C:
    if_var_21              L746C, 0, 6
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543    ;= "got: Peacemaker"
    flag_set_45            0x544
    flag_set_45            0x545
    map_unload_51          0
    warp_70                0xEA, 0x64, 0    ;= "Risk Factory, map 2528"
L746C:
    if_var_21              L74C4, 0, 7
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543    ;= "got: Peacemaker"
    flag_set_45            0x544
    flag_set_45            0x545
    flag_set_45            0x546
    map_unload_51          0
    warp_70                0xEA, 0x64, 0    ;= "Risk Factory, map 2528"
L74C4:
    if_var_21              L7524, 0, 8
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543    ;= "got: Peacemaker"
    flag_set_45            0x544
    flag_set_45            0x545
    flag_set_45            0x546
    flag_set_45            0x472
    map_unload_51          0
    warp_70                0xEA, 0x64, 0    ;= "Risk Factory, map 2528"
L7524:
    if_var_21              L75BC, 0, 9
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543    ;= "got: Peacemaker"
    flag_set_45            0x544
    flag_set_45            0x545
    flag_set_45            0x546
    flag_set_45            0x472
    flag_set_45            0x7B4    ;= "quest 47 accepted: Battles, battles and more battles!"
    flag_set_45            0x7B5    ;= "quest 47 started: Battles, battles and more battles!"
    flag_set_45            0x7B6    ;= "quest 47 step 2 done: Battles, battles and more battles!"
    flag_set_45            0x7B7    ;= "quest 47 step 3 done: Battles, battles and more battles!"
    flag_set_45            0x7B8    ;= "quest 47 step 4 done: Battles, battles and more battles!"
    flag_set_45            0x7B9    ;= "quest 47 step 5 done: Battles, battles and more battles!"
    flag_set_45            0x7BA    ;= "quest 47 finished: Battles, battles and more battles!"
    map_unload_51          0
    warp_70                0xEA, 0x64, 0    ;= "Risk Factory, map 2528"
L75BC:
    if_var_21              L7624, 0, 0xA
    flag_set_45            0x541
    flag_set_45            0x542
    flag_set_45            0x543    ;= "got: Peacemaker"
    flag_set_45            0x544
    flag_set_45            0x545
    flag_set_45            0x546
    flag_set_45            0x472
    flag_set_45            0x7B4    ;= "quest 47 accepted: Battles, battles and more battles!"
    map_unload_51          0
    warp_70                0xEA, 0x64, 0    ;= "Risk Factory, map 2528"
L7624:
    control_on_57
    set_handler_55         0
    ret_7
L7634:
    set_handler_55         L7640
    exit_0
L7640:
    layers_show_88         3, 0x1F
    field_screen_153       0, 0
    scan_rate_set_142      0x4D, 0x64    ;= "Agumon"
    give_digimon_143       0x4D, 0x3C    ;= "Agumon"
    party_add_145
    digimon_set_level_157  0x64
    flag_set_45            0x44E    ;= "story part 1"
    flag_set_45            0xC0    ;= "other wild battle music (0x23)"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    map_unload_51          0
    warp_70                0x16, 0, 0    ;= "Heritage Cape, map 1102"
    control_on_57
    set_handler_55         0
    ret_7
L76EC:
    set_handler_55         L76F8
    exit_0
L76F8:
    layers_show_88         3, 0x1F
    field_screen_153       0, 0
    farm_create_154        0
    scan_rate_set_142      0x4D, 0x64    ;= "Agumon"
    give_digimon_143       0x4D, 0x3C    ;= "Agumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, 1    ;= "ToyAgumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 1    ;= "Dorumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, 1    ;= "Falcomon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    flag_set_45            0x44F    ;= "story part 2"
    flag_set_45            0xC0    ;= "other wild battle music (0x23)"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F    ;= "got: Digivice"
    flag_set_45            0x490
    flag_set_45            0x491
    flag_set_45            0x492
    flag_set_45            0x493
    flag_set_45            0x494
    flag_set_45            0x4CB
    flag_set_45            0x495
    flag_set_45            0x496
    give_item_121          0x35F, 1    ;= "Digivice"
    map_unload_51          0
    warp_70                0x17, 0, 0    ;= "Digibase Front, map 1103"
    control_on_57
    set_handler_55         0
    ret_7
L7890:
    set_handler_55         L789C
    exit_0
L789C:
    layers_show_88         3, 0x1F
    field_screen_153       0, 0
    farm_create_154        0
    scan_rate_set_142      0x4D, 0x64    ;= "Agumon"
    give_digimon_143       0x4D, 0x3C    ;= "Agumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, 1    ;= "ToyAgumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 1    ;= "Dorumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, 1    ;= "Falcomon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    flag_set_45            0x450    ;= "story part 3"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F    ;= "got: Digivice"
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
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
    flag_set_45            0x4C9
    flag_set_45            0x4CA
    flag_set_45            0x5E1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    flag_set_45            0x5EC    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    flag_set_45            0x5F6    ;= "quest 1 finished: Gomamon's Test of Strength."
    give_item_121          0xE2, 1    ;= "Scales"
    give_item_121          0, 2    ;= "Bandage"
    give_item_121          1, 2    ;= "Bandage α"
    give_item_121          5, 3    ;= "Ether"
    give_bits_122          0x1A2C
    give_tamer_points_123  0x1194
    give_item_121          0x35F, 1    ;= "Digivice"
    give_item_121          0x360, 1    ;= "Crash Site Address"
    give_item_121          0x37C, 1    ;= "Login Mountain Key"
    flag_set_45            0x7D6    ;= "got: Login Mountain Key"
    flag_set_45            0x9BC    ;= "opened with: Login Mountain Key"
    give_item_121          0x361, 1    ;= "Black Box"
    give_item_121          0x3A2, 1    ;= "Chip Forest Address"
    give_item_121          0x3A3, 1    ;= "Label Forest Address"
    give_item_121          0x396, 1    ;= "Login Mountain Card"
    flag_set_45            0x9D8    ;= "opened with: Login Mountain Card"
    give_item_121          0x225, 1    ;= "Leomon"
    give_item_121          0x22A, 1    ;= "ExVeemon"
    give_item_121          0x121, 0x64    ;= "Greymon"
    give_item_121          0x122, 0x14    ;= "Devimon"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    world_unlock_117       1
    area_unlock_118        1
    area_unlock_118        2
    area_unlock_118        3
    flag_set_45            0x91A
    map_unload_51          0
    warp_70                0x2C, 0, 0    ;= "Chip Forest, map 2063"
    control_on_57
    set_handler_55         0
    ret_7
L7C54:
    set_handler_55         L7C60
    exit_0
L7C60:
    layers_show_88         3, 0x1F
    field_screen_153       0, 0
    farm_create_154        0
    scan_rate_set_142      0x4D, 0x64    ;= "Agumon"
    give_digimon_143       0x4D, 0x3C    ;= "Agumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, 1    ;= "ToyAgumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 1    ;= "Dorumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, 1    ;= "Falcomon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    flag_set_45            0x451    ;= "story part 4"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F    ;= "got: Digivice"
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
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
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
    flag_set_45            0x5E1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    flag_set_45            0x5EC    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    flag_set_45            0x5F6    ;= "quest 1 finished: Gomamon's Test of Strength."
    flag_set_45            0x600    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    flag_set_45            0x663    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    flag_set_45            0x66D    ;= "quest 14 finished: Rival or friend?"
    flag_set_45            0x679    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    flag_set_45            0x684    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    give_item_121          0xE2, 1    ;= "Scales"
    give_item_121          0, 2    ;= "Bandage"
    give_item_121          1, 2    ;= "Bandage α"
    give_item_121          5, 3    ;= "Ether"
    give_item_121          0, 2    ;= "Bandage"
    give_item_121          2, 2    ;= "Medicine"
    give_item_121          6, 2    ;= "Ether α"
    give_item_121          0xA, 2    ;= "Full Restore"
    give_item_121          0x15, 1    ;= "EXP500"
    give_item_121          0x18, 1    ;= "Novice Dagger"
    give_item_121          0x19, 1    ;= "Veteran Dagger"
    give_item_121          0x9D, 1    ;= "Veteran Guard"
    give_item_121          0x226, 1    ;= "Gatomon"
    give_bits_122          0x81B0
    give_tamer_points_123  0x3200
    give_item_121          0x35F, 1    ;= "Digivice"
    give_item_121          0x360, 1    ;= "Crash Site Address"
    give_item_121          0x37C, 1    ;= "Login Mountain Key"
    flag_set_45            0x7D6    ;= "got: Login Mountain Key"
    flag_set_45            0x9BC    ;= "opened with: Login Mountain Key"
    give_item_121          0x37F, 1    ;= "Palette Amazon Key"
    flag_set_45            0x7E8    ;= "got: Palette Amazon Key"
    flag_set_45            0x9C1    ;= "opened with: Palette Amazon Key"
    give_item_121          0x361, 1    ;= "Black Box"
    give_item_121          0x3A2, 1    ;= "Chip Forest Address"
    give_item_121          0x3A3, 1    ;= "Label Forest Address"
    give_item_121          0x396, 1    ;= "Login Mountain Card"
    flag_set_45            0x9D8    ;= "opened with: Login Mountain Card"
    give_item_121          0x225, 1    ;= "Leomon"
    give_item_121          0x22A, 1    ;= "ExVeemon"
    give_item_121          0x397, 1    ;= "Register Jungle Card"
    flag_set_45            0x7EF    ;= "got: Register Jungle Card"
    flag_set_45            0x9D9    ;= "opened with: Register Jungle Card"
    give_item_121          0x380, 1    ;= "Tamer Town Key"
    flag_set_45            0x9BB
    give_item_121          0x3A4, 1    ;= "Task Canyon North Address"
    give_item_121          0x398, 1    ;= "Limit Valley Card"
    flag_set_45            0x7F2    ;= "got: Limit Valley Card"
    flag_set_45            0x9DA    ;= "opened with: Limit Valley Card"
    give_item_121          0x382, 1    ;= "Limit Valley Key"
    flag_set_45            0x7F4    ;= "got: Limit Valley Key"
    flag_set_45            0x9C3    ;= "opened with: Limit Valley Key"
    give_item_121          0x121, 0x64    ;= "Greymon"
    give_item_121          0x122, 0x14    ;= "Devimon"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    world_unlock_117       1
    world_unlock_117       2
    area_unlock_118        1
    area_unlock_118        2
    area_unlock_118        3
    area_unlock_118        6
    area_unlock_118        7
    area_unlock_118        9
    area_unlock_118        0xC
    flag_set_45            0x91A
    map_unload_51          0
    warp_70                0x85, 0, 0    ;= "East Leader Room, map 2355"
    control_on_57
    set_handler_55         0
    ret_7
L8234:
    set_handler_55         L8240
    exit_0
L8240:
    layers_show_88         3, 0x1F
    field_screen_153       0, 0
    farm_create_154        0
    scan_rate_set_142      0x4D, 0x64    ;= "Agumon"
    give_digimon_143       0x4D, 0x3C    ;= "Agumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, 1    ;= "ToyAgumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 1    ;= "Dorumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, 1    ;= "Falcomon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    flag_set_45            0x452    ;= "story part 5"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F    ;= "got: Digivice"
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
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461    ;= "Tamer Rank 1"
    flag_set_45            0x462    ;= "Tamer Rank 2"
    flag_set_45            0x463    ;= "Tamer Rank 3"
    flag_set_45            0x464    ;= "Tamer Rank 4"
    flag_set_45            0x524
    flag_set_45            0x525
    flag_set_45            0x526
    flag_set_45            0x529
    flag_set_45            0x52A
    flag_set_45            0x5E1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    flag_set_45            0x5EC    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    flag_set_45            0x5F6    ;= "quest 1 finished: Gomamon's Test of Strength."
    flag_set_45            0x600    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    flag_set_45            0x663    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    flag_set_45            0x66D    ;= "quest 14 finished: Rival or friend?"
    flag_set_45            0x679    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    flag_set_45            0x684    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    flag_set_45            0x6E7    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    flag_set_45            0x6F1    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    flag_set_45            0x6FB    ;= "quest 28 finished: The adorable pairs big fight?!"
    flag_set_45            0x707    ;= "quest 29 finished: What's the important matter? The three's letter."
    give_item_121          0xE2, 1    ;= "Scales"
    give_item_121          0, 2    ;= "Bandage"
    give_item_121          1, 2    ;= "Bandage α"
    give_item_121          5, 3    ;= "Ether"
    give_item_121          0, 2    ;= "Bandage"
    give_item_121          2, 2    ;= "Medicine"
    give_item_121          6, 2    ;= "Ether α"
    give_item_121          0xA, 2    ;= "Full Restore"
    give_item_121          0x15, 1    ;= "EXP500"
    give_item_121          0x18, 1    ;= "Novice Dagger"
    give_item_121          0x19, 1    ;= "Veteran Dagger"
    give_item_121          0x9D, 1    ;= "Veteran Guard"
    give_item_121          0x226, 1    ;= "Gatomon"
    give_item_121          3, 3    ;= "Medicine α"
    give_item_121          8, 3    ;= "MP-Boost α"
    give_item_121          0xA, 2    ;= "Full Restore"
    give_item_121          0x11, 2    ;= "Revive"
    give_item_121          0xE6, 1    ;= "Tarot Cards"
    give_item_121          0x107, 1    ;= "Highjump"
    give_item_121          0x269, 1    ;= "ExTyranomon"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    give_bits_122          0x16C10
    give_tamer_points_123  0x52D0
    give_item_121          0x35F, 1    ;= "Digivice"
    give_item_121          0x360, 1    ;= "Crash Site Address"
    give_item_121          0x37C, 1    ;= "Login Mountain Key"
    flag_set_45            0x7D6    ;= "got: Login Mountain Key"
    flag_set_45            0x9BC    ;= "opened with: Login Mountain Key"
    give_item_121          0x37F, 1    ;= "Palette Amazon Key"
    flag_set_45            0x7E8    ;= "got: Palette Amazon Key"
    flag_set_45            0x9C1    ;= "opened with: Palette Amazon Key"
    give_item_121          0x361, 1    ;= "Black Box"
    give_item_121          0x3A2, 1    ;= "Chip Forest Address"
    give_item_121          0x3A3, 1    ;= "Label Forest Address"
    give_item_121          0x396, 1    ;= "Login Mountain Card"
    flag_set_45            0x9D8    ;= "opened with: Login Mountain Card"
    give_item_121          0x225, 1    ;= "Leomon"
    give_item_121          0x22A, 1    ;= "ExVeemon"
    give_item_121          0x397, 1    ;= "Register Jungle Card"
    flag_set_45            0x7EF    ;= "got: Register Jungle Card"
    flag_set_45            0x9D9    ;= "opened with: Register Jungle Card"
    give_item_121          0x380, 1    ;= "Tamer Town Key"
    flag_set_45            0x9BB
    give_item_121          0x3A4, 1    ;= "Task Canyon North Address"
    give_item_121          0x398, 1    ;= "Limit Valley Card"
    flag_set_45            0x7F2    ;= "got: Limit Valley Card"
    flag_set_45            0x9DA    ;= "opened with: Limit Valley Card"
    give_item_121          0x382, 1    ;= "Limit Valley Key"
    flag_set_45            0x7F4    ;= "got: Limit Valley Key"
    flag_set_45            0x9C3    ;= "opened with: Limit Valley Key"
    give_item_121          0x39A, 1    ;= "Thriller Ruins Card"
    flag_set_45            0x80C    ;= "got: Gate Disk"
    flag_set_45            0x9DC    ;= "opened with: Thriller Ruins Card"
    give_item_121          0x362, 1    ;= "Ebe-Soda"
    give_item_121          0x363, 1    ;= "Ginseng"
    give_item_121          0x39E, 1    ;= "East City Address"
    give_item_121          0x3A0, 1    ;= "West City Address"
    give_item_121          0x3A1, 1    ;= "North City Address"
    give_item_121          0x3A5, 1    ;= "Graphics Board Central Address"
    give_item_121          0x3A6, 1    ;= "Risk Factory Address"
    give_item_121          0x121, 0x64    ;= "Greymon"
    give_item_121          0x122, 0x14    ;= "Devimon"
    world_unlock_117       1
    world_unlock_117       2
    area_unlock_118        1
    area_unlock_118        2
    area_unlock_118        3
    area_unlock_118        6
    area_unlock_118        7
    area_unlock_118        9
    area_unlock_118        0xC
    area_unlock_118        0x16
    area_unlock_118        0x17
    flag_set_45            0x91A
    map_unload_51          0
    warp_70                0xE3, 0, 0    ;= "Risk Factory, map 2521"
    control_on_57
    set_handler_55         0
    ret_7
L8AF8:
    set_handler_55         L8B04
    exit_0
L8B04:
    layers_show_88         3, 0x1F
    farm_create_154        0
    scan_rate_set_142      0x4D, 0x64    ;= "Agumon"
    give_digimon_143       0x4D, 0x3C    ;= "Agumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, 1    ;= "ToyAgumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 1    ;= "Dorumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, 1    ;= "Falcomon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    flag_set_45            0x453    ;= "story finished"
    flag_set_45            0x488
    flag_set_45            0x489
    flag_set_45            0x48A
    flag_set_45            0x48B
    flag_set_45            0x48C
    flag_set_45            0x48D
    flag_set_45            0x48E
    flag_set_45            0x48F    ;= "got: Digivice"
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
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    flag_set_45            0x4B3
    flag_set_45            0x4B4
    flag_set_45            0x4B5
    flag_set_45            0x4B6
    flag_set_45            0x4B7
    flag_set_45            0x4B8
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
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
    flag_set_45            0x4C8    ;= "quest counter visited"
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
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    flag_set_45            0x522
    flag_set_45            0x523
    flag_set_45            0x459
    flag_set_45            0x461    ;= "Tamer Rank 1"
    flag_set_45            0x462    ;= "Tamer Rank 2"
    flag_set_45            0x463    ;= "Tamer Rank 3"
    flag_set_45            0x464    ;= "Tamer Rank 4"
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
    flag_set_45            0x5E1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    flag_set_45            0x5EC    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    flag_set_45            0x5F6    ;= "quest 1 finished: Gomamon's Test of Strength."
    flag_set_45            0x600    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    flag_set_45            0x663    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    flag_set_45            0x66D    ;= "quest 14 finished: Rival or friend?"
    flag_set_45            0x679    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    flag_set_45            0x684    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    flag_set_45            0x6E7    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    flag_set_45            0x6F1    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    flag_set_45            0x6FB    ;= "quest 28 finished: The adorable pairs big fight?!"
    flag_set_45            0x707    ;= "quest 29 finished: What's the important matter? The three's letter."
    give_item_121          0xE2, 1    ;= "Scales"
    give_item_121          0, 2    ;= "Bandage"
    give_item_121          1, 2    ;= "Bandage α"
    give_item_121          5, 3    ;= "Ether"
    give_item_121          0, 2    ;= "Bandage"
    give_item_121          2, 2    ;= "Medicine"
    give_item_121          6, 2    ;= "Ether α"
    give_item_121          0xA, 2    ;= "Full Restore"
    give_item_121          0x15, 1    ;= "EXP500"
    give_item_121          0x18, 1    ;= "Novice Dagger"
    give_item_121          0x19, 1    ;= "Veteran Dagger"
    give_item_121          0x9D, 1    ;= "Veteran Guard"
    give_item_121          0x226, 1    ;= "Gatomon"
    give_item_121          3, 3    ;= "Medicine α"
    give_item_121          8, 3    ;= "MP-Boost α"
    give_item_121          0xA, 2    ;= "Full Restore"
    give_item_121          0x11, 2    ;= "Revive"
    give_item_121          0xE6, 1    ;= "Tarot Cards"
    give_item_121          0x107, 1    ;= "Highjump"
    give_item_121          0x269, 1    ;= "ExTyranomon"
    give_bits_122          0x16C10
    give_tamer_points_123  0x52D0
    give_item_121          0x35F, 1    ;= "Digivice"
    give_item_121          0x360, 1    ;= "Crash Site Address"
    give_item_121          0x37C, 1    ;= "Login Mountain Key"
    flag_set_45            0x7D6    ;= "got: Login Mountain Key"
    flag_set_45            0x9BC    ;= "opened with: Login Mountain Key"
    give_item_121          0x37F, 1    ;= "Palette Amazon Key"
    flag_set_45            0x7E8    ;= "got: Palette Amazon Key"
    flag_set_45            0x9C1    ;= "opened with: Palette Amazon Key"
    give_item_121          0x361, 1    ;= "Black Box"
    give_item_121          0x3A2, 1    ;= "Chip Forest Address"
    give_item_121          0x3A3, 1    ;= "Label Forest Address"
    give_item_121          0x396, 1    ;= "Login Mountain Card"
    flag_set_45            0x9D8    ;= "opened with: Login Mountain Card"
    give_item_121          0x225, 1    ;= "Leomon"
    give_item_121          0x22A, 1    ;= "ExVeemon"
    give_item_121          0x397, 1    ;= "Register Jungle Card"
    flag_set_45            0x7EF    ;= "got: Register Jungle Card"
    flag_set_45            0x9D9    ;= "opened with: Register Jungle Card"
    give_item_121          0x380, 1    ;= "Tamer Town Key"
    flag_set_45            0x9BB
    give_item_121          0x3A4, 1    ;= "Task Canyon North Address"
    give_item_121          0x398, 1    ;= "Limit Valley Card"
    flag_set_45            0x7F2    ;= "got: Limit Valley Card"
    flag_set_45            0x9DA    ;= "opened with: Limit Valley Card"
    give_item_121          0x382, 1    ;= "Limit Valley Key"
    flag_set_45            0x7F4    ;= "got: Limit Valley Key"
    flag_set_45            0x9C3    ;= "opened with: Limit Valley Key"
    give_item_121          0x39A, 1    ;= "Thriller Ruins Card"
    flag_set_45            0x80C    ;= "got: Gate Disk"
    flag_set_45            0x9DC    ;= "opened with: Thriller Ruins Card"
    give_item_121          0x362, 1    ;= "Ebe-Soda"
    give_item_121          0x363, 1    ;= "Ginseng"
    give_item_121          0x39E, 1    ;= "East City Address"
    give_item_121          0x3A0, 1    ;= "West City Address"
    give_item_121          0x3A1, 1    ;= "North City Address"
    give_item_121          0x3A5, 1    ;= "Graphics Board Central Address"
    give_item_121          0x3A6, 1    ;= "Risk Factory Address"
    give_item_121          0x39C, 1    ;= "Risk Factory Card"
    flag_set_45            0x831    ;= "got: Risk Factory Card"
    flag_set_45            0x9DE    ;= "opened with: Risk Factory Card"
    give_item_121          0x364, 1    ;= "ＤigiBase Address"
    give_item_121          0x121, 0x64    ;= "Greymon"
    give_item_121          0x122, 0x14    ;= "Devimon"
    give_item_121          0x374, 1    ;= "Mega Laser"
    give_item_121          0x377, 1    ;= "Putty"
    give_item_121          0x379, 1    ;= "File"
    give_item_121          0x37A, 1    ;= "Cleaner"
    world_unlock_117       1
    world_unlock_117       2
    area_unlock_118        1
    area_unlock_118        2
    area_unlock_118        3
    area_unlock_118        6
    area_unlock_118        7
    area_unlock_118        9
    area_unlock_118        0xC
    area_unlock_118        0x16
    area_unlock_118        0x17
    flag_set_45            0x91A
    map_unload_51          0
    warp_70                0xC, 0, 0    ;= "Digibase Port, map 1012"
    control_on_57
    set_handler_55         0
    ret_7
L9430:
    set_handler_55         L943C
    exit_0
L943C:
    control_off_58
    map_unload_51          0
    warp_70                5, 0, 0    ;= "Heritage Cape, map 1"
    set_handler_55         0
    ret_7
L9464:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L947C:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L951C, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L94FC, 0, 0
    digireport_175         1
    jump_5                 L9504
L94FC:
    digireport_175         0
L9504:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L951C:
    wait_frames_11         0
    jump_1                 L947C
L952C:
    set_handler_55         L9538
    exit_0
L9538:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L957C, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L958C
L957C:
    control_on_57
    set_handler_55         0
    ret_7
L958C:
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
    spawn_slot_22          0, LC580
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L96B4
    if_flag_47             L968C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L968C:
    if_flag_47             L96B4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L96B4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L96D0:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L9704:
    set_handler_55         L9710
    exit_0
L9710:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L9CA0, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L9BD8, 0x577, 1
    if_flag_47             L9BD8, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L9BD8:
    if_flag_47             L9C78, 0x453, 0    ;= "story finished"
    if_flag_47             L9C10, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L9C10:
    if_flag_47             L9C38, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L9C38:
    if_flag_47             L9C60, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L9C60:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L9C78:
    if_flag_47             L9CA0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L9CA0:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L9CC4:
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
    if_var_21              L9DB0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L9DB0:
    if_var_21              L9DEC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L9DEC:
    if_var_21              L9EE4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, LAF08
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 LAA10
L9EE4:
    set_handler_55         0
    ret_7
L9EF0:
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
    if_var_21              L9FDC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L9FDC:
    if_var_21              LA1AC, 0x5000, -1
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
    spawn_slot_22          0, LAF48
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LA17C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LA154, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LA154:
    if_flag_47             LA17C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LA17C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LAA10
LA1AC:
    set_handler_55         0
    ret_7
LA1B8:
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
    if_var_21              LA2A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LA2A4:
    if_var_21              LA474, 0x5000, -1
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
    spawn_slot_22          0, LAF88
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LA444, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LA41C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LA41C:
    if_flag_47             LA444, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LA444:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LAA10
LA474:
    set_handler_55         0
    ret_7
LA480:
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
    if_var_21              LA56C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LA56C:
    if_var_21              LA73C, 0x5000, -1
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
    spawn_slot_22          0, LAFC8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LA70C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LA6E4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LA6E4:
    if_flag_47             LA70C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LA70C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LAA10
LA73C:
    set_handler_55         0
    ret_7
LA748:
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
    if_var_21              LA834, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LA834:
    if_var_21              LAA04, 0x5000, -1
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
    spawn_slot_22          0, LAFC8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LA9D4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LA9AC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LA9AC:
    if_flag_47             LA9D4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LA9D4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LAA10
LAA04:
    set_handler_55         0
    ret_7
LAA10:
    var_set_19             1, 0
    music_save_97
    if_var_21              LAA48, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
LAA48:
    if_var_21              LAA70, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
LAA70:
    field_screen_153       0, 0
    if_var_21              LAABC, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
LAABC:
    if_var_21              LAB1C, 1, 0
    if_flag_47             LAAF4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LAAF4:
    if_flag_47             LAB1C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LAB1C:
    if_var_21              LAB44, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
LAB44:
    if_var_21              LAB6C, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
LAB6C:
    if_var_21              LAB94, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
LAB94:
    if_var_21              LABBC, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
LABBC:
    if_var_21              LABE4, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
LABE4:
    if_var_21              LAC0C, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
LAC0C:
    if_var_21              LAC34, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
LAC34:
    if_var_21              LAC5C, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
LAC5C:
    if_var_21              LAC84, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
LAC84:
    if_var_21              LACAC, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
LACAC:
    if_var_21              LACD4, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
LACD4:
    if_var_21              LACFC, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
LACFC:
    if_var_21              LAD24, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
LAD24:
    if_var_21              LAD4C, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
LAD4C:
    if_var_21              LAD74, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
LAD74:
    if_var_21              LAD9C, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
LAD9C:
    if_var_21              LADC4, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
LADC4:
    if_var_21              LADEC, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
LADEC:
    if_var_21              LAE14, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
LAE14:
    if_var_21              LAE3C, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
LAE3C:
    if_var_21              LAE64, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
LAE64:
    if_var_21              LAE8C, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
LAE8C:
    if_var_21              LAEB4, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
LAEB4:
    if_var_21              LAEDC, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
LAEDC:
    if_var_21              LAF04, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
LAF04:
    ret_7
LAF08:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LAF48:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LAF88:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LAFC8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LB008:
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
LB0E0:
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
LB1B8:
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
LB290:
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
LB368:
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
LB440:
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
LB518:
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
LB5F0:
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
LB6C8:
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
LB7A0:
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
LB878:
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
LB950:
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
LBA28:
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
LBBBC:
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
LBD50:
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
    spawn_slot_22          0, LBE4C
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
LBE4C:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LBE88:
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
    spawn_slot_22          0, LBF84
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
LBF84:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LBFC0:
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
    spawn_slot_22          0, LC228
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
LC228:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
LC264:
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
    spawn_slot_22          0, LC4CC
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
LC4CC:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
LC508:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
LC544:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
LC580:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LC5D0:
    exit_0
.data
.points  ; id, x, y
    .point 99, 60, 20
    .point 11, 420, 200
    .point 10, 190, 180
    .point 9, 160, 160
    .point 8, 380, 200
    .point 7, 260, 200
    .point 6, 340, 200
    .point 5, 300, 200
    .point 4, 130, 140
    .point 3, 100, 120
    .point 2, 70, 100
    .point 1, 40, 80
    .point 0, 20, 20
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  96, 48,  65, 64,  32, 48,  64, 32
    .area 1,  640, 48,  609, 64,  576, 48,  608, 32
    .area 2,  752, 184,  721, 200,  688, 184,  720, 168
    .area 3,  736, 448,  705, 464,  672, 448,  704, 432
