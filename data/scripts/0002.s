; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4B4C, 0x4B8A, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    music_play_41          0x14    ;= "bm200: prairie and coast"
    layers_show_88         3, 0
    map_load_50            0, 0x19, 0x131, -8
    menu_script_69         L1AA4
    actor_spawn_53         0, L010C, 8, 0x4D, 4, 1, 7, 2, 0, -48, 0x30
    actor_spawn_53         0, L0118, 9, 0x4E, 4, 1, 7, 2, 0, -64, 0x40
    actor_spawn_53         0, L0604, 0xA, 0x4F, 4, 1, 7, 2, 0, -96, 0x40
    player_place_54        4, 0, 0
    layers_show_88         3, 0x1F
    call_6                 L1650
    goto_10                L19DC
L010C:
    set_handler_55         L0124
    exit_0
L0118:
    set_handler_55         L0360
    exit_0
L0124:
    image_show_68          0, 0, 0x5F, 8
    palette_anim_193       0, 0, 4, 0x88, 8, 1, 0x6000, 0
    wait_button_14         -1, 0x800
    palette_anim_stop_194  0
    image_show_68          0, 0, -1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0194:
    choice_110             0, 0, 1, 0x56, 0x57, 0x56, 0x55    ;= "Of course!" | "I won't fight..." | "Of course!" | "Will you become Agumon's Tamer, and fight by its side?"
    flag_set_45            0x99    ;= "the save was made in a scene of the story"
    flag_set_45            0x9A    ;= "loading the save starts script 0012"
    save_game_189          0
    control_on_57
    set_handler_55         0
    ret_7
L01DC:
    player_get_position_182 5, 6
    password_screen_181    1
    control_on_57
    set_handler_55         0
    ret_7
L0200:
    give_item_121          0x12, 0xA    ;= "Gate Disk"
    actor_flash_178        0, 8, 0x4210, 4, 0xA
    actor_wait_flash_179   0, 8
    image_show_68          0, 0, -1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0254:
    if_var_21              L033C, 0x5001, -1
    if_var_21              L028C, 1, 0
    flag_set_45            0x7A    ;= "Farm Goods result: low (inferred)"
    flag_clear_46          0x7B    ;= "Farm Goods result: middle (inferred)"
    flag_clear_46          0x7C    ;= "Farm Goods result: high (inferred)"
L028C:
    if_var_21              L02B4, 1, 1
    flag_clear_46          0x7A    ;= "Farm Goods result: low (inferred)"
    flag_set_45            0x7B    ;= "Farm Goods result: middle (inferred)"
    flag_clear_46          0x7C    ;= "Farm Goods result: high (inferred)"
L02B4:
    if_var_21              L02DC, 1, 2
    flag_clear_46          0x7A    ;= "Farm Goods result: low (inferred)"
    flag_clear_46          0x7B    ;= "Farm Goods result: middle (inferred)"
    flag_set_45            0x7C    ;= "Farm Goods result: high (inferred)"
L02DC:
    if_var_21              L02FC, 0, 0
    spawn_file_slot_23     0, 0x2329, 0x30000000
L02FC:
    if_var_21              L031C, 0, 1
    spawn_file_slot_23     0, 0x1389, 0x30000000
L031C:
    if_var_21              L033C, 0, 2
    spawn_file_slot_23     0, 0x138A, 0x30000000
L033C:
    image_show_68          0, 0, -1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0360:
    farm_create_154        0
    scan_rate_set_142      0x81, 0x64    ;= "Leomon"
    give_digimon_143       0x81, 1    ;= "Leomon"
    farm_add_digimon_156
    scan_rate_set_142      0x82, 0x64    ;= "Kuwagamon"
    give_digimon_143       0x82, 1    ;= "Kuwagamon"
    farm_add_digimon_156
    scan_rate_set_142      0x84, 0x64    ;= "Wizardmon"
    give_digimon_143       0x84, 1    ;= "Wizardmon"
    farm_add_digimon_156
    scan_rate_set_142      0x83, 0x64    ;= "Gatomon"
    give_digimon_143       0x83, 1    ;= "Gatomon"
    farm_add_digimon_156
    scan_rate_set_142      0x85, 0x64    ;= "Togemon"
    give_digimon_143       0x85, 1    ;= "Togemon"
    farm_add_digimon_156
    scan_rate_set_142      0x86, 0x64    ;= "Guardromon"
    give_digimon_143       0x86, 1    ;= "Guardromon"
    farm_add_digimon_156
    farm_create_154        1
    scan_rate_set_142      0x87, 0x64    ;= "ExVeemon"
    give_digimon_143       0x87, 1    ;= "ExVeemon"
    farm_add_digimon_156
    scan_rate_set_142      0x88, 0x64    ;= "Stingmon"
    give_digimon_143       0x88, 1    ;= "Stingmon"
    farm_add_digimon_156
    scan_rate_set_142      0x89, 0x64    ;= "Birdramon"
    give_digimon_143       0x89, 1    ;= "Birdramon"
    farm_add_digimon_156
    scan_rate_set_142      0x8A, 0x64    ;= "Ankylomon"
    give_digimon_143       0x8A, 1    ;= "Ankylomon"
    farm_add_digimon_156
    scan_rate_set_142      0x8B, 0x64    ;= "Gargomon"
    give_digimon_143       0x8B, 1    ;= "Gargomon"
    farm_add_digimon_156
    scan_rate_set_142      0x8C, 0x64    ;= "Growlmon"
    give_digimon_143       0x8C, 1    ;= "Growlmon"
    farm_add_digimon_156
    farm_create_154        2
    scan_rate_set_142      0xB0, 0x64    ;= "Volcamon"
    give_digimon_143       0xB0, 1    ;= "Volcamon"
    farm_add_digimon_156
    scan_rate_set_142      0xB1, 0x64    ;= "MetalGreymon"
    give_digimon_143       0xB1, 1    ;= "MetalGreymon"
    farm_add_digimon_156
    scan_rate_set_142      0xB2, 0x64    ;= "Monzaemon"
    give_digimon_143       0xB2, 1    ;= "Monzaemon"
    farm_add_digimon_156
    scan_rate_set_142      0xB3, 0x64    ;= "SkullGreymon"
    give_digimon_143       0xB3, 1    ;= "SkullGreymon"
    farm_add_digimon_156
    scan_rate_set_142      0xB4, 0x64    ;= "MetalMamemon"
    give_digimon_143       0xB4, 1    ;= "MetalMamemon"
    farm_add_digimon_156
    scan_rate_set_142      0xB5, 0x64    ;= "Andromon"
    give_digimon_143       0xB5, 1    ;= "Andromon"
    farm_add_digimon_156
    field_screen_153       3, 0
    field_screen_153       0, 0
    control_on_57
    set_handler_55         0
    ret_7
L0598:
    field_screen_153       3, 0
    farm_open_152          0
    screen_fade_86         0, 0, 0x10
    field_screen_153       0, 0
    wait_fade_87           0
    control_on_57
    set_handler_55         0
    ret_7
L05E0:
    field_screen_153       3, 0
    lab_open_151           0
    control_on_57
    set_handler_55         0
    ret_7
L0604:
    set_handler_55         L0610
    exit_0
L0610:
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    textbox_open_90        0, 0, 0
    say_93                 0, 0x183, 1    ;= "See, I told you I wasn't lying, Takuto!"
    textbox_close_92
    textbox_open_90        0, 1, 0
    say_93                 0, 0x183, 1    ;= "See, I told you I wasn't lying, Takuto!"
    textbox_close_92
    control_on_57
    set_handler_55         0
    ret_7
L06CC:
    textbox_open_90        0, 0, 0
    say_93                 0, 0x183, 1    ;= "See, I told you I wasn't lying, Takuto!"
    textbox_close_92
    control_on_57
    set_handler_55         0
    ret_7
L0700:
    scan_rate_set_142      0x81, 0x64    ;= "Leomon"
    give_digimon_143       0x81, 1    ;= "Leomon"
    digimon_rename_144     0
    party_add_145
    control_on_57
    set_handler_55         0
    ret_7
L0734:
    give_item_121          0x37D, 1    ;= "Loop Swamp Key"
    if_item_141            L0750, 0x14, 0x3C    ;= "Leftover Plate"
L0750:
    give_item_121          0x14, 0x3C    ;= "Leftover Plate"
    if_item_141            L076C, 0x14, 0x3C    ;= "Leftover Plate"
L076C:
    control_on_57
    set_handler_55         0
    ret_7
L077C:
    field_screen_153       3, 0
    quest_counter_140
    control_on_57
    set_handler_55         0
    ret_7
L079C:
    party_heal_138
    give_item_121          0x14, 0x3C    ;= "Leftover Plate"
    plates_hand_in_139
    if_plates_below_137    L07E8, 0x46, 1, 2
    textbox_open_90        0, 0, 0
    say_93                 0, 0x183, 1    ;= "See, I told you I wasn't lying, Takuto!"
    textbox_close_92
L07E8:
    control_on_57
    set_handler_55         0
    ret_7
L07F8:
    party_find_field_skill_136 1, 0
    party_find_field_skill_136 2, 0
    party_find_field_skill_136 3, 0
    party_find_field_skill_136 4, 0
    party_find_field_skill_136 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0844:
    actor_shadow_134       0, 0, 0
    wait_frames_11         0x1E
    actor_shadow_134       0, 0, 1
    wait_frames_11         0x1E
    actor_shadow_134       0, 8, 0
    wait_frames_11         0x1E
    actor_shadow_134       0, 8, 1
    control_on_57
    set_handler_55         0
    ret_7
L08AC:
    image_show_68          1, 3, 5, 0
    image_move_130         1, 3, 0, 0x10, 0xCCD
    wait_frames_11         4
    image_move_130         1, 3, 0, 0, 0xCCD
    wait_frames_11         4
    image_move_130         1, 3, 0, 0x10, 0xCCD
    wait_frames_11         4
    image_move_130         1, 3, 0, 0, 0xCCD
    wait_frames_11         4
    image_move_130         1, 3, 0, 0x10, 0xCCD
    wait_frames_11         4
    image_move_130         1, 3, 0, 0, 0xCCD
    wait_frames_11         4
    image_move_130         1, 3, 0, 0x10, 0xCCD
    wait_frames_11         4
    image_move_130         1, 3, 0, 0, 0xCCD
    wait_frames_11         4
    control_on_57
    set_handler_55         0
    ret_7
L09D0:
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    wait_frames_11         0x3C
    party_actors_place_125
    wait_frames_11         0x3C
    obj_remove_100
    control_on_57
    set_handler_55         0
    ret_7
L0A6C:
    field_screen_153       3, 0
    shop_open_120          0
    control_on_57
    set_handler_55         0
    ret_7
L0A90:
    set_handler_55         L0A9C
    exit_0
L0A9C:
    world_unlock_117       1
    world_unlock_117       2
    area_unlock_118        1
    area_unlock_118        2
    area_unlock_118        3
    world_menu_119         0
    if_var_21              L0AF4, 0x5000, -1
    field_screen_153       3, 0
    area_map_116           0, v0
L0AF4:
    image_show_68          1, 3, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0B18:
    if_facing_115          L0B34, 0, 5, 0
    set_handler_55         L0B54
L0B34:
    if_facing_115          L0B50, 0, 0x10, 0
    set_handler_55         L0B88
L0B50:
    exit_0
L0B54:
    textbox_open_90        0, 0, 0
    say_93                 0, 0x183, 1    ;= "See, I told you I wasn't lying, Takuto!"
    textbox_close_92
    control_on_57
    set_handler_55         0
    ret_7
L0B88:
    textbox_open_90        0, 1, 0
    textbox_shake_124      3, 0x20000000
    say_93                 0, 0x182, 0x3C    ;= "Then we should probably run, shouldn't we...?"
    textbox_shake_124      3, 0x40000000
    say_93                 0, 0x182, 0x3C    ;= "Then we should probably run, shouldn't we...?"
    textbox_shake_124      2, 0x60000000
    say_93                 0, 0x182, 0x3C    ;= "Then we should probably run, shouldn't we...?"
    textbox_close_92
    control_on_57
    set_handler_55         0
    ret_7
L0C00:
    set_handler_55         L0C0C
    exit_0
L0C0C:
    choice_110             0, 0, 0x200, 0x2BA, 0x20E, 0x12, 0x13, 0x18, 0x1B1    ;= "Got it." | "Erase!" | "Heeey!" | "Hiroyukiii!" | "Whoa?!" | "Of course I'll help!"
    choice_110             0, 0, 0x100, 6, 0xA, 0x1B1, 0x13, 0x18, 0x2B    ;= "Big bro, where are you going?" | "Where'd Hiroyuki go...?!" | "Of course I'll help!" | "Hiroyukiii!" | "Whoa?!" | "...You're kidding me?!"
    choice_110             0, 0, 0x80, 6, 0xA, 0x12, 0x13, 0x18, 0x2B    ;= "Big bro, where are you going?" | "Where'd Hiroyuki go...?!" | "Heeey!" | "Hiroyukiii!" | "Whoa?!" | "...You're kidding me?!"
    choice_110             0, 0, 0x40, 6, 0xA, 0x12, 0x13, 0x18, 0x2B    ;= "Big bro, where are you going?" | "Where'd Hiroyuki go...?!" | "Heeey!" | "Hiroyukiii!" | "Whoa?!" | "...You're kidding me?!"
    control_on_57
    set_handler_55         0
    ret_7
L0CBC:
    set_handler_55         L0CC8
    exit_0
L0CC8:
    choice_110             3, 0, 8, 0x56, 0x57, 5, 7    ;= "Of course!" | "I won't fight..." | "...Wait, he's gone?! H-hey, wait a minute! Hiroyuki!" | "Yui, just stay here with Asuka. I don't want you to get lost."
    control_on_57
    set_handler_55         0
    ret_7
L0CF8:
    set_handler_55         L0D04
    exit_0
L0D04:
    image_load_107         0x15
    blend_set_34           0, 1, 0x3E, 0x50, 0x28
    image_show_part_89     0, 0, 0x15, 0xF, 0xC, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    image_show_part_89     0, 0, 0x15, 0xF, 0x10, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    image_show_part_89     0, 0, 0x15, 0xF, 0x14, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    image_show_part_89     0, 0, 0x15, 0xF, 0x18, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    image_show_part_89     0, 0, 0x15, 0xF, 0x1C, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    image_show_part_89     0, 0, 0x15, 0xF, 0, 0x10, 4, 8, 0xC, 5
    wait_frames_11         2
    image_show_part_89     0, 0, 0x15, 0xF, 4, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    image_show_part_89     0, 0, 0x15, 0xF, 8, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    image_show_part_89     0, 0, 0x15, 0xF, 0xC, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    image_show_part_89     0, 0, 0x15, 0xF, 0x10, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    image_show_part_89     0, 0, 0x15, 0xF, 0x14, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    image_show_part_89     0, 0, 0x15, 0xF, 0x18, 0x10, 4, 8, 0xC, 5
    wait_frames_11         4
    image_show_part_89     0, 0, 0x15, 0xF, 0x1C, 0x10, 4, 8, 0xC, 5
    wait_frames_11         4
    image_show_part_89     0, 0, 0x15, 0xF, 0, 0x18, 4, 8, 0xC, 5
    wait_frames_11         4
    image_show_part_89     0, 0, 0x15, 0xF, 4, 0x18, 4, 8, 0xC, 5
    wait_frames_11         4
    image_show_part_89     0, 0, 0x15, 0xF, 8, 0x18, 4, 8, 0xC, 5
    wait_frames_11         4
    image_show_part_89     0, 0, 0x15, 0xF, 0xC, 0, 4, 8, 0xC, 5
    wait_frames_11         0xC
    image_show_part_89     0, 0, 0x15, 0xF, 0x10, 0, 4, 8, 0xC, 5
    wait_frames_11         0xC
    image_show_part_89     0, 0, 0x15, 0xF, 0x14, 0, 4, 8, 0xC, 5
    wait_frames_11         0xC
    image_show_part_89     0, 0, 0x15, 0xF, 0x18, 0, 4, 8, 0xC, 5
    wait_frames_11         0xC
    image_show_part_89     0, 0, 0x15, 0xF, 0x1C, 0, 4, 8, 0xC, 5
    wait_frames_11         0xC
    image_show_part_89     0, 0, 0x15, 0xF, 0, 8, 4, 8, 0xC, 5
    wait_frames_11         0xC
    image_show_part_89     0, 0, 0x15, 0xF, 4, 8, 4, 8, 0xC, 5
    wait_frames_11         0xC
    image_show_part_89     0, 0, 0x15, 0xF, 8, 8, 4, 8, 0xC, 5
    wait_frames_11         0xC
    image_show_part_89     0, 0, 0x15, 0xF, 8, 0x18, 4, 8, 0xC, 5
    wait_frames_11         4
    image_show_part_89     0, 0, 0x15, 0xF, 4, 0x18, 4, 8, 0xC, 5
    wait_frames_11         4
    image_show_part_89     0, 0, 0x15, 0xF, 0, 0x18, 4, 8, 0xC, 5
    wait_frames_11         4
    image_show_part_89     0, 0, 0x15, 0xF, 0x1C, 0x10, 4, 8, 0xC, 5
    wait_frames_11         4
    image_show_part_89     0, 0, 0x15, 0xF, 0x18, 0x10, 4, 8, 0xC, 5
    wait_frames_11         4
    image_show_part_89     0, 0, 0x15, 0xF, 0x14, 0x10, 4, 8, 0xC, 5
    wait_frames_11         4
    image_show_part_89     0, 0, 0x15, 0xF, 0x10, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    image_show_part_89     0, 0, 0x15, 0xF, 0xC, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    image_show_part_89     0, 0, 0x15, 0xF, 8, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    image_show_part_89     0, 0, 0x15, 0xF, 4, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    image_show_part_89     0, 0, 0x15, 0xF, 0, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    image_show_part_89     0, 0, 0x15, 0xF, 0x1C, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    image_show_part_89     0, 0, 0x15, 0xF, 0x18, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    image_show_part_89     0, 0, 0x15, 0xF, 0x14, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    image_show_part_89     0, 0, 0x15, 0xF, 0x10, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    image_show_part_89     0, 0, 0x15, 0xF, 0xC, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    image_show_part_89     0, 0, -1, 0, 0, 0, 4, 8, 0xC, 5
    image_free_108         0x15
    control_on_57
    set_handler_55         0
    ret_7
L1588:
    set_handler_55         L1594
    exit_0
L1594:
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x54, -1, -1, 0x38    ;= "-" | "Beelzemon" | "-" | "-" | "Aquilamon"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0
    battle_option_102      0x10
    field_screen_153       3, 0
    encounter_start_96
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    control_on_57
    set_handler_55         0
    ret_7
L1608:
    set_handler_55         L1614
    exit_0
L1614:
    textbox_open_90        0, 0xC, 1, 0, 9
    say_93                 0, 0, 0x3C    ;= "Then we should probably run, shouldn't we...?"
    textbox_close_92
    control_on_57
    set_handler_55         0
    ret_7
L1650:
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    ret_7
L166C:
    set_handler_55         L1678
    exit_0
L1678:
    actor_spawn_53         0, 0, 9, 0x52, 0, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0, 0, 0xA, 0x55, 0, 0, 7, 2, 0, 0, 0
    spawn_slot_22          0, L1720
    spawn_slot_22          1, L17E8
    slot_wait_27           -1
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    control_on_57
    set_handler_55         0
    ret_7
L1720:
    actor_move_rel_76      9, -1, 0x32, 0, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_move_rel_76      9, -1, 0, 0x64, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_move_rel_76      9, -1, -20, 0, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_move_rel_76      9, -1, 0x1E, -60, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0x2000, 0
    wait_actor_idle_78     9, 0
    exit_0
L17E8:
    actor_move_rel_76      0xA, -1, -50, 0xC8, 0x3000, 0
    wait_actor_idle_78     0xA, 0
    actor_move_rel_76      0xA, -1, 0, -100, 0x2333, 0
    wait_actor_idle_78     0xA, 0
    actor_move_rel_76      0xA, -1, 0x14, 0, 0x1666, 0
    wait_actor_idle_78     0xA, 0
    actor_move_rel_76      0xA, -1, -30, 0x3C, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0, 0x2666, 0
    wait_actor_idle_78     0xA, 0
    exit_0
L18B0:
    set_handler_55         L18BC
    exit_0
L18BC:
    if_pad_13              L18D0, 0x400
    jump_5                 L1910
L18D0:
    camera_look_at_74      8, 0, 0, 0x4000, 0
    wait_camera_73         0
    camera_look_at_74      0, 0, 0, 0, 0
    wait_camera_73         0
L1910:
    control_on_57
    set_handler_55         0
    ret_7
L1920:
    if_pad_13              L1934, 0x400
    jump_5                 L1964
L1934:
    if_pad_13              L1948, 0x800
    jump_5                 L1964
L1948:
    if_pad_13              L195C, 2
    jump_5                 L1964
L195C:
    set_handler_55         L1968
L1964:
    exit_0
L1968:
    player_remove_84
    flag_set_45            0x15
    player_place_54        4, 0, 0
    control_on_57
    set_handler_55         0
    ret_7
L1994:
    set_handler_55         L19A0
    exit_0
L19A0:
    map_unload_51          0
    warp_70                0x14, 1, 0    ;= "Digibase Front, map 1100"
    set_handler_55         L19C4
    exit_0
L19C4:
    map_unload_51          0
    warp_70                0x16, 0, 0    ;= "Heritage Cape, map 1102"
L19DC:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L19F4:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L1A94, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L1A74, 0, 0
    digireport_175         1
    jump_5                 L1A7C
L1A74:
    digireport_175         0
L1A7C:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L1A94:
    wait_frames_11         0
    jump_1                 L19F4
L1AA4:
    set_handler_55         L1AB0
    exit_0
L1AB0:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L1AF4, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L1B04
L1AF4:
    control_on_57
    set_handler_55         0
    ret_7
L1B04:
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
    spawn_slot_22          0, L4AF8
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L1C2C
    if_flag_47             L1C04, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L1C04:
    if_flag_47             L1C2C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L1C2C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1C48:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1C7C:
    set_handler_55         L1C88
    exit_0
L1C88:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L2218, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L2150, 0x577, 1
    if_flag_47             L2150, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L2150:
    if_flag_47             L21F0, 0x453, 0    ;= "story finished"
    if_flag_47             L2188, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L2188:
    if_flag_47             L21B0, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L21B0:
    if_flag_47             L21D8, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L21D8:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L21F0:
    if_flag_47             L2218, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2218:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L223C:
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
    if_var_21              L2328, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2328:
    if_var_21              L2364, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2364:
    if_var_21              L245C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L3480
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L2F88
L245C:
    set_handler_55         0
    ret_7
L2468:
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
    if_var_21              L2554, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2554:
    if_var_21              L2724, 0x5000, -1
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
    spawn_slot_22          0, L34C0
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L26F4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L26CC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L26CC:
    if_flag_47             L26F4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L26F4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L2F88
L2724:
    set_handler_55         0
    ret_7
L2730:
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
    if_var_21              L281C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L281C:
    if_var_21              L29EC, 0x5000, -1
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
    spawn_slot_22          0, L3500
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L29BC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2994, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2994:
    if_flag_47             L29BC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L29BC:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L2F88
L29EC:
    set_handler_55         0
    ret_7
L29F8:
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
    if_var_21              L2AE4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2AE4:
    if_var_21              L2CB4, 0x5000, -1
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
    spawn_slot_22          0, L3540
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2C84, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2C5C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2C5C:
    if_flag_47             L2C84, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2C84:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L2F88
L2CB4:
    set_handler_55         0
    ret_7
L2CC0:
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
    if_var_21              L2DAC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2DAC:
    if_var_21              L2F7C, 0x5000, -1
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
    spawn_slot_22          0, L3540
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2F4C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2F24, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2F24:
    if_flag_47             L2F4C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2F4C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L2F88
L2F7C:
    set_handler_55         0
    ret_7
L2F88:
    var_set_19             1, 0
    music_save_97
    if_var_21              L2FC0, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L2FC0:
    if_var_21              L2FE8, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L2FE8:
    field_screen_153       0, 0
    if_var_21              L3034, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L3034:
    if_var_21              L3094, 1, 0
    if_flag_47             L306C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L306C:
    if_flag_47             L3094, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3094:
    if_var_21              L30BC, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L30BC:
    if_var_21              L30E4, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L30E4:
    if_var_21              L310C, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L310C:
    if_var_21              L3134, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L3134:
    if_var_21              L315C, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L315C:
    if_var_21              L3184, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L3184:
    if_var_21              L31AC, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L31AC:
    if_var_21              L31D4, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L31D4:
    if_var_21              L31FC, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L31FC:
    if_var_21              L3224, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L3224:
    if_var_21              L324C, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L324C:
    if_var_21              L3274, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L3274:
    if_var_21              L329C, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L329C:
    if_var_21              L32C4, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L32C4:
    if_var_21              L32EC, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L32EC:
    if_var_21              L3314, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L3314:
    if_var_21              L333C, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L333C:
    if_var_21              L3364, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L3364:
    if_var_21              L338C, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L338C:
    if_var_21              L33B4, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L33B4:
    if_var_21              L33DC, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L33DC:
    if_var_21              L3404, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L3404:
    if_var_21              L342C, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L342C:
    if_var_21              L3454, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L3454:
    if_var_21              L347C, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L347C:
    ret_7
L3480:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L34C0:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3500:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3540:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3580:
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
L3658:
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
L3730:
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
L3808:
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
L38E0:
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
L39B8:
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
L3A90:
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
L3B68:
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
L3C40:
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
L3D18:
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
L3DF0:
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
L3EC8:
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
L3FA0:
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
L4134:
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
L42C8:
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
    spawn_slot_22          0, L43C4
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L43C4:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4400:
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
    spawn_slot_22          0, L44FC
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L44FC:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4538:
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
    spawn_slot_22          0, L47A0
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L47A0:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L47DC:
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
    spawn_slot_22          0, L4A44
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L4A44:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L4A80:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L4ABC:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L4AF8:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4B48:
    exit_0
.data
.points  ; id, x, y
    .point 107, 304, 328
    .point 106, 272, 344
    .point 104, 336, 376
    .point 105, 368, 392
    .point 101, 560, 392
    .point 100, 592, 376
    .point 103, 640, 352
    .point 102, 592, 408
    .point 1, 176, 424
    .point 0, 433, 88
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  512, 64,  481, 80,  448, 64,  480, 48
    .area 1,  160, 448,  129, 464,  96, 448,  128, 432
    .area 2,  432, 104,  401, 120,  368, 104,  400, 88
    .area 3,  528, 168,  497, 184,  464, 168,  496, 152
    .area 4,  544, 320,  592, 296,  624, 312,  576, 336
    .area 5,  96, 240,  144, 216,  176, 232,  128, 256
    .area 6,  304, 344,  273, 360,  240, 344,  272, 328
