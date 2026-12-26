; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4B4C, 0x4B8A, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op41                   0x14
    op88                   3, 0
    op50                   0, 0x19, 0x131, -8
    op69                   L1AA4
    actor_spawn_53         0, L010C, 8, 0x4D, 4, 1, 7, 2, 0, -48, 0x30
    actor_spawn_53         0, L0118, 9, 0x4E, 4, 1, 7, 2, 0, -64, 0x40
    actor_spawn_53         0, L0604, 0xA, 0x4F, 4, 1, 7, 2, 0, -96, 0x40
    op54                   4, 0, 0
    op88                   3, 0x1F
    call_6                 L1650
    goto_10                L19DC
L010C:
    set_handler_55         L0124
    exit_0
L0118:
    set_handler_55         L0360
    exit_0
L0124:
    draw_68                0, 0, 0x5F, 8
    op193                  0, 0, 4, 0x88, 8, 1, 0x6000, 0
    op14                   -1, 0x800
    op194                  0
    draw_68                0, 0, -1, 0
    op57
    set_handler_55         0
    ret_7
L0194:
    msg_setup_110          0, 0, 1, 0x56, 0x57, 0x56, 0x55
    flag_set_45            0x99
    flag_set_45            0x9A
    op189                  0
    op57
    set_handler_55         0
    ret_7
L01DC:
    op182                  5, 6
    op181                  1
    op57
    set_handler_55         0
    ret_7
L0200:
    give_item_121          0x12, 0xA
    op178                  0, 8, 0x4210, 4, 0xA
    op179                  0, 8
    draw_68                0, 0, -1, 0
    op57
    set_handler_55         0
    ret_7
L0254:
    if_var_goto_21         L033C, 0x5001, -1
    if_var_goto_21         L028C, 1, 0
    flag_set_45            0x7A
    flag_clear_46          0x7B
    flag_clear_46          0x7C
L028C:
    if_var_goto_21         L02B4, 1, 1
    flag_clear_46          0x7A
    flag_set_45            0x7B
    flag_clear_46          0x7C
L02B4:
    if_var_goto_21         L02DC, 1, 2
    flag_clear_46          0x7A
    flag_clear_46          0x7B
    flag_set_45            0x7C
L02DC:
    if_var_goto_21         L02FC, 0, 0
    spawn_file_slot_23     0, 0x2329, 0x30000000
L02FC:
    if_var_goto_21         L031C, 0, 1
    spawn_file_slot_23     0, 0x1389, 0x30000000
L031C:
    if_var_goto_21         L033C, 0, 2
    spawn_file_slot_23     0, 0x138A, 0x30000000
L033C:
    draw_68                0, 0, -1, 0
    op57
    set_handler_55         0
    ret_7
L0360:
    op154                  0
    scan_rate_set_142      0x81, 0x64
    give_digimon_143       0x81, 1
    op156
    scan_rate_set_142      0x82, 0x64
    give_digimon_143       0x82, 1
    op156
    scan_rate_set_142      0x84, 0x64
    give_digimon_143       0x84, 1
    op156
    scan_rate_set_142      0x83, 0x64
    give_digimon_143       0x83, 1
    op156
    scan_rate_set_142      0x85, 0x64
    give_digimon_143       0x85, 1
    op156
    scan_rate_set_142      0x86, 0x64
    give_digimon_143       0x86, 1
    op156
    op154                  1
    scan_rate_set_142      0x87, 0x64
    give_digimon_143       0x87, 1
    op156
    scan_rate_set_142      0x88, 0x64
    give_digimon_143       0x88, 1
    op156
    scan_rate_set_142      0x89, 0x64
    give_digimon_143       0x89, 1
    op156
    scan_rate_set_142      0x8A, 0x64
    give_digimon_143       0x8A, 1
    op156
    scan_rate_set_142      0x8B, 0x64
    give_digimon_143       0x8B, 1
    op156
    scan_rate_set_142      0x8C, 0x64
    give_digimon_143       0x8C, 1
    op156
    op154                  2
    scan_rate_set_142      0xB0, 0x64
    give_digimon_143       0xB0, 1
    op156
    scan_rate_set_142      0xB1, 0x64
    give_digimon_143       0xB1, 1
    op156
    scan_rate_set_142      0xB2, 0x64
    give_digimon_143       0xB2, 1
    op156
    scan_rate_set_142      0xB3, 0x64
    give_digimon_143       0xB3, 1
    op156
    scan_rate_set_142      0xB4, 0x64
    give_digimon_143       0xB4, 1
    op156
    scan_rate_set_142      0xB5, 0x64
    give_digimon_143       0xB5, 1
    op156
    op153                  3, 0
    op153                  0, 0
    op57
    set_handler_55         0
    ret_7
L0598:
    op153                  3, 0
    op152                  0
    screen_fade_86         0, 0, 0x10
    op153                  0, 0
    wait_fade_87           0
    op57
    set_handler_55         0
    ret_7
L05E0:
    op153                  3, 0
    op151                  0
    op57
    set_handler_55         0
    ret_7
L0604:
    set_handler_55         L0610
    exit_0
L0610:
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    textbox_open_90        0, 0, 0
    say_93                 0, 0x183, 1
    textbox_close_92
    textbox_open_90        0, 1, 0
    say_93                 0, 0x183, 1
    textbox_close_92
    op57
    set_handler_55         0
    ret_7
L06CC:
    textbox_open_90        0, 0, 0
    say_93                 0, 0x183, 1
    textbox_close_92
    op57
    set_handler_55         0
    ret_7
L0700:
    scan_rate_set_142      0x81, 0x64
    give_digimon_143       0x81, 1
    op144                  0
    op145
    op57
    set_handler_55         0
    ret_7
L0734:
    give_item_121          0x37D, 1
    op141                  L0750, 0x14, 0x3C
L0750:
    give_item_121          0x14, 0x3C
    op141                  L076C, 0x14, 0x3C
L076C:
    op57
    set_handler_55         0
    ret_7
L077C:
    op153                  3, 0
    spawn_task_140
    op57
    set_handler_55         0
    ret_7
L079C:
    op138
    give_item_121          0x14, 0x3C
    op139
    name_slot_137          L07E8, 0x46, 1, 2
    textbox_open_90        0, 0, 0
    say_93                 0, 0x183, 1
    textbox_close_92
L07E8:
    op57
    set_handler_55         0
    ret_7
L07F8:
    op136                  1, 0
    op136                  2, 0
    op136                  3, 0
    op136                  4, 0
    op136                  5, 0
    op57
    set_handler_55         0
    ret_7
L0844:
    actor_show_134         0, 0, 0
    wait_frames_11         0x1E
    actor_show_134         0, 0, 1
    wait_frames_11         0x1E
    actor_show_134         0, 8, 0
    wait_frames_11         0x1E
    actor_show_134         0, 8, 1
    op57
    set_handler_55         0
    ret_7
L08AC:
    draw_68                1, 3, 5, 0
    op130                  1, 3, 0, 0x10, 0xCCD
    wait_frames_11         4
    op130                  1, 3, 0, 0, 0xCCD
    wait_frames_11         4
    op130                  1, 3, 0, 0x10, 0xCCD
    wait_frames_11         4
    op130                  1, 3, 0, 0, 0xCCD
    wait_frames_11         4
    op130                  1, 3, 0, 0x10, 0xCCD
    wait_frames_11         4
    op130                  1, 3, 0, 0, 0xCCD
    wait_frames_11         4
    op130                  1, 3, 0, 0x10, 0xCCD
    wait_frames_11         4
    op130                  1, 3, 0, 0, 0xCCD
    wait_frames_11         4
    op57
    set_handler_55         0
    ret_7
L09D0:
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    wait_frames_11         0x3C
    party_actors_place_125
    wait_frames_11         0x3C
    op100
    op57
    set_handler_55         0
    ret_7
L0A6C:
    op153                  3, 0
    spawn_task_120         0
    op57
    set_handler_55         0
    ret_7
L0A90:
    set_handler_55         L0A9C
    exit_0
L0A9C:
    op117                  1
    op117                  2
    op118                  1
    op118                  2
    op118                  3
    spawn_task_119         0
    if_var_goto_21         L0AF4, 0x5000, -1
    op153                  3, 0
    spawn_task_116         0, v0
L0AF4:
    draw_68                1, 3, 5, 0
    op57
    set_handler_55         0
    ret_7
L0B18:
    op115                  L0B34, 0, 5, 0
    set_handler_55         L0B54
L0B34:
    op115                  L0B50, 0, 0x10, 0
    set_handler_55         L0B88
L0B50:
    exit_0
L0B54:
    textbox_open_90        0, 0, 0
    say_93                 0, 0x183, 1
    textbox_close_92
    op57
    set_handler_55         0
    ret_7
L0B88:
    textbox_open_90        0, 1, 0
    op124                  3, 0x20000000
    say_93                 0, 0x182, 0x3C
    op124                  3, 0x40000000
    say_93                 0, 0x182, 0x3C
    op124                  2, 0x60000000
    say_93                 0, 0x182, 0x3C
    textbox_close_92
    op57
    set_handler_55         0
    ret_7
L0C00:
    set_handler_55         L0C0C
    exit_0
L0C0C:
    msg_setup_110          0, 0, 0x200, 0x2BA, 0x20E, 0x12, 0x13, 0x18, 0x1B1
    msg_setup_110          0, 0, 0x100, 6, 0xA, 0x1B1, 0x13, 0x18, 0x2B
    msg_setup_110          0, 0, 0x80, 6, 0xA, 0x12, 0x13, 0x18, 0x2B
    msg_setup_110          0, 0, 0x40, 6, 0xA, 0x12, 0x13, 0x18, 0x2B
    op57
    set_handler_55         0
    ret_7
L0CBC:
    set_handler_55         L0CC8
    exit_0
L0CC8:
    msg_setup_110          3, 0, 8, 0x56, 0x57, 5, 7
    op57
    set_handler_55         0
    ret_7
L0CF8:
    set_handler_55         L0D04
    exit_0
L0D04:
    op107                  0x15
    op34                   0, 1, 0x3E, 0x50, 0x28
    draw_89                0, 0, 0x15, 0xF, 0xC, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    draw_89                0, 0, 0x15, 0xF, 0x10, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    draw_89                0, 0, 0x15, 0xF, 0x14, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    draw_89                0, 0, 0x15, 0xF, 0x18, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    draw_89                0, 0, 0x15, 0xF, 0x1C, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    draw_89                0, 0, 0x15, 0xF, 0, 0x10, 4, 8, 0xC, 5
    wait_frames_11         2
    draw_89                0, 0, 0x15, 0xF, 4, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    draw_89                0, 0, 0x15, 0xF, 8, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    draw_89                0, 0, 0x15, 0xF, 0xC, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    draw_89                0, 0, 0x15, 0xF, 0x10, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    draw_89                0, 0, 0x15, 0xF, 0x14, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    draw_89                0, 0, 0x15, 0xF, 0x18, 0x10, 4, 8, 0xC, 5
    wait_frames_11         4
    draw_89                0, 0, 0x15, 0xF, 0x1C, 0x10, 4, 8, 0xC, 5
    wait_frames_11         4
    draw_89                0, 0, 0x15, 0xF, 0, 0x18, 4, 8, 0xC, 5
    wait_frames_11         4
    draw_89                0, 0, 0x15, 0xF, 4, 0x18, 4, 8, 0xC, 5
    wait_frames_11         4
    draw_89                0, 0, 0x15, 0xF, 8, 0x18, 4, 8, 0xC, 5
    wait_frames_11         4
    draw_89                0, 0, 0x15, 0xF, 0xC, 0, 4, 8, 0xC, 5
    wait_frames_11         0xC
    draw_89                0, 0, 0x15, 0xF, 0x10, 0, 4, 8, 0xC, 5
    wait_frames_11         0xC
    draw_89                0, 0, 0x15, 0xF, 0x14, 0, 4, 8, 0xC, 5
    wait_frames_11         0xC
    draw_89                0, 0, 0x15, 0xF, 0x18, 0, 4, 8, 0xC, 5
    wait_frames_11         0xC
    draw_89                0, 0, 0x15, 0xF, 0x1C, 0, 4, 8, 0xC, 5
    wait_frames_11         0xC
    draw_89                0, 0, 0x15, 0xF, 0, 8, 4, 8, 0xC, 5
    wait_frames_11         0xC
    draw_89                0, 0, 0x15, 0xF, 4, 8, 4, 8, 0xC, 5
    wait_frames_11         0xC
    draw_89                0, 0, 0x15, 0xF, 8, 8, 4, 8, 0xC, 5
    wait_frames_11         0xC
    draw_89                0, 0, 0x15, 0xF, 8, 0x18, 4, 8, 0xC, 5
    wait_frames_11         4
    draw_89                0, 0, 0x15, 0xF, 4, 0x18, 4, 8, 0xC, 5
    wait_frames_11         4
    draw_89                0, 0, 0x15, 0xF, 0, 0x18, 4, 8, 0xC, 5
    wait_frames_11         4
    draw_89                0, 0, 0x15, 0xF, 0x1C, 0x10, 4, 8, 0xC, 5
    wait_frames_11         4
    draw_89                0, 0, 0x15, 0xF, 0x18, 0x10, 4, 8, 0xC, 5
    wait_frames_11         4
    draw_89                0, 0, 0x15, 0xF, 0x14, 0x10, 4, 8, 0xC, 5
    wait_frames_11         4
    draw_89                0, 0, 0x15, 0xF, 0x10, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    draw_89                0, 0, 0x15, 0xF, 0xC, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    draw_89                0, 0, 0x15, 0xF, 8, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    draw_89                0, 0, 0x15, 0xF, 4, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    draw_89                0, 0, 0x15, 0xF, 0, 0x10, 4, 8, 0xC, 5
    wait_frames_11         3
    draw_89                0, 0, 0x15, 0xF, 0x1C, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    draw_89                0, 0, 0x15, 0xF, 0x18, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    draw_89                0, 0, 0x15, 0xF, 0x14, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    draw_89                0, 0, 0x15, 0xF, 0x10, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    draw_89                0, 0, 0x15, 0xF, 0xC, 8, 4, 8, 0xC, 5
    wait_frames_11         2
    draw_89                0, 0, -1, 0, 0, 0, 4, 8, 0xC, 5
    op108                  0x15
    op57
    set_handler_55         0
    ret_7
L1588:
    set_handler_55         L1594
    exit_0
L1594:
    op97
    op105
    op101                  -1, 0x54, -1, -1, 0x38
    op103                  0x27
    op104                  0
    op102                  0x10
    op153                  3, 0
    encounter_start_96
    op98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    op57
    set_handler_55         0
    ret_7
L1608:
    set_handler_55         L1614
    exit_0
L1614:
    textbox_open_90        0, 0xC, 1, 0, 9
    say_93                 0, 0, 0x3C
    textbox_close_92
    op57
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
    op27                   -1
    op83                   9, 0
    op83                   0xA, 0
    op57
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
    op13                   L18D0, 0x400
    branch5_5              L1910
L18D0:
    camera_look_at_74      8, 0, 0, 0x4000, 0
    wait_camera_73         0
    camera_look_at_74      0, 0, 0, 0, 0
    wait_camera_73         0
L1910:
    op57
    set_handler_55         0
    ret_7
L1920:
    op13                   L1934, 0x400
    branch5_5              L1964
L1934:
    op13                   L1948, 0x800
    branch5_5              L1964
L1948:
    op13                   L195C, 2
    branch5_5              L1964
L195C:
    set_handler_55         L1968
L1964:
    exit_0
L1968:
    op84
    flag_set_45            0x15
    op54                   4, 0, 0
    op57
    set_handler_55         0
    ret_7
L1994:
    set_handler_55         L19A0
    exit_0
L19A0:
    obj_destroy_51         0
    warp_70                0x14, 1, 0
    set_handler_55         L19C4
    exit_0
L19C4:
    obj_destroy_51         0
    warp_70                0x16, 0, 0
L19DC:
    op158
    op153                  0, 0
    op176
    op57
L19F4:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L1A94, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L1A74, 0, 0
    op175                  1
    branch5_5              L1A7C
L1A74:
    op175                  0
L1A7C:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L1A94:
    wait_frames_11         0
    jump_1                 L19F4
L1AA4:
    set_handler_55         L1AB0
    exit_0
L1AB0:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L1AF4, 0x77, 1
    goto_10                L1B04
L1AF4:
    op57
    set_handler_55         0
    ret_7
L1B04:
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
    spawn_slot_22          0, L4AF8
    wait_frames_11         0x5A
    op26                   0
    call_6                 L1C2C
    flag_goto_47           L1C04, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L1C04:
    flag_goto_47           L1C2C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L1C2C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1C48:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1C7C:
    set_handler_55         L1C88
    exit_0
L1C88:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L2218, 0x65, 1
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
    flag_goto_47           L2150, 0x577, 1
    flag_goto_47           L2150, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L2150:
    flag_goto_47           L21F0, 0x453, 0
    flag_goto_47           L2188, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L2188:
    flag_goto_47           L21B0, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L21B0:
    flag_goto_47           L21D8, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L21D8:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L21F0:
    flag_goto_47           L2218, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2218:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L223C:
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
    if_var_goto_21         L2328, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2328:
    if_var_goto_21         L2364, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2364:
    if_var_goto_21         L245C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L3480
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L2F88
L245C:
    set_handler_55         0
    ret_7
L2468:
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
    if_var_goto_21         L2554, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2554:
    if_var_goto_21         L2724, 0x5000, -1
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
    spawn_slot_22          0, L34C0
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L26F4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L26CC, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L26CC:
    flag_goto_47           L26F4, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L26F4:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2F88
L2724:
    set_handler_55         0
    ret_7
L2730:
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
    if_var_goto_21         L281C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L281C:
    if_var_goto_21         L29EC, 0x5000, -1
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
    spawn_slot_22          0, L3500
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L29BC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2994, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2994:
    flag_goto_47           L29BC, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L29BC:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2F88
L29EC:
    set_handler_55         0
    ret_7
L29F8:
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
    if_var_goto_21         L2AE4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2AE4:
    if_var_goto_21         L2CB4, 0x5000, -1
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
    spawn_slot_22          0, L3540
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2C84, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2C5C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2C5C:
    flag_goto_47           L2C84, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2C84:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2F88
L2CB4:
    set_handler_55         0
    ret_7
L2CC0:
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
    if_var_goto_21         L2DAC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L2DAC:
    if_var_goto_21         L2F7C, 0x5000, -1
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
    spawn_slot_22          0, L3540
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L2F4C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L2F24, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L2F24:
    flag_goto_47           L2F4C, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L2F4C:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L2F88
L2F7C:
    set_handler_55         0
    ret_7
L2F88:
    op19                   1, 0
    op97
    if_var_goto_21         L2FC0, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L2FC0:
    if_var_goto_21         L2FE8, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L2FE8:
    op153                  0, 0
    if_var_goto_21         L3034, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L3034:
    if_var_goto_21         L3094, 1, 0
    flag_goto_47           L306C, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L306C:
    flag_goto_47           L3094, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3094:
    if_var_goto_21         L30BC, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L30BC:
    if_var_goto_21         L30E4, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L30E4:
    if_var_goto_21         L310C, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L310C:
    if_var_goto_21         L3134, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L3134:
    if_var_goto_21         L315C, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L315C:
    if_var_goto_21         L3184, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L3184:
    if_var_goto_21         L31AC, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L31AC:
    if_var_goto_21         L31D4, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L31D4:
    if_var_goto_21         L31FC, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L31FC:
    if_var_goto_21         L3224, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L3224:
    if_var_goto_21         L324C, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L324C:
    if_var_goto_21         L3274, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L3274:
    if_var_goto_21         L329C, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L329C:
    if_var_goto_21         L32C4, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L32C4:
    if_var_goto_21         L32EC, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L32EC:
    if_var_goto_21         L3314, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L3314:
    if_var_goto_21         L333C, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L333C:
    if_var_goto_21         L3364, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L3364:
    if_var_goto_21         L338C, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L338C:
    if_var_goto_21         L33B4, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L33B4:
    if_var_goto_21         L33DC, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L33DC:
    if_var_goto_21         L3404, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L3404:
    if_var_goto_21         L342C, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L342C:
    if_var_goto_21         L3454, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L3454:
    if_var_goto_21         L347C, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L347C:
    ret_7
L3480:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L34C0:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3500:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3540:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L3580:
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
L3658:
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
L3730:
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
L3808:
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
L38E0:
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
L39B8:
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
L3A90:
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
L3B68:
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
L3C40:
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
L3D18:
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
L3DF0:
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
L3EC8:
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
L3FA0:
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
L4134:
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
L42C8:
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
    spawn_slot_22          0, L43C4
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L43C4:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4400:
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
    spawn_slot_22          0, L44FC
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L44FC:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4538:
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
    spawn_slot_22          0, L47A0
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L47A0:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L47DC:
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
    spawn_slot_22          0, L4A44
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L4A44:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L4A80:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L4ABC:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L4AF8:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4B48:
    exit_0
.data
; data tables
    .word 0x130006B, 0x6A0148, 0x1580110, 0x1500068, 0x690178, 0x1880170, 0x2300065, 0x640188
    .word 0x1780250, 0x2800067, 0x660160, 0x1980250, 0xB00001, 0x1A8, 0x5801B1, 0xFFFF
    .word 0x400200, 0x5001E1, 0x4001C0, 0x3001E0, 0xA00001, 0x8101C0, 0x6001D0, 0x8001C0
    .word 0x201B0, 0x6801B0, 0x780191, 0x680170, 0x580190, 0x2100003, 0x1F100A8, 0x1D000B8
    .word 0x1F000A8, 0x40098, 0x1400220, 0x1280250, 0x1380270, 0x1500240, 0x600005, 0x9000F0
    .word 0xB000D8, 0x8000E8, 0x60100, 0x1580130, 0x1680111, 0x15800F0, 0x1480110
    .byte 0xFF, 0xFF
