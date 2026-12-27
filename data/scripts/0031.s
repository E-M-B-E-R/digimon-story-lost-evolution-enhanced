; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4DAC, 0x4E0E, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x23, 0, 0
    music_play_41          0x14    ;= "bm200: prairie and coast"
    menu_script_69         L1D04
    stage_trigger_99       -1, L1EDC
    call_6                 L0280
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L1EA8
    goto_10                L1C3C
L008C:
    if_flag_47             L017C, 0x44F, 1    ;= "story part 2"
    if_flag_47             L017C, 0x4BA, 1    ;= "later wild Digimon in the first areas"
    if_flag_47             L017C, 0x4BB, 0
    actor_spawn_53         0x6B, 0, 0xA, 0x1B0, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 0xB, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, 0, 0xC, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xD, 0x189, 1, 0, 7, 2, 0, 0, 0
L017C:
    if_flag_47             L01BC, 0x66D, 1    ;= "quest 14 finished: Rival or friend?"
    actor_spawn_53         0x190, L1318, 0x12, 0x1CA, 5, 1, 7, 2, 0, 0, 0
L01BC:
    if_flag_47             L01FC, 0x6E7, 1    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    actor_spawn_53         0x191, L15D0, 0x13, 0x1E6, 3, 1, 7, 2, 0, 0, 0
L01FC:
    if_flag_47             L023C, 0x707, 1    ;= "quest 29 finished: What's the important matter? The three's letter."
    actor_spawn_53         0x192, L17FC, 0x14, 0x1ED, 3, 1, 7, 2, 0, 0, 0
L023C:
    if_flag_47             L027C, 0x7A6, 1    ;= "quest 45 finished: The desert legend of the Golden clad Digimon."
    actor_spawn_53         0x193, L1A28, 0x15, 0x208, 5, 1, 7, 2, 0, 0, 0
L027C:
    ret_7
L0280:
    area_trigger_52        0, L1B3C, 1, 0
    area_trigger_52        1, L1C10, 1, 0
    area_trigger_52        2, L02C0, 1, 0
    ret_7
L02C0:
    if_flag_47             L02FC, 0x44F, 1    ;= "story part 2"
    if_flag_47             L02FC, 0x4BA, 1    ;= "later wild Digimon in the first areas"
    if_flag_47             L02FC, 0x4BB, 0
    set_handler_55         L0300
    run_handler_56
L02FC:
    exit_0
L0300:
    flag_set_45            0x4BB
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    music_play_41          -1    ;= "stop"
    actor_set_pose_114     0xA, 3, 1, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_set_pose_114     8, 1, 7, 0
    actor_spawn_53         0x64, 0, 9, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    music_play_41          0x33    ;= "bm506"
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0xA, 3, 5, 0
    wait_frames_11         0x3C
    actor_set_pose_114     0xA, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B0, 0x1FB    ;= "Wh-wh-what do you guys want?! What even are you?! Haven't you heard of me? I'm the great Vegiemon, you thugs!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x1FC    ;= "Checking erase list. Confirming Lost Digimon type. Erase Vegiemon."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     0xC, 0x2D, -1, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 2, 0
    say_93                 0xC, 0x189, 0x1FD    ;= "Erase!"
    textbox_close_92
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1B0, 0x1FE    ;= "H-huh!? Wh-what...?!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     0xC, 0x2F, -1, 0
    sound_play_43          0x74    ;= "se348"
    wait_frames_11         0x3C
    spawn_slot_22          0, L1238
    wait_frames_11         0x1E
    actor_place_77         0xA, 3, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    sound_wait_44          0x74    ;= "se348"
    slot_wait_27           0
    actor_set_pose_114     0xC, 1, 5, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    camera_look_at_74      0xC, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     0xC, 1, 1, 0
    actor_place_77         0xD, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x1FF    ;= "Checking erase list. Checking erase list."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x200    ;= "No sign of Lost Digimon. No sign of Lost Digimon."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xC, 0x189, 0x201    ;= "Confirming movement orders: Destination, DigiBase. Confirming movement orders: Destination, DigiBase."
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x202    ;= "Emergency! Digivice detected! Emergency! Digivice detected!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         8, -1, 0x65, 0x2000, 0
    actor_place_77         9, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x203    ;= "How dare you continue to erase more Digimon! We won't let you guys anywhere near the DigiBase. Not a chance!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xD, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x204    ;= "Checking erase list. Possible P-Rank Tamer. No action authorized. Standby for orders."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x205    ;= "Evidence they have been sent here by the Numbers detected. Evidence they have been sent here by the Numbers detected."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xC, 0x189, 0x206    ;= "Investigation on relationship to the Numbers is required. Investigation on relationship to the Numbers is required."
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         9, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x207    ;= "Hey... wait... You've got it all wrong! Numbers...? Do you mean those Bandits? We weren't with them, we were brought here against our will!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x208    ;= "Confirming order to erase Numbers. Confirming order to erase Numbers."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x209    ;= "Wait, what...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x20A    ;= "Capture possible P-Rank Tamer. Erase all others. Capture possible P-Rank Tamer. Erase all others."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x20B    ;= "H-hey, are you implying the rest of us have no potential!? How rude!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x20C    ;= "^P, We're counting on you. Take these guys out!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x32, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x20D    ;= "Erase!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x20E    ;= "Erase!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x189, 0x20F    ;= "Erase!"
    textbox_close_92
    actor_set_pose_114     0xD, 1, 3, 0
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x10, 0xF, -1, 0x11    ;= "-" | "Bakemon" | "Kimeramon" | "-" | "Airdramon"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x12
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L0E78, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4BB
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L0E78:
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xD, 1, 3, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4BC
    wait_frames_11         0x1E
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x210    ;= "Capture unsuccessful. Erasers, withdraw. Capture unsuccessful. Erasers, withdraw."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x211    ;= "Oh, are you finally giving up? Not as dumb as you look, eh?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x212    ;= "P-Rank potential is 64%. Report back to Selectors. P-Rank potential is 64%. Report back to Selectors."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L1270
    spawn_slot_22          2, L12A8
    spawn_slot_22          3, L12E0
    sound_play_43          0x65    ;= "se333"
    actor_place_77         0xB, 3, 0, 0, 0
    actor_place_77         0xC, 3, 0, 0, 0
    actor_place_77         0xD, 3, 0, 0, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xD, 0
    sound_wait_44          0x65    ;= "se333"
    camera_look_at_74      9, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x213    ;= "...Those guys sure are stubborn! Okay, now we need to hurry up and find that Black Box!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, 3, 0, 0, 0
    wait_actor_idle_78     9, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x1F, 0x65, 0    ;= "Packet Coast, map 2020"
    ret_7
L1238:
    obj_create_59          0, 0x9E0, 0, 0xD0, 0x178, 0xF, 0, 0x28, 1, 0
    wait_frames_11         0x46
    exit_0
L1270:
    obj_create_59          0, 0x9E1, 0, 0x100, 0x160, 0xE, 0, 0x64, 2, 0
    wait_frames_11         0x5A
    exit_0
L12A8:
    obj_create_59          0, 0x9E1, 0, 0xF0, 0x168, 0xE, 0, 0x5A, 2, 0
    wait_frames_11         0x5A
    exit_0
L12E0:
    obj_create_59          0, 0x9E1, 0, 0xE0, 0x170, 0xE, 0, 0x50, 2, 0
    wait_frames_11         0x5A
    exit_0
L1318:
    if_flag_47             L1334, 0xB80, 0
    set_handler_55         L13E8
    run_handler_56
L1334:
    if_flag_47             L1360, 0x450, 1    ;= "story part 3"
    if_flag_47             L1360, 0xB80, 1
    set_handler_55         L1450
    run_handler_56
L1360:
    if_flag_47             L138C, 0x451, 1    ;= "story part 4"
    if_flag_47             L138C, 0xB80, 1
    set_handler_55         L14B0
    run_handler_56
L138C:
    if_flag_47             L13B8, 0x452, 1    ;= "story part 5"
    if_flag_47             L13B8, 0xB80, 1
    set_handler_55         L1510
    run_handler_56
L13B8:
    if_flag_47             L13E4, 0x453, 1    ;= "story finished"
    if_flag_47             L13E4, 0xB80, 1
    set_handler_55         L1570
    run_handler_56
L13E4:
    exit_0
L13E8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1CA, 0xC2D    ;= "Sorry, ^P... I couldn't wait so I came here ahead of you... I thought I'd do some training before the big match... If you ever want to meet me, I tend to hang out here in general..."
    textbox_close_92
    flag_set_45            0xB80
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1450:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1CA, 0xC2E    ;= "The world is getting more and more lively..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L14B0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1CA, 0xCA3    ;= "You should be able to exchange spare DigiPlates for it..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1510:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1CA, 0xE8A    ;= "Tired... ...I'm saying I'm sleepy..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1570:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1CA, 0xF0A    ;= "^P, thanks for everything, here's some info in exchange... I heard you can find Zhuqiaomon's Plate on an expedition...! You'll need a level 70 Mega stage Digimon to find it though..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L15D0:
    if_flag_47             L15EC, 0xB86, 0
    set_handler_55         L1674
    run_handler_56
L15EC:
    if_flag_47             L1618, 0x451, 1    ;= "story part 4"
    if_flag_47             L1618, 0xB86, 1
    set_handler_55         L16DC
    run_handler_56
L1618:
    if_flag_47             L1644, 0x452, 1    ;= "story part 5"
    if_flag_47             L1644, 0xB86, 1
    set_handler_55         L173C
    run_handler_56
L1644:
    if_flag_47             L1670, 0x453, 1    ;= "story finished"
    if_flag_47             L1670, 0xB86, 1
    set_handler_55         L179C
    run_handler_56
L1670:
    exit_0
L1674:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1E6, 0xCA4    ;= "Well if it isn't ^P! What a coincidence! Really! Truly this is an incredible coincidence! You're so strong, I can't help but look up to you! From now on, I'll be copying your training habits!"
    textbox_close_92
    flag_set_45            0xB86
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L16DC:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1E6, 0xCA5    ;= "You're talking with me agan? You really are the best!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L173C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1E6, 0xE8B    ;= "Hey! What brand are those clothes you're wearing? I want a matching set just like that!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L179C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1E6, 0xF0B    ;= "Hey, ^P, hear this! I've finally left! I've graduated from your teaching, thank you for everything!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L17FC:
    if_flag_47             L1818, 0xB87, 0
    set_handler_55         L18A0
    run_handler_56
L1818:
    if_flag_47             L1844, 0x451, 1    ;= "story part 4"
    if_flag_47             L1844, 0xB87, 1
    set_handler_55         L1908
    run_handler_56
L1844:
    if_flag_47             L1870, 0x452, 1    ;= "story part 5"
    if_flag_47             L1870, 0xB87, 1
    set_handler_55         L1968
    run_handler_56
L1870:
    if_flag_47             L189C, 0x453, 1    ;= "story finished"
    if_flag_47             L189C, 0xB87, 1
    set_handler_55         L19C8
    run_handler_56
L189C:
    exit_0
L18A0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1ED, 0xCA6    ;= "Hello, ^P. Thank you for earlier. I'm still waiting here for a reply to my letter. This time I'll just wait patiently for it. Thanks again."
    textbox_close_92
    flag_set_45            0xB87
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1908:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1ED, 0xCA7    ;= "I know it hasn't been long, but I have something good to tell you! You can find Apocalymon's Plate during Expeditions! But you'll need a level 70+ Ultimate Digimon to get it!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1968:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1ED, 0xE8C    ;= "The letter hasn't arrived yet. I already forgot what was in it."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L19C8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1ED, 0xF0C    ;= "I got a reply to my letter! I need to write a reply right away!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A28:
    if_flag_47             L1A44, 0xB8F, 0
    set_handler_55         L1A74
    run_handler_56
L1A44:
    if_flag_47             L1A70, 0x453, 1    ;= "story finished"
    if_flag_47             L1A70, 0xB8F, 1
    set_handler_55         L1ADC
    run_handler_56
L1A70:
    exit_0
L1A74:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x208, 0xF0D    ;= "I've discovered a way to cultivate the aptitude of gold! Your qualities will shine with a brilliant golden glow! Allow me to continue polishing your golden qualities!"
    textbox_close_92
    flag_set_45            0xB8F
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1ADC:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x208, 0xF0E    ;= "I know! If you want to gather together all the Golden Digimon, Then head over to Class Desert! They'll be waiting for you!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B3C:
    if_flag_47             L1B54, 0x44E, 1    ;= "story part 1"
    set_handler_55         L1BD0
L1B54:
    if_flag_47             L1B6C, 0x44F, 1    ;= "story part 2"
    set_handler_55         L1BF0
L1B6C:
    if_flag_47             L1B84, 0x450, 1    ;= "story part 3"
    set_handler_55         L1BF0
L1B84:
    if_flag_47             L1B9C, 0x451, 1    ;= "story part 4"
    set_handler_55         L1BF0
L1B9C:
    if_flag_47             L1BB4, 0x452, 1    ;= "story part 5"
    set_handler_55         L1BF0
L1BB4:
    if_flag_47             L1BCC, 0x453, 1    ;= "story finished"
    set_handler_55         L1BD0
L1BCC:
    exit_0
L1BD0:
    call_6                 L1E8C
    map_unload_51          0
    warp_70                0x14, 3, 0    ;= "Digibase Front, map 1100"
L1BF0:
    call_6                 L1E8C
    map_unload_51          0
    warp_70                0x17, 3, 0    ;= "Digibase Front, map 1103"
L1C10:
    set_handler_55         L1C1C
    exit_0
L1C1C:
    call_6                 L1E8C
    map_unload_51          0
    warp_70                0x20, 0, 0    ;= "Packet Coast, map 2021"
L1C3C:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L1C54:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L1CF4, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L1CD4, 0, 0
    digireport_175         1
    jump_5                 L1CDC
L1CD4:
    digireport_175         0
L1CDC:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L1CF4:
    wait_frames_11         0
    jump_1                 L1C54
L1D04:
    set_handler_55         L1D10
    exit_0
L1D10:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L1D54, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L1D64
L1D54:
    control_on_57
    set_handler_55         0
    ret_7
L1D64:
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
    spawn_slot_22          0, L4D58
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L1E8C
    if_flag_47             L1E64, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L1E64:
    if_flag_47             L1E8C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L1E8C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1EA8:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1EDC:
    set_handler_55         L1EE8
    exit_0
L1EE8:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L2478, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L23B0, 0x577, 1
    if_flag_47             L23B0, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L23B0:
    if_flag_47             L2450, 0x453, 0    ;= "story finished"
    if_flag_47             L23E8, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L23E8:
    if_flag_47             L2410, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2410:
    if_flag_47             L2438, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L2438:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L2450:
    if_flag_47             L2478, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2478:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L249C:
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
    if_var_21              L2588, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2588:
    if_var_21              L25C4, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L25C4:
    if_var_21              L26BC, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L36E0
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L31E8
L26BC:
    set_handler_55         0
    ret_7
L26C8:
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
    if_var_21              L27B4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L27B4:
    if_var_21              L2984, 0x5000, -1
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
    spawn_slot_22          0, L3720
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2954, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L292C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L292C:
    if_flag_47             L2954, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2954:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L31E8
L2984:
    set_handler_55         0
    ret_7
L2990:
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
    if_var_21              L2A7C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2A7C:
    if_var_21              L2C4C, 0x5000, -1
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
    spawn_slot_22          0, L3760
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2C1C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2BF4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2BF4:
    if_flag_47             L2C1C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2C1C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L31E8
L2C4C:
    set_handler_55         0
    ret_7
L2C58:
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
    if_var_21              L2D44, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2D44:
    if_var_21              L2F14, 0x5000, -1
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
    spawn_slot_22          0, L37A0
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2EE4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2EBC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2EBC:
    if_flag_47             L2EE4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2EE4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L31E8
L2F14:
    set_handler_55         0
    ret_7
L2F20:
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
    if_var_21              L300C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L300C:
    if_var_21              L31DC, 0x5000, -1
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
    spawn_slot_22          0, L37A0
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L31AC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3184, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3184:
    if_flag_47             L31AC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L31AC:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L31E8
L31DC:
    set_handler_55         0
    ret_7
L31E8:
    var_set_19             1, 0
    music_save_97
    if_var_21              L3220, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L3220:
    if_var_21              L3248, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L3248:
    field_screen_153       0, 0
    if_var_21              L3294, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L3294:
    if_var_21              L32F4, 1, 0
    if_flag_47             L32CC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L32CC:
    if_flag_47             L32F4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L32F4:
    if_var_21              L331C, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L331C:
    if_var_21              L3344, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L3344:
    if_var_21              L336C, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L336C:
    if_var_21              L3394, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L3394:
    if_var_21              L33BC, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L33BC:
    if_var_21              L33E4, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L33E4:
    if_var_21              L340C, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L340C:
    if_var_21              L3434, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L3434:
    if_var_21              L345C, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L345C:
    if_var_21              L3484, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L3484:
    if_var_21              L34AC, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L34AC:
    if_var_21              L34D4, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L34D4:
    if_var_21              L34FC, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L34FC:
    if_var_21              L3524, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L3524:
    if_var_21              L354C, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L354C:
    if_var_21              L3574, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L3574:
    if_var_21              L359C, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L359C:
    if_var_21              L35C4, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L35C4:
    if_var_21              L35EC, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L35EC:
    if_var_21              L3614, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L3614:
    if_var_21              L363C, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L363C:
    if_var_21              L3664, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L3664:
    if_var_21              L368C, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L368C:
    if_var_21              L36B4, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L36B4:
    if_var_21              L36DC, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L36DC:
    ret_7
L36E0:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3720:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3760:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L37A0:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L37E0:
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
L38B8:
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
L3990:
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
L3A68:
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
L3B40:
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
L3C18:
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
L3CF0:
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
L3DC8:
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
L3EA0:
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
L3F78:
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
L4050:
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
L4128:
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
L4200:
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
L4394:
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
L4528:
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
    spawn_slot_22          0, L4624
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L4624:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4660:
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
    spawn_slot_22          0, L475C
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L475C:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4798:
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
    spawn_slot_22          0, L4A00
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L4A00:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L4A3C:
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
    spawn_slot_22          0, L4CA4
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L4CA4:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L4CE0:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L4D1C:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L4D58:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4DA8:
    exit_0
.data
.points  ; id, x, y
    .point 403, 656, 200
    .point 402, 208, 152
    .point 401, 368, 248
    .point 400, 304, 328
    .point 109, 320, 384
    .point 108, 176, 392
    .point 107, 208, 376
    .point 106, 224, 368
    .point 105, 240, 360
    .point 104, 256, 352
    .point 103, 256, 368
    .point 102, 288, 384
    .point 101, 272, 360
    .point 100, 304, 376
    .point 1, 112, 424
    .point 0, 640, 80
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 2,  320, 400,  304, 392,  336, 376,  352, 384
    .area 1,  96, 448,  65, 464,  32, 448,  64, 432
    .area 0,  720, 56,  689, 72,  656, 56,  688, 40
