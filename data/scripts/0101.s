; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6160, 0x61CE, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x69, 0, 0
    music_play_41          0xF    ;= "bm107: Union and leader rooms"
    menu_script_69         L30B8
    stage_trigger_99       -1, L3290
    call_6                 L01F0
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L325C
    goto_10                L2FF0
L008C:
    if_flag_47             L00EC, 0x450, 1    ;= "story part 3"
    if_flag_47             L00EC, 0x4E5, 1
    if_flag_47             L00EC, 0x4E6, 0
    actor_spawn_53         0x67, 0, 0xA, 0x188, 7, 0, 7, 2, 0, 0, 0
L00EC:
    if_flag_47             L019C, 0x783, 1    ;= "quest 42 started: Sun and Moon's special training!"
    if_flag_47             L019C, 0x784, 0    ;= "quest 42 step 2 done: Sun and Moon's special training!"
    actor_spawn_53         0x67, L615C, 0x12, 0x214, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x73, L615C, 0x13, 0x217, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L615C, 0x14, 0x218, 3, 0, 7, 2, 0, 0, 0
L019C:
    if_flag_47             L01EC, 0x784, 1    ;= "quest 42 step 2 done: Sun and Moon's special training!"
    if_flag_47             L01EC, 0x785, 0    ;= "quest 42 finished: Sun and Moon's special training!"
    actor_spawn_53         0x6B, L2F3C, 0x12, 0x214, 3, 1, 7, 2, 0, 0, 0
L01EC:
    ret_7
L01F0:
    area_trigger_52        0, L2FBC, 3, 0
    area_trigger_52        1, L021C, 1, 0
    ret_7
L021C:
    if_flag_47             L0258, 0x450, 1    ;= "story part 3"
    if_flag_47             L0258, 0x4E5, 1
    if_flag_47             L0258, 0x4E6, 0
    set_handler_55         L0288
    run_handler_56
L0258:
    if_flag_47             L0284, 0x783, 1    ;= "quest 42 started: Sun and Moon's special training!"
    if_flag_47             L0284, 0x784, 0    ;= "quest 42 step 2 done: Sun and Moon's special training!"
    set_handler_55         L23D0
    run_handler_56
L0284:
    exit_0
L0288:
    flag_set_45            0x4E6
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    var_set_19             0, 0
    var_set_19             1, 0
    var_set_19             2, 0
    var_set_19             3, 0
    var_set_19             4, 0
    var_set_19             5, 0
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
    actor_move_rel_76      0, -1, -16, -8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         0xF
    actor_emote_81         8, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    camera_set_72          0x10, 0x10, 0x1000, 0
    wait_camera_73         0
    actor_spawn_53         0x65, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 1, 3, 0
    wait_frames_11         0x2D
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x393    ;= "Hey guys! Welcome to the Union Room!♪ Though the Tamer Union is gone, please make yourselves at home!♪ My name is Kernel! People usually call me 'Kernel The...'"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x394    ;= "We don't have time for that, and we don't plan on sticking around. We're busy looking for a friend. Did you happen to see a tough- looking girl pass by here?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x395    ;= "Ah-ha! I see, I see!♪ Did it happen to be Asuka? I know her very well!♪ So that means you guys must be... ^P and Hiroyuki, am I correct?♪ Nice to meet you two at last!♪"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         8, 1, 0
    actor_emote_81         9, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x396    ;= "What's with this guy! What's going on this time... Why can't we ever find someone who's normal around here?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x397    ;= "Ah-ha! Now, now, calm down for a moment, my friends!♪ Asuka has returned to the Home Area! You two are also quite welcome there, you know?!♪"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x398    ;= "Home Area...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x399    ;= "Indeed! In order for us to create a new Tamer Union, We're all gathering together here in the Home Area!♪ Many Tamers throughout the world are participating, you know!♪ However, in order to join, each Tamer must first prove their worth. And ^P, it appears you'll get your chance right now!♪ And that's because-!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    music_play_41          -1    ;= "stop"
    sound_volume_150       0
    sound_play_43          0x6F    ;= "se343"
    sound_volume_150       5
    wait_frames_11         0xA
    sound_volume_150       0xA
    wait_frames_11         0xA
    sound_volume_150       0xF
    wait_frames_11         0xA
    sound_volume_150       0x14
    wait_frames_11         0xA
    sound_volume_150       0x19
    wait_frames_11         0xA
    sound_volume_150       0x1E
    wait_frames_11         0xA
    sound_volume_150       0x23
    wait_frames_11         0xA
    sound_volume_150       0x28
    wait_frames_11         0xA
    sound_volume_150       0x2D
    wait_frames_11         0xA
    sound_volume_150       0x32
    wait_frames_11         0xA
    sound_volume_150       0x37
    wait_frames_11         0xA
    sound_volume_150       0x3C
    wait_frames_11         0xA
    sound_volume_150       0x41
    wait_frames_11         0xA
    sound_volume_150       0x46
    wait_frames_11         0xA
    sound_volume_150       0x4B
    wait_frames_11         0xA
    sound_volume_150       0x50
    wait_frames_11         0xA
    sound_volume_150       0x55
    wait_frames_11         0xA
    sound_volume_150       0x5A
    wait_frames_11         0xA
    sound_volume_150       0x64
    wait_frames_11         0xF
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x39A    ;= "We've been discovered by the Selectors... And I just so happened to have forgotten my Digivice!♪ My apologies, ^P, but could you take care of this?♪"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_place_77         0xA, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    camera_set_72          0x50, 0x38, 0x2000, 0
    wait_camera_73         0
    sound_play_43          0x277F    ;= "stop se343"
    sound_volume_150       -1
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    image_show_68          1, 3, 0xF, 0
    music_play_41          0x33    ;= "bm506"
    spawn_slot_22          2, L1BFC
    spawn_slot_22          1, L1A4C
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    spawn_slot_22          0, L199C
    sound_play_43          0x6B    ;= "se339"
    wait_frames_11         0x168
    sound_play_43          0x277B    ;= "stop se339"
    actor_spawn_53         0x72, 0, 0xB, 0x189, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x72, 0, 0xC, 0x189, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x72, 0, 0xD, 0x189, 4, 0, 7, 2, 0, 0, 0
    actor_shadow_134       0, 0xB, 0
    actor_shadow_134       0, 0xC, 0
    actor_shadow_134       0, 0xD, 0
    spawn_slot_22          3, L1D1C
    spawn_slot_22          4, L1EDC
    spawn_slot_22          5, L209C
    actor_set_frame_79     0xB, 0x2B, -1, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    actor_set_frame_79     0xD, 0x2B, -1, 0
    wait_frames_11         0x1A4
    actor_place_77         0xB, 4, 0x6A, 0x3000, 0
    actor_set_frame_79     0xB, 0x2B, -1, 0
    wait_actor_idle_78     0xB, 0
    actor_set_frame_79     0xB, 0x2A, -1, 0
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_wait_anim_80     0xB, 0
    actor_shadow_134       0, 0xB, 1
    actor_place_77         0xB, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 7, 0
    wait_frames_11         0x3C
    actor_place_77         0xC, 4, 0x6A, 0x3000, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    wait_actor_idle_78     0xC, 0
    actor_set_frame_79     0xC, 0x2A, -1, 0
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_wait_anim_80     0xC, 0
    actor_shadow_134       0, 0xC, 1
    actor_place_77         0xC, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 7, 0
    wait_frames_11         0x3C
    actor_place_77         0xD, 4, 0x6A, 0x3000, 0
    actor_set_frame_79     0xD, 0x2B, -1, 0
    wait_actor_idle_78     0xD, 0
    actor_set_frame_79     0xD, 0x2A, -1, 0
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_wait_anim_80     0xD, 0
    actor_shadow_134       0, 0xD, 1
    actor_set_pose_114     0xD, 1, 7, 0
    var_set_19             2, 3
    var_set_19             1, 3
    wait_frames_11         0x78
    var_set_19             0, 2
    sound_play_43          0x6B    ;= "se339"
    wait_frames_11         0x3C
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 3, -1, 0
    sound_play_43          0x277B    ;= "stop se339"
    slot_stop_26           0
    slot_stop_26           1
    slot_stop_26           3
    slot_stop_26           4
    slot_stop_26           5
    image_show_68          1, 0, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    wait_frames_11         0x3C
    camera_set_72          0x40, 0x28, 0x1000, 0
    wait_camera_73         0
    actor_place_77         0xB, -1, 0x6D, 0x1000, 0
    actor_place_77         0xC, -1, 0x6F, 0x1000, 0
    actor_place_77         0xD, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x29, 0x28, 0x2A, -1    ;= "-" | "MagnaAngemon" | "SlashAngemon" | "Angewomon" | "-"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x16
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L1024, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4E6
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1024:
    image_show_68          1, 0, 0x10, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4E7
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x189, 0x39B    ;= "Digivice detected! Undercover Tamer discovered! Digivice detected! Undercover Tamer discovered!"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x39C    ;= "Confirm Tamer's ability. P-Rank potential is 71%. Confirm Tamer's ability. P-Rank potential is 71%."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x39D    ;= "Remove limiter! Remove limiter!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L2248
    spawn_slot_22          1, L2280
    spawn_slot_22          2, L22B8
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    sound_play_43          0x75    ;= "se349"
    wait_frames_11         0x1E
    actor_spawn_53         0x6D, 0, 0xB, 0x18A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, -1, 0
    actor_spawn_53         0x6F, 0, 0xC, 0x18A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, -1, 0
    actor_spawn_53         0x6B, 0, 0xD, 0x18A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    sound_wait_44          0x75    ;= "se349"
    slot_wait_27           0
    slot_wait_27           1
    slot_wait_27           2
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x39E    ;= "Those guys are difficult when they transform into Monster Mode!♪ Good luck, ^P, I'm counting on you!♪"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x2B, 0x2C, -1, -1, 0x2D    ;= "Shift Eraser" | "Shift Eraser" | "-" | "-" | "Shift Eraser"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x16
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L13A4, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4E6
    flag_clear_46          0x4E7
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L13A4:
    image_show_68          1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4E8
    wait_frames_11         0x1E
    spawn_slot_22          0, L22F0
    spawn_slot_22          1, L2328
    spawn_slot_22          2, L2360
    sound_play_43          0x65    ;= "se333"
    actor_place_77         0xB, -1, 0, 0, 0
    actor_place_77         0xC, -1, 0, 0, 0
    actor_place_77         0xD, -1, 0, 0, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xD, 0
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    music_play_41          0x2F    ;= "bm502"
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x39F    ;= "Amazing, ^P! Absolutely magnificent!♪ You simply must join our cause!♪ That's right! I need to give you our DigiPort Address!♪ Our wonderful Home Area, you see... It's on Graphics Board Continent!♪"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    wait_frames_11         0xF
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x3A4, 1    ;= "Task Canyon North Address"
    say_93                 0, 0, 0x3A0    ;= "Obtained a Key Item! Task North Address"
    textbox_close_92
    wait_frames_11         0xF
    textbox_open_90        0, 0xC, 1, 0, 0x12
    give_item_121          0x39E, 1    ;= "East City Address"
    say_93                 0, 0, 0x3A1    ;= "Obtained a Key Item! East City Key"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x3A2    ;= "Graphics Board Continent has four areas and four cities.♪ In those four cities are four champions protecting their title. If you defeat all four, the colosseum will allow you entry... Into a competition to decide the top Tamer in the Digital World... That is what is known as the World Championship!♪ What I just gave you is the address to Graphics Board Continent... As well the key to the first city, East City! Beat the champion there, and you can move onto the next city!♪"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3A3    ;= "Defeat? Colosseum? Championship...?? What's with that carefree attitude you've got?? If you're gathering Tamers, then shouldn't you stop the Selectors!?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x3A4    ;= "My, my, you just don't understand, my dear Hiroyuki!♪ In order to stand even a chance against the Selectors, We need Tamers of Silver or preferrably higher rank!♪ There's no point in gathering weak Tamers, you know!♪ And that's where the DigiColosseum comes into play! We were able to restore it using old leftover data!♪ Now, thanks to that, the Tamer ranking system has been revived! Using that, we can measure a Tamer's strength and potential! It's all for the sake of the new Tamer Union's victory♪"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         8, 1, 0
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x188, 0x3A5    ;= "Now then, I shall be awaiting you at Graphics Board Continent! Farewell, my friends!♪"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L2398
    sound_play_43          0x65    ;= "se333"
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    sound_wait_44          0x65    ;= "se333"
    music_play_41          -1    ;= "stop"
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3A6    ;= "What on earth was that about...? Both he, and what he spoke about worry me a bit... I guess we should check out this new address back at the DigiBase!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                9, 0x7D, 0    ;= "Entrance Room, map 1006"
    ret_7
L199C:
    obj_create_59          0, 0x9D9, 1, 0xD0, 0xA0, 0xF, 0, 0x64, 3, 0
L19C8:
    parent_var_get_29      0, 0
    if_var_21              L1A04, 0, 0
    wait_frames_11         0x3C
    obj_set_anim_60        0, 0
    parent_var_set_28      0, 1
L1A04:
    if_var_21              L1A14, 0, 1
L1A14:
    if_var_21              L1A38, 0, 2
    obj_set_anim_60        2, 1
    obj_wait_anim_61
    obj_remove_100
L1A38:
    wait_frames_11         0
    jump_1                 L19C8
L1A48:
    ret_7
L1A4C:
    obj_create_59          1, 0x9E5, 0, 0x80, -96, 0xC, 0, 5, 0, 1
L1A78:
    parent_var_get_29      1, 1
    if_var_21              L1AB4, 1, 0
    obj_move_63            0x80, 0x60, 0x800
    obj_wait_move_65
    parent_var_set_28      1, 1
L1AB4:
    if_var_21              L1B24, 1, 1
    obj_set_anim_60        1, 1
    sound_play_43          0x70    ;= "se344"
    obj_wait_anim_61
    obj_set_anim_60        2, 1
    parent_var_set_28      1, 2
    parent_var_set_28      2, 2
    parent_var_set_28      3, 2
    parent_var_set_28      4, 1
    parent_var_set_28      5, 1
L1B24:
    if_var_21              L1B6C, 1, 2
    obj_move_63            0x80, 0x68, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x60, 0x333
    obj_wait_move_65
    wait_frames_11         1
L1B6C:
    if_var_21              L1BB8, 1, 3
    obj_set_anim_60        3, 1
    sound_play_43          0x70    ;= "se344"
    obj_wait_anim_61
    obj_set_anim_60        0, 1
    parent_var_set_28      1, 4
    parent_var_set_28      2, 4
L1BB8:
    if_var_21              L1BE8, 1, 4
    obj_move_63            0x80, -96, 0x800
    obj_wait_move_65
    obj_remove_100
    jump_2                 L1BF8
L1BE8:
    wait_frames_11         0
    jump_1                 L1A78
L1BF8:
    exit_0
L1BFC:
    image_show_68          1, 1, 0xE, 1
    image_set_position_131 1, 1, 0, -192
L1C24:
    parent_var_get_29      2, 2
    if_var_21              L1C64, 2, 0
    image_move_130         1, 1, 0, 0, 0x800
    parent_var_set_28      2, 1
L1C64:
    if_var_21              L1C74, 2, 1
L1C74:
    if_var_21              L1CB4, 2, 2
    image_move_130         1, 1, 0, 8, 0x333
    image_move_130         1, 1, 0, 0, 0x333
L1CB4:
    if_var_21              L1CC4, 2, 3
L1CC4:
    if_var_21              L1D08, 2, 4
    image_move_130         1, 1, 0, -64, 0x800
    image_show_68          1, 1, -1, 0
    jump_2                 L1D18
L1D08:
    wait_frames_11         0
    jump_1                 L1C24
L1D18:
    exit_0
L1D1C:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0xA, 1, 1
L1D48:
    parent_var_get_29      3, 3
    if_var_21              L1D64, 3, 0
L1D64:
    if_var_21              L1DAC, 3, 1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
L1DAC:
    if_var_21              L1E0C, 3, 2
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      3, 4
L1E0C:
    if_var_21              L1E6C, 3, 3
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      3, 4
L1E6C:
    if_var_21              L1EC8, 3, 4
    obj_set_anim_60        2, 1
    sound_play_43          0x71    ;= "se345"
    obj_wait_anim_61
    obj_move_63            0x80, 0xF0, 0x3000
    wait_frames_11         0x1E
    parent_var_set_28      4, 2
    obj_wait_move_65
    obj_remove_100
    jump_2                 L1ED8
L1EC8:
    wait_frames_11         0
    jump_1                 L1D48
L1ED8:
    exit_0
L1EDC:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0x14, 1, 1
L1F08:
    parent_var_get_29      4, 4
    if_var_21              L1F24, 4, 0
L1F24:
    if_var_21              L1F6C, 4, 1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
L1F6C:
    if_var_21              L1FCC, 4, 2
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      4, 4
L1FCC:
    if_var_21              L202C, 4, 3
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      4, 4
L202C:
    if_var_21              L2088, 4, 4
    obj_set_anim_60        2, 1
    sound_play_43          0x71    ;= "se345"
    obj_wait_anim_61
    obj_move_63            0x80, 0xF0, 0x3000
    wait_frames_11         0x1E
    parent_var_set_28      5, 2
    obj_wait_move_65
    obj_remove_100
    jump_2                 L2098
L2088:
    wait_frames_11         0
    jump_1                 L1F08
L2098:
    exit_0
L209C:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0x1E, 1, 1
L20C8:
    parent_var_get_29      5, 5
    if_var_21              L20E4, 5, 0
L20E4:
    if_var_21              L212C, 5, 1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
L212C:
    if_var_21              L218C, 5, 2
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      5, 4
L218C:
    if_var_21              L21EC, 5, 3
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      5, 4
L21EC:
    if_var_21              L2234, 5, 4
    obj_set_anim_60        2, 1
    sound_play_43          0x71    ;= "se345"
    obj_wait_anim_61
    obj_move_63            0x80, 0xF0, 0x3000
    obj_wait_move_65
    obj_remove_100
    jump_2                 L2244
L2234:
    wait_frames_11         0
    jump_1                 L20C8
L2244:
    exit_0
L2248:
    obj_create_59          0, 0x9E4, 0, 0xB0, 0xA0, 0xE, 0, 0xA, 2, 0
    wait_frames_11         0x5A
    exit_0
L2280:
    obj_create_59          0, 0x9E4, 0, 0xD0, 0x90, 0xE, 0, 0x1E, 2, 0
    wait_frames_11         0x5A
    exit_0
L22B8:
    obj_create_59          0, 0x9E4, 0, 0xC0, 0x98, 0xE, 0, 0x14, 2, 0
    wait_frames_11         0x5A
    exit_0
L22F0:
    obj_create_59          0, 0x9E1, 0, 0xB0, 0xA0, 0xD, 0, 0xA, 2, 0
    wait_frames_11         0x5A
    exit_0
L2328:
    obj_create_59          0, 0x9E1, 0, 0xD0, 0x90, 0xD, 0, 0x1E, 2, 0
    wait_frames_11         0x5A
    exit_0
L2360:
    obj_create_59          0, 0x9E1, 0, 0xC0, 0x98, 0xD, 0, 0x14, 2, 0
    wait_frames_11         0x5A
    exit_0
L2398:
    obj_create_59          0, 0x9E1, 0, 0x90, 0x80, 0xD, 0, 0x78, 3, 0
    wait_frames_11         0x5A
    exit_0
L23D0:
    flag_set_45            0x9A4
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
    actor_set_pose_114     0x13, 3, 3, 0
    actor_set_pose_114     0x14, 3, 3, 0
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
    actor_move_rel_76      0, -1, -16, -8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         0x12, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x214, 0xB9A    ;= "^P! Ready to go?"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x214, 0xB9B    ;= "Oh! You're raring to go, huh? Then, first up is these two!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_frames_11         0xF
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         0x13, -1, 0x6E, 0x1000, 0
    actor_place_77         0x14, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     0x13, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x13, 3, 3, 0
    actor_set_pose_114     0x14, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x217, 0xB9C    ;= "Fight hard 'till the bitter end!"
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x218, 0xB9D    ;= "Since this is special training, I won't be holding back!"
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x214, 0xB9E    ;= "Then let's get started! Ready... Go!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     8, 0x32, -1, 0
    wait_frames_11         0x2D
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x7F, -1, 0x80, -1    ;= "-" | "Apollomon" | "-" | "Dianamon" | "-"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x16
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L29B4, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x9A4
    if_flag_47             L298C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L298C:
    if_flag_47             L29B4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L29B4:
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     8, 1, 7, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x784    ;= "quest 42 step 2 done: Sun and Moon's special training!"
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x214, 0xB9F    ;= "Finish! Great job!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x218, 0xBA0    ;= "Way to go, ^P. There aren't any Tamers quite like you!"
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x217, 0xBA1    ;= "You've gotten strong! Let's do this again, sometime!"
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x13, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x217, 0xBA2    ;= "Anyways, we should be heading back, now."
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x218, 0xBA3    ;= "When we get back, we're gonna have to train a lot harder. We won't lose to you again, ^P!"
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     0x14, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x218, 0xBA4    ;= "It was fun! But we won't lose next time!"
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L2ECC
    sound_play_43          0x65    ;= "se333"
    actor_place_77         0x14, -1, 0, 0, 0
    wait_actor_idle_78     0x14, 0
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0xF
    actor_set_pose_114     0x13, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x217, 0xBA5    ;= "See you around!"
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2F04
    sound_play_43          0x65    ;= "se333"
    actor_place_77         0x13, -1, 0, 0, 0
    wait_actor_idle_78     0x13, 0
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0xF
    actor_place_77         0x12, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_frames_11         0xF
    actor_emote_81         0x12, 5, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x12, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x214, 0xBA6    ;= "You really are an incredible Tamer, ^P. Continue growing stronger, got it!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     8, 0, -1, 0
    wait_frames_11         0x3C
    actor_set_pose_114     8, 1, 4, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        0x12, 0
    actor_remove_83        0x13, 0
    actor_remove_83        0x14, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x65, 0x64, 0    ;= "Union Room, map 2248"
    ret_7
L2ECC:
    obj_create_59          0, 0x9E1, 0, 0xC0, 0xA8, 0xD, 0, 0x78, 3, 0
    wait_frames_11         0x5A
    exit_0
L2F04:
    obj_create_59          0, 0x9E1, 0, 0xE0, 0x98, 0xD, 0, 0x78, 3, 0
    wait_frames_11         0x5A
    exit_0
L2F3C:
    if_flag_47             L2F58, 0x784, 1    ;= "quest 42 step 2 done: Sun and Moon's special training!"
    set_handler_55         L2F5C
    run_handler_56
L2F58:
    exit_0
L2F5C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x214, 0xAD8    ;= "I must also undergo special training so I won't lose to you! Don't forget to go back to the Farm and give that report, okay?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2FBC:
    set_handler_55         L2FC8
    exit_0
L2FC8:
    call_6                 L58DC
    call_6                 L3240
    map_unload_51          0
    warp_70                0x64, 3, 0    ;= "Palace Laboratory, map 2247"
L2FF0:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L3008:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L30A8, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L3088, 0, 0
    digireport_175         1
    jump_5                 L3090
L3088:
    digireport_175         0
L3090:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L30A8:
    wait_frames_11         0
    jump_1                 L3008
L30B8:
    set_handler_55         L30C4
    exit_0
L30C4:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L3108, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L3118
L3108:
    control_on_57
    set_handler_55         0
    ret_7
L3118:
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
    spawn_slot_22          0, L610C
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L3240
    if_flag_47             L3218, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L3218:
    if_flag_47             L3240, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L3240:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L325C:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3290:
    set_handler_55         L329C
    exit_0
L329C:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L382C, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L3764, 0x577, 1
    if_flag_47             L3764, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L3764:
    if_flag_47             L3804, 0x453, 0    ;= "story finished"
    if_flag_47             L379C, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L379C:
    if_flag_47             L37C4, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L37C4:
    if_flag_47             L37EC, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L37EC:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L3804:
    if_flag_47             L382C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L382C:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L3850:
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
    if_var_21              L393C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L393C:
    if_var_21              L3978, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3978:
    if_var_21              L3A70, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4A94
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L459C
L3A70:
    set_handler_55         0
    ret_7
L3A7C:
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
    if_var_21              L3B68, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3B68:
    if_var_21              L3D38, 0x5000, -1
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
    spawn_slot_22          0, L4AD4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3D08, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3CE0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3CE0:
    if_flag_47             L3D08, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3D08:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L459C
L3D38:
    set_handler_55         0
    ret_7
L3D44:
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
    if_var_21              L3E30, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3E30:
    if_var_21              L4000, 0x5000, -1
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
    spawn_slot_22          0, L4B14
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3FD0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3FA8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3FA8:
    if_flag_47             L3FD0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3FD0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L459C
L4000:
    set_handler_55         0
    ret_7
L400C:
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
    if_var_21              L40F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L40F8:
    if_var_21              L42C8, 0x5000, -1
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
    spawn_slot_22          0, L4B54
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4298, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4270, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4270:
    if_flag_47             L4298, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4298:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L459C
L42C8:
    set_handler_55         0
    ret_7
L42D4:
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
    if_var_21              L43C0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L43C0:
    if_var_21              L4590, 0x5000, -1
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
    spawn_slot_22          0, L4B54
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4560, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4538, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4538:
    if_flag_47             L4560, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4560:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L459C
L4590:
    set_handler_55         0
    ret_7
L459C:
    var_set_19             1, 0
    music_save_97
    if_var_21              L45D4, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L45D4:
    if_var_21              L45FC, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L45FC:
    field_screen_153       0, 0
    if_var_21              L4648, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L4648:
    if_var_21              L46A8, 1, 0
    if_flag_47             L4680, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4680:
    if_flag_47             L46A8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L46A8:
    if_var_21              L46D0, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L46D0:
    if_var_21              L46F8, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L46F8:
    if_var_21              L4720, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L4720:
    if_var_21              L4748, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L4748:
    if_var_21              L4770, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L4770:
    if_var_21              L4798, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L4798:
    if_var_21              L47C0, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L47C0:
    if_var_21              L47E8, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L47E8:
    if_var_21              L4810, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L4810:
    if_var_21              L4838, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L4838:
    if_var_21              L4860, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L4860:
    if_var_21              L4888, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L4888:
    if_var_21              L48B0, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L48B0:
    if_var_21              L48D8, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L48D8:
    if_var_21              L4900, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L4900:
    if_var_21              L4928, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L4928:
    if_var_21              L4950, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L4950:
    if_var_21              L4978, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L4978:
    if_var_21              L49A0, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L49A0:
    if_var_21              L49C8, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L49C8:
    if_var_21              L49F0, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L49F0:
    if_var_21              L4A18, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L4A18:
    if_var_21              L4A40, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L4A40:
    if_var_21              L4A68, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L4A68:
    if_var_21              L4A90, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L4A90:
    ret_7
L4A94:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4AD4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4B14:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4B54:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4B94:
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
L4C6C:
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
L4D44:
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
L4E1C:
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
L4EF4:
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
L4FCC:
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
L50A4:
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
L517C:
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
L5254:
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
L532C:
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
L5404:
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
L54DC:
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
L55B4:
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
L5748:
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
L58DC:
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
    spawn_slot_22          0, L59D8
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L59D8:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5A14:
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
    spawn_slot_22          0, L5B10
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5B10:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5B4C:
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
    spawn_slot_22          0, L5DB4
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5DB4:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L5DF0:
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
    spawn_slot_22          0, L6058
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L6058:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L6094:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L60D0:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L610C:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L615C:
    exit_0
.data
.points  ; id, x, y
    .point 900, 624, 112
    .point 115, 176, 128
    .point 114, 208, 16
    .point 113, 112, 208
    .point 112, 144, 128
    .point 111, 208, 144
    .point 110, 224, 152
    .point 109, 176, 160
    .point 108, 192, 168
    .point 107, 192, 152
    .point 106, 208, 160
    .point 105, 304, 112
    .point 104, 176, 144
    .point 103, 128, 120
    .point 102, 144, 144
    .point 101, 160, 136
    .point 100, 240, 176
    .point 0, 592, 128
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 1,  160, 216,  320, 136,  336, 144,  176, 224
    .area 0,  656, 112,  625, 128,  592, 112,  624, 96
