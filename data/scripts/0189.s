; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x7BD4, 0x7C72, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xC1, 0, 0
    music_play_41          0xF    ;= "bm107: Union and leader rooms"
    menu_script_69         L4B2C
    call_6                 L0590
    call_6                 L0080
    player_place_54        4, 0, 0
    call_6                 L4CD0
    goto_10                L4A64
L0080:
    if_flag_47             L046C, 0x451, 1    ;= "story part 4"
    if_flag_47             L00E0, 0x517, 1
    if_flag_47             L00E0, 0x518, 0
    actor_spawn_53         0x66, 0, 9, 0x192, 5, 0, 7, 2, 0, 0, 0
L00E0:
    if_flag_47             L0160, 0x519, 1
    if_flag_47             L0160, 0x51A, 0
    actor_spawn_53         0x6A, 0, 9, 0x231, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xA, 0x23A, 5, 0, 7, 2, 0, 0, 0
L0160:
    if_flag_47             L0224, 0x51B, 1
    if_flag_47             L0224, 0x51C, 0
    actor_spawn_53         0x71, 0, 9, 0x184, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x72, 0, 0xA, 0x1D5, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xB, 0x183, 3, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xB, 0x2C, -1, 0
L0224:
    if_flag_47             L0348, 0x51D, 1
    if_flag_47             L0348, 0x51F, 0
    actor_spawn_53         0x71, 0, 9, 0x184, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x72, 0, 0xA, 0x1D5, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xB, 0x183, 3, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xB, 0x2C, -1, 0
    actor_spawn_53         0x77, 0, 0xC, 0x231, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 0xD, 0x23A, 3, 0, 7, 2, 0, 0, 0
L0348:
    if_flag_47             L046C, 0x51F, 1
    if_flag_47             L046C, 0x520, 0
    actor_spawn_53         0x71, 0, 9, 0x184, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x72, 0, 0xA, 0x1D5, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xB, 0x183, 3, 0, 0xC, 2, 0, 0, 0
    actor_set_frame_79     0xB, 0x2C, -1, 0
    actor_spawn_53         0x77, 0, 0xC, 0x231, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 0xD, 0x23A, 3, 0, 7, 2, 0, 0, 0
L046C:
    if_flag_47             L04BC, 0x51B, 1
    if_flag_47             L04BC, 0x51D, 0
    actor_spawn_53         0x6B, L3D80, 0x12, 0x231, 1, 1, 7, 2, 0, 0, 0
L04BC:
    if_flag_47             L050C, 0x51B, 1
    if_flag_47             L050C, 0x51D, 0
    actor_spawn_53         0x6D, L3EA4, 0x13, 0x23A, 5, 1, 7, 2, 0, 0, 0
L050C:
    if_flag_47             L054C, 0x520, 1
    actor_spawn_53         0x72, L3FC8, 0x16, 0x23A, 3, 1, 7, 2, 0, 0, 0
L054C:
    if_flag_47             L058C, 0x520, 1
    actor_spawn_53         0x71, L4500, 0x17, 0x231, 3, 1, 7, 2, 0, 0, 0
L058C:
    ret_7
L0590:
    area_trigger_52        0, L4A38, 1, 0
    area_trigger_52        1, L170C, 1, 0
    area_trigger_52        2, L0D64, 1, 0
    area_trigger_52        4, L05E4, 1, 0
    ret_7
L05E4:
    if_flag_47             L0620, 0x451, 1    ;= "story part 4"
    if_flag_47             L0620, 0x517, 1
    if_flag_47             L0620, 0x518, 0
    set_handler_55         L0624
    run_handler_56
L0620:
    exit_0
L0624:
    flag_set_45            0x518
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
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
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_emote_81         8, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B2    ;= "You're the first challenger we've had in a long time. You're the Tamer that came from West City, right? You must be a fool... or a coward. Maybe a blockhead? Well, which is it? Or perhaps it's all three?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x38, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B3    ;= "I suggest you brace yourself. Because you see... North City is on a completely different level to any other city! Not a single Tamer here is a push-over! You'll be lucky to get past me, the First Tamer!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0x1E
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B4    ;= "Behold, for I'm the first Tamer to ever make it to the Graphics Board Continent! Yes, I'm the one who made it to Graphics Board North! Don't look so surprised!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0x1E
    actor_set_frame_79     8, 0x38, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_emote_81         9, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B5    ;= "Now that you understand, It's time I teach you a lesson! I'll be the first to beat you, and the first to end your journey!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x152, 0x151, 0x153, -1    ;= "-" | "Darkdramon" | "Spinomon" | "Lotosmon" | "-"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x1B
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L0AC0, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x518
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L0AC0:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x519
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B6    ;= "W-what's up with you?! Hey! Aren't I supposed to be the first?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B7    ;= "The first to be beaten, and the first to lose, more like! Hmph! How annoying! I don't need any pity from someone like you!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x192, 0x4B8    ;= "It's not like I gave it my all just then, 'cause if I did... Just know that there's no way I'd lose to a Tamer like you! This isn't over, got it!? Don't forget that! And to be clear, I'm not running away, I'm temporarily retreating! Hmph!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L0D2C
    sound_play_43          0x65    ;= "se333"
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xBD, 0x65, 0    ;= "North Leader Room, map 2415"
    ret_7
L0D2C:
    obj_create_59          0, 0x9E1, 0, 0x170, 0x228, 0xF, 0, 0x78, 2, 0
    wait_frames_11         0x5A
    exit_0
L0D64:
    if_flag_47             L0DA0, 0x451, 1    ;= "story part 4"
    if_flag_47             L0DA0, 0x519, 1
    if_flag_47             L0DA0, 0x51A, 0
    set_handler_55         L0DA4
    run_handler_56
L0DA0:
    exit_0
L0DA4:
    flag_set_45            0x51A
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0xA, 3, 5, 0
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
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x69, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_emote_81         9, 4, 0
    actor_emote_81         0xA, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x6B, 0x2000, 0
    actor_place_77         0xA, -1, 0x6D, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4B9    ;= "What's that? You're a Tamer, right?? Then you must know the name of the Digimon by my side! If you tell me, I'll allow you to pass!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4BA    ;= "What are you spacing it out for? Why won't you answer me?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x39, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4BB    ;= "If you're a Tamer, then you must know this guy's name! I'm so close to remembering it, so why aren't you helping me?! I'll get you to give me the answer, no matter what!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x155, 0x154, -1, 0x156, -1    ;= "Butenmon" | "WaruSeadramon" | "-" | "HiAndromon" | "-"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x1B
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L1204, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x51A
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1204:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x51B
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4BC    ;= "Ah, I lost... Well, whatever, that's the least of my concerns right now. Now, you have to answer me! What is this Digimon's name?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x39, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4BD    ;= "What's up with you... You're no help at all... Fine, I'll give you some hints! Here's hint number one! 'They're great at dancing and greedy when it comes to money.' Hint number two! 'They've been caught selling viruses on the black market!'"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4BE    ;= "Ah... but... they're not a bad guy, so don't get the wrong idea, ok?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0x1E
    actor_set_frame_79     8, 0x39, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4BF    ;= "Enough already, just answer me! What on earth is my partner?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
L1418:
    choice_110             1, 0, 1, 0x4C1, 0x4C2, 0x4C1, 0x4C0    ;= "WaruSeadramon!" | "An evil Digimon!" | "WaruSeadramon!" | "What is this Guard Tamer's Partner Digimon?"
    if_var_21              L1450, 0, 0
    jump_2                 L14B4
L1450:
    if_var_21              L14AC, 0, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4C3    ;= "Weren't you listening back there? I told you they're not a bad guy... They may be naiive, but they're not evil! Alright, I'm gonna ask you again."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L14AC:
    jump_1                 L1418
L14B4:
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4C4    ;= ".......................... Uhmmm... Uh....? Waru... Sea... Dramon...? WaruSea... WaruSea...? I've heard that somewhere before..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_emote_81         9, 1, 0
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4C5    ;= "So I've definitely met this Digimon somewhere before, then. That's what I thought back then, too..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x231, 0x4C6    ;= "We first met back on South Bridge, but... Both this Digimon and I had lost our memories at the time. But somehow, it didn't feel like the first time we'd met................ ............................... Anyway, thanks for your help. I need to think a bit more."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xBD, 0x69, 0    ;= "North Leader Room, map 2415"
    ret_7
L170C:
    if_flag_47             L17A0, 0x451, 1    ;= "story part 4"
    if_flag_47             L1748, 0x51B, 1
    if_flag_47             L1748, 0x51C, 0
    set_handler_55         L17A4
    run_handler_56
L1748:
    if_flag_47             L1774, 0x51D, 1
    if_flag_47             L1774, 0x51F, 0
    set_handler_55         L25E0
    run_handler_56
L1774:
    if_flag_47             L17A0, 0x51F, 1
    if_flag_47             L17A0, 0x520, 0
    set_handler_55         L2B1C
    run_handler_56
L17A0:
    exit_0
L17A4:
    flag_set_45            0x51C
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_remove_83        0x12, 0
    actor_remove_83        0x13, 0
    actor_set_pose_114     0xA, 3, 3, 0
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
    actor_place_77         0, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x6E, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4C7    ;= "If it isn't ^P... Have you come looking for us? Don't worry, Yui is here too. From the moment we were abandoned in this cruel world... I vowed I'd protect her, no matter what happened. This is a place where only the strongest of Tamers can reach... Therefore, it's currently the safest place in the Digital World."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4C8    ;= "I will not allow anyone near her. I'll show you... that until now, and forevermore... It will be ME who'll protect her! WarGrowlmon...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1D5, 0x4C9    ;= "Ready to fight at your command, my Tamer."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4CA    ;= "You're saying you've come to rescue us NOW..? So what were you doing when Yui was here, shivering in fear and crying out for help?! Where were you THEN?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4CB    ;= "I knew you'd come here. I had my Digimon report on you. That's why I sent Digimon to test you all. But you rejected us, ^P. And Asuka simply ran away. That's when I realized... even YOU are my enemies!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4CC    ;= "I see it now! You're all enemies! Anyone who comes near Yui is an enemy! And I will not allow anyone to lay a single finger on her!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x159, -1, 0x157, -1, 0x158    ;= "TGVespamon" | "-" | "WarGrowlmon" | "-" | "Gaiomon"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x1B
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L1D08, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x51C
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1D08:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x51D
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4CD    ;= "I see... I knew it, I really am useless after all... I don't have the strength to be able to protect Yui... No matter how hard I try, nothing ever changes... I just don't know what to do anymore... ^P, please... Help Yui..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_emote_81         0xB, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0x3C
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 3, 7, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4CE    ;= "She's been like this since just after we arrived this world. No matter what I do, she just won't wake up..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4CF    ;= "You said you've come to rescue us, didn't you?! ...then please! Help Yui now!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_spawn_53         0x73, 0, 0xC, 0x231, 7, 0, 7, 2, 0, 0, 0
    textbox_open_90        0, 9, 0
    say_93                 0xC, 0x231, 0x4D0    ;= "Hold on a minute, there! We heard everything!"
    textbox_close_92
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_set_pose_114     8, 1, 3, 0
    camera_look_at_74      0xC, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xC, 0
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x74, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x75, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_spawn_53         0x76, 0, 0xD, 0x23A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_place_77         0xD, -1, 0x78, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4D1    ;= "Calm yourself, kid, everything will be alright. She's in a DigiComa. It sometimes happens to those whose hearts are too pure for this world. If we can find some 'Ginseng', we can cure her DigiComa instantly!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4D2    ;= "'Ginseng'?! T-then I'll go look right away!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4D3    ;= "Again, settle down! You're gonna look for it... where exactly?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4D4    ;= "B...But...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4D5    ;= "Trust in WaruSeadramon here's memories! Though of course, the one who helped restore those memories... Was none other than ^P♪"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4D6    ;= "D-do you really know where we can find it?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4D7    ;= "You betcha! I remember eeeeeeverything now! It's on a small island nearby Proxy Port West. A Digimon called AncientWisemon lives there. You can ask them for the medicine. Having said that... AncientWisemon is kinda scary... A bit weird and intimidating. If anyone is gonna go, it should be ^P."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4D8    ;= "What's with the long face? Is it about that virus story from earlier? It was just a misunderstanding! That was just... uh... Hey! I worked with the Union as a Super Hacker of Justice to help save the world from destruction, you know!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4D9    ;= "And back then I was one of the Union Tamers who were saved. If it weren't for this guy, I wouldn't be here right now..."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4DA    ;= "Exactly, that's how it is. And I thought I was the one being fooled!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_place_77         0xC, -1, 0x77, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x75, 0x1000, 0
    wait_frames_11         0x3C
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
    warp_70                0xBD, 0x75, 0    ;= "North Leader Room, map 2415"
    ret_7
L25E0:
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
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
    actor_place_77         0, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x6E, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_set_72          0xB2, 0x52, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4DB    ;= "Oh, ^P! Have you found the 'Ginseng' yet?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0x1E
    actor_set_frame_79     8, 0x39, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4DC    ;= "What?! Not yet?? Why not?? But Yui's been stuck like this for ages!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4DD    ;= "Hey now, settle down. Don't get yourself so worked up!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4DE    ;= "That's right, kid. Just believe in ^P."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4DF    ;= "I'll tell you the location again, so listen up, alright? Your destination is a small island near Proxy Port West. There you can ask AncientWisemon for the medicine. They're pretty intimidating, so don't push your luck!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4E0    ;= "If you just exit this building, and then go straight... You'll find the City Gates. Just exit there and you'll be close! Good luck!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4E1    ;= ".......................... Please, ^P! We absolutely must get that 'Ginseng' no matter what! We believe in you!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x75, 0x1000, 0
    wait_frames_11         0x1E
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
    warp_70                0xBD, 0x75, 0    ;= "North Leader Room, map 2415"
    ret_7
L2B1C:
    flag_set_45            0x520
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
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
    actor_place_77         0, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x6E, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_emote_81         9, 4, 0
    actor_emote_81         0xA, 4, 0
    actor_emote_81         0xC, 4, 0
    actor_emote_81         0xD, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    camera_set_72          0xB2, 0x52, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4EB    ;= "Oh, ^P! Have you got the 'Ginseng'?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4EC    ;= "I see! I knew you would, ^P!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         0xC, -1, 0x7A, 0x1000, 0
    actor_place_77         0xD, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4ED    ;= "You should use the 'Ginseng' on the girl right away."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_place_77         8, -1, 0x7C, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L3D44
    wait_frames_11         0x14
    actor_place_77         8, -1, 0x79, 0x1000, 0
    actor_set_frame_79     8, 0x10, -1, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    music_play_41          -1    ;= "stop"
    wait_frames_11         0xB4
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4EE    ;= "W-why?! Nothing happened?! She's not waking up!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4EF    ;= "Don't panic, kid. Just give it time to work."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    actor_emote_81         0xB, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0x3C
    actor_emote_81         0xB, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4F0    ;= "Y...Yui...? Wake up, Yui! Please...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_emote_81         0xB, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0x3C
    actor_emote_81         0xB, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    actor_emote_81         9, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    actor_emote_81         0xC, 0, 0
    actor_emote_81         0xD, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xB, 0x2D, -1, 0
    wait_frames_11         0x3C
    actor_set_frame_79     0xB, 0x2E, -1, 0
    actor_wait_anim_80     0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    wait_frames_11         0xF
    music_play_41          0x2F    ;= "bm502"
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4F1    ;= "Alright! Yui's awake!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0, -1, 0
    actor_set_frame_79     9, 0, -1, 0
    actor_set_frame_79     0xA, 0, -1, 0
    actor_set_frame_79     0xC, 0, -1, 0
    actor_set_frame_79     0xD, 0, -1, 0
    wait_frames_11         0x78
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_emote_81         0xB, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4F2    ;= "Are you OK, Yui? Do you remember where we are? Can you say my name?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x4F3    ;= "Taku...to..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4F4    ;= "T-that's it! What about your own name...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    music_volume_95        0x3C
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x4F5    ;= "Takuto..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_emote_81         8, 4, 0
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    wait_frames_11         0x3C
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4F6    ;= "It didn't... work...?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x4F7    ;= "Ta...Takuto... Takuto, Takuto! Takuto! ...................... I'm sorry... I caused you so much trouble..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    music_volume_95        -1
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4F8    ;= "You scared me...! Looks like the medicine did work..."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4F9    ;= "W-what are you saying... That's embarassing... I really didn't... do much at all... Hahahaha...♪"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x4FA    ;= "I could hear you the entire time, you know? You kept telling me, 'It'll be alright, it'll be alright,' and stayed with me. Thank you for everything, Takuto."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4FB    ;= "...Ah!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_set_pose_114     0xD, 3, 5, 0
    wait_frames_11         0xF
    actor_emote_81         8, 6, 0
    actor_emote_81         0xA, 6, 0
    actor_emote_81         0xC, 6, 0
    actor_emote_81         0xD, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x4FC    ;= "A...! As I said...! (sniff!) It- it- it was... no... no big... deal! (sniff) Buahahahah...♪"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         0xA, 2, 0
    actor_emote_81         0xC, 2, 0
    actor_emote_81         0xD, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x4FD    ;= "Take it easy, kid. You look like you're on the verge of tears, there."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1D5, 0x4FE    ;= "My Tamer as not been able to 'Take it easy' in a very long time. Rather, he has been fighting tooth and nail this entire time. With Yui not waking up, and the Selectors attacking... Without a soul in this world he could trust... When we first met, he belived everyone was an enemy. He's probably still struggling with that way of thinking, now..."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x4FF    ;= "Hmmm... Kid may be small, but he's still a man, I guess..."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x2C, -1, 0
    wait_frames_11         0x3C
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x500    ;= "Hey, Takuto... Let's go back, alright? To where everyone else is..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x184, 0x501    ;= "............................ ...Yeah..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x502    ;= "^P... Could you please take us to where everyone else is waiting?"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x231, 0x503    ;= "I'm glad. That's a weight off my shoulders."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x23A, 0x504    ;= "Good for you, kid. And for you too, ^P... We're gonna stick around here a while longer, so... If you run into any trouble, don't hesitate to call us, alright?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 3, 0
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
    warp_70                9, 0x73, 0    ;= "Entrance Room, map 1006"
    ret_7
L3D44:
    obj_create_at_point_128 0, 0x9E7, 0, 0x70, 0xD, 0, 0x46, 2, 0
    sound_play_43          0x80    ;= "se360"
    wait_frames_11         0x5A
    exit_0
L3D80:
    if_flag_47             L3DAC, 0x451, 1    ;= "story part 4"
    if_flag_47             L3DAC, 0xAF6, 0
    set_handler_55         L3DDC
    run_handler_56
L3DAC:
    if_flag_47             L3DD8, 0x451, 1    ;= "story part 4"
    if_flag_47             L3DD8, 0xAF6, 1
    set_handler_55         L3E44
    run_handler_56
L3DD8:
    exit_0
L3DDC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x231, 0xE20    ;= "Ah, ummm... Please don't mind us."
    textbox_close_92
    flag_set_45            0xAF6
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L3E44:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x231, 0xE21    ;= "My partner is starting to remember something."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L3EA4:
    if_flag_47             L3ED0, 0x451, 1    ;= "story part 4"
    if_flag_47             L3ED0, 0xAF7, 0
    set_handler_55         L3F00
    run_handler_56
L3ED0:
    if_flag_47             L3EFC, 0x451, 1    ;= "story part 4"
    if_flag_47             L3EFC, 0xAF7, 1
    set_handler_55         L3F68
    run_handler_56
L3EFC:
    exit_0
L3F00:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x23A, 0xE22    ;= "WaruSea... Waru... Sea...? ......... I think I'm remembering something."
    textbox_close_92
    flag_set_45            0xAF7
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3F68:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x23A, 0xE23    ;= "I am... WaruSea♪ I'm not bad, I'm just WaruSea♪ I'm actually nice, WaruSea♪ ......... ...OH?! I finally remembered something?!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3FC8:
    if_flag_47             L3FF4, 0x451, 1    ;= "story part 4"
    if_flag_47             L3FF4, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L4198
    run_handler_56
L3FF4:
    if_flag_47             L4030, 0x451, 1    ;= "story part 4"
    if_flag_47             L4030, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L4030, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L41F8
    run_handler_56
L4030:
    if_flag_47             L406C, 0x451, 1    ;= "story part 4"
    if_flag_47             L406C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L406C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L4258
    run_handler_56
L406C:
    if_flag_47             L40A8, 0x451, 1    ;= "story part 4"
    if_flag_47             L40A8, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L40A8, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L42B8
    run_handler_56
L40A8:
    if_flag_47             L40D4, 0x451, 1    ;= "story part 4"
    if_flag_47             L40D4, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L4318
    run_handler_56
L40D4:
    if_flag_47             L40F0, 0x452, 1    ;= "story part 5"
    set_handler_55         L4378
    run_handler_56
L40F0:
    if_flag_47             L412C, 0x453, 1    ;= "story finished"
    if_flag_47             L412C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L412C, 0xB58, 0
    set_handler_55         L43D8
    run_handler_56
L412C:
    if_flag_47             L4168, 0x453, 1    ;= "story finished"
    if_flag_47             L4168, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L4168, 0xB58, 1
    set_handler_55         L4440
    run_handler_56
L4168:
    if_flag_47             L4194, 0x453, 1    ;= "story finished"
    if_flag_47             L4194, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L44A0
    run_handler_56
L4194:
    exit_0
L4198:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xE24    ;= "Oh, if it isn't ^P. How're the kids doing? I'm glad everyone's safe!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L41F8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xE25    ;= "Oh, so you're a Bronze Tamer, now! Though I think it took you too long to reach this rank!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4258:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xE26    ;= "What, you became a Silver Tamer?! Welll, it IS you after all, ^P."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L42B8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xE27    ;= "Whoa! You became a Gold Tamer?! Wow! That's awesome! You did it! Amazing job!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4318:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xE28    ;= "I see... That's why things seemed noisy here... Those Selectors finally made their attack for real... Still, ^P! So long as your here, I know the Digital World is in safe hands!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4378:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xEC7    ;= "You're... really doing some amazing work, you know? I've said this before, to just leave the Selectors be. After all, you don't lose or gain anything from it, right? But I guess that's how it is for the world's best Tamer. You truly are super cool!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L43D8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xFB5    ;= "You did it, [Player Name}! I knew you could! The rumor mentioned you not only defeated the Selectors, But you also eliminated the Bandits as well. ...Huh? Is that not right?"
    textbox_close_92
    flag_set_45            0xB58
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4440:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xFB6    ;= "Sounds like the Bandits tried to defeat the Selectors as well... ...I can't help but feel troubled hearing something like that... Does that mean those guys weren't bad all along...?"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L44A0:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x23A, 0xFB7    ;= "Whoa! Legend Tamer! Now you've gone and done it! I knew all along you were one incredible Tamer, damn it! As expected of the Tamer I found to have potential!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4500:
    if_flag_47             L452C, 0x451, 1    ;= "story part 4"
    if_flag_47             L452C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L46D0
    run_handler_56
L452C:
    if_flag_47             L4568, 0x451, 1    ;= "story part 4"
    if_flag_47             L4568, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L4568, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L4730
    run_handler_56
L4568:
    if_flag_47             L45A4, 0x451, 1    ;= "story part 4"
    if_flag_47             L45A4, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L45A4, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L4790
    run_handler_56
L45A4:
    if_flag_47             L45E0, 0x451, 1    ;= "story part 4"
    if_flag_47             L45E0, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L45E0, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L47F0
    run_handler_56
L45E0:
    if_flag_47             L460C, 0x451, 1    ;= "story part 4"
    if_flag_47             L460C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L4850
    run_handler_56
L460C:
    if_flag_47             L4628, 0x452, 1    ;= "story part 5"
    set_handler_55         L48B0
    run_handler_56
L4628:
    if_flag_47             L4664, 0x453, 1    ;= "story finished"
    if_flag_47             L4664, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L4664, 0xB59, 0
    set_handler_55         L4910
    run_handler_56
L4664:
    if_flag_47             L46A0, 0x453, 1    ;= "story finished"
    if_flag_47             L46A0, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L46A0, 0xB59, 1
    set_handler_55         L4978
    run_handler_56
L46A0:
    if_flag_47             L46CC, 0x453, 1    ;= "story finished"
    if_flag_47             L46CC, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L49D8
    run_handler_56
L46CC:
    exit_0
L46D0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xE29    ;= "I remember now... It was that Local Champion kid... There were rumors about him amongst the Digimon here. They used to say 'He'll become a really powerful Tamer!' Well, in any case, that kid must have been pretty cool, huh?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4730:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xE2A    ;= "Oh my, you've become a Bronze Tamer? I wonder if you'll pass me, some day?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4790:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xE2B    ;= "Oh my, Silver Tamer? Did you just overtake me? Awww, I wanted to be the cool senior just a bit longer...♪"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L47F0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xE2C    ;= "Oh my, Gold Tamer? You're way past me, now, huh? But because it's you, ^P, I'll let it go♪"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4850:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xE2D    ;= "Becoming a Platinum Tamer is amazing, but... Facing off against the Selectors all by yourself is even more so... Just which Super Hero are you, anyway?! You're just waaay too cool! I'm shaking here!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L48B0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xEC8    ;= "You really are going to fight the Selectors all by yourself, huh? You're amazing... In that case, I'll throw out the confetti! And WaruSea will handle the smoke and lighting! That'll make you even cooler, don't you think?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4910:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xFB8    ;= "Oh my, if it isn't our savior! Welcome! Come in!♪ What's up with that amused face...? Isn't that what everyone in the area's calling you? Then it must be true, huh? Right, savior?♪"
    textbox_close_92
    flag_set_45            0xB59
    actor_set_pose_114     0x17, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4978:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xFB9    ;= "But to think you handled it all on your own... What's that? You weren't all alone...? The Bandits helped you...? You mean THOSE shady guys...? Huh... I guess you shouldn't judge people by their looks..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L49D8:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x231, 0xFBA    ;= "Oh my, this time you're going for Legend Tamer?! I had heard about Tamers becoming legendary before, but... I didn't realize it was an actual Tamer Rank... But well... It suits you well, ^P! After all, you're already a legend♪"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4A38:
    set_handler_55         L4A44
    exit_0
L4A44:
    call_6                 L4CB4
    map_unload_51          0
    warp_70                0xBF, 1, 0    ;= "North City, map 2417"
L4A64:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L4A7C:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L4B1C, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L4AFC, 0, 0
    digireport_175         1
    jump_5                 L4B04
L4AFC:
    digireport_175         0
L4B04:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L4B1C:
    wait_frames_11         0
    jump_1                 L4A7C
L4B2C:
    set_handler_55         L4B38
    exit_0
L4B38:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L4B7C, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L4B8C
L4B7C:
    control_on_57
    set_handler_55         0
    ret_7
L4B8C:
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
    spawn_slot_22          0, L7B80
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L4CB4
    if_flag_47             L4C8C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L4C8C:
    if_flag_47             L4CB4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L4CB4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L4CD0:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L4D04:
    set_handler_55         L4D10
    exit_0
L4D10:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L52A0, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L51D8, 0x577, 1
    if_flag_47             L51D8, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L51D8:
    if_flag_47             L5278, 0x453, 0    ;= "story finished"
    if_flag_47             L5210, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L5210:
    if_flag_47             L5238, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L5238:
    if_flag_47             L5260, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L5260:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L5278:
    if_flag_47             L52A0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L52A0:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L52C4:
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
    if_var_21              L53B0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L53B0:
    if_var_21              L53EC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L53EC:
    if_var_21              L54E4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L6508
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L6010
L54E4:
    set_handler_55         0
    ret_7
L54F0:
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
    if_var_21              L55DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L55DC:
    if_var_21              L57AC, 0x5000, -1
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
    spawn_slot_22          0, L6548
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L577C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5754, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5754:
    if_flag_47             L577C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L577C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L6010
L57AC:
    set_handler_55         0
    ret_7
L57B8:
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
    if_var_21              L58A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L58A4:
    if_var_21              L5A74, 0x5000, -1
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
    spawn_slot_22          0, L6588
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5A44, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5A1C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5A1C:
    if_flag_47             L5A44, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5A44:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L6010
L5A74:
    set_handler_55         0
    ret_7
L5A80:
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
    if_var_21              L5B6C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5B6C:
    if_var_21              L5D3C, 0x5000, -1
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
    spawn_slot_22          0, L65C8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5D0C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5CE4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5CE4:
    if_flag_47             L5D0C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5D0C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L6010
L5D3C:
    set_handler_55         0
    ret_7
L5D48:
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
    if_var_21              L5E34, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5E34:
    if_var_21              L6004, 0x5000, -1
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
    spawn_slot_22          0, L65C8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5FD4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5FAC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5FAC:
    if_flag_47             L5FD4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5FD4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L6010
L6004:
    set_handler_55         0
    ret_7
L6010:
    var_set_19             1, 0
    music_save_97
    if_var_21              L6048, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L6048:
    if_var_21              L6070, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L6070:
    field_screen_153       0, 0
    if_var_21              L60BC, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L60BC:
    if_var_21              L611C, 1, 0
    if_flag_47             L60F4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L60F4:
    if_flag_47             L611C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L611C:
    if_var_21              L6144, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L6144:
    if_var_21              L616C, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L616C:
    if_var_21              L6194, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L6194:
    if_var_21              L61BC, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L61BC:
    if_var_21              L61E4, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L61E4:
    if_var_21              L620C, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L620C:
    if_var_21              L6234, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L6234:
    if_var_21              L625C, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L625C:
    if_var_21              L6284, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L6284:
    if_var_21              L62AC, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L62AC:
    if_var_21              L62D4, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L62D4:
    if_var_21              L62FC, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L62FC:
    if_var_21              L6324, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L6324:
    if_var_21              L634C, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L634C:
    if_var_21              L6374, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L6374:
    if_var_21              L639C, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L639C:
    if_var_21              L63C4, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L63C4:
    if_var_21              L63EC, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L63EC:
    if_var_21              L6414, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L6414:
    if_var_21              L643C, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L643C:
    if_var_21              L6464, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L6464:
    if_var_21              L648C, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L648C:
    if_var_21              L64B4, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L64B4:
    if_var_21              L64DC, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L64DC:
    if_var_21              L6504, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L6504:
    ret_7
L6508:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6548:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6588:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L65C8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6608:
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
L66E0:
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
L67B8:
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
L6890:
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
L6968:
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
L6A40:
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
L6B18:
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
L6BF0:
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
L6CC8:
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
L6DA0:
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
L6E78:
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
L6F50:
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
L7028:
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
L71BC:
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
L7350:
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
    spawn_slot_22          0, L744C
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L744C:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L7488:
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
    spawn_slot_22          0, L7584
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L7584:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L75C0:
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
    spawn_slot_22          0, L7828
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L7828:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L7864:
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
    spawn_slot_22          0, L7ACC
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L7ACC:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L7B08:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L7B44:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L7B80:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L7BD0:
    exit_0
.data
.points  ; id, x, y
    .point 124, 264, 164
    .point 123, 320, 176
    .point 122, 288, 192
    .point 121, 280, 172
    .point 120, 344, 188
    .point 119, 312, 204
    .point 118, 328, 196
    .point 117, 384, 224
    .point 116, 416, 256
    .point 115, 464, 280
    .point 114, 296, 164
    .point 113, 264, 180
    .point 112, 256, 160
    .point 111, 304, 184
    .point 110, 352, 208
    .point 109, 552, 308
    .point 108, 528, 296
    .point 107, 520, 326
    .point 106, 496, 312
    .point 105, 560, 328
    .point 104, 576, 336
    .point 103, 368, 552
    .point 102, 384, 544
    .point 101, 344, 564
    .point 100, 304, 584
    .point 0, 96, 688
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  48, 696,  80, 712,  48, 728,  16, 712
    .area 1,  336, 216,  368, 200,  384, 208,  352, 224
    .area 2,  560, 344,  592, 328,  608, 336,  576, 352
    .area 3,  496, 504,  480, 512,  448, 496,  464, 488
    .area 4,  320, 592,  304, 600,  272, 584,  288, 576
    .area 5,  176, 664,  160, 672,  128, 656,  144, 648
