; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x59D0, 0x5A5C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xB, 0, 0
    if_flag_47             L0058, 0x493, 1
    music_play_41          8    ;= "bm100: DigiBase rooms"
L0058:
    if_flag_47             L0090, 0x453, 1    ;= "story finished"
    if_flag_47             L0090, 0x543, 1    ;= "got: Peacemaker"
    if_flag_47             L0090, 0x544, 0
    music_play_41          -1    ;= "stop"
L0090:
    menu_script_69         L2928
    if_flag_47             L00C0, 0x493, 0
    if_flag_47             L00C0, 0x44E, 1    ;= "story part 1"
    call_6                 L0338
L00C0:
    if_flag_47             L0120, 0x453, 1    ;= "story finished"
    if_flag_47             L00F8, 0x541, 1
    if_flag_47             L00F8, 0x542, 0
    call_6                 L08FC
L00F8:
    if_flag_47             L0120, 0x543, 1    ;= "got: Peacemaker"
    if_flag_47             L0120, 0x544, 0
    call_6                 L0D00
L0120:
    if_flag_47             L0138, 0x68, 1    ;= "back after a lost battle"
    call_6                 L0F40
L0138:
    if_flag_47             L0150, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    call_6                 L1588
L0150:
    call_6                 L02E4
    call_6                 L0180
    player_place_54        4, 0, 0
    call_6                 L2ACC
    goto_10                L2860
L0180:
    if_flag_47             L01C0, 0x493, 1
    actor_spawn_53         0x65, L2064, 0x12, 0x1A2, 3, 1, 7, 2, 0, 0, 0
L01C0:
    if_flag_47             L0210, 0x44E, 1    ;= "story part 1"
    if_flag_47             L0210, 0x493, 1
    actor_spawn_53         0x6D, L59CC, 0x16, 0x268, 1, 1, 7, 2, 0, 0, 0
L0210:
    if_flag_47             L0260, 0x44E, 1    ;= "story part 1"
    if_flag_47             L0260, 0x493, 1
    actor_spawn_53         0x6B, L2354, 0x15, 0x1A4, 5, 1, 7, 2, 0, 0, 0
L0260:
    if_flag_47             L02A0, 0x521, 1    ;= "got: Graphics Board Central Address"
    actor_spawn_53         0x6F, L2478, 0x13, 0x183, 1, 1, 7, 2, 0, 0, 0
L02A0:
    if_flag_47             L02E0, 0x521, 1    ;= "got: Graphics Board Central Address"
    actor_spawn_53         0x70, L2640, 0x14, 0x184, 5, 1, 7, 2, 0, 0, 0
L02E0:
    ret_7
L02E4:
    area_trigger_52        0, L1BD0, 3, 0
    area_trigger_52        1, L2808, 1, 0
    area_trigger_52        2, L2834, 1, 0
    area_trigger_52        3, L1234, 3, 0
    ret_7
L0338:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x1A2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_spawn_53         0x66, 0, 0xA, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xA, 0x18, -1, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_spawn_53         0x6B, 0, 0xB, 0x1A4, 5, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xB, 0x16, -1, 0
    actor_set_pose_114     0xB, 3, 5, 0
    flag_set_45            0x493
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    var_set_19             0, 0
    spawn_slot_22          0, L18F8
    sound_play_43          0x5A    ;= "se322"
    sound_wait_44          0x5A    ;= "se322"
    wait_frames_11         0x1E
    music_play_41          8    ;= "bm100: DigiBase rooms"
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    var_set_19             0, 1
    wait_frames_11         0x78
    slot_stop_26           0
    actor_set_frame_79     8, 0x2F, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x195, 0xC6    ;= "Hey Lopmon, is the server still inaccessible? I have a few things I really need to look into..."
    textbox_close_92
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x1A2, 0xC7    ;= "Recently the server has been in pretty bad condition. Gatomon's been investigating it, but we don't know the cause, yet."
    textbox_close_92
    actor_set_pose_114     9, 3, 3, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         0xA, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x195, 0xC8    ;= "Good morning, ^P. Did you sleep well?"
    textbox_close_92
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x195, 0xC9    ;= "Asuka and Hiroyuki are already awake. They're waiting at the entrance, could you go meet them there? I've done some investigating, and I have some things to report."
    textbox_close_92
    actor_set_pose_114     0xA, 3, 1, 0
    party_heal_138
    actor_place_77         0xA, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        0xA, 0
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_frames_11         0xD2
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                6, 0x6E, 0    ;= "Entrance Room, map 1000"
    ret_7
L08FC:
    layers_show_88         3, 0x1F
    control_off_58
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x6D, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x1A2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0x542
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_frames_11         0xF
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 3, 7, 0
    camera_set_72          0xC2, 0x96, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A2, 0x6AC    ;= "Oh! ^P! Welcome back!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A2, 0x6AD    ;= "I always knew you'd be able to handle it, but... To think you accomplished it so spectacularly...! I was really moved just watching you!♪"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    wait_frames_11         0x64
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A2, 0x6AE    ;= "Oh, that reminds me! After everyone heard that you defeated the Selectors... We received a whole ton of requests on the Quest PC! There's no rush, of course, but... When you get a moment, would you mind taking a look at them?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_frames_11         0xD2
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                6, 0x8C, 0    ;= "Entrance Room, map 1000"
    ret_7
L0D00:
    layers_show_88         3, 0x1F
    control_off_58
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6F, 0, 9, 0x183, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xA, 0x184, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 0xB, 0x1A2, 3, 1, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, -1, 0
    flag_set_45            0x544
    flag_set_45            0x16B    ;= "changes the area map"
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    var_set_19             0, 0
    spawn_slot_22          0, L18F8
    sound_play_43          0x5A    ;= "se322"
    sound_wait_44          0x5A    ;= "se322"
    wait_frames_11         5
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    var_set_19             0, 1
    music_play_41          8    ;= "bm100: DigiBase rooms"
    wait_frames_11         0x78
    slot_stop_26           0
    party_heal_138
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                7, 0, 0    ;= "Private Room, map 1001"
    ret_7
L0F40:
    layers_show_88         3, 0x1F
    music_play_41          -1    ;= "stop"
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x1A2, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 1, 0
    if_flag_47             L1068, 0x521, 1    ;= "got: Graphics Board Central Address"
    actor_spawn_53         0x6F, 0, 0xA, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xB, 0x184, 5, 0, 7, 2, 0, 0, 0
L1068:
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    var_set_19             0, 0
    spawn_slot_22          0, L18F8
    sound_play_43          0x5A    ;= "se322"
    sound_wait_44          0x5A    ;= "se322"
    wait_frames_11         5
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    music_play_41          8    ;= "bm100: DigiBase rooms"
    var_set_19             0, 1
    wait_frames_11         0x78
    slot_stop_26           0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x1A2, 0x709    ;= "Oh my, even you fall down sometimes, huh, ^P? Good luck, and try not to be too reckless out there♪"
    textbox_close_92
    actor_set_pose_114     9, 3, 1, 0
    party_heal_138
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    flag_clear_46          0x68    ;= "back after a lost battle"
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
    ret_7
L1234:
    if_facing_115          L1254, 0, 7, 0
    set_handler_55         L1258
    run_handler_56
L1254:
    exit_0
L1258:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    choice_110             1, 1, 1, 0x70B, 0x70C, 0x70B, 0x70A    ;= "I'd like to rest" | "I won't rest" | "I'd like to rest" | "Do you want to take a rest?"
    if_var_21              L1518, 1, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    actor_change_sprite_132 0, 0, 0x17B, 4, 0, 7, 2
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x34, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    music_play_41          -1    ;= "stop"
    var_set_19             0, 0
    spawn_slot_22          0, L18F8
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0x5A
    sound_play_43          0x5A    ;= "se322"
    sound_wait_44          0x5A    ;= "se322"
    wait_frames_11         5
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    var_set_19             0, 1
    music_play_41          8    ;= "bm100: DigiBase rooms"
    wait_frames_11         0x64
    slot_stop_26           0
    wait_frames_11         0xF
    textbox_open_90        0, 0xC, 1, 0, 0x12
    party_heal_138
    say_93                 0, 0, 0x70D    ;= "Your Digimon's HP and MP were fully restored!"
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
L1518:
    if_var_21              L155C, 1, 1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
L155C:
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L1588:
    layers_show_88         3, 0x1F
    actor_spawn_53         0x68, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x1A2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_spawn_53         0x6F, 0, 0xA, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xB, 0x184, 5, 0, 7, 2, 0, 0, 0
    control_off_58
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_place_77         9, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x85, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A2, 0x7D9    ;= "Oh, ^P！ Welcome back♪"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    flag_clear_46          0x77    ;= "an item was used in the menu (Gate Disk)"
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
    ret_7
L18F8:
    image_show_68          0, 1, 0x12, 0xF
L190C:
    parent_var_get_29      0, 0
    if_var_21              L1928, 0, 0
L1928:
    if_var_21              L1BBC, 0, 1
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 2, 0, 0xB
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 4, 0, 0xA
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 6, 0, 9
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 8, 0, 8
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0xA, 0, 7
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0xC, 0, 6
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0xE, 0, 5
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0x10, 0, 4
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0x12, 0, 3
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0x14, 0, 2
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0x16, 0, 1
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0x18, 0, 0
    wait_frames_11         4
    image_show_68          0, 1, -1, 0
L1BBC:
    wait_frames_11         0
    jump_1                 L190C
L1BCC:
    exit_0
L1BD0:
    if_facing_115          L1C1C, 0, 0xC1, 0
    if_flag_47             L1C00, 0x4C8, 1    ;= "quest counter visited"
    set_handler_55         L1C20
    run_handler_56
L1C00:
    if_flag_47             L1C1C, 0x4C8, 0    ;= "quest counter visited"
    set_handler_55         L1E8C
    run_handler_56
L1C1C:
    exit_0
L1C20:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_change_sprite_132 0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    choice_110             1, 0, 1, 0x790, 0x791, 0x790, 0x78F    ;= "Yes" | "No" | "Yes" | "Switch on the Quest PC?"
    if_var_21              L1DA0, 0, 0
    actor_change_sprite_132 0, 0, 0x17B, 7, 0, 7, 2
    actor_set_frame_79     0, 0x2B, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    field_screen_153       3, 0
    quest_counter_140
    music_play_41          8    ;= "bm100: DigiBase rooms"
    field_screen_153       0, 0
L1DA0:
    if_var_21              L1E0C, 0, 1
    actor_change_sprite_132 0, 0, 0x17B, 7, 0, 7, 2
    actor_set_frame_79     0, 0x39, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
L1E0C:
    actor_change_sprite_132 0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    set_handler_55         0
    ret_7
L1E8C:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_change_sprite_132 0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x792    ;= "Looks like there are no requests you can accept right now."
    textbox_close_92
    actor_change_sprite_132 0, 0, 0x17B, 7, 0, 7, 2
    actor_set_frame_79     0, 0x39, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    actor_change_sprite_132 0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    set_handler_55         0
    ret_7
L2064:
    if_flag_47             L2090, 0x44E, 1    ;= "story part 1"
    if_flag_47             L2090, 0xAA5, 0
    set_handler_55         L2164
    run_handler_56
L2090:
    if_flag_47             L20BC, 0x44E, 1    ;= "story part 1"
    if_flag_47             L20BC, 0xAA5, 1
    set_handler_55         L21CC
    run_handler_56
L20BC:
    if_flag_47             L20F8, 0x453, 1    ;= "story finished"
    if_flag_47             L20F8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L20F8, 0xB1B, 0
    set_handler_55         L222C
    run_handler_56
L20F8:
    if_flag_47             L2134, 0x453, 1    ;= "story finished"
    if_flag_47             L2134, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2134, 0xB1B, 1
    set_handler_55         L2294
    run_handler_56
L2134:
    if_flag_47             L2160, 0x453, 1    ;= "story finished"
    if_flag_47             L2160, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L22F4
    run_handler_56
L2160:
    exit_0
L2164:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBC5    ;= "I'm Lopmon. Nice to meet you, ^P!"
    textbox_close_92
    flag_set_45            0xAA5
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L21CC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBC6    ;= "Oh right! I'll teach you something useful, ^P. If you press the A button while standing next to the bed... You can have your Digimon's HP and MP restored! And if you press the A button in front of the PC beside me... You'll be able to see your Quest List! Though you might not have any Quests just yet..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L222C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xED8    ;= "Hey, I'm not exactly sure how to word this, but... I feel like the moment you saved the Digital World... Wasn't when the Selectors begun their attack. I wonder if, ever since you guys came to this world... Some big changes happened."
    textbox_close_92
    flag_set_45            0xB1B
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2294:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xED9    ;= "You protected everyone from the Selectors' attack. But if you put it that simply, Doesn't that imply only the people in the Colosseum were saved...? But what I think is that, not only did you save the Digital World, But I believe you also saved the Selectors."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L22F4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xEDA    ;= "I already know that you're a Legend Tamer, But way before you officially received that rank at the Colossem, You were already our legend, ^P."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2354:
    if_flag_47             L2380, 0x44E, 1    ;= "story part 1"
    if_flag_47             L2380, 0xAA6, 0
    set_handler_55         L23B0
    run_handler_56
L2380:
    if_flag_47             L23AC, 0x44E, 1    ;= "story part 1"
    if_flag_47             L23AC, 0xAA6, 1
    set_handler_55         L2418
    run_handler_56
L23AC:
    exit_0
L23B0:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1A4, 0xBC7    ;= "Hi there, I'm Patamon. I'm an expert in maintaining the DigiShip and DigiPort."
    textbox_close_92
    flag_set_45            0xAA6
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2418:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1A4, 0xBC8    ;= "Ah, sorry...! You can't enter here yet. The DigiPort will be usable, soon... But the DigiShip is nowhere to be seen..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2478:
    if_flag_47             L24B4, 0x453, 1    ;= "story finished"
    if_flag_47             L24B4, 0x546, 0
    if_flag_47             L24B4, 0x465, 0    ;= "Tamer Rank 5"
    set_handler_55         L2520
    run_handler_56
L24B4:
    if_flag_47             L24F0, 0x453, 1    ;= "story finished"
    if_flag_47             L24F0, 0x546, 1
    if_flag_47             L24F0, 0x465, 0    ;= "Tamer Rank 5"
    set_handler_55         L2580
    run_handler_56
L24F0:
    if_flag_47             L251C, 0x453, 1    ;= "story finished"
    if_flag_47             L251C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L25E0
    run_handler_56
L251C:
    exit_0
L2520:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xEDB    ;= "^P♪ Everyone's praising you as a god- like Tamer for saving the world! Should I start referring to you as our savior? ...That face you're making leads me to believe I shouldn't do that."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L2580:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xEDC    ;= "Hey, ^P, I heard this from Gatomon... They said you received a message from the new Tamer Union. They want you to participate at the Colosseum again, it seems. Saying the battle will allow you to become a Legend Tamer, but... ...Doesn't that sound kinda weird? After all... Aren't you already a legendary Tamer, ^P?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L25E0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xEDD    ;= "Congratulations on becoming a Legend Tamer, ^P♪ Now no one can deny you're a legendary Tamer! Though of course, everyone at the Base already thought as much♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L2640:
    if_flag_47             L267C, 0x453, 1    ;= "story finished"
    if_flag_47             L267C, 0x546, 0
    if_flag_47             L267C, 0x465, 0    ;= "Tamer Rank 5"
    set_handler_55         L26E8
    run_handler_56
L267C:
    if_flag_47             L26B8, 0x453, 1    ;= "story finished"
    if_flag_47             L26B8, 0x546, 1
    if_flag_47             L26B8, 0x465, 0    ;= "Tamer Rank 5"
    set_handler_55         L2748
    run_handler_56
L26B8:
    if_flag_47             L26E4, 0x453, 1    ;= "story finished"
    if_flag_47             L26E4, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L27A8
    run_handler_56
L26E4:
    exit_0
L26E8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xEDE    ;= "All the Digimon have taken to calling you their savior, ^P. But I think that's a good thing, don't you? Though when it comes to Hiroyuki... He's been referring to you as a 'Sailor' the whole time, huh?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2748:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xEDF    ;= "You were asked to participate in the Legend Tamer battle? If you don't know about it, go ask Terriermon for the details."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L27A8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xEE0    ;= "So you're a Legend Tamer... You're amazing, ^P! I guess there's no other rank higher than Legend, huh? Like... God Tamer, or Heaven Tamer...? ... I feel like no Tamer could achieve such a rank."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2808:
    set_handler_55         L2814
    exit_0
L2814:
    call_6                 L2AB0
    map_unload_51          0
    warp_70                6, 0, 0    ;= "Entrance Room, map 1000"
L2834:
    set_handler_55         L2840
    exit_0
L2840:
    call_6                 L2AB0
    map_unload_51          0
    warp_70                0xC, 0, 0    ;= "Digibase Port, map 1012"
L2860:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L2878:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L2918, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L28F8, 0, 0
    digireport_175         1
    jump_5                 L2900
L28F8:
    digireport_175         0
L2900:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L2918:
    wait_frames_11         0
    jump_1                 L2878
L2928:
    set_handler_55         L2934
    exit_0
L2934:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L2978, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L2988
L2978:
    control_on_57
    set_handler_55         0
    ret_7
L2988:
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
    spawn_slot_22          0, L597C
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L2AB0
    if_flag_47             L2A88, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L2A88:
    if_flag_47             L2AB0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L2AB0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2ACC:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2B00:
    set_handler_55         L2B0C
    exit_0
L2B0C:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L309C, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L2FD4, 0x577, 1
    if_flag_47             L2FD4, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L2FD4:
    if_flag_47             L3074, 0x453, 0    ;= "story finished"
    if_flag_47             L300C, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L300C:
    if_flag_47             L3034, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3034:
    if_flag_47             L305C, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L305C:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L3074:
    if_flag_47             L309C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L309C:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L30C0:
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
    if_var_21              L31AC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L31AC:
    if_var_21              L31E8, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L31E8:
    if_var_21              L32E0, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4304
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L3E0C
L32E0:
    set_handler_55         0
    ret_7
L32EC:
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
    if_var_21              L33D8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L33D8:
    if_var_21              L35A8, 0x5000, -1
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
    spawn_slot_22          0, L4344
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3578, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3550, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3550:
    if_flag_47             L3578, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3578:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3E0C
L35A8:
    set_handler_55         0
    ret_7
L35B4:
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
    if_var_21              L36A0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L36A0:
    if_var_21              L3870, 0x5000, -1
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
    spawn_slot_22          0, L4384
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3840, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3818, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3818:
    if_flag_47             L3840, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3840:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3E0C
L3870:
    set_handler_55         0
    ret_7
L387C:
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
    if_var_21              L3968, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3968:
    if_var_21              L3B38, 0x5000, -1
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
    spawn_slot_22          0, L43C4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3B08, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3AE0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3AE0:
    if_flag_47             L3B08, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3B08:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3E0C
L3B38:
    set_handler_55         0
    ret_7
L3B44:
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
    if_var_21              L3C30, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3C30:
    if_var_21              L3E00, 0x5000, -1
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
    spawn_slot_22          0, L43C4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3DD0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3DA8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3DA8:
    if_flag_47             L3DD0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3DD0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3E0C
L3E00:
    set_handler_55         0
    ret_7
L3E0C:
    var_set_19             1, 0
    music_save_97
    if_var_21              L3E44, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L3E44:
    if_var_21              L3E6C, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L3E6C:
    field_screen_153       0, 0
    if_var_21              L3EB8, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L3EB8:
    if_var_21              L3F18, 1, 0
    if_flag_47             L3EF0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3EF0:
    if_flag_47             L3F18, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3F18:
    if_var_21              L3F40, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L3F40:
    if_var_21              L3F68, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L3F68:
    if_var_21              L3F90, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L3F90:
    if_var_21              L3FB8, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L3FB8:
    if_var_21              L3FE0, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L3FE0:
    if_var_21              L4008, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L4008:
    if_var_21              L4030, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L4030:
    if_var_21              L4058, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L4058:
    if_var_21              L4080, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L4080:
    if_var_21              L40A8, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L40A8:
    if_var_21              L40D0, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L40D0:
    if_var_21              L40F8, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L40F8:
    if_var_21              L4120, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L4120:
    if_var_21              L4148, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L4148:
    if_var_21              L4170, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L4170:
    if_var_21              L4198, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L4198:
    if_var_21              L41C0, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L41C0:
    if_var_21              L41E8, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L41E8:
    if_var_21              L4210, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L4210:
    if_var_21              L4238, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L4238:
    if_var_21              L4260, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L4260:
    if_var_21              L4288, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L4288:
    if_var_21              L42B0, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L42B0:
    if_var_21              L42D8, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L42D8:
    if_var_21              L4300, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L4300:
    ret_7
L4304:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4344:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4384:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L43C4:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4404:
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
L44DC:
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
L45B4:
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
L468C:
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
L4764:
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
L483C:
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
L4914:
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
L49EC:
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
L4AC4:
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
L4B9C:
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
L4C74:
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
L4D4C:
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
L4E24:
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
L4FB8:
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
L514C:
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
    spawn_slot_22          0, L5248
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5248:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5284:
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
    spawn_slot_22          0, L5380
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5380:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L53BC:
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
    spawn_slot_22          0, L5624
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5624:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L5660:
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
    spawn_slot_22          0, L58C8
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L58C8:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L5904:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L5940:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L597C:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L59CC:
    exit_0
.data
.points  ; id, x, y
    .point 133, 368, 264
    .point 132, 336, 248
    .point 131, 320, 240
    .point 130, 312, 236
    .point 201, 336, 248
    .point 200, 312, 236
    .point 113, 544, 352
    .point 112, 384, 224
    .point 111, 360, 236
    .point 110, 328, 276
    .point 109, 256, 336
    .point 108, 440, 244
    .point 107, 272, 328
    .point 106, 608, 384
    .point 104, 384, 272
    .point 105, 400, 264
    .point 103, 352, 288
    .point 102, 320, 272
    .point 101, 288, 256
    .point 100, 424, 252
    .point 0, 416, 248
    .point 1, 560, 360
    .point 2, 272, 328
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 3,  416, 224,  464, 248,  448, 256,  400, 232
    .area 0,  288, 240,  320, 224,  336, 232,  304, 248
    .area 2,  224, 336,  256, 352,  225, 368,  192, 352
    .area 1,  608, 368,  640, 384,  609, 400,  576, 384
