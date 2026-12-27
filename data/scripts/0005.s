; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x9820, 0x9870, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x104, 0, 0
    menu_script_69         L6778
    call_6                 L0070
    player_place_54        4, 0, 0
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
    control_off_58
    if_flag_47             L0248, 0x97, 1    ;= "the player is the girl"
    textbox_open_90        0, 2, 0
    say_93                 0xC, 0x17D, 0x322    ;= "This is where we live. It's called Tamer Town."
    textbox_close_92
    flag_clear_46          0x97    ;= "the player is the girl"
    jump_5                 L0274
L0248:
    textbox_open_90        0, 9, 0
    say_93                 0xC, 0x17C, 0x323    ;= "This is Tamer Town, it's where we live."
    textbox_close_92
    flag_set_45            0x97    ;= "the player is the girl"
L0274:
    control_on_57
    set_handler_55         0
    ret_7
L0284:
    set_handler_55         L0290
    exit_0
L0290:
    control_off_58
    layers_show_88         3, 0x1F
    field_screen_153       0, 0
    party_clear_147
    farm_create_154        0
    scan_rate_set_142      0x4D, 0x64    ;= "Agumon"
    give_digimon_143       0x4D, 0x3C    ;= "Agumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x107, 0x64    ;= "WarGreymon"
    give_digimon_143       0x107, 0x3C    ;= "WarGreymon"
    farm_add_digimon_156
    flag_set_45            0xC9    ;= "next Digimon gets growth type 1"
    scan_rate_set_142      0x13A, 0x64    ;= "Lilithmon"
    give_digimon_143       0x13A, 0x3C    ;= "Lilithmon"
    farm_add_digimon_156
    flag_set_45            0xCC    ;= "next Digimon gets growth type 4"
    scan_rate_set_142      0x11F, 0x64    ;= "Anubismon"
    give_digimon_143       0x11F, 0x3C    ;= "Anubismon"
    farm_add_digimon_156
    flag_set_45            0xC9    ;= "next Digimon gets growth type 1"
    scan_rate_set_142      0x108, 0x64    ;= "MetalGarurumon"
    give_digimon_143       0x108, 0x3C    ;= "MetalGarurumon"
    farm_add_digimon_156
    flag_set_45            0xCD    ;= "next Digimon gets growth type 5"
    scan_rate_set_142      0x127, 0x64    ;= "Ebemon"
    give_digimon_143       0x127, 0x3C    ;= "Ebemon"
    farm_add_digimon_156
    flag_set_45            0xCC    ;= "next Digimon gets growth type 4"
    scan_rate_set_142      0x147, 0x64    ;= "AIrismon"
    give_digimon_143       0x147, 0x3C    ;= "AIrismon"
    farm_add_digimon_156
    flag_set_45            0xCA    ;= "next Digimon gets growth type 2"
    scan_rate_set_142      0x137, 0x64    ;= "JumboGamemon"
    give_digimon_143       0x137, 0x3C    ;= "JumboGamemon"
    farm_add_digimon_156
    flag_set_45            0xCB    ;= "next Digimon gets growth type 3"
    scan_rate_set_142      0x154, 0x64    ;= "TGVespamon"
    give_digimon_143       0x154, 0x3C    ;= "TGVespamon"
    farm_add_digimon_156
    flag_set_45            0xCA    ;= "next Digimon gets growth type 2"
    scan_rate_set_142      0x169, 0x64    ;= "Rosemon BM"
    give_digimon_143       0x169, 0x3C    ;= "Rosemon BM"
    farm_add_digimon_156
    give_item_121          0xE6, 1    ;= "Tarot Cards"
    give_item_121          0xF4, 1    ;= "Fiery Road"
    give_item_121          0xF5, 1    ;= "Flaming Wheel"
    give_item_121          0xF9, 1    ;= "Circus Tent"
    give_item_121          0x105, 1    ;= "Large Waterfall"
    give_item_121          0xFD, 1    ;= "Mysterious Jar"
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
    flag_set_45            0x91A
    flag_set_45            0x18
    textbox_open_90        0, 7, 0
    say_93                 0xD, 0x1A4, 0xBC7    ;= "Hi there, I'm Patamon. I'm an expert in maintaining the DigiShip and DigiPort."
    textbox_close_92
    give_item_121          0x121, 0x64    ;= "Greymon"
    world_unlock_117       1
    world_unlock_117       2
    area_unlock_118        1
    area_unlock_118        2
    area_unlock_118        3
    area_unlock_118        4
    area_unlock_118        5
    area_unlock_118        6
    area_unlock_118        7
    area_unlock_118        8
    area_unlock_118        9
    area_unlock_118        0xA
    area_unlock_118        0xB
    area_unlock_118        0xC
    area_unlock_118        0xD
    area_unlock_118        0xE
    area_unlock_118        0xF
    area_unlock_118        0x10
    area_unlock_118        0x11
    area_unlock_118        0x12
    area_unlock_118        0x13
    area_unlock_118        0x14
    area_unlock_118        0x15
    area_unlock_118        0x16
    area_unlock_118        0x17
    area_unlock_118        0x18
    area_unlock_118        0x19
    map_unload_51          0
    warp_70                0xD, 0, 0    ;= "Digibase Port, map 1013"
    control_on_57
    set_handler_55         0
    ret_7
L0D40:
    set_handler_55         L0D4C
    exit_0
L0D4C:
    control_off_58
    give_bits_122          v1
    give_tamer_points_123  v2
    give_item_121          0x14, v3    ;= "Leftover Plate"
    control_on_57
    set_handler_55         0
    ret_7
L0D7C:
    set_handler_55         L0D88
    exit_0
L0D88:
    control_off_58
    if_var_21              L0DA4, 1, 0
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
L0DA4:
    if_var_21              L0DBC, 1, 1
    flag_set_45            0xC9    ;= "next Digimon gets growth type 1"
L0DBC:
    if_var_21              L0DD4, 1, 2
    flag_set_45            0xCA    ;= "next Digimon gets growth type 2"
L0DD4:
    if_var_21              L0DEC, 1, 3
    flag_set_45            0xCB    ;= "next Digimon gets growth type 3"
L0DEC:
    if_var_21              L0E04, 1, 4
    flag_set_45            0xCC    ;= "next Digimon gets growth type 4"
L0E04:
    if_var_21              L0E1C, 1, 5
    flag_set_45            0xCD    ;= "next Digimon gets growth type 5"
L0E1C:
    if_var_21              L0E44, 3, 0
    scan_rate_set_142      0x36, 0x64    ;= "Chicchimon"
    give_digimon_143       0x36, v2    ;= "Chicchimon"
L0E44:
    if_var_21              L0E6C, 3, 1
    scan_rate_set_142      0x37, 0x64    ;= "Koromon"
    give_digimon_143       0x37, v2    ;= "Koromon"
L0E6C:
    if_var_21              L0E94, 3, 2
    scan_rate_set_142      0x38, 0x64    ;= "Tsunomon"
    give_digimon_143       0x38, v2    ;= "Tsunomon"
L0E94:
    if_var_21              L0EBC, 3, 3
    scan_rate_set_142      0x39, 0x64    ;= "Poyomon"
    give_digimon_143       0x39, v2    ;= "Poyomon"
L0EBC:
    if_var_21              L0EE4, 3, 4
    scan_rate_set_142      0x3A, 0x64    ;= "Tokomon"
    give_digimon_143       0x3A, v2    ;= "Tokomon"
L0EE4:
    if_var_21              L0F0C, 3, 5
    scan_rate_set_142      0x3B, 0x64    ;= "Tanemon"
    give_digimon_143       0x3B, v2    ;= "Tanemon"
L0F0C:
    if_var_21              L0F34, 3, 6
    scan_rate_set_142      0x3C, 0x64    ;= "Pagumon"
    give_digimon_143       0x3C, v2    ;= "Pagumon"
L0F34:
    if_var_21              L0F5C, 3, 7
    scan_rate_set_142      0x3D, 0x64    ;= "Kapurimon"
    give_digimon_143       0x3D, v2    ;= "Kapurimon"
L0F5C:
    if_var_21              L0F84, 3, 8
    scan_rate_set_142      0x3E, 0x64    ;= "Kuramon"
    give_digimon_143       0x3E, v2    ;= "Kuramon"
L0F84:
    if_var_21              L0FAC, 3, 9
    scan_rate_set_142      0x3F, 0x64    ;= "Puttimon"
    give_digimon_143       0x3F, v2    ;= "Puttimon"
L0FAC:
    if_var_21              L0FD4, 3, 0xA
    scan_rate_set_142      0x40, 0x64    ;= "Chibomon"
    give_digimon_143       0x40, v2    ;= "Chibomon"
L0FD4:
    if_var_21              L0FFC, 3, 0xB
    scan_rate_set_142      0x41, 0x64    ;= "Dorimon"
    give_digimon_143       0x41, v2    ;= "Dorimon"
L0FFC:
    if_var_21              L1024, 3, 0xC
    scan_rate_set_142      0x42, 0x64    ;= "Calumon"
    give_digimon_143       0x42, v2    ;= "Calumon"
L1024:
    if_var_21              L104C, 3, 0xD
    scan_rate_set_142      0x43, 0x64    ;= "Gigimon"
    give_digimon_143       0x43, v2    ;= "Gigimon"
L104C:
    if_var_21              L1074, 3, 0xE
    scan_rate_set_142      0x44, 0x64    ;= "Gummymon"
    give_digimon_143       0x44, v2    ;= "Gummymon"
L1074:
    if_var_21              L109C, 3, 0xF
    scan_rate_set_142      0x45, 0x64    ;= "Tsumemon"
    give_digimon_143       0x45, v2    ;= "Tsumemon"
L109C:
    if_var_21              L10C4, 3, 0x10
    scan_rate_set_142      0x46, 0x64    ;= "Minomon"
    give_digimon_143       0x46, v2    ;= "Minomon"
L10C4:
    if_var_21              L10EC, 3, 0x11
    scan_rate_set_142      0x47, 0x64    ;= "Wanyamon"
    give_digimon_143       0x47, v2    ;= "Wanyamon"
L10EC:
    if_var_21              L1114, 3, 0x12
    scan_rate_set_142      0x48, 0x64    ;= "Budmon"
    give_digimon_143       0x48, v2    ;= "Budmon"
L1114:
    if_var_21              L113C, 3, 0x13
    scan_rate_set_142      0x49, 0x64    ;= "Botamon"
    give_digimon_143       0x49, v2    ;= "Botamon"
L113C:
    if_var_21              L1164, 3, 0x14
    scan_rate_set_142      0x4A, 0x64    ;= "Sunmon"
    give_digimon_143       0x4A, v2    ;= "Sunmon"
L1164:
    if_var_21              L118C, 3, 0x15
    scan_rate_set_142      0x4B, 0x64    ;= "Moonmon"
    give_digimon_143       0x4B, v2    ;= "Moonmon"
L118C:
    if_var_21              L11B4, 3, 0x16
    scan_rate_set_142      0x4C, 0x64    ;= "Monodramon"
    give_digimon_143       0x4C, v2    ;= "Monodramon"
L11B4:
    if_var_21              L11DC, 3, 0x17
    scan_rate_set_142      0x4D, 0x64    ;= "Agumon"
    give_digimon_143       0x4D, v2    ;= "Agumon"
L11DC:
    if_var_21              L1204, 3, 0x18
    scan_rate_set_142      0x4E, 0x64    ;= "Veemon"
    give_digimon_143       0x4E, v2    ;= "Veemon"
L1204:
    if_var_21              L122C, 3, 0x19
    scan_rate_set_142      0x4F, 0x64    ;= "Guilmon"
    give_digimon_143       0x4F, v2    ;= "Guilmon"
L122C:
    if_var_21              L1254, 3, 0x1A
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, v2    ;= "Dorumon"
L1254:
    if_var_21              L127C, 3, 0x1B
    scan_rate_set_142      0x51, 0x64    ;= "Betamon"
    give_digimon_143       0x51, v2    ;= "Betamon"
L127C:
    if_var_21              L12A4, 3, 0x1C
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, v2    ;= "Gabumon"
L12A4:
    if_var_21              L12CC, 3, 0x1D
    scan_rate_set_142      0x53, 0x64    ;= "Patamon"
    give_digimon_143       0x53, v2    ;= "Patamon"
L12CC:
    if_var_21              L12F4, 3, 0x1E
    scan_rate_set_142      0x54, 0x64    ;= "Biyomon"
    give_digimon_143       0x54, v2    ;= "Biyomon"
L12F4:
    if_var_21              L131C, 3, 0x1F
    scan_rate_set_142      0x55, 0x64    ;= "Palmon"
    give_digimon_143       0x55, v2    ;= "Palmon"
L131C:
    if_var_21              L1344, 3, 0x20
    scan_rate_set_142      0x56, 0x64    ;= "Tentomon"
    give_digimon_143       0x56, v2    ;= "Tentomon"
L1344:
    if_var_21              L136C, 3, 0x21
    scan_rate_set_142      0x57, 0x64    ;= "Gotsumon"
    give_digimon_143       0x57, v2    ;= "Gotsumon"
L136C:
    if_var_21              L1394, 3, 0x22
    scan_rate_set_142      0x58, 0x64    ;= "Gomamon"
    give_digimon_143       0x58, v2    ;= "Gomamon"
L1394:
    if_var_21              L13BC, 3, 0x23
    scan_rate_set_142      0x59, 0x64    ;= "DemiDevimon"
    give_digimon_143       0x59, v2    ;= "DemiDevimon"
L13BC:
    if_var_21              L13E4, 3, 0x24
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, v2    ;= "ToyAgumon"
L13E4:
    if_var_21              L140C, 3, 0x25
    scan_rate_set_142      0x5B, 0x64    ;= "Hagurumon"
    give_digimon_143       0x5B, v2    ;= "Hagurumon"
L140C:
    if_var_21              L1434, 3, 0x26
    scan_rate_set_142      0x5C, 0x64    ;= "Salamon"
    give_digimon_143       0x5C, v2    ;= "Salamon"
L1434:
    if_var_21              L145C, 3, 0x27
    scan_rate_set_142      0x5D, 0x64    ;= "Wormmon"
    give_digimon_143       0x5D, v2    ;= "Wormmon"
L145C:
    if_var_21              L1484, 3, 0x28
    scan_rate_set_142      0x5E, 0x64    ;= "Hawkmon"
    give_digimon_143       0x5E, v2    ;= "Hawkmon"
L1484:
    if_var_21              L14AC, 3, 0x29
    scan_rate_set_142      0x5F, 0x64    ;= "Armadillomon"
    give_digimon_143       0x5F, v2    ;= "Armadillomon"
L14AC:
    if_var_21              L14D4, 3, 0x2A
    scan_rate_set_142      0x60, 0x64    ;= "Terriermon"
    give_digimon_143       0x60, v2    ;= "Terriermon"
L14D4:
    if_var_21              L14FC, 3, 0x2B
    scan_rate_set_142      0x61, 0x64    ;= "Lopmon"
    give_digimon_143       0x61, v2    ;= "Lopmon"
L14FC:
    if_var_21              L1524, 3, 0x2C
    scan_rate_set_142      0x62, 0x64    ;= "Renamon"
    give_digimon_143       0x62, v2    ;= "Renamon"
L1524:
    if_var_21              L154C, 3, 0x2D
    scan_rate_set_142      0x63, 0x64    ;= "Impmon"
    give_digimon_143       0x63, v2    ;= "Impmon"
L154C:
    if_var_21              L1574, 3, 0x2E
    scan_rate_set_142      0x64, 0x64    ;= "Keramon"
    give_digimon_143       0x64, v2    ;= "Keramon"
L1574:
    if_var_21              L159C, 3, 0x2F
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, v2    ;= "Falcomon"
L159C:
    if_var_21              L15C4, 3, 0x30
    scan_rate_set_142      0x66, 0x64    ;= "Goburimon"
    give_digimon_143       0x66, v2    ;= "Goburimon"
L15C4:
    if_var_21              L15EC, 3, 0x31
    scan_rate_set_142      0x67, 0x64    ;= "Shakomon"
    give_digimon_143       0x67, v2    ;= "Shakomon"
L15EC:
    if_var_21              L1614, 3, 0x32
    scan_rate_set_142      0x68, 0x64    ;= "BlackAgumon"
    give_digimon_143       0x68, v2    ;= "BlackAgumon"
L1614:
    if_var_21              L163C, 3, 0x33
    scan_rate_set_142      0x69, 0x64    ;= "Floramon"
    give_digimon_143       0x69, v2    ;= "Floramon"
L163C:
    if_var_21              L1664, 3, 0x34
    scan_rate_set_142      0x6A, 0x64    ;= "Lalamon"
    give_digimon_143       0x6A, v2    ;= "Lalamon"
L1664:
    if_var_21              L168C, 3, 0x35
    scan_rate_set_142      0x6B, 0x64    ;= "Gaomon"
    give_digimon_143       0x6B, v2    ;= "Gaomon"
L168C:
    if_var_21              L16B4, 3, 0x36
    scan_rate_set_142      0x6C, 0x64    ;= "DotFalcomon"
    give_digimon_143       0x6C, v2    ;= "DotFalcomon"
L16B4:
    if_var_21              L16DC, 3, 0x37
    scan_rate_set_142      0x6D, 0x64    ;= "Kudamon"
    give_digimon_143       0x6D, v2    ;= "Kudamon"
L16DC:
    if_var_21              L1704, 3, 0x38
    scan_rate_set_142      0x6E, 0x64    ;= "Kamemon"
    give_digimon_143       0x6E, v2    ;= "Kamemon"
L1704:
    if_var_21              L172C, 3, 0x39
    scan_rate_set_142      0x6F, 0x64    ;= "Dracumon"
    give_digimon_143       0x6F, v2    ;= "Dracumon"
L172C:
    if_var_21              L1754, 3, 0x3A
    scan_rate_set_142      0x70, 0x64    ;= "DotAgumon"
    give_digimon_143       0x70, v2    ;= "DotAgumon"
L1754:
    if_var_21              L177C, 3, 0x3B
    scan_rate_set_142      0x71, 0x64    ;= "Kokuwamon"
    give_digimon_143       0x71, v2    ;= "Kokuwamon"
L177C:
    if_var_21              L17A4, 3, 0x3C
    scan_rate_set_142      0x72, 0x64    ;= "Coronamon"
    give_digimon_143       0x72, v2    ;= "Coronamon"
L17A4:
    if_var_21              L17CC, 3, 0x3D
    scan_rate_set_142      0x73, 0x64    ;= "Lunamon"
    give_digimon_143       0x73, v2    ;= "Lunamon"
L17CC:
    if_var_21              L17F4, 3, 0x3E
    scan_rate_set_142      0x74, 0x64    ;= "Hyokomon"
    give_digimon_143       0x74, v2    ;= "Hyokomon"
L17F4:
    if_var_21              L181C, 3, 0x3F
    scan_rate_set_142      0x75, 0x64    ;= "Greymon"
    give_digimon_143       0x75, v2    ;= "Greymon"
L181C:
    if_var_21              L1844, 3, 0x40
    scan_rate_set_142      0x76, 0x64    ;= "Tyranomon"
    give_digimon_143       0x76, v2    ;= "Tyranomon"
L1844:
    if_var_21              L186C, 3, 0x41
    scan_rate_set_142      0x77, 0x64    ;= "Devimon"
    give_digimon_143       0x77, v2    ;= "Devimon"
L186C:
    if_var_21              L1894, 3, 0x42
    scan_rate_set_142      0x78, 0x64    ;= "Airdramon"
    give_digimon_143       0x78, v2    ;= "Airdramon"
L1894:
    if_var_21              L18BC, 3, 0x43
    scan_rate_set_142      0x79, 0x64    ;= "Seadramon"
    give_digimon_143       0x79, v2    ;= "Seadramon"
L18BC:
    if_var_21              L18E4, 3, 0x44
    scan_rate_set_142      0x7A, 0x64    ;= "Numemon"
    give_digimon_143       0x7A, v2    ;= "Numemon"
L18E4:
    if_var_21              L190C, 3, 0x45
    scan_rate_set_142      0x7B, 0x64    ;= "Kabuterimon"
    give_digimon_143       0x7B, v2    ;= "Kabuterimon"
L190C:
    if_var_21              L1934, 3, 0x46
    scan_rate_set_142      0x7C, 0x64    ;= "Garurumon"
    give_digimon_143       0x7C, v2    ;= "Garurumon"
L1934:
    if_var_21              L195C, 3, 0x47
    scan_rate_set_142      0x7D, 0x64    ;= "Angemon"
    give_digimon_143       0x7D, v2    ;= "Angemon"
L195C:
    if_var_21              L1984, 3, 0x48
    scan_rate_set_142      0x7E, 0x64    ;= "Ogremon"
    give_digimon_143       0x7E, v2    ;= "Ogremon"
L1984:
    if_var_21              L19AC, 3, 0x49
    scan_rate_set_142      0x7F, 0x64    ;= "Bakemon"
    give_digimon_143       0x7F, v2    ;= "Bakemon"
L19AC:
    if_var_21              L19D4, 3, 0x4A
    scan_rate_set_142      0x80, 0x64    ;= "Kokatorimon"
    give_digimon_143       0x80, v2    ;= "Kokatorimon"
L19D4:
    if_var_21              L19FC, 3, 0x4B
    scan_rate_set_142      0x81, 0x64    ;= "Leomon"
    give_digimon_143       0x81, v2    ;= "Leomon"
L19FC:
    if_var_21              L1A24, 3, 0x4C
    scan_rate_set_142      0x82, 0x64    ;= "Kuwagamon"
    give_digimon_143       0x82, v2    ;= "Kuwagamon"
L1A24:
    if_var_21              L1A4C, 3, 0x4D
    scan_rate_set_142      0x83, 0x64    ;= "Gatomon"
    give_digimon_143       0x83, v2    ;= "Gatomon"
L1A4C:
    if_var_21              L1A74, 3, 0x4E
    scan_rate_set_142      0x84, 0x64    ;= "Wizardmon"
    give_digimon_143       0x84, v2    ;= "Wizardmon"
L1A74:
    if_var_21              L1A9C, 3, 0x4F
    scan_rate_set_142      0x85, 0x64    ;= "Togemon"
    give_digimon_143       0x85, v2    ;= "Togemon"
L1A9C:
    if_var_21              L1AC4, 3, 0x50
    scan_rate_set_142      0x86, 0x64    ;= "Guardromon"
    give_digimon_143       0x86, v2    ;= "Guardromon"
L1AC4:
    if_var_21              L1AEC, 3, 0x51
    scan_rate_set_142      0x87, 0x64    ;= "ExVeemon"
    give_digimon_143       0x87, v2    ;= "ExVeemon"
L1AEC:
    if_var_21              L1B14, 3, 0x52
    scan_rate_set_142      0x88, 0x64    ;= "Stingmon"
    give_digimon_143       0x88, v2    ;= "Stingmon"
L1B14:
    if_var_21              L1B3C, 3, 0x53
    scan_rate_set_142      0x89, 0x64    ;= "Birdramon"
    give_digimon_143       0x89, v2    ;= "Birdramon"
L1B3C:
    if_var_21              L1B64, 3, 0x54
    scan_rate_set_142      0x8A, 0x64    ;= "Ankylomon"
    give_digimon_143       0x8A, v2    ;= "Ankylomon"
L1B64:
    if_var_21              L1B8C, 3, 0x55
    scan_rate_set_142      0x8B, 0x64    ;= "Gargomon"
    give_digimon_143       0x8B, v2    ;= "Gargomon"
L1B8C:
    if_var_21              L1BB4, 3, 0x56
    scan_rate_set_142      0x8C, 0x64    ;= "Growlmon"
    give_digimon_143       0x8C, v2    ;= "Growlmon"
L1BB4:
    if_var_21              L1BDC, 3, 0x57
    scan_rate_set_142      0x8D, 0x64    ;= "Kyuubimon"
    give_digimon_143       0x8D, v2    ;= "Kyuubimon"
L1BDC:
    if_var_21              L1C04, 3, 0x58
    scan_rate_set_142      0x8E, 0x64    ;= "Chrysalimon"
    give_digimon_143       0x8E, v2    ;= "Chrysalimon"
L1C04:
    if_var_21              L1C2C, 3, 0x59
    scan_rate_set_142      0x8F, 0x64    ;= "Aquilamon"
    give_digimon_143       0x8F, v2    ;= "Aquilamon"
L1C2C:
    if_var_21              L1C54, 3, 0x5A
    scan_rate_set_142      0x90, 0x64    ;= "Hookmon"
    give_digimon_143       0x90, v2    ;= "Hookmon"
L1C54:
    if_var_21              L1C7C, 3, 0x5B
    scan_rate_set_142      0x91, 0x64    ;= "Dorugamon"
    give_digimon_143       0x91, v2    ;= "Dorugamon"
L1C7C:
    if_var_21              L1CA4, 3, 0x5C
    scan_rate_set_142      0x92, 0x64    ;= "Raptordramon"
    give_digimon_143       0x92, v2    ;= "Raptordramon"
L1CA4:
    if_var_21              L1CCC, 3, 0x5D
    scan_rate_set_142      0x93, 0x64    ;= "Starmon"
    give_digimon_143       0x93, v2    ;= "Starmon"
L1CCC:
    if_var_21              L1CF4, 3, 0x5E
    scan_rate_set_142      0x94, 0x64    ;= "BomberNanimon"
    give_digimon_143       0x94, v2    ;= "BomberNanimon"
L1CF4:
    if_var_21              L1D1C, 3, 0x5F
    scan_rate_set_142      0x95, 0x64    ;= "DarkTyranomon"
    give_digimon_143       0x95, v2    ;= "DarkTyranomon"
L1D1C:
    if_var_21              L1D44, 3, 0x60
    scan_rate_set_142      0x96, 0x64    ;= "Ikkakumon"
    give_digimon_143       0x96, v2    ;= "Ikkakumon"
L1D44:
    if_var_21              L1D6C, 3, 0x61
    scan_rate_set_142      0x97, 0x64    ;= "GeoGreymon"
    give_digimon_143       0x97, v2    ;= "GeoGreymon"
L1D6C:
    if_var_21              L1D94, 3, 0x62
    scan_rate_set_142      0x98, 0x64    ;= "Gaogamon"
    give_digimon_143       0x98, v2    ;= "Gaogamon"
L1D94:
    if_var_21              L1DBC, 3, 0x63
    scan_rate_set_142      0x99, 0x64    ;= "Reppamon"
    give_digimon_143       0x99, v2    ;= "Reppamon"
L1DBC:
    if_var_21              L1DE4, 3, 0x64
    scan_rate_set_142      0x9A, 0x64    ;= "Sunflowmon"
    give_digimon_143       0x9A, v2    ;= "Sunflowmon"
L1DE4:
    if_var_21              L1E0C, 3, 0x65
    scan_rate_set_142      0x9B, 0x64    ;= "Gawappamon"
    give_digimon_143       0x9B, v2    ;= "Gawappamon"
L1E0C:
    if_var_21              L1E34, 3, 0x66
    scan_rate_set_142      0x9C, 0x64    ;= "Sangloupmon"
    give_digimon_143       0x9C, v2    ;= "Sangloupmon"
L1E34:
    if_var_21              L1E5C, 3, 0x67
    scan_rate_set_142      0x9D, 0x64    ;= "Peckmon"
    give_digimon_143       0x9D, v2    ;= "Peckmon"
L1E5C:
    if_var_21              L1E84, 3, 0x68
    scan_rate_set_142      0x9E, 0x64    ;= "Wendigomon"
    give_digimon_143       0x9E, v2    ;= "Wendigomon"
L1E84:
    if_var_21              L1EAC, 3, 0x69
    scan_rate_set_142      0x9F, 0x64    ;= "Ebidramon"
    give_digimon_143       0x9F, v2    ;= "Ebidramon"
L1EAC:
    if_var_21              L1ED4, 3, 0x6A
    scan_rate_set_142      0xA0, 0x64    ;= "Octomon"
    give_digimon_143       0xA0, v2    ;= "Octomon"
L1ED4:
    if_var_21              L1EFC, 3, 0x6B
    scan_rate_set_142      0xA1, 0x64    ;= "Coelamon"
    give_digimon_143       0xA1, v2    ;= "Coelamon"
L1EFC:
    if_var_21              L1F24, 3, 0x6C
    scan_rate_set_142      0xA2, 0x64    ;= "Frigimon"
    give_digimon_143       0xA2, v2    ;= "Frigimon"
L1F24:
    if_var_21              L1F4C, 3, 0x6D
    scan_rate_set_142      0xA3, 0x64    ;= "Woodmon"
    give_digimon_143       0xA3, v2    ;= "Woodmon"
L1F4C:
    if_var_21              L1F74, 3, 0x6E
    scan_rate_set_142      0xA4, 0x64    ;= "Ninjamon"
    give_digimon_143       0xA4, v2    ;= "Ninjamon"
L1F74:
    if_var_21              L1F9C, 3, 0x6F
    scan_rate_set_142      0xA5, 0x64    ;= "Clockmon"
    give_digimon_143       0xA5, v2    ;= "Clockmon"
L1F9C:
    if_var_21              L1FC4, 3, 0x70
    scan_rate_set_142      0xA6, 0x64    ;= "Tankmon"
    give_digimon_143       0xA6, v2    ;= "Tankmon"
L1FC4:
    if_var_21              L1FEC, 3, 0x71
    scan_rate_set_142      0xA7, 0x64    ;= "Deputymon"
    give_digimon_143       0xA7, v2    ;= "Deputymon"
L1FEC:
    if_var_21              L2014, 3, 0x72
    scan_rate_set_142      0xA8, 0x64    ;= "Devidramon"
    give_digimon_143       0xA8, v2    ;= "Devidramon"
L2014:
    if_var_21              L203C, 3, 0x73
    scan_rate_set_142      0xA9, 0x64    ;= "Dokugumon"
    give_digimon_143       0xA9, v2    ;= "Dokugumon"
L203C:
    if_var_21              L2064, 3, 0x74
    scan_rate_set_142      0xAA, 0x64    ;= "Veedramon"
    give_digimon_143       0xAA, v2    ;= "Veedramon"
L2064:
    if_var_21              L208C, 3, 0x75
    scan_rate_set_142      0xAB, 0x64    ;= "Musyamon"
    give_digimon_143       0xAB, v2    ;= "Musyamon"
L208C:
    if_var_21              L20B4, 3, 0x76
    scan_rate_set_142      0xAC, 0x64    ;= "Firamon"
    give_digimon_143       0xAC, v2    ;= "Firamon"
L20B4:
    if_var_21              L20DC, 3, 0x77
    scan_rate_set_142      0xAD, 0x64    ;= "Lekismon"
    give_digimon_143       0xAD, v2    ;= "Lekismon"
L20DC:
    if_var_21              L2104, 3, 0x78
    scan_rate_set_142      0xAE, 0x64    ;= "Strikedramon"
    give_digimon_143       0xAE, v2    ;= "Strikedramon"
L2104:
    if_var_21              L212C, 3, 0x79
    scan_rate_set_142      0xAF, 0x64    ;= "Buraimon"
    give_digimon_143       0xAF, v2    ;= "Buraimon"
L212C:
    if_var_21              L2154, 3, 0x7A
    scan_rate_set_142      0xB0, 0x64    ;= "Volcamon"
    give_digimon_143       0xB0, v2    ;= "Volcamon"
L2154:
    if_var_21              L217C, 3, 0x7B
    scan_rate_set_142      0xB1, 0x64    ;= "MetalGreymon"
    give_digimon_143       0xB1, v2    ;= "MetalGreymon"
L217C:
    if_var_21              L21A4, 3, 0x7C
    scan_rate_set_142      0xB2, 0x64    ;= "Monzaemon"
    give_digimon_143       0xB2, v2    ;= "Monzaemon"
L21A4:
    if_var_21              L21CC, 3, 0x7D
    scan_rate_set_142      0xB3, 0x64    ;= "SkullGreymon"
    give_digimon_143       0xB3, v2    ;= "SkullGreymon"
L21CC:
    if_var_21              L21F4, 3, 0x7E
    scan_rate_set_142      0xB4, 0x64    ;= "MetalMamemon"
    give_digimon_143       0xB4, v2    ;= "MetalMamemon"
L21F4:
    if_var_21              L221C, 3, 0x7F
    scan_rate_set_142      0xB5, 0x64    ;= "Andromon"
    give_digimon_143       0xB5, v2    ;= "Andromon"
L221C:
    if_var_21              L2244, 3, 0x80
    scan_rate_set_142      0xB6, 0x64    ;= "Megadramon"
    give_digimon_143       0xB6, v2    ;= "Megadramon"
L2244:
    if_var_21              L226C, 3, 0x81
    scan_rate_set_142      0xB7, 0x64    ;= "Piximon"
    give_digimon_143       0xB7, v2    ;= "Piximon"
L226C:
    if_var_21              L2294, 3, 0x82
    scan_rate_set_142      0xB8, 0x64    ;= "Digitamamon"
    give_digimon_143       0xB8, v2    ;= "Digitamamon"
L2294:
    if_var_21              L22BC, 3, 0x83
    scan_rate_set_142      0xB9, 0x64    ;= "Okuwamon"
    give_digimon_143       0xB9, v2    ;= "Okuwamon"
L22BC:
    if_var_21              L22E4, 3, 0x84
    scan_rate_set_142      0xBA, 0x64    ;= "Angewomon"
    give_digimon_143       0xBA, v2    ;= "Angewomon"
L22E4:
    if_var_21              L230C, 3, 0x85
    scan_rate_set_142      0xBB, 0x64    ;= "Scorpiomon"
    give_digimon_143       0xBB, v2    ;= "Scorpiomon"
L230C:
    if_var_21              L2334, 3, 0x86
    scan_rate_set_142      0xBC, 0x64    ;= "MegaSeadramon"
    give_digimon_143       0xBC, v2    ;= "MegaSeadramon"
L2334:
    if_var_21              L235C, 3, 0x87
    scan_rate_set_142      0xBD, 0x64    ;= "Dragomon"
    give_digimon_143       0xBD, v2    ;= "Dragomon"
L235C:
    if_var_21              L2384, 3, 0x88
    scan_rate_set_142      0xBE, 0x64    ;= "WereGarurumonB"
    give_digimon_143       0xBE, v2    ;= "WereGarurumonB"
L2384:
    if_var_21              L23AC, 3, 0x89
    scan_rate_set_142      0xBF, 0x64    ;= "WereGarurumon"
    give_digimon_143       0xBF, v2    ;= "WereGarurumon"
L23AC:
    if_var_21              L23D4, 3, 0x8A
    scan_rate_set_142      0xC0, 0x64    ;= "Myotismon"
    give_digimon_143       0xC0, v2    ;= "Myotismon"
L23D4:
    if_var_21              L23FC, 3, 0x8B
    scan_rate_set_142      0xC1, 0x64    ;= "LadyDevimon"
    give_digimon_143       0xC1, v2    ;= "LadyDevimon"
L23FC:
    if_var_21              L2424, 3, 0x8C
    scan_rate_set_142      0xC2, 0x64    ;= "Garudamon"
    give_digimon_143       0xC2, v2    ;= "Garudamon"
L2424:
    if_var_21              L244C, 3, 0x8D
    scan_rate_set_142      0xC3, 0x64    ;= "Blossomon"
    give_digimon_143       0xC3, v2    ;= "Blossomon"
L244C:
    if_var_21              L2474, 3, 0x8E
    scan_rate_set_142      0xC4, 0x64    ;= "Lillymon"
    give_digimon_143       0xC4, v2    ;= "Lillymon"
L2474:
    if_var_21              L249C, 3, 0x8F
    scan_rate_set_142      0xC5, 0x64    ;= "MKabuterimonR"
    give_digimon_143       0xC5, v2    ;= "MKabuterimonR"
L249C:
    if_var_21              L24C4, 3, 0x90
    scan_rate_set_142      0xC6, 0x64    ;= "Cyberdramon"
    give_digimon_143       0xC6, v2    ;= "Cyberdramon"
L24C4:
    if_var_21              L24EC, 3, 0x91
    scan_rate_set_142      0xC7, 0x64    ;= "MagnaAngemon"
    give_digimon_143       0xC7, v2    ;= "MagnaAngemon"
L24EC:
    if_var_21              L2514, 3, 0x92
    scan_rate_set_142      0xC8, 0x64    ;= "Paildramon"
    give_digimon_143       0xC8, v2    ;= "Paildramon"
L2514:
    if_var_21              L253C, 3, 0x93
    scan_rate_set_142      0xC9, 0x64    ;= "DinoBeemon"
    give_digimon_143       0xC9, v2    ;= "DinoBeemon"
L253C:
    if_var_21              L2564, 3, 0x94
    scan_rate_set_142      0xCA, 0x64    ;= "Antylamon"
    give_digimon_143       0xCA, v2    ;= "Antylamon"
L2564:
    if_var_21              L258C, 3, 0x95
    scan_rate_set_142      0xCB, 0x64    ;= "Arukenimon"
    give_digimon_143       0xCB, v2    ;= "Arukenimon"
L258C:
    if_var_21              L25B4, 3, 0x96
    scan_rate_set_142      0xCC, 0x64    ;= "Mummymon"
    give_digimon_143       0xCC, v2    ;= "Mummymon"
L25B4:
    if_var_21              L25DC, 3, 0x97
    scan_rate_set_142      0xCD, 0x64    ;= "WarGrowlmon"
    give_digimon_143       0xCD, v2    ;= "WarGrowlmon"
L25DC:
    if_var_21              L2604, 3, 0x98
    scan_rate_set_142      0xCE, 0x64    ;= "Rapidmon"
    give_digimon_143       0xCE, v2    ;= "Rapidmon"
L2604:
    if_var_21              L262C, 3, 0x99
    scan_rate_set_142      0xCF, 0x64    ;= "Taomon"
    give_digimon_143       0xCF, v2    ;= "Taomon"
L262C:
    if_var_21              L2654, 3, 0x9A
    scan_rate_set_142      0xD0, 0x64    ;= "Parrotmon"
    give_digimon_143       0xD0, v2    ;= "Parrotmon"
L2654:
    if_var_21              L267C, 3, 0x9B
    scan_rate_set_142      0xD1, 0x64    ;= "Infermon"
    give_digimon_143       0xD1, v2    ;= "Infermon"
L267C:
    if_var_21              L26A4, 3, 0x9C
    scan_rate_set_142      0xD2, 0x64    ;= "Pandamon"
    give_digimon_143       0xD2, v2    ;= "Pandamon"
L26A4:
    if_var_21              L26CC, 3, 0x9D
    scan_rate_set_142      0xD3, 0x64    ;= "Karatenmon"
    give_digimon_143       0xD3, v2    ;= "Karatenmon"
L26CC:
    if_var_21              L26F4, 3, 0x9E
    scan_rate_set_142      0xD4, 0x64    ;= "Dorugreymon"
    give_digimon_143       0xD4, v2    ;= "Dorugreymon"
L26F4:
    if_var_21              L271C, 3, 0x9F
    scan_rate_set_142      0xD5, 0x64    ;= "Kimeramon"
    give_digimon_143       0xD5, v2    ;= "Kimeramon"
L271C:
    if_var_21              L2744, 3, 0xA0
    scan_rate_set_142      0xD6, 0x64    ;= "Silphymon"
    give_digimon_143       0xD6, v2    ;= "Silphymon"
L2744:
    if_var_21              L276C, 3, 0xA1
    scan_rate_set_142      0xD7, 0x64    ;= "SuperStarmon"
    give_digimon_143       0xD7, v2    ;= "SuperStarmon"
L276C:
    if_var_21              L2794, 3, 0xA2
    scan_rate_set_142      0xD8, 0x64    ;= "Zudomon"
    give_digimon_143       0xD8, v2    ;= "Zudomon"
L2794:
    if_var_21              L27BC, 3, 0xA3
    scan_rate_set_142      0xD9, 0x64    ;= "Mamemon"
    give_digimon_143       0xD9, v2    ;= "Mamemon"
L27BC:
    if_var_21              L27E4, 3, 0xA4
    scan_rate_set_142      0xDA, 0x64    ;= "Gigadramon"
    give_digimon_143       0xDA, v2    ;= "Gigadramon"
L27E4:
    if_var_21              L280C, 3, 0xA5
    scan_rate_set_142      0xDB, 0x64    ;= "RizeGreymon"
    give_digimon_143       0xDB, v2    ;= "RizeGreymon"
L280C:
    if_var_21              L2834, 3, 0xA6
    scan_rate_set_142      0xDC, 0x64    ;= "MachGaogamon"
    give_digimon_143       0xDC, v2    ;= "MachGaogamon"
L2834:
    if_var_21              L285C, 3, 0xA7
    scan_rate_set_142      0xDD, 0x64    ;= "Tyilinmon"
    give_digimon_143       0xDD, v2    ;= "Tyilinmon"
L285C:
    if_var_21              L2884, 3, 0xA8
    scan_rate_set_142      0xDE, 0x64    ;= "Lilamon"
    give_digimon_143       0xDE, v2    ;= "Lilamon"
L2884:
    if_var_21              L28AC, 3, 0xA9
    scan_rate_set_142      0xDF, 0x64    ;= "Shadramon"
    give_digimon_143       0xDF, v2    ;= "Shadramon"
L28AC:
    if_var_21              L28D4, 3, 0xAA
    scan_rate_set_142      0xE0, 0x64    ;= "Matadormon"
    give_digimon_143       0xE0, v2    ;= "Matadormon"
L28D4:
    if_var_21              L28FC, 3, 0xAB
    scan_rate_set_142      0xE1, 0x64    ;= "Cherrymon"
    give_digimon_143       0xE1, v2    ;= "Cherrymon"
L28FC:
    if_var_21              L2924, 3, 0xAC
    scan_rate_set_142      0xE2, 0x64    ;= "Lucemon FM"
    give_digimon_143       0xE2, v2    ;= "Lucemon FM"
L2924:
    if_var_21              L294C, 3, 0xAD
    scan_rate_set_142      0xE3, 0x64    ;= "MameTyranomon"
    give_digimon_143       0xE3, v2    ;= "MameTyranomon"
L294C:
    if_var_21              L2974, 3, 0xAE
    scan_rate_set_142      0xE4, 0x64    ;= "Vademon"
    give_digimon_143       0xE4, v2    ;= "Vademon"
L2974:
    if_var_21              L299C, 3, 0xAF
    scan_rate_set_142      0xE5, 0x64    ;= "METyranomon"
    give_digimon_143       0xE5, v2    ;= "METyranomon"
L299C:
    if_var_21              L29C4, 3, 0xB0
    scan_rate_set_142      0xE6, 0x64    ;= "ExTyranomon"
    give_digimon_143       0xE6, v2    ;= "ExTyranomon"
L29C4:
    if_var_21              L29EC, 3, 0xB1
    scan_rate_set_142      0xE7, 0x64    ;= "Phantomon"
    give_digimon_143       0xE7, v2    ;= "Phantomon"
L29EC:
    if_var_21              L2A14, 3, 0xB2
    scan_rate_set_142      0xE8, 0x64    ;= "AeroVeedramon"
    give_digimon_143       0xE8, v2    ;= "AeroVeedramon"
L2A14:
    if_var_21              L2A3C, 3, 0xB3
    scan_rate_set_142      0xE9, 0x64    ;= "GrapLeomon"
    give_digimon_143       0xE9, v2    ;= "GrapLeomon"
L2A3C:
    if_var_21              L2A64, 3, 0xB4
    scan_rate_set_142      0xEA, 0x64    ;= "Knightmon"
    give_digimon_143       0xEA, v2    ;= "Knightmon"
L2A64:
    if_var_21              L2A8C, 3, 0xB5
    scan_rate_set_142      0xEB, 0x64    ;= "Brachiomon"
    give_digimon_143       0xEB, v2    ;= "Brachiomon"
L2A8C:
    if_var_21              L2AB4, 3, 0xB6
    scan_rate_set_142      0xEC, 0x64    ;= "Lynxmon"
    give_digimon_143       0xEC, v2    ;= "Lynxmon"
L2AB4:
    if_var_21              L2ADC, 3, 0xB7
    scan_rate_set_142      0xED, 0x64    ;= "Shawjamon"
    give_digimon_143       0xED, v2    ;= "Shawjamon"
L2ADC:
    if_var_21              L2B04, 3, 0xB8
    scan_rate_set_142      0xEE, 0x64    ;= "Yatagaramon"
    give_digimon_143       0xEE, v2    ;= "Yatagaramon"
L2B04:
    if_var_21              L2B2C, 3, 0xB9
    scan_rate_set_142      0xEF, 0x64    ;= "Flaremon"
    give_digimon_143       0xEF, v2    ;= "Flaremon"
L2B2C:
    if_var_21              L2B54, 3, 0xBA
    scan_rate_set_142      0xF0, 0x64    ;= "Crescemon"
    give_digimon_143       0xF0, v2    ;= "Crescemon"
L2B54:
    if_var_21              L2B7C, 3, 0xBB
    scan_rate_set_142      0xF1, 0x64    ;= "Magnamon"
    give_digimon_143       0xF1, v2    ;= "Magnamon"
L2B7C:
    if_var_21              L2BA4, 3, 0xBC
    scan_rate_set_142      0xF2, 0x64    ;= "Prairiemon"
    give_digimon_143       0xF2, v2    ;= "Prairiemon"
L2BA4:
    if_var_21              L2BCC, 3, 0xBD
    scan_rate_set_142      0xF3, 0x64    ;= "Shurimon"
    give_digimon_143       0xF3, v2    ;= "Shurimon"
L2BCC:
    if_var_21              L2BF4, 3, 0xBE
    scan_rate_set_142      0xF4, 0x64    ;= "Kenkimon"
    give_digimon_143       0xF4, v2    ;= "Kenkimon"
L2BF4:
    if_var_21              L2C1C, 3, 0xBF
    scan_rate_set_142      0xF5, 0x64    ;= "Argomon UT"
    give_digimon_143       0xF5, v2    ;= "Argomon UT"
L2C1C:
    if_var_21              L2C44, 3, 0xC0
    scan_rate_set_142      0xF6, 0x64    ;= "Shakkoumon"
    give_digimon_143       0xF6, v2    ;= "Shakkoumon"
L2C44:
    if_var_21              L2C6C, 3, 0xC1
    scan_rate_set_142      0xF7, 0x64    ;= "WaruSeadramon"
    give_digimon_143       0xF7, v2    ;= "WaruSeadramon"
L2C6C:
    if_var_21              L2C94, 3, 0xC2
    scan_rate_set_142      0xF8, 0x64    ;= "SkBaluchimon"
    give_digimon_143       0xF8, v2    ;= "SkBaluchimon"
L2C94:
    if_var_21              L2CBC, 3, 0xC3
    scan_rate_set_142      0xF9, 0x64    ;= "Grademon"
    give_digimon_143       0xF9, v2    ;= "Grademon"
L2CBC:
    if_var_21              L2CE4, 3, 0xC4
    scan_rate_set_142      0xFA, 0x64    ;= "MTyrannomon"
    give_digimon_143       0xFA, v2    ;= "MTyrannomon"
L2CE4:
    if_var_21              L2D0C, 3, 0xC5
    scan_rate_set_142      0xFB, 0x64    ;= "Wisemon"
    give_digimon_143       0xFB, v2    ;= "Wisemon"
L2D0C:
    if_var_21              L2D34, 3, 0xC6
    scan_rate_set_142      0xFC, 0x64    ;= "Mermaidmon"
    give_digimon_143       0xFC, v2    ;= "Mermaidmon"
L2D34:
    if_var_21              L2D5C, 3, 0xC7
    scan_rate_set_142      0xFD, 0x64    ;= "Butenmon"
    give_digimon_143       0xFD, v2    ;= "Butenmon"
L2D5C:
    if_var_21              L2D84, 3, 0xC8
    scan_rate_set_142      0xFE, 0x64    ;= "HKabuterimon"
    give_digimon_143       0xFE, v2    ;= "HKabuterimon"
L2D84:
    if_var_21              L2DAC, 3, 0xC9
    scan_rate_set_142      0xFF, 0x64    ;= "SaberLeomon"
    give_digimon_143       0xFF, v2    ;= "SaberLeomon"
L2DAC:
    if_var_21              L2DD4, 3, 0xCA
    scan_rate_set_142      0x100, 0x64    ;= "MarinAngemon"
    give_digimon_143       0x100, v2    ;= "MarinAngemon"
L2DD4:
    if_var_21              L2DFC, 3, 0xCB
    scan_rate_set_142      0x101, 0x64    ;= "GigaSeadramon"
    give_digimon_143       0x101, v2    ;= "GigaSeadramon"
L2DFC:
    if_var_21              L2E24, 3, 0xCC
    scan_rate_set_142      0x102, 0x64    ;= "Piedmon"
    give_digimon_143       0x102, v2    ;= "Piedmon"
L2E24:
    if_var_21              L2E4C, 3, 0xCD
    scan_rate_set_142      0x103, 0x64    ;= "Demon"
    give_digimon_143       0x103, v2    ;= "Demon"
L2E4C:
    if_var_21              L2E74, 3, 0xCE
    scan_rate_set_142      0x104, 0x64    ;= "Phoenixmon"
    give_digimon_143       0x104, v2    ;= "Phoenixmon"
L2E74:
    if_var_21              L2E9C, 3, 0xCF
    scan_rate_set_142      0x105, 0x64    ;= "Puppetmon"
    give_digimon_143       0x105, v2    ;= "Puppetmon"
L2E9C:
    if_var_21              L2EC4, 3, 0xD0
    scan_rate_set_142      0x106, 0x64    ;= "Rosemon"
    give_digimon_143       0x106, v2    ;= "Rosemon"
L2EC4:
    if_var_21              L2EEC, 3, 0xD1
    scan_rate_set_142      0x107, 0x64    ;= "WarGreymon"
    give_digimon_143       0x107, v2    ;= "WarGreymon"
L2EEC:
    if_var_21              L2F14, 3, 0xD2
    scan_rate_set_142      0x108, 0x64    ;= "MetalGarurumon"
    give_digimon_143       0x108, v2    ;= "MetalGarurumon"
L2F14:
    if_var_21              L2F3C, 3, 0xD3
    scan_rate_set_142      0x109, 0x64    ;= "Machinedramon"
    give_digimon_143       0x109, v2    ;= "Machinedramon"
L2F3C:
    if_var_21              L2F64, 3, 0xD4
    scan_rate_set_142      0x10A, 0x64    ;= "VNMyotismon"
    give_digimon_143       0x10A, v2    ;= "VNMyotismon"
L2F64:
    if_var_21              L2F8C, 3, 0xD5
    scan_rate_set_142      0x10B, 0x64    ;= "IPDramonDM"
    give_digimon_143       0x10B, v2    ;= "IPDramonDM"
L2F8C:
    if_var_21              L2FB4, 3, 0xD6
    scan_rate_set_142      0x10C, 0x64    ;= "Ghoulmon"
    give_digimon_143       0x10C, v2    ;= "Ghoulmon"
L2FB4:
    if_var_21              L2FDC, 3, 0xD7
    scan_rate_set_142      0x10D, 0x64    ;= "Seraphimon"
    give_digimon_143       0x10D, v2    ;= "Seraphimon"
L2FDC:
    if_var_21              L3004, 3, 0xD8
    scan_rate_set_142      0x10E, 0x64    ;= "HiAndromon"
    give_digimon_143       0x10E, v2    ;= "HiAndromon"
L3004:
    if_var_21              L302C, 3, 0xD9
    scan_rate_set_142      0x10F, 0x64    ;= "Devitamamon"
    give_digimon_143       0x10F, v2    ;= "Devitamamon"
L302C:
    if_var_21              L3054, 3, 0xDA
    scan_rate_set_142      0x110, 0x64    ;= "Cherubimon(G)"
    give_digimon_143       0x110, v2    ;= "Cherubimon(G)"
L3054:
    if_var_21              L307C, 3, 0xDB
    scan_rate_set_142      0x111, 0x64    ;= "Cherubimon(E)"
    give_digimon_143       0x111, v2    ;= "Cherubimon(E)"
L307C:
    if_var_21              L30A4, 3, 0xDC
    scan_rate_set_142      0x112, 0x64    ;= "Gallantmon"
    give_digimon_143       0x112, v2    ;= "Gallantmon"
L30A4:
    if_var_21              L30CC, 3, 0xDD
    scan_rate_set_142      0x113, 0x64    ;= "MegaGargomon"
    give_digimon_143       0x113, v2    ;= "MegaGargomon"
L30CC:
    if_var_21              L30F4, 3, 0xDE
    scan_rate_set_142      0x114, 0x64    ;= "Sakuyamon"
    give_digimon_143       0x114, v2    ;= "Sakuyamon"
L30F4:
    if_var_21              L311C, 3, 0xDF
    scan_rate_set_142      0x115, 0x64    ;= "Diaboromon"
    give_digimon_143       0x115, v2    ;= "Diaboromon"
L311C:
    if_var_21              L3144, 3, 0xE0
    scan_rate_set_142      0x116, 0x64    ;= "Neptunemon"
    give_digimon_143       0x116, v2    ;= "Neptunemon"
L3144:
    if_var_21              L316C, 3, 0xE1
    scan_rate_set_142      0x117, 0x64    ;= "Pukumon"
    give_digimon_143       0x117, v2    ;= "Pukumon"
L316C:
    if_var_21              L3194, 3, 0xE2
    scan_rate_set_142      0x118, 0x64    ;= "Plesiomon"
    give_digimon_143       0x118, v2    ;= "Plesiomon"
L3194:
    if_var_21              L31BC, 3, 0xE3
    scan_rate_set_142      0x119, 0x64    ;= "Boltmon"
    give_digimon_143       0x119, v2    ;= "Boltmon"
L31BC:
    if_var_21              L31E4, 3, 0xE4
    scan_rate_set_142      0x11A, 0x64    ;= "PrinceMamemon"
    give_digimon_143       0x11A, v2    ;= "PrinceMamemon"
L31E4:
    if_var_21              L320C, 3, 0xE5
    scan_rate_set_142      0x11B, 0x64    ;= "Ophanimon"
    give_digimon_143       0x11B, v2    ;= "Ophanimon"
L320C:
    if_var_21              L3234, 3, 0xE6
    scan_rate_set_142      0x11C, 0x64    ;= "Zanbamon"
    give_digimon_143       0x11C, v2    ;= "Zanbamon"
L3234:
    if_var_21              L325C, 3, 0xE7
    scan_rate_set_142      0x11D, 0x64    ;= "Jijimon"
    give_digimon_143       0x11D, v2    ;= "Jijimon"
L325C:
    if_var_21              L3284, 3, 0xE8
    scan_rate_set_142      0x11E, 0x64    ;= "Babamon"
    give_digimon_143       0x11E, v2    ;= "Babamon"
L3284:
    if_var_21              L32AC, 3, 0xE9
    scan_rate_set_142      0x11F, 0x64    ;= "Anubismon"
    give_digimon_143       0x11F, v2    ;= "Anubismon"
L32AC:
    if_var_21              L32D4, 3, 0xEA
    scan_rate_set_142      0x120, 0x64    ;= "Parasimon"
    give_digimon_143       0x120, v2    ;= "Parasimon"
L32D4:
    if_var_21              L32FC, 3, 0xEB
    scan_rate_set_142      0x121, 0x64    ;= "SlashAngemon"
    give_digimon_143       0x121, v2    ;= "SlashAngemon"
L32FC:
    if_var_21              L3324, 3, 0xEC
    scan_rate_set_142      0x122, 0x64    ;= "Eaglemon"
    give_digimon_143       0x122, v2    ;= "Eaglemon"
L3324:
    if_var_21              L334C, 3, 0xED
    scan_rate_set_142      0x123, 0x64    ;= "Dorugoramon"
    give_digimon_143       0x123, v2    ;= "Dorugoramon"
L334C:
    if_var_21              L3374, 3, 0xEE
    scan_rate_set_142      0x124, 0x64    ;= "Beelzemon"
    give_digimon_143       0x124, v2    ;= "Beelzemon"
L3374:
    if_var_21              L339C, 3, 0xEF
    scan_rate_set_142      0x125, 0x64    ;= "BanchoLeomon"
    give_digimon_143       0x125, v2    ;= "BanchoLeomon"
L339C:
    if_var_21              L33C4, 3, 0xF0
    scan_rate_set_142      0x126, 0x64    ;= "Darkdramon"
    give_digimon_143       0x126, v2    ;= "Darkdramon"
L33C4:
    if_var_21              L33EC, 3, 0xF1
    scan_rate_set_142      0x127, 0x64    ;= "Ebemon"
    give_digimon_143       0x127, v2    ;= "Ebemon"
L33EC:
    if_var_21              L3414, 3, 0xF2
    scan_rate_set_142      0x128, 0x64    ;= "Goldramon"
    give_digimon_143       0x128, v2    ;= "Goldramon"
L3414:
    if_var_21              L343C, 3, 0xF3
    scan_rate_set_142      0x129, 0x64    ;= "MESeadramon"
    give_digimon_143       0x129, v2    ;= "MESeadramon"
L343C:
    if_var_21              L3464, 3, 0xF4
    scan_rate_set_142      0x12A, 0x64    ;= "Valkyrimon"
    give_digimon_143       0x12A, v2    ;= "Valkyrimon"
L3464:
    if_var_21              L348C, 3, 0xF5
    scan_rate_set_142      0x12B, 0x64    ;= "Justimon"
    give_digimon_143       0x12B, v2    ;= "Justimon"
L348C:
    if_var_21              L34B4, 3, 0xF6
    scan_rate_set_142      0x12C, 0x64    ;= "Vikemon"
    give_digimon_143       0x12C, v2    ;= "Vikemon"
L34B4:
    if_var_21              L34DC, 3, 0xF7
    scan_rate_set_142      0x12D, 0x64    ;= "BWarGreymon"
    give_digimon_143       0x12D, v2    ;= "BWarGreymon"
L34DC:
    if_var_21              L3504, 3, 0xF8
    scan_rate_set_142      0x12E, 0x64    ;= "GKuwagamon"
    give_digimon_143       0x12E, v2    ;= "GKuwagamon"
L3504:
    if_var_21              L352C, 3, 0xF9
    scan_rate_set_142      0x12F, 0x64    ;= "Pharaohmon"
    give_digimon_143       0x12F, v2    ;= "Pharaohmon"
L352C:
    if_var_21              L3554, 3, 0xFA
    scan_rate_set_142      0x130, 0x64    ;= "Alphamon"
    give_digimon_143       0x130, v2    ;= "Alphamon"
L3554:
    if_var_21              L357C, 3, 0xFB
    scan_rate_set_142      0x131, 0x64    ;= "Magnadramon"
    give_digimon_143       0x131, v2    ;= "Magnadramon"
L357C:
    if_var_21              L35A4, 3, 0xFC
    scan_rate_set_142      0x132, 0x64    ;= "Millenniumon"
    give_digimon_143       0x132, v2    ;= "Millenniumon"
L35A4:
    if_var_21              L35CC, 3, 0xFD
    scan_rate_set_142      0x133, 0x64    ;= "Megidramon"
    give_digimon_143       0x133, v2    ;= "Megidramon"
L35CC:
    if_var_21              L35F4, 3, 0xFE
    scan_rate_set_142      0x134, 0x64    ;= "Kentaurosmon"
    give_digimon_143       0x134, v2    ;= "Kentaurosmon"
L35F4:
    if_var_21              L361C, 3, 0xFF
    scan_rate_set_142      0x135, 0x64    ;= "SNGreymon"
    give_digimon_143       0x135, v2    ;= "SNGreymon"
L361C:
    if_var_21              L3644, 3, 0x100
    scan_rate_set_142      0x136, 0x64    ;= "MRGaogamon"
    give_digimon_143       0x136, v2    ;= "MRGaogamon"
L3644:
    if_var_21              L366C, 3, 0x101
    scan_rate_set_142      0x137, 0x64    ;= "JumboGamemon"
    give_digimon_143       0x137, v2    ;= "JumboGamemon"
L366C:
    if_var_21              L3694, 3, 0x102
    scan_rate_set_142      0x138, 0x64    ;= "Ravemon"
    give_digimon_143       0x138, v2    ;= "Ravemon"
L3694:
    if_var_21              L36BC, 3, 0x103
    scan_rate_set_142      0x139, 0x64    ;= "Chronomon HM"
    give_digimon_143       0x139, v2    ;= "Chronomon HM"
L36BC:
    if_var_21              L36E4, 3, 0x104
    scan_rate_set_142      0x13A, 0x64    ;= "Lilithmon"
    give_digimon_143       0x13A, v2    ;= "Lilithmon"
L36E4:
    if_var_21              L370C, 3, 0x105
    scan_rate_set_142      0x13B, 0x64    ;= "Apollomon"
    give_digimon_143       0x13B, v2    ;= "Apollomon"
L370C:
    if_var_21              L3734, 3, 0x106
    scan_rate_set_142      0x13C, 0x64    ;= "Dianamon"
    give_digimon_143       0x13C, v2    ;= "Dianamon"
L3734:
    if_var_21              L375C, 3, 0x107
    scan_rate_set_142      0x13D, 0x64    ;= "Lotosmon"
    give_digimon_143       0x13D, v2    ;= "Lotosmon"
L375C:
    if_var_21              L3784, 3, 0x108
    scan_rate_set_142      0x13E, 0x64    ;= "DSGreymon"
    give_digimon_143       0x13E, v2    ;= "DSGreymon"
L3784:
    if_var_21              L37AC, 3, 0x109
    scan_rate_set_142      0x13F, 0x64    ;= "DMGaogamon"
    give_digimon_143       0x13F, v2    ;= "DMGaogamon"
L37AC:
    if_var_21              L37D4, 3, 0x10A
    scan_rate_set_142      0x140, 0x64    ;= "ArgomonM"
    give_digimon_143       0x140, v2    ;= "ArgomonM"
L37D4:
    if_var_21              L37FC, 3, 0x10B
    scan_rate_set_142      0x141, 0x64    ;= "Minervamon"
    give_digimon_143       0x141, v2    ;= "Minervamon"
L37FC:
    if_var_21              L3824, 3, 0x10C
    scan_rate_set_142      0x142, 0x64    ;= "Leopardmon"
    give_digimon_143       0x142, v2    ;= "Leopardmon"
L3824:
    if_var_21              L384C, 3, 0x10D
    scan_rate_set_142      0x143, 0x64    ;= "Spinomon"
    give_digimon_143       0x143, v2    ;= "Spinomon"
L384C:
    if_var_21              L3874, 3, 0x10E
    scan_rate_set_142      0x144, 0x64    ;= "Merukimon"
    give_digimon_143       0x144, v2    ;= "Merukimon"
L3874:
    if_var_21              L389C, 3, 0x10F
    scan_rate_set_142      0x145, 0x64    ;= "Gaiomon"
    give_digimon_143       0x145, v2    ;= "Gaiomon"
L389C:
    if_var_21              L38C4, 3, 0x110
    scan_rate_set_142      0x146, 0x64    ;= "GranDracmon"
    give_digimon_143       0x146, v2    ;= "GranDracmon"
L38C4:
    if_var_21              L38EC, 3, 0x111
    scan_rate_set_142      0x147, 0x64    ;= "AIrismon"
    give_digimon_143       0x147, v2    ;= "AIrismon"
L38EC:
    if_var_21              L3914, 3, 0x112
    scan_rate_set_142      0x148, 0x64    ;= "AGarurumon"
    give_digimon_143       0x148, v2    ;= "AGarurumon"
L3914:
    if_var_21              L393C, 3, 0x113
    scan_rate_set_142      0x149, 0x64    ;= "AMTheriumon"
    give_digimon_143       0x149, v2    ;= "AMTheriumon"
L393C:
    if_var_21              L3964, 3, 0x114
    scan_rate_set_142      0x14A, 0x64    ;= "AGreymon"
    give_digimon_143       0x14A, v2    ;= "AGreymon"
L3964:
    if_var_21              L398C, 3, 0x115
    scan_rate_set_142      0x14B, 0x64    ;= "AMermaidmon"
    give_digimon_143       0x14B, v2    ;= "AMermaidmon"
L398C:
    if_var_21              L39B4, 3, 0x116
    scan_rate_set_142      0x14C, 0x64    ;= "AWisemon"
    give_digimon_143       0x14C, v2    ;= "AWisemon"
L39B4:
    if_var_21              L39DC, 3, 0x117
    scan_rate_set_142      0x14D, 0x64    ;= "ASphinxmon"
    give_digimon_143       0x14D, v2    ;= "ASphinxmon"
L39DC:
    if_var_21              L3A04, 3, 0x118
    scan_rate_set_142      0x14E, 0x64    ;= "ATroiamon"
    give_digimon_143       0x14E, v2    ;= "ATroiamon"
L3A04:
    if_var_21              L3A2C, 3, 0x119
    scan_rate_set_142      0x14F, 0x64    ;= "ABeatmon"
    give_digimon_143       0x14F, v2    ;= "ABeatmon"
L3A2C:
    if_var_21              L3A54, 3, 0x11A
    scan_rate_set_142      0x150, 0x64    ;= "AVolcamon"
    give_digimon_143       0x150, v2    ;= "AVolcamon"
L3A54:
    if_var_21              L3A7C, 3, 0x11B
    scan_rate_set_142      0x151, 0x64    ;= "UFVeedramon"
    give_digimon_143       0x151, v2    ;= "UFVeedramon"
L3A7C:
    if_var_21              L3AA4, 3, 0x11C
    scan_rate_set_142      0x152, 0x64    ;= "Craniamon"
    give_digimon_143       0x152, v2    ;= "Craniamon"
L3AA4:
    if_var_21              L3ACC, 3, 0x11D
    scan_rate_set_142      0x153, 0x64    ;= "Barbamon"
    give_digimon_143       0x153, v2    ;= "Barbamon"
L3ACC:
    if_var_21              L3AF4, 3, 0x11E
    scan_rate_set_142      0x154, 0x64    ;= "TGVespamon"
    give_digimon_143       0x154, v2    ;= "TGVespamon"
L3AF4:
    if_var_21              L3B1C, 3, 0x11F
    scan_rate_set_142      0x155, 0x64    ;= "Dynasmon"
    give_digimon_143       0x155, v2    ;= "Dynasmon"
L3B1C:
    if_var_21              L3B44, 3, 0x120
    scan_rate_set_142      0x156, 0x64    ;= "Crusadermon"
    give_digimon_143       0x156, v2    ;= "Crusadermon"
L3B44:
    if_var_21              L3B6C, 3, 0x121
    scan_rate_set_142      0x157, 0x64    ;= "Examon"
    give_digimon_143       0x157, v2    ;= "Examon"
L3B6C:
    if_var_21              L3B94, 3, 0x122
    scan_rate_set_142      0x158, 0x64    ;= "Omnimon"
    give_digimon_143       0x158, v2    ;= "Omnimon"
L3B94:
    if_var_21              L3BBC, 3, 0x123
    scan_rate_set_142      0x159, 0x64    ;= "IPDramon FM"
    give_digimon_143       0x159, v2    ;= "IPDramon FM"
L3BBC:
    if_var_21              L3BE4, 3, 0x124
    scan_rate_set_142      0x15A, 0x64    ;= "IPDramon PM"
    give_digimon_143       0x15A, v2    ;= "IPDramon PM"
L3BE4:
    if_var_21              L3C0C, 3, 0x125
    scan_rate_set_142      0x15B, 0x64    ;= "Gallantmon CM"
    give_digimon_143       0x15B, v2    ;= "Gallantmon CM"
L3C0C:
    if_var_21              L3C34, 3, 0x126
    scan_rate_set_142      0x15C, 0x64    ;= "Armagemon"
    give_digimon_143       0x15C, v2    ;= "Armagemon"
L3C34:
    if_var_21              L3C5C, 3, 0x127
    scan_rate_set_142      0x15D, 0x64    ;= "MMyotismon"
    give_digimon_143       0x15D, v2    ;= "MMyotismon"
L3C5C:
    if_var_21              L3C84, 3, 0x128
    scan_rate_set_142      0x15E, 0x64    ;= "Apocalymon"
    give_digimon_143       0x15E, v2    ;= "Apocalymon"
L3C84:
    if_var_21              L3CAC, 3, 0x129
    scan_rate_set_142      0x15F, 0x64    ;= "ZdMilleniummon"
    give_digimon_143       0x15F, v2    ;= "ZdMilleniummon"
L3CAC:
    if_var_21              L3CD4, 3, 0x12A
    scan_rate_set_142      0x160, 0x64    ;= "CGallantmon"
    give_digimon_143       0x160, v2    ;= "CGallantmon"
L3CD4:
    if_var_21              L3CFC, 3, 0x12B
    scan_rate_set_142      0x161, 0x64    ;= "Susanoomon"
    give_digimon_143       0x161, v2    ;= "Susanoomon"
L3CFC:
    if_var_21              L3D24, 3, 0x12C
    scan_rate_set_142      0x162, 0x64    ;= "MMillenniummon"
    give_digimon_143       0x162, v2    ;= "MMillenniummon"
L3D24:
    if_var_21              L3D4C, 3, 0x12D
    scan_rate_set_142      0x163, 0x64    ;= "Varodurumon"
    give_digimon_143       0x163, v2    ;= "Varodurumon"
L3D4C:
    if_var_21              L3D74, 3, 0x12E
    scan_rate_set_142      0x164, 0x64    ;= "SGreymon BM"
    give_digimon_143       0x164, v2    ;= "SGreymon BM"
L3D74:
    if_var_21              L3D9C, 3, 0x12F
    scan_rate_set_142      0x165, 0x64    ;= "SGreymon RM"
    give_digimon_143       0x165, v2    ;= "SGreymon RM"
L3D9C:
    if_var_21              L3DC4, 3, 0x130
    scan_rate_set_142      0x166, 0x64    ;= "MGaogamon BM"
    give_digimon_143       0x166, v2    ;= "MGaogamon BM"
L3DC4:
    if_var_21              L3DEC, 3, 0x131
    scan_rate_set_142      0x167, 0x64    ;= "Ravemon BM"
    give_digimon_143       0x167, v2    ;= "Ravemon BM"
L3DEC:
    if_var_21              L3E14, 3, 0x132
    scan_rate_set_142      0x168, 0x64    ;= "Beelzemon BM"
    give_digimon_143       0x168, v2    ;= "Beelzemon BM"
L3E14:
    if_var_21              L3E3C, 3, 0x133
    scan_rate_set_142      0x169, 0x64    ;= "Rosemon BM"
    give_digimon_143       0x169, v2    ;= "Rosemon BM"
L3E3C:
    if_var_21              L3E64, 3, 0x134
    scan_rate_set_142      0x16A, 0x64    ;= "Chaosmon"
    give_digimon_143       0x16A, v2    ;= "Chaosmon"
L3E64:
    if_var_21              L3E8C, 3, 0x135
    scan_rate_set_142      0x16B, 0x64    ;= "Azulongmon"
    give_digimon_143       0x16B, v2    ;= "Azulongmon"
L3E8C:
    if_var_21              L3EB4, 3, 0x136
    scan_rate_set_142      0x16C, 0x64    ;= "Baihumon"
    give_digimon_143       0x16C, v2    ;= "Baihumon"
L3EB4:
    if_var_21              L3EDC, 3, 0x137
    scan_rate_set_142      0x16D, 0x64    ;= "Zhuqiaomon"
    give_digimon_143       0x16D, v2    ;= "Zhuqiaomon"
L3EDC:
    if_var_21              L3F04, 3, 0x138
    scan_rate_set_142      0x16E, 0x64    ;= "Ebonwumon"
    give_digimon_143       0x16E, v2    ;= "Ebonwumon"
L3F04:
    if_var_21              L3F2C, 3, 0x139
    scan_rate_set_142      0x16F, 0x64    ;= "Aegisdramon"
    give_digimon_143       0x16F, v2    ;= "Aegisdramon"
L3F2C:
    if_var_21              L3F40, 3, 0x13A
    party_clear_147
L3F40:
    party_add_145
    digimon_set_level_157  0x64
    control_on_57
    set_handler_55         0
    ret_7
L3F5C:
    set_handler_55         L3F68
    exit_0
L3F68:
    control_off_58
    control_off_58
    give_item_121          0x31, 0x63    ;= "Omnimon Blade"
    give_item_121          0x54, 0x63    ;= "Mjolnir"
    give_item_121          0x43, 0x63    ;= "Gungnir"
    give_item_121          0xA1, 0x63    ;= "Tentacle Guard"
    give_item_121          0x17, 0x63    ;= "EXP8000"
    wait_frames_11         0x78
    control_on_57
    set_handler_55         0
    ret_7
L3FC4:
    set_handler_55         L3FD0
    exit_0
L3FD0:
    control_off_58
    control_off_58
    if_var_21              L3FF4, 1, 0
    give_item_121          0x11E, v0    ;= "Armadillomon"
L3FF4:
    if_var_21              L4010, 1, 1
    give_item_121          0x11F, v0    ;= "Kamemon"
L4010:
    if_var_21              L402C, 1, 2
    give_item_121          0x120, v0    ;= "Kokuwamon"
L402C:
    if_var_21              L4048, 1, 3
    give_item_121          0x121, v0    ;= "Greymon"
L4048:
    if_var_21              L4064, 1, 4
    give_item_121          0x122, v0    ;= "Devimon"
L4064:
    if_var_21              L4080, 1, 5
    give_item_121          0x123, v0    ;= "Airdramon"
L4080:
    if_var_21              L409C, 1, 6
    give_item_121          0x124, v0    ;= "Kabuterimon"
L409C:
    if_var_21              L40B8, 1, 7
    give_item_121          0x125, v0    ;= "Garurumon"
L40B8:
    if_var_21              L40D4, 1, 8
    give_item_121          0x126, v0    ;= "Angemon"
L40D4:
    if_var_21              L40F0, 1, 9
    give_item_121          0x127, v0    ;= "Ogremon"
L40F0:
    if_var_21              L410C, 1, 0xA
    give_item_121          0x128, v0    ;= "Leomon"
L410C:
    if_var_21              L4128, 1, 0xB
    give_item_121          0x129, v0    ;= "Gatomon"
L4128:
    if_var_21              L4144, 1, 0xC
    give_item_121          0x12A, v0    ;= "Wizardmon"
L4144:
    if_var_21              L4160, 1, 0xD
    give_item_121          0x12B, v0    ;= "Togemon"
L4160:
    if_var_21              L417C, 1, 0xE
    give_item_121          0x12C, v0    ;= "Guardromon"
L417C:
    if_var_21              L4198, 1, 0xF
    give_item_121          0x12D, v0    ;= "ExVeemon"
L4198:
    if_var_21              L41B4, 1, 0x10
    give_item_121          0x12E, v0    ;= "Stingmon"
L41B4:
    if_var_21              L41D0, 1, 0x11
    give_item_121          0x12F, v0    ;= "Birdramon"
L41D0:
    if_var_21              L41EC, 1, 0x12
    give_item_121          0x130, v0    ;= "Ankylomon"
L41EC:
    if_var_21              L4208, 1, 0x13
    give_item_121          0x131, v0    ;= "Gargomon"
L4208:
    if_var_21              L4224, 1, 0x14
    give_item_121          0x132, v0    ;= "Kyuubimon"
L4224:
    if_var_21              L4240, 1, 0x15
    give_item_121          0x133, v0    ;= "Aquilamon"
L4240:
    if_var_21              L425C, 1, 0x16
    give_item_121          0x134, v0    ;= "Reppamon"
L425C:
    if_var_21              L4278, 1, 0x17
    give_item_121          0x135, v0    ;= "Sunflowmon"
L4278:
    if_var_21              L4294, 1, 0x18
    give_item_121          0x136, v0    ;= "Sangloupmon"
L4294:
    if_var_21              L42B0, 1, 0x19
    give_item_121          0x137, v0    ;= "Coelamon"
L42B0:
    if_var_21              L42CC, 1, 0x1A
    give_item_121          0x138, v0    ;= "Frigimon"
L42CC:
    if_var_21              L42E8, 1, 0x1B
    give_item_121          0x139, v0    ;= "Woodmon"
L42E8:
    if_var_21              L4304, 1, 0x1C
    give_item_121          0x13A, v0    ;= "Ninjamon"
L4304:
    if_var_21              L4320, 1, 0x1D
    give_item_121          0x13B, v0    ;= "Clockmon"
L4320:
    if_var_21              L433C, 1, 0x1E
    give_item_121          0x13C, v0    ;= "Tankmon"
L433C:
    if_var_21              L4358, 1, 0x1F
    give_item_121          0x13D, v0    ;= "Deputymon"
L4358:
    if_var_21              L4374, 1, 0x20
    give_item_121          0x13E, v0    ;= "Veedramon"
L4374:
    if_var_21              L4390, 1, 0x21
    give_item_121          0x13F, v0    ;= "Firamon"
L4390:
    if_var_21              L43AC, 1, 0x22
    give_item_121          0x140, v0    ;= "Lekismon"
L43AC:
    if_var_21              L43C8, 1, 0x23
    give_item_121          0x141, v0    ;= "Strikedramon"
L43C8:
    if_var_21              L43E4, 1, 0x24
    give_item_121          0x142, v0    ;= "Buraimon"
L43E4:
    if_var_21              L4400, 1, 0x25
    give_item_121          0x143, v0    ;= "MetalGreymon"
L4400:
    if_var_21              L441C, 1, 0x26
    give_item_121          0x144, v0    ;= "Monzaemon"
L441C:
    if_var_21              L4438, 1, 0x27
    give_item_121          0x145, v0    ;= "SkullGreymon"
L4438:
    if_var_21              L4454, 1, 0x28
    give_item_121          0x146, v0    ;= "MetalMamemon"
L4454:
    if_var_21              L4470, 1, 0x29
    give_item_121          0x147, v0    ;= "Andromon"
L4470:
    if_var_21              L448C, 1, 0x2A
    give_item_121          0x148, v0    ;= "Piximon"
L448C:
    if_var_21              L44A8, 1, 0x2B
    give_item_121          0x149, v0    ;= "Digitamamon"
L44A8:
    if_var_21              L44C4, 1, 0x2C
    give_item_121          0x14A, v0    ;= "Okuwamon"
L44C4:
    if_var_21              L44E0, 1, 0x2D
    give_item_121          0x14B, v0    ;= "Angewomon"
L44E0:
    if_var_21              L44FC, 1, 0x2E
    give_item_121          0x14C, v0    ;= "MegaSeadramon"
L44FC:
    if_var_21              L4518, 1, 0x2F
    give_item_121          0x14D, v0    ;= "Dragomon"
L4518:
    if_var_21              L4534, 1, 0x30
    give_item_121          0x14E, v0    ;= "WereGarurumon (Black)"
L4534:
    if_var_21              L4550, 1, 0x31
    give_item_121          0x14F, v0    ;= "Myotismon"
L4550:
    if_var_21              L456C, 1, 0x32
    give_item_121          0x150, v0    ;= "LadyDevimon"
L456C:
    if_var_21              L4588, 1, 0x33
    give_item_121          0x151, v0    ;= "Garudamon"
L4588:
    if_var_21              L45A4, 1, 0x34
    give_item_121          0x152, v0    ;= "Lillymon"
L45A4:
    if_var_21              L45C0, 1, 0x35
    give_item_121          0x153, v0    ;= "MegaKabuterimon (Red)"
L45C0:
    if_var_21              L45DC, 1, 0x36
    give_item_121          0x154, v0    ;= "MagnaAngemon"
L45DC:
    if_var_21              L45F8, 1, 0x37
    give_item_121          0x155, v0    ;= "Paildramon α"
L45F8:
    if_var_21              L4614, 1, 0x38
    give_item_121          0x156, v0    ;= "Paildramon β"
L4614:
    if_var_21              L4630, 1, 0x39
    give_item_121          0x157, v0    ;= "Dinobeemon α"
L4630:
    if_var_21              L464C, 1, 0x3A
    give_item_121          0x158, v0    ;= "Dinobeemon β"
L464C:
    if_var_21              L4668, 1, 0x3B
    give_item_121          0x159, v0    ;= "Antylamon"
L4668:
    if_var_21              L4684, 1, 0x3C
    give_item_121          0x15A, v0    ;= "Arukenimon"
L4684:
    if_var_21              L46A0, 1, 0x3D
    give_item_121          0x15B, v0    ;= "WarGrowlmon"
L46A0:
    if_var_21              L46BC, 1, 0x3E
    give_item_121          0x15C, v0    ;= "Rapidmon"
L46BC:
    if_var_21              L46D8, 1, 0x3F
    give_item_121          0x15D, v0    ;= "Infermon"
L46D8:
    if_var_21              L46F4, 1, 0x40
    give_item_121          0x15E, v0    ;= "Dorugreymon"
L46F4:
    if_var_21              L4710, 1, 0x41
    give_item_121          0x15F, v0    ;= "Kimeramon α"
L4710:
    if_var_21              L472C, 1, 0x42
    give_item_121          0x160, v0    ;= "Kimeramon β"
L472C:
    if_var_21              L4748, 1, 0x43
    give_item_121          0x161, v0    ;= "Silphymon α"
L4748:
    if_var_21              L4764, 1, 0x44
    give_item_121          0x162, v0    ;= "Silphymon β"
L4764:
    if_var_21              L4780, 1, 0x45
    give_item_121          0x163, v0    ;= "SuperStarmon"
L4780:
    if_var_21              L479C, 1, 0x46
    give_item_121          0x164, v0    ;= "Zudomon"
L479C:
    if_var_21              L47B8, 1, 0x47
    give_item_121          0x165, v0    ;= "Mamemon"
L47B8:
    if_var_21              L47D4, 1, 0x48
    give_item_121          0x166, v0    ;= "RizeGreymon"
L47D4:
    if_var_21              L47F0, 1, 0x49
    give_item_121          0x167, v0    ;= "MachGaogamon"
L47F0:
    if_var_21              L480C, 1, 0x4A
    give_item_121          0x168, v0    ;= "Lilamon"
L480C:
    if_var_21              L4828, 1, 0x4B
    give_item_121          0x169, v0    ;= "Lucemon FM α"
L4828:
    if_var_21              L4844, 1, 0x4C
    give_item_121          0x16A, v0    ;= "Lucemon FM β"
L4844:
    if_var_21              L4860, 1, 0x4D
    give_item_121          0x16B, v0    ;= "MetalTyranomon"
L4860:
    if_var_21              L487C, 1, 0x4E
    give_item_121          0x16C, v0    ;= "ExTyranomon"
L487C:
    if_var_21              L4898, 1, 0x4F
    give_item_121          0x16D, v0    ;= "AeroVeedramon"
L4898:
    if_var_21              L48B4, 1, 0x50
    give_item_121          0x16E, v0    ;= "Shawjamon"
L48B4:
    if_var_21              L48D0, 1, 0x51
    give_item_121          0x16F, v0    ;= "Yatagaramon"
L48D0:
    if_var_21              L48EC, 1, 0x52
    give_item_121          0x170, v0    ;= "Flaremon"
L48EC:
    if_var_21              L4908, 1, 0x53
    give_item_121          0x171, v0    ;= "Crescemon"
L4908:
    if_var_21              L4924, 1, 0x54
    give_item_121          0x172, v0    ;= "Argomon Ultimate"
L4924:
    if_var_21              L4940, 1, 0x55
    give_item_121          0x173, v0    ;= "Shakkoumon α"
L4940:
    if_var_21              L495C, 1, 0x56
    give_item_121          0x174, v0    ;= "Shakkoumon β"
L495C:
    if_var_21              L4978, 1, 0x57
    give_item_121          0x175, v0    ;= "WaruSeadramon"
L4978:
    if_var_21              L4994, 1, 0x58
    give_item_121          0x176, v0    ;= "SkullBaluchimon"
L4994:
    if_var_21              L49B0, 1, 0x59
    give_item_121          0x177, v0    ;= "Grademon"
L49B0:
    if_var_21              L49CC, 1, 0x5A
    give_item_121          0x178, v0    ;= "MasterTyranomon"
L49CC:
    if_var_21              L49E8, 1, 0x5B
    give_item_121          0x179, v0    ;= "Wisemon"
L49E8:
    if_var_21              L4A04, 1, 0x5C
    give_item_121          0x17A, v0    ;= "Mermaidmon"
L4A04:
    if_var_21              L4A20, 1, 0x5D
    give_item_121          0x17B, v0    ;= "Butenmon"
L4A20:
    if_var_21              L4A3C, 1, 0x5E
    give_item_121          0x17C, v0    ;= "HerculesKabuterimon"
L4A3C:
    if_var_21              L4A58, 1, 0x5F
    give_item_121          0x17D, v0    ;= "SaberLeomon"
L4A58:
    if_var_21              L4A74, 1, 0x60
    give_item_121          0x17E, v0    ;= "GigaSeadramon"
L4A74:
    if_var_21              L4A90, 1, 0x61
    give_item_121          0x17F, v0    ;= "Piedmon"
L4A90:
    if_var_21              L4AAC, 1, 0x62
    give_item_121          0x180, v0    ;= "Phoenixmon"
L4AAC:
    if_var_21              L4AC8, 1, 0x63
    give_item_121          0x181, v0    ;= "Puppetmon"
L4AC8:
    if_var_21              L4AE4, 1, 0x64
    give_item_121          0x182, v0    ;= "WarGreymon"
L4AE4:
    if_var_21              L4B00, 1, 0x65
    give_item_121          0x183, v0    ;= "MetalGarurumon"
L4B00:
    if_var_21              L4B1C, 1, 0x66
    give_item_121          0x184, v0    ;= "Machinedramon α"
L4B1C:
    if_var_21              L4B38, 1, 0x67
    give_item_121          0x185, v0    ;= "Machinedramon β"
L4B38:
    if_var_21              L4B54, 1, 0x68
    give_item_121          0x186, v0    ;= "Ghoulmon"
L4B54:
    if_var_21              L4B70, 1, 0x69
    give_item_121          0x187, v0    ;= "Seraphimon"
L4B70:
    if_var_21              L4B8C, 1, 0x6A
    give_item_121          0x188, v0    ;= "Hi-Andromon"
L4B8C:
    if_var_21              L4BA8, 1, 0x6B
    give_item_121          0x189, v0    ;= "Cherubimon (Good)"
L4BA8:
    if_var_21              L4BC4, 1, 0x6C
    give_item_121          0x18A, v0    ;= "Gallantmon"
L4BC4:
    if_var_21              L4BE0, 1, 0x6D
    give_item_121          0x18B, v0    ;= "MegaGargomon"
L4BE0:
    if_var_21              L4BFC, 1, 0x6E
    give_item_121          0x18C, v0    ;= "Sakuyamon"
L4BFC:
    if_var_21              L4C18, 1, 0x6F
    give_item_121          0x18D, v0    ;= "Diaboromon"
L4C18:
    if_var_21              L4C34, 1, 0x70
    give_item_121          0x18E, v0    ;= "Neptunemon"
L4C34:
    if_var_21              L4C50, 1, 0x71
    give_item_121          0x18F, v0    ;= "PrinceMamemon"
L4C50:
    if_var_21              L4C6C, 1, 0x72
    give_item_121          0x190, v0    ;= "Ophanimon"
L4C6C:
    if_var_21              L4C88, 1, 0x73
    give_item_121          0x191, v0    ;= "Zanbamon"
L4C88:
    if_var_21              L4CA4, 1, 0x74
    give_item_121          0x192, v0    ;= "Anubismon"
L4CA4:
    if_var_21              L4CC0, 1, 0x75
    give_item_121          0x193, v0    ;= "SlashAngemon"
L4CC0:
    if_var_21              L4CDC, 1, 0x76
    give_item_121          0x194, v0    ;= "Eaglemon"
L4CDC:
    if_var_21              L4CF8, 1, 0x77
    give_item_121          0x195, v0    ;= "Dorugoramon"
L4CF8:
    if_var_21              L4D14, 1, 0x78
    give_item_121          0x196, v0    ;= "Beelzemon"
L4D14:
    if_var_21              L4D30, 1, 0x79
    give_item_121          0x197, v0    ;= "BanchoLeomon"
L4D30:
    if_var_21              L4D4C, 1, 0x7A
    give_item_121          0x198, v0    ;= "Darkdramon"
L4D4C:
    if_var_21              L4D68, 1, 0x7B
    give_item_121          0x199, v0    ;= "Goldramon"
L4D68:
    if_var_21              L4D84, 1, 0x7C
    give_item_121          0x19A, v0    ;= "MetalSeadramon"
L4D84:
    if_var_21              L4DA0, 1, 0x7D
    give_item_121          0x19B, v0    ;= "Justimon"
L4DA0:
    if_var_21              L4DBC, 1, 0x7E
    give_item_121          0x19C, v0    ;= "Vikemon"
L4DBC:
    if_var_21              L4DD8, 1, 0x7F
    give_item_121          0x19D, v0    ;= "GranKuwagamon"
L4DD8:
    if_var_21              L4DF4, 1, 0x80
    give_item_121          0x19E, v0    ;= "Alphamon"
L4DF4:
    if_var_21              L4E10, 1, 0x81
    give_item_121          0x19F, v0    ;= "Magnadramon"
L4E10:
    if_var_21              L4E2C, 1, 0x82
    give_item_121          0x1A0, v0    ;= "Millenniummon α"
L4E2C:
    if_var_21              L4E48, 1, 0x83
    give_item_121          0x1A1, v0    ;= "Millenniummon β"
L4E48:
    if_var_21              L4E64, 1, 0x84
    give_item_121          0x1A2, v0    ;= "Kentaurosmon"
L4E64:
    if_var_21              L4E80, 1, 0x85
    give_item_121          0x1A3, v0    ;= "ShineGreymon"
L4E80:
    if_var_21              L4E9C, 1, 0x86
    give_item_121          0x1A4, v0    ;= "MirageGaogamon"
L4E9C:
    if_var_21              L4EB8, 1, 0x87
    give_item_121          0x1A5, v0    ;= "JumboGamemon"
L4EB8:
    if_var_21              L4ED4, 1, 0x88
    give_item_121          0x1A6, v0    ;= "Chronomon HM α"
L4ED4:
    if_var_21              L4EF0, 1, 0x89
    give_item_121          0x1A7, v0    ;= "Chronomon HM β"
L4EF0:
    if_var_21              L4F0C, 1, 0x8A
    give_item_121          0x1A8, v0    ;= "Lilithmon"
L4F0C:
    if_var_21              L4F28, 1, 0x8B
    give_item_121          0x1A9, v0    ;= "Apollomon"
L4F28:
    if_var_21              L4F44, 1, 0x8C
    give_item_121          0x1AA, v0    ;= "Dianamon"
L4F44:
    if_var_21              L4F60, 1, 0x8D
    give_item_121          0x1AB, v0    ;= "Lotosmon"
L4F60:
    if_var_21              L4F7C, 1, 0x8E
    give_item_121          0x1AC, v0    ;= "Minervamon"
L4F7C:
    if_var_21              L4F98, 1, 0x8F
    give_item_121          0x1AD, v0    ;= "Leopardmon"
L4F98:
    if_var_21              L4FB4, 1, 0x90
    give_item_121          0x1AE, v0    ;= "Spinomon"
L4FB4:
    if_var_21              L4FD0, 1, 0x91
    give_item_121          0x1AF, v0    ;= "Merukimon"
L4FD0:
    if_var_21              L4FEC, 1, 0x92
    give_item_121          0x1B0, v0    ;= "Gaiomon"
L4FEC:
    if_var_21              L5008, 1, 0x93
    give_item_121          0x1B1, v0    ;= "GranDracmon"
L5008:
    if_var_21              L5024, 1, 0x94
    give_item_121          0x1B2, v0    ;= "AncientKazemon"
L5024:
    if_var_21              L5040, 1, 0x95
    give_item_121          0x1B3, v0    ;= "AncientGarurumon"
L5040:
    if_var_21              L505C, 1, 0x96
    give_item_121          0x1B4, v0    ;= "AncientMegatheriummon"
L505C:
    if_var_21              L5078, 1, 0x97
    give_item_121          0x1B5, v0    ;= "AncientGreymon"
L5078:
    if_var_21              L5094, 1, 0x98
    give_item_121          0x1B6, v0    ;= "AncientMermaidmon"
L5094:
    if_var_21              L50B0, 1, 0x99
    give_item_121          0x1B7, v0    ;= "AncientWisemon"
L50B0:
    if_var_21              L50CC, 1, 0x9A
    give_item_121          0x1B8, v0    ;= "AncientSphinxmon"
L50CC:
    if_var_21              L50E8, 1, 0x9B
    give_item_121          0x1B9, v0    ;= "AncientTroiamon α"
L50E8:
    if_var_21              L5104, 1, 0x9C
    give_item_121          0x1BA, v0    ;= "AncientTroiamon β"
L5104:
    if_var_21              L5120, 1, 0x9D
    give_item_121          0x1BB, v0    ;= "AncientBeetlemon α"
L5120:
    if_var_21              L513C, 1, 0x9E
    give_item_121          0x1BC, v0    ;= "AncientBeetlemon β"
L513C:
    if_var_21              L5158, 1, 0x9F
    give_item_121          0x1BD, v0    ;= "AncientVolcanomon"
L5158:
    if_var_21              L5174, 1, 0xA0
    give_item_121          0x1BE, v0    ;= "UlforceVeedramon α"
L5174:
    if_var_21              L5190, 1, 0xA1
    give_item_121          0x1BF, v0    ;= "UlforceVeedramon β"
L5190:
    if_var_21              L51AC, 1, 0xA2
    give_item_121          0x1C0, v0    ;= "Craniamon"
L51AC:
    if_var_21              L51C8, 1, 0xA3
    give_item_121          0x1C1, v0    ;= "Barbamon"
L51C8:
    if_var_21              L51E4, 1, 0xA4
    give_item_121          0x1C2, v0    ;= "TigerVespamon"
L51E4:
    if_var_21              L5200, 1, 0xA5
    give_item_121          0x1C3, v0    ;= "Dynasmon"
L5200:
    if_var_21              L521C, 1, 0xA6
    give_item_121          0x1C4, v0    ;= "Crusadermon"
L521C:
    if_var_21              L5238, 1, 0xA7
    give_item_121          0x1C5, v0    ;= "Examon"
L5238:
    if_var_21              L5254, 1, 0xA8
    give_item_121          0x1C6, v0    ;= "Omnimon α"
L5254:
    if_var_21              L5270, 1, 0xA9
    give_item_121          0x1C7, v0    ;= "Omnimon β"
L5270:
    if_var_21              L528C, 1, 0xAA
    give_item_121          0x1C8, v0    ;= "Imperialdramon PM α"
L528C:
    if_var_21              L52A8, 1, 0xAB
    give_item_121          0x1C9, v0    ;= "Imperialdramon PM β"
L52A8:
    if_var_21              L52C4, 1, 0xAC
    give_item_121          0x1CA, v0    ;= "Gallantmon CM α"
L52C4:
    if_var_21              L52E0, 1, 0xAD
    give_item_121          0x1CB, v0    ;= "Gallantmon CM β"
L52E0:
    if_var_21              L52FC, 1, 0xAE
    give_item_121          0x1CC, v0    ;= "Armageddemon α"
L52FC:
    if_var_21              L5318, 1, 0xAF
    give_item_121          0x1CD, v0    ;= "Armageddemon β"
L5318:
    if_var_21              L5334, 1, 0xB0
    give_item_121          0x1CE, v0    ;= "MaloMyotismon α"
L5334:
    if_var_21              L5350, 1, 0xB1
    give_item_121          0x1CF, v0    ;= "MaloMyotismon β"
L5350:
    if_var_21              L536C, 1, 0xB2
    give_item_121          0x1D0, v0    ;= "Apocalymon α"
L536C:
    if_var_21              L5388, 1, 0xB3
    give_item_121          0x1D1, v0    ;= "Apocalymon β"
L5388:
    if_var_21              L53A4, 1, 0xB4
    give_item_121          0x1D2, v0    ;= "ＺeedMillenniummon"
L53A4:
    if_var_21              L53C0, 1, 0xB5
    give_item_121          0x1D3, v0    ;= "Susanoomon α"
L53C0:
    if_var_21              L53DC, 1, 0xB6
    give_item_121          0x1D4, v0    ;= "Susanoomon β"
L53DC:
    if_var_21              L53F8, 1, 0xB7
    give_item_121          0x1D5, v0    ;= "Varodurumon"
L53F8:
    if_var_21              L5414, 1, 0xB8
    give_item_121          0x1D6, v0    ;= "ShineGreymon BM α"
L5414:
    if_var_21              L5430, 1, 0xB9
    give_item_121          0x1D7, v0    ;= "ShineGreymon BM β"
L5430:
    if_var_21              L544C, 1, 0xBA
    give_item_121          0x1D8, v0    ;= "MirageGaogamon BM α"
L544C:
    if_var_21              L5468, 1, 0xBB
    give_item_121          0x1D9, v0    ;= "MirageGaogamon BM β"
L5468:
    if_var_21              L5484, 1, 0xBC
    give_item_121          0x1DA, v0    ;= "Ravemon BM"
L5484:
    if_var_21              L54A0, 1, 0xBD
    give_item_121          0x1DB, v0    ;= "Beelzemon BM α"
L54A0:
    if_var_21              L54BC, 1, 0xBE
    give_item_121          0x1DC, v0    ;= "Beelzemon BM β"
L54BC:
    if_var_21              L54D8, 1, 0xBF
    give_item_121          0x1DD, v0    ;= "Rosemon BM"
L54D8:
    if_var_21              L54F4, 1, 0xC0
    give_item_121          0x1DE, v0    ;= "Chaosmon α"
L54F4:
    if_var_21              L5510, 1, 0xC1
    give_item_121          0x1DF, v0    ;= "Chaosmon β"
L5510:
    if_var_21              L552C, 1, 0xC2
    give_item_121          0x1E0, v0    ;= "Azulongmon α"
L552C:
    if_var_21              L5548, 1, 0xC3
    give_item_121          0x1E1, v0    ;= "Azulongmon β"
L5548:
    if_var_21              L5564, 1, 0xC4
    give_item_121          0x1E2, v0    ;= "Baihumon"
L5564:
    if_var_21              L5580, 1, 0xC5
    give_item_121          0x1E3, v0    ;= "Zhuqiaomon"
L5580:
    if_var_21              L559C, 1, 0xC6
    give_item_121          0x1E4, v0    ;= "Ebonwumon α"
L559C:
    if_var_21              L55B8, 1, 0xC7
    give_item_121          0x1E5, v0    ;= "Ebonwumon β"
L55B8:
    if_var_21              L55D4, 1, 0xC8
    give_item_121          0x1E6, v0    ;= "Aegisdramon"
L55D4:
    if_var_21              L55F0, 1, 0xC9
    give_item_121          0x1E7, v0    ;= "DigiEgg of Miracles"
L55F0:
    if_var_21              L560C, 1, 0xCA
    give_item_121          0x1E8, v0    ;= "DigiEgg of Friendship"
L560C:
    if_var_21              L5628, 1, 0xCB
    give_item_121          0x1E9, v0    ;= "DigiEgg of Courage 1"
L5628:
    if_var_21              L5644, 1, 0xCC
    give_item_121          0x1EA, v0    ;= "DigiEgg of Courage 2"
L5644:
    if_var_21              L5660, 1, 0xCD
    give_item_121          0x1EB, v0    ;= "DigiEgg of Kindness"
L5660:
    if_var_21              L567C, 1, 0xCE
    give_item_121          0x1EC, v0    ;= "DigiEgg of Sincerity"
L567C:
    if_var_21              L5698, 1, 0xCF
    give_item_121          0x1ED, v0    ;= "Wind Spirit"
L5698:
    if_var_21              L56B4, 1, 0xD0
    give_item_121          0x1EE, v0    ;= "Light Spirit"
L56B4:
    if_var_21              L56D0, 1, 0xD1
    give_item_121          0x1EF, v0    ;= "Ice Spirit"
L56D0:
    if_var_21              L56EC, 1, 0xD2
    give_item_121          0x1F0, v0    ;= "Fire Spirit"
L56EC:
    if_var_21              L5708, 1, 0xD3
    give_item_121          0x1F1, v0    ;= "Water Spirit"
L5708:
    if_var_21              L5724, 1, 0xD4
    give_item_121          0x1F2, v0    ;= "Steel Spirit"
L5724:
    if_var_21              L5740, 1, 0xD5
    give_item_121          0x1F3, v0    ;= "Darkness Spirit"
L5740:
    if_var_21              L575C, 1, 0xD6
    give_item_121          0x1F4, v0    ;= "Wood Spirit"
L575C:
    if_var_21              L5778, 1, 0xD7
    give_item_121          0x1F5, v0    ;= "Thunder Spirit"
L5778:
    if_var_21              L5794, 1, 0xD8
    give_item_121          0x1F6, v0    ;= "Earth Spirit"
L5794:
    if_var_21              L57B0, 1, 0xD9
    give_item_121          0x1F7, v0    ;= "Shakkoumon Warp 1"
L57B0:
    if_var_21              L57CC, 1, 0xDA
    give_item_121          0x1F8, v0    ;= "Shakkoumon Warp 2"
L57CC:
    if_var_21              L57E8, 1, 0xDB
    give_item_121          0x1F9, v0    ;= "Lucemon FM Warp 1"
L57E8:
    if_var_21              L5804, 1, 0xDC
    give_item_121          0x1FA, v0    ;= "Lucemon FM Warp 2"
L5804:
    if_var_21              L5820, 1, 0xDD
    give_item_121          0x1FB, v0    ;= "Kimeramon Warp 1"
L5820:
    if_var_21              L583C, 1, 0xDE
    give_item_121          0x1FC, v0    ;= "Kimeramon Warp 2"
L583C:
    if_var_21              L5858, 1, 0xDF
    give_item_121          0x1FD, v0    ;= "Paildramon Warp 1"
L5858:
    if_var_21              L5874, 1, 0xE0
    give_item_121          0x1FE, v0    ;= "Paildramon Warp 2"
L5874:
    if_var_21              L5890, 1, 0xE1
    give_item_121          0x1FF, v0    ;= "Silphymon Warp 1"
L5890:
    if_var_21              L58AC, 1, 0xE2
    give_item_121          0x200, v0    ;= "Silphymon Warp 2"
L58AC:
    if_var_21              L58C8, 1, 0xE3
    give_item_121          0x201, v0    ;= "Demidevimon Warp 1"
L58C8:
    if_var_21              L58E4, 1, 0xE4
    give_item_121          0x202, v0    ;= "Demidevimon Warp 2"
L58E4:
    if_var_21              L5900, 1, 0xE5
    give_item_121          0x203, v0    ;= "Patamon Warp 1"
L5900:
    if_var_21              L591C, 1, 0xE6
    give_item_121          0x204, v0    ;= "Patamon Warp 2"
L591C:
    if_var_21              L5938, 1, 0xE7
    give_item_121          0x205, v0    ;= "Tentomon Warp"
L5938:
    if_var_21              L5954, 1, 0xE8
    give_item_121          0x206, v0    ;= "Terriermon Warp"
L5954:
    if_var_21              L5970, 1, 0xE9
    give_item_121          0x207, v0    ;= "Veemon Warp"
L5970:
    if_var_21              L598C, 1, 0xEA
    give_item_121          0x208, v0    ;= "Wormmon Warp"
L598C:
    if_var_21              L59A8, 1, 0xEB
    give_item_121          0x209, v0    ;= "Salamon Warp"
L59A8:
    if_var_21              L59C4, 1, 0xEC
    give_item_121          0x20A, v0    ;= "Biyomon Warp"
L59C4:
    if_var_21              L59E0, 1, 0xED
    give_item_121          0x20B, v0    ;= "Apocalymon Warp 1"
L59E0:
    if_var_21              L59FC, 1, 0xEE
    give_item_121          0x20C, v0    ;= "Apocalymon Warp 2"
L59FC:
    if_var_21              L5A18, 1, 0xEF
    give_item_121          0x20D, v0    ;= "Chaosmon Warp 1"
L5A18:
    if_var_21              L5A34, 1, 0xF0
    give_item_121          0x20E, v0    ;= "Chaosmon Warp 2"
L5A34:
    if_var_21              L5A50, 1, 0xF1
    give_item_121          0x20F, v0    ;= "Omnimon Warp 1"
L5A50:
    if_var_21              L5A6C, 1, 0xF2
    give_item_121          0x210, v0    ;= "Omnimon Warp 2"
L5A6C:
    if_var_21              L5A88, 1, 0xF3
    give_item_121          0x211, v0    ;= "Susanoomon Warp 1"
L5A88:
    if_var_21              L5AA4, 1, 0xF4
    give_item_121          0x212, v0    ;= "Susanoomon Warp 2"
L5AA4:
    if_var_21              L5AC0, 1, 0xF5
    give_item_121          0x213, v0    ;= "Agumon Warp 1"
L5AC0:
    if_var_21              L5ADC, 1, 0xF6
    give_item_121          0x214, v0    ;= "Agumon Warp 2"
L5ADC:
    if_var_21              L5AF8, 1, 0xF7
    give_item_121          0x215, v0    ;= "Gabumon Warp 1"
L5AF8:
    if_var_21              L5B14, 1, 0xF8
    give_item_121          0x216, v0    ;= "Gabumon Warp 2"
L5B14:
    if_var_21              L5B30, 1, 0xF9
    give_item_121          0x217, v0    ;= "BlackAgumon Warp 1"
L5B30:
    if_var_21              L5B4C, 1, 0xFA
    give_item_121          0x218, v0    ;= "BlackAgumon Warp 2"
L5B4C:
    if_var_21              L5B68, 1, 0xFB
    give_item_121          0x219, v0    ;= "Gaomon Warp"
L5B68:
    if_var_21              L5B84, 1, 0xFC
    give_item_121          0x21A, v0    ;= "Demidevimon Warp ３"
L5B84:
    control_on_57
    set_handler_55         0
    ret_7
L5B94:
    set_handler_55         L5BA0
    exit_0
L5BA0:
    control_off_58
    layers_show_88         3, 0x1F
    field_screen_153       0, 0
    party_clear_147
    farm_create_154        0
    scan_rate_set_142      0x4D, 0x64    ;= "Agumon"
    give_digimon_143       0x4D, 0x3C    ;= "Agumon"
    party_add_145
    digimon_set_level_157  0x64
    scan_rate_set_142      0x52, 0x64    ;= "Gabumon"
    give_digimon_143       0x52, 0x3C    ;= "Gabumon"
    party_add_145
    digimon_set_level_157  0x64
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x107, 0x64    ;= "WarGreymon"
    give_digimon_143       0x107, 0x3C    ;= "WarGreymon"
    farm_add_digimon_156
    flag_set_45            0xC9    ;= "next Digimon gets growth type 1"
    scan_rate_set_142      0x13A, 0x64    ;= "Lilithmon"
    give_digimon_143       0x13A, 0x3C    ;= "Lilithmon"
    farm_add_digimon_156
    flag_set_45            0xCC    ;= "next Digimon gets growth type 4"
    scan_rate_set_142      0x11F, 0x64    ;= "Anubismon"
    give_digimon_143       0x11F, 0x3C    ;= "Anubismon"
    farm_add_digimon_156
    flag_set_45            0xC9    ;= "next Digimon gets growth type 1"
    scan_rate_set_142      0x108, 0x64    ;= "MetalGarurumon"
    give_digimon_143       0x108, 0x3C    ;= "MetalGarurumon"
    farm_add_digimon_156
    flag_set_45            0xCD    ;= "next Digimon gets growth type 5"
    scan_rate_set_142      0x127, 0x64    ;= "Ebemon"
    give_digimon_143       0x127, 0x3C    ;= "Ebemon"
    farm_add_digimon_156
    flag_set_45            0xCC    ;= "next Digimon gets growth type 4"
    scan_rate_set_142      0x147, 0x64    ;= "AIrismon"
    give_digimon_143       0x147, 0x3C    ;= "AIrismon"
    farm_add_digimon_156
    flag_set_45            0xCA    ;= "next Digimon gets growth type 2"
    scan_rate_set_142      0x137, 0x64    ;= "JumboGamemon"
    give_digimon_143       0x137, 0x3C    ;= "JumboGamemon"
    farm_add_digimon_156
    flag_set_45            0xCB    ;= "next Digimon gets growth type 3"
    scan_rate_set_142      0x154, 0x64    ;= "TGVespamon"
    give_digimon_143       0x154, 0x3C    ;= "TGVespamon"
    farm_add_digimon_156
    flag_set_45            0xCA    ;= "next Digimon gets growth type 2"
    scan_rate_set_142      0x169, 0x64    ;= "Rosemon BM"
    give_digimon_143       0x169, 0x3C    ;= "Rosemon BM"
    farm_add_digimon_156
    give_item_121          0xE6, 1    ;= "Tarot Cards"
    give_item_121          0xF4, 1    ;= "Fiery Road"
    give_item_121          0xF5, 1    ;= "Flaming Wheel"
    give_item_121          0xF9, 1    ;= "Circus Tent"
    give_item_121          0x105, 1    ;= "Large Waterfall"
    give_item_121          0xFD, 1    ;= "Mysterious Jar"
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
    flag_set_45            0x91A
    flag_set_45            0x18
    give_item_121          0x121, 0x64    ;= "Greymon"
    world_unlock_117       1
    world_unlock_117       2
    area_unlock_118        1
    area_unlock_118        2
    area_unlock_118        3
    area_unlock_118        4
    area_unlock_118        5
    area_unlock_118        6
    area_unlock_118        7
    area_unlock_118        8
    area_unlock_118        9
    area_unlock_118        0xA
    area_unlock_118        0xB
    area_unlock_118        0xC
    area_unlock_118        0xD
    area_unlock_118        0xE
    area_unlock_118        0xF
    area_unlock_118        0x10
    area_unlock_118        0x11
    area_unlock_118        0x12
    area_unlock_118        0x13
    area_unlock_118        0x14
    area_unlock_118        0x15
    area_unlock_118        0x16
    area_unlock_118        0x17
    area_unlock_118        0x18
    area_unlock_118        0x19
    map_unload_51          0
    warp_70                0x15E, 0, 0    ;= "Heritage Cape, map 6500"
    control_on_57
    set_handler_55         0
    ret_7
L667C:
    set_handler_55         L6688
    exit_0
L6688:
    control_off_58
    map_unload_51          0
    warp_70                4, 0, 0    ;= "Heritage Cape, map 0"
    set_handler_55         0
    ret_7
L66B0:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L66C8:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L6768, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L6748, 0, 0
    digireport_175         1
    jump_5                 L6750
L6748:
    digireport_175         0
L6750:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L6768:
    wait_frames_11         0
    jump_1                 L66C8
L6778:
    set_handler_55         L6784
    exit_0
L6784:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L67C8, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L67D8
L67C8:
    control_on_57
    set_handler_55         0
    ret_7
L67D8:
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
    spawn_slot_22          0, L97CC
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L6900
    if_flag_47             L68D8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L68D8:
    if_flag_47             L6900, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L6900:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L691C:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L6950:
    set_handler_55         L695C
    exit_0
L695C:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L6EEC, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L6E24, 0x577, 1
    if_flag_47             L6E24, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L6E24:
    if_flag_47             L6EC4, 0x453, 0    ;= "story finished"
    if_flag_47             L6E5C, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L6E5C:
    if_flag_47             L6E84, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L6E84:
    if_flag_47             L6EAC, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L6EAC:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L6EC4:
    if_flag_47             L6EEC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L6EEC:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L6F10:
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
    if_var_21              L6FFC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L6FFC:
    if_var_21              L7038, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L7038:
    if_var_21              L7130, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L8154
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L7C5C
L7130:
    set_handler_55         0
    ret_7
L713C:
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
    if_var_21              L7228, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L7228:
    if_var_21              L73F8, 0x5000, -1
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
    spawn_slot_22          0, L8194
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L73C8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L73A0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L73A0:
    if_flag_47             L73C8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L73C8:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L7C5C
L73F8:
    set_handler_55         0
    ret_7
L7404:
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
    if_var_21              L74F0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L74F0:
    if_var_21              L76C0, 0x5000, -1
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
    spawn_slot_22          0, L81D4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L7690, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L7668, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L7668:
    if_flag_47             L7690, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L7690:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L7C5C
L76C0:
    set_handler_55         0
    ret_7
L76CC:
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
    if_var_21              L77B8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L77B8:
    if_var_21              L7988, 0x5000, -1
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
    spawn_slot_22          0, L8214
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L7958, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L7930, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L7930:
    if_flag_47             L7958, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L7958:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L7C5C
L7988:
    set_handler_55         0
    ret_7
L7994:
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
    if_var_21              L7A80, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L7A80:
    if_var_21              L7C50, 0x5000, -1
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
    spawn_slot_22          0, L8214
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L7C20, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L7BF8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L7BF8:
    if_flag_47             L7C20, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L7C20:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L7C5C
L7C50:
    set_handler_55         0
    ret_7
L7C5C:
    var_set_19             1, 0
    music_save_97
    if_var_21              L7C94, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L7C94:
    if_var_21              L7CBC, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L7CBC:
    field_screen_153       0, 0
    if_var_21              L7D08, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L7D08:
    if_var_21              L7D68, 1, 0
    if_flag_47             L7D40, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L7D40:
    if_flag_47             L7D68, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L7D68:
    if_var_21              L7D90, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L7D90:
    if_var_21              L7DB8, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L7DB8:
    if_var_21              L7DE0, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L7DE0:
    if_var_21              L7E08, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L7E08:
    if_var_21              L7E30, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L7E30:
    if_var_21              L7E58, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L7E58:
    if_var_21              L7E80, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L7E80:
    if_var_21              L7EA8, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L7EA8:
    if_var_21              L7ED0, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L7ED0:
    if_var_21              L7EF8, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L7EF8:
    if_var_21              L7F20, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L7F20:
    if_var_21              L7F48, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L7F48:
    if_var_21              L7F70, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L7F70:
    if_var_21              L7F98, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L7F98:
    if_var_21              L7FC0, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L7FC0:
    if_var_21              L7FE8, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L7FE8:
    if_var_21              L8010, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L8010:
    if_var_21              L8038, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L8038:
    if_var_21              L8060, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L8060:
    if_var_21              L8088, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L8088:
    if_var_21              L80B0, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L80B0:
    if_var_21              L80D8, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L80D8:
    if_var_21              L8100, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L8100:
    if_var_21              L8128, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L8128:
    if_var_21              L8150, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L8150:
    ret_7
L8154:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L8194:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L81D4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L8214:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L8254:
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
L832C:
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
L8404:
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
L84DC:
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
L85B4:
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
L868C:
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
L8764:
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
L883C:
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
L8914:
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
L89EC:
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
L8AC4:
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
L8B9C:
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
L8C74:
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
L8E08:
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
L8F9C:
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
    spawn_slot_22          0, L9098
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L9098:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L90D4:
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
    spawn_slot_22          0, L91D0
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L91D0:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L920C:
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
    spawn_slot_22          0, L9474
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L9474:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L94B0:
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
    spawn_slot_22          0, L9718
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L9718:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L9754:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L9790:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L97CC:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L981C:
    exit_0
.data
.points  ; id, x, y
    .point 99, 60, 20
    .point 11, 220, 200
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
