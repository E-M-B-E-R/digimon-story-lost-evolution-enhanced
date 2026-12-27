; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x77B8, 0x7868, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x89, 0, 0
    music_play_41          0xF    ;= "bm107: Union and leader rooms"
    menu_script_69         L4710
    call_6                 L0424
    call_6                 L0080
    player_place_54        4, 0, 0
    call_6                 L48B4
    goto_10                L4648
L0080:
    if_flag_47             L00D0, 0x451, 1    ;= "story part 4"
    if_flag_47             L00D0, 0x4F2, 0
    actor_spawn_53         0x65, 0, 9, 0x191, 5, 0, 7, 2, 0, 0, 0
L00D0:
    if_flag_47             L0160, 0x451, 1    ;= "story part 4"
    if_flag_47             L0160, 0x4F3, 1
    if_flag_47             L0160, 0x4F4, 0
    actor_spawn_53         0x6A, 0, 9, 0x193, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, 0, 0xA, 0x1EF, 3, 0, 7, 2, 0, 0, 0
L0160:
    if_flag_47             L0250, 0x451, 1    ;= "story part 4"
    if_flag_47             L0250, 0x4F6, 1
    if_flag_47             L0250, 0x4F7, 0
    actor_spawn_53         0x77, 0, 9, 0x193, 0x28, 2, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 0xA, 0x1FA, 0x28, 2, 7, 2, 0, 0, 0
    actor_spawn_53         0x79, 0, 0xB, 0x253, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7C, 0, 0xC, 0x1D2, 3, 0, 7, 2, 0, 0, 0
L0250:
    if_flag_47             L0340, 0x451, 1    ;= "story part 4"
    if_flag_47             L0340, 0x4F7, 1
    if_flag_47             L0340, 0x4F8, 0
    actor_spawn_53         0x77, 0, 9, 0x193, 0x28, 2, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 0xA, 0x1FA, 0x28, 2, 7, 2, 0, 0, 0
    actor_spawn_53         0x79, 0, 0xB, 0x253, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7C, 0, 0xC, 0x1D2, 3, 0, 7, 2, 0, 0, 0
L0340:
    if_flag_47             L03A0, 0x451, 1    ;= "story part 4"
    if_flag_47             L03A0, 0x4F3, 1
    if_flag_47             L03A0, 0x4FA, 0
    actor_spawn_53         0x65, L3920, 0x12, 0x191, 5, 1, 7, 2, 0, 0, 0
L03A0:
    if_flag_47             L03E0, 0x4F9, 1
    actor_spawn_53         0x7E, L3A44, 0x13, 0x193, 3, 1, 7, 2, 0, 0, 0
L03E0:
    if_flag_47             L0420, 0x4F9, 1
    actor_spawn_53         0x7A, L4030, 0x14, 0x1FA, 3, 1, 7, 2, 0, 0, 0
L0420:
    ret_7
L0424:
    area_trigger_52        0, L461C, 1, 0
    area_trigger_52        1, L216C, 1, 0
    area_trigger_52        2, L1AF4, 1, 0
    area_trigger_52        3, L0AE4, 1, 0
    area_trigger_52        5, L048C, 1, 0
    ret_7
L048C:
    if_flag_47             L04B8, 0x451, 1    ;= "story part 4"
    if_flag_47             L04B8, 0x4F2, 0
    set_handler_55         L04BC
    run_handler_56
L04B8:
    exit_0
L04BC:
    flag_set_45            0x4F2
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
    actor_place_77         0, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x66, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x191, 0x3B9    ;= "Hm? Are you a newbie Tamer...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x191, 0x3BA    ;= "I see. It appears you aren't very knowledgeable yet. That's quite convenient for me. For you see, I was once feared as the former Tamer King... And I shall teach you the unforgiving life of a Tamer!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x5F, -1, 0x5D, -1, 0x5E    ;= "Piximon" | "-" | "Grademon" | "-" | "Flaremon"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x18
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L07E4, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4F2
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L07E4:
    image_show_68          1, 0, 0x10, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4F3
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x191, 0x3BB    ;= "Y-you're the one who's unforgiving! W-Why don't you just tone things down a little!? Get out of here!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x191, 0x3BC    ;= "Argh, fine! I'll allow you to pass through here! Grrr, and I was once the fearsome Tamer King, Now I'm falling behind a bunch of pathetic children...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x191, 0x3BD    ;= "Hm? You know those pathetic kids? They totally blasted through this area with ease, and are now the Local Champions of South City, in Graphics Board South just nearby."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x191, 0x3BE    ;= "If you continue on at this rate, you'll probably fight them, too. They're absurdly strong, those kids. Almost unfairly powerful. They were strong enough to shock even me, the Tamer King. Well, I mean I guess you garnered the same reaction from me. It's possible you may be able to win against them... good luck."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x85, 0x67, 0    ;= "East Leader Room, map 2355"
    ret_7
L0AE4:
    if_flag_47             L0B20, 0x451, 1    ;= "story part 4"
    if_flag_47             L0B20, 0x4F3, 1
    if_flag_47             L0B20, 0x4F4, 0
    set_handler_55         L0B24
    run_handler_56
L0B20:
    exit_0
L0B24:
    flag_set_45            0x4F4
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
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
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x69, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_set_pose_114     8, 1, 1, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_emote_81         0xA, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1EF, 0x3BF    ;= "What's that, you bastard?! Say that one more time, I dare you!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3C0    ;= "Like I said, if you really wanna go off and fight, then do it yourself! Get your giant bony ass outta here, SkullBaluchimon! Uhyohyohyohyo...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1EF, 0x3C1    ;= "Just who do you think you are, screwing with me like that?!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_place_77         9, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3C2    ;= "Look, we've got a guest. Off you go, I'll watch over you. You can always yell out 'Help me!' if things get too tough for you! Uhyohyohyohyo...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_emote_81         0xA, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1EF, 0x3C3    ;= "I don't need your help anyway, so just stay out of my way."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3C4    ;= "You bet I'll stay back and watch, little SkullBaluchimon. Watch your pathetic loss, that is♪ Uhyohyohyohyo...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xA, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1EF, 0x3C5    ;= "Remember this, you idiot... Once I'm done with this kid, you're next!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x60, -1, -1, 0x61    ;= "-" | "SkBaluchimon" | "-" | "-" | "Puppetmon"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x18
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L1170, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4F4
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1170:
    image_show_68          1, 0, 0x10, 0
    camera_set_72          0x70, 0x134, 0, 0
    wait_camera_73         0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4F5
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3C6    ;= "Oh nooo, you lost... Isn't that just too baaad... Uhyohyohyohyo...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1EF, 0x3C7    ;= "Damn it...! I can't do this anymore!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    spawn_slot_22          0, L1ABC
    sound_play_43          0x65    ;= "se333"
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0xF
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3C8    ;= "Well, I saw it coming. You were too conceited, after all. This little SkullBaluchimon is simply a replacement partner. If my real partner was here... We'd be able to defeat you in but a single strike, you know?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_spawn_53         0x70, 0, 0xB, 0x1FA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 7, 0
    textbox_open_90        0, 9, 0
    say_93                 0xB, 0x1FA, 0x3C9    ;= "Aren't you the one who's gotten too full of himself, Bibir...?"
    textbox_close_92
    actor_emote_81         8, 4, 0
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xB, 0
    actor_place_77         0xB, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 7, 0
    camera_set_72          0x70, 0x134, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1FA, 0x3CA    ;= "I see you're still a good-for-nothing piece of trash. Keep going like that, and you'll be getting a personal beating from me."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3CB    ;= "Uhyohyohyohyo...! It's been forever! Did you finally find that present I left for you?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1FA, 0x3CC    ;= "Shut your mouth, fool. You just step aside and keep hold of that Digivice of yours."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3CD    ;= "Now that's the little Devi that I know! Hey, here's an idea. Why don't we show that Tamer over there... Just how powerful of a team we can be! It'll be a revenge match for SkullBaluchimon! Uhyohyohyohyo...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1FA, 0x3CE    ;= "A revenge match...? Enough screwing around... You're the one who tripped up SkullBaluchimon in the end, after all!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_place_77         0xB, -1, 0x72, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1FA, 0x3CF    ;= "Well... seeing as I wouldn't go as far as to call us friends now... Could you just go along with this for a little bit?"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x62, -1, 0x63, -1    ;= "-" | "MMyotismon" | "-" | "Pukumon" | "-"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x18
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L17B4, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4F4
    flag_clear_46          0x4F5
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L17B4:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4F6
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3D0    ;= "Look at you, acting all high and mighty, but you still couldn't win! Uhyohyohyohyo...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1FA, 0x3D1    ;= "What are you doing, you fool?! Isn't that the HP Charge?! Pffffhahahaha...!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3D2    ;= "Let's go, one more round! I can feel it all coming back to me! This time will be the real deal! The deciding match!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1FA, 0x3D3    ;= "Oh yeah! Defeating a Tamer like this isn't satisfiying! With this momentum, I'm sure we can defeat the Local Champion!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3D4    ;= "Uhyohyohyohyo...!♪ That's the spirit, little Devi! Let's do this! You can do it, right? Right?! Let's finish this in a single strike!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x74, 0x2000, 0
    actor_place_77         0xB, -1, 0x74, 0x2000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xB, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x85, 0x69, 0    ;= "East Leader Room, map 2355"
    ret_7
L1ABC:
    obj_create_59          0, 0x9E1, 0, 0xF0, 0x198, 0xF, 0, 0x64, 2, 0
    wait_frames_11         0x5A
    exit_0
L1AF4:
    if_flag_47             L1B30, 0x451, 1    ;= "story part 4"
    if_flag_47             L1B30, 0x4F6, 1
    if_flag_47             L1B30, 0x4F7, 0
    set_handler_55         L1B34
    run_handler_56
L1B30:
    exit_0
L1B34:
    flag_set_45            0x4F7
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0xC, 3, 3, 0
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
    actor_place_77         0, -1, 0x74, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x74, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    sound_play_43          0x56    ;= "se318"
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x130, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0xC8, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x140, 0xC8, 0x8000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    camera_set_72          0xA0, 0x34, 0x3000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3D5    ;= "...What's up with you noisy punks? You're so weak, you're not even worth my time."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x3000, 0
    wait_camera_73         0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x85, 0x74, 0    ;= "East Leader Room, map 2355"
    ret_7
L216C:
    if_flag_47             L21A8, 0x451, 1    ;= "story part 4"
    if_flag_47             L21A8, 0x4F7, 1
    if_flag_47             L21A8, 0x4F8, 0
    set_handler_55         L21AC
    run_handler_56
L21A8:
    exit_0
L21AC:
    flag_set_45            0x4F8
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0xC, 3, 3, 0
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
    actor_place_77         0, -1, 0x75, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x75, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_set_72          0xA0, 0x34, 0x2000, 0
    wait_camera_73         0
    actor_set_frame_79     9, 0x29, -1, 0
    actor_set_frame_79     0xA, 0x29, -1, 0
    actor_wait_anim_80     9, 0
    actor_wait_anim_80     0xA, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3D6    ;= "Uhyo...hyohyohyohyo... ...♪ Damn it..... how...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3D7    ;= "Pffha... haha... ha... We were utterly destroyed..."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3D8    ;= "Despite losing, you're still laughing. You guys are insane..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         8, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_frame_79     8, 0x32, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3D9    ;= "Once you've lost, you can feel free to laugh all you want, too."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x65, -1, -1, 0x64, -1    ;= "Boltmon" | "-" | "-" | "EXEraser β" | "-"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x18
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L2594, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4F8
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L2594:
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 3, 7, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4F9
    flag_set_45            0x91B
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3DA    ;= "Even if one loses, they still somehow enjoy it. Maybe because they have a partner they can grow stronger with, huh? I won't ever forget this feeling."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     0xC, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3DB    ;= "Now then, please leave me. Play time's over."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_emote_81         0xC, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3DC    ;= "You're no longer of any use to me. As am I no longer any use to you, either, right? After all... We are no longer the Champions of this town."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0x1E
    spawn_slot_22          0, L38B4
    sound_play_43          0x65    ;= "se333"
    actor_place_77         0xC, -1, 0, 0, 0
    wait_actor_idle_78     0xC, 0
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3DD    ;= "If you have any plan of continuing onwards to the next town, You're going to need this key. Use it to enter South City. That's where the next Local Champion is."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x39F, 1    ;= "South City Address"
    say_93                 0, 0, 0x3DE    ;= "Obtained a Key Item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x253, 0x3DF    ;= "As Local Champion, you're now free to stay here as you wish. Since you are this... city's new... lo...cal... Cham... pi... on..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_spawn_53         0x79, 0, 0xD, 0x182, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    actor_remove_83        0xB, 0
    actor_emote_81         0xD, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    actor_emote_81         0xD, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xD, 0x2C, -1, 0
    actor_wait_anim_80     0xD, 0
    actor_set_pose_114     0xD, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3E0    ;= "Huh...? Hey, ^P... Where are we?"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3E1    ;= "ASUKAAAA!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         0xA, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3E2    ;= "Pfffffhahahaha...! You finally woke up! I never expected you'd be the Local Champion, I was shocked! I ended up letting my guard down and got totally defeated by you!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    wait_frames_11         0xF
    actor_emote_81         0xD, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3E3    ;= "Who are you...?"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_place_77         8, -1, 0x7C, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         9, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3E4    ;= "What's with you, Little Devi? Do you know this Champion?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xD, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3E5    ;= "Little Devi...? Could you be... THAT Little Devi?!"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3E6    ;= "That's right, it's me! I've been looking for the red Digimon that kidnapped you! Along the way I ran into this super uncool partner, here!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3E7    ;= "Kidnapped...? I remember talking to a strange Digimon back in Palette Amazon... Huh...? What happened after that, again...? It's all fuzzy..."
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3E8    ;= "Wait, you found Hiroyuki, too? And around the same time, I ended up disappearing?! Whoa... I don't remember any of that..."
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3E9    ;= "Huh...? Yui? I don't really remember seeing her, but... Give me a moment, I'll try and think back..."
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_emote_81         0xD, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    actor_emote_81         0xD, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3EA    ;= "I'm sorry, I really can't remember anything... Are you looking for Yui and Takuto right now, ^P?"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3EB    ;= "Alright, then I'm sorry but I think I'll head back to the DigiBase. My head's been all messed up since I woke up. How do I go about returning to the DigiBase from here, though...?"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xD, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    textbox_shake_124      4, 0x20000000
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3EC    ;= "Oho?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 6, 0
    actor_emote_81         0xA, 6, 0
    actor_emote_81         0xD, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3ED    ;= "Both the new and former Local Champions are leaving?? Then does that make us the temporary Champions?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3EE    ;= "Are you really alright with handing the Champion title over to us?"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3EF    ;= "You're saying all this but... I don't really understand any of it, so just do what you think is best?"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x193, 0x3F0    ;= "Uhyooo! How lucky! Uhyohyohyohyo...! What do you think, Little Devi?! We really did it, didn't we?! Didn't I tell you I'd show you what it's like to be at the top someday?! You'd better thank me for this!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3F1    ;= "Pfffhahahahaha...! As if, we're not even half way! Besides, you barely did any of the work!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         0xD, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    actor_place_77         0xD, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 1, 7, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_place_77         0xA, -1, 0x7E, 0x1000, 0
    actor_place_77         9, -1, 0x7E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0x1E
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3F6    ;= "What is it...?"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3F7    ;= "If you're really leaving, then we'll give you this Gate Disk. If you use that, you'll instantly be taken back to the DigiBase."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         0xA, -1, 0x7F, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    wait_frames_11         0x2D
    actor_place_77         0xA, -1, 0x7A, 0x1000, 0
    actor_set_frame_79     0xA, 0xC, -1, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3F8    ;= "That'd be great... You'll be alright now, won't you...?"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3F9    ;= "Yeah, I'll be fine, I've got nothing to worry about now. And I have you to thank for that. I'm honestly so grateful that you're finally back to yourself."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3FA    ;= "...Thank you. Don't let that Tamer of yours get away again, you got that?"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3FB    ;= "Stop that, you're giving me the creeps... it's not like I care... ……… ……… Yeah, I know, Asuka. I won't let him leave my sight."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     0xD, 1, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x182, 0x3FC    ;= "Alright, ^P. Sorry, but I'll be leaving ahead of you, ok?"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L38EC
    sound_play_43          0x65    ;= "se333"
    actor_remove_83        0xD, 0
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1FA, 0x3FD    ;= "I really owe you a lot, huh? Then, if you want to head to South City... There are two gates you can leave this city from, The one you want to leave from is the one with the Gate Tamer, Because Task Port South's DigiPort is located in that direction. Just head around the bend and you'll reach Graphics Board South."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xC, 0
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                0x87, 0x6E, 0    ;= "East City, map 2357"
    ret_7
L38B4:
    obj_create_59          0, 0x9E1, 0, 0x120, 0xA0, 0xF, 0, 0x64, 2, 0
    wait_frames_11         0x5A
    exit_0
L38EC:
    obj_create_at_point_128 0, 0x9E1, 0, 0x7B, 0xF, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L3920:
    if_flag_47             L394C, 0x451, 1    ;= "story part 4"
    if_flag_47             L394C, 0xAE5, 0
    set_handler_55         L397C
    run_handler_56
L394C:
    if_flag_47             L3978, 0x451, 1    ;= "story part 4"
    if_flag_47             L3978, 0xAE5, 1
    set_handler_55         L39E4
    run_handler_56
L3978:
    exit_0
L397C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x191, 0xD01    ;= "Somehow I no longer feel like staying here... But it'll be boring if I quit now... Hmmm... What should I do..."
    textbox_close_92
    flag_set_45            0xAE5
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L39E4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x191, 0xD02    ;= "What's difficult isn't taking up a challenge... But giving up on a challenge. I'm sure you'll understand in 30 years."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3A44:
    if_flag_47             L3A80, 0x451, 1    ;= "story part 4"
    if_flag_47             L3A80, 0x4FA, 1
    if_flag_47             L3A80, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L3C60
    run_handler_56
L3A80:
    if_flag_47             L3ABC, 0x451, 1    ;= "story part 4"
    if_flag_47             L3ABC, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L3ABC, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L3CC0
    run_handler_56
L3ABC:
    if_flag_47             L3AF8, 0x451, 1    ;= "story part 4"
    if_flag_47             L3AF8, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L3AF8, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L3D20
    run_handler_56
L3AF8:
    if_flag_47             L3B34, 0x451, 1    ;= "story part 4"
    if_flag_47             L3B34, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L3B34, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L3D80
    run_handler_56
L3B34:
    if_flag_47             L3B70, 0x451, 1    ;= "story part 4"
    if_flag_47             L3B70, 0x464, 1    ;= "Tamer Rank 4"
    if_flag_47             L3B70, 0xAE7, 0
    set_handler_55         L3DE0
    run_handler_56
L3B70:
    if_flag_47             L3B9C, 0x451, 1    ;= "story part 4"
    if_flag_47             L3B9C, 0xAE7, 1
    set_handler_55         L3E48
    run_handler_56
L3B9C:
    if_flag_47             L3BB8, 0x452, 1    ;= "story part 5"
    set_handler_55         L3EA8
    run_handler_56
L3BB8:
    if_flag_47             L3BF4, 0x453, 1    ;= "story finished"
    if_flag_47             L3BF4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L3BF4, 0xB2E, 0
    set_handler_55         L3F08
    run_handler_56
L3BF4:
    if_flag_47             L3C30, 0x453, 1    ;= "story finished"
    if_flag_47             L3C30, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L3C30, 0xB2E, 1
    set_handler_55         L3F70
    run_handler_56
L3C30:
    if_flag_47             L3C5C, 0x453, 1    ;= "story finished"
    if_flag_47             L3C5C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L3FD0
    run_handler_56
L3C5C:
    exit_0
L3C60:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xD05    ;= "Although it's only local, being a Local Champion would be great♪ 'Cause it'd feel like you've become awesome.♪ Though it would be a real godsend♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3CC0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xD06    ;= "What? You ranked up? You're a Bronze Tamer now...? Come on, you're better than that! Keep at it!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3D20:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xD07    ;= "So you ranked up to Silver Tamer... Y......... ...You're so lucky...!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3D80:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xD08    ;= "Y-you ranked up to Gold Tamer?! You actually made it?! Jeez... way to make the rest of us feel more left behind..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3DE0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xD09    ;= "You participated in the World Championship... So awesome... ......... ...Then what happened? Y-you won?! What?! World Champion?! Are... Are you an idiot?! Just how much stronger are you?!"
    textbox_close_92
    flag_set_45            0xAE7
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3E48:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xD0A    ;= "Don't you think that strength is strong? It's not fair! I bet you're a Digimon, and your party are the Tamers! I say that, but I don't even know what I'm going on about..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3EA8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xE9A    ;= "You're gonna fight the Selectors?! Why? For what justice? And moreover, all by yourself?? ...Uhyohyohyo...♪ Just how far are you going to go?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3F08:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xF35    ;= "On top of making it back safely, you defeated the Selectors alone?! And you rescued everyone, too?? Really, ^P. You're so perfect, isn't it boring? Let me get your heart racing again! .........Uhyohyohyo...♪"
    textbox_close_92
    flag_set_45            0xB2E
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3F70:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xF36    ;= "The fact that I simply cannot allow myself to laze around here anymore... It's all your fault! And your fault! And your fault! I'm thankful, you know? Very quietly in my heart."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3FD0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x193, 0xF37    ;= "Legend rank? What's that? A legendary Tamer? It sounds kinda cool, but I don't really get it. But weren't you a legend from the very beginning...? Or is the one who decides whether you're a legend or not... The Union? ...Uhyohyohyo...♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4030:
    if_flag_47             L406C, 0x451, 1    ;= "story part 4"
    if_flag_47             L406C, 0x4FA, 1
    if_flag_47             L406C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L424C
    run_handler_56
L406C:
    if_flag_47             L40A8, 0x451, 1    ;= "story part 4"
    if_flag_47             L40A8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L40A8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L42AC
    run_handler_56
L40A8:
    if_flag_47             L40E4, 0x451, 1    ;= "story part 4"
    if_flag_47             L40E4, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L40E4, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L430C
    run_handler_56
L40E4:
    if_flag_47             L4120, 0x451, 1    ;= "story part 4"
    if_flag_47             L4120, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L4120, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L436C
    run_handler_56
L4120:
    if_flag_47             L415C, 0x451, 1    ;= "story part 4"
    if_flag_47             L415C, 0x464, 1    ;= "Tamer Rank 4"
    if_flag_47             L415C, 0xAE9, 0
    set_handler_55         L43CC
    run_handler_56
L415C:
    if_flag_47             L4188, 0x451, 1    ;= "story part 4"
    if_flag_47             L4188, 0xAE9, 1
    set_handler_55         L4434
    run_handler_56
L4188:
    if_flag_47             L41A4, 0x452, 1    ;= "story part 5"
    set_handler_55         L4494
    run_handler_56
L41A4:
    if_flag_47             L41E0, 0x453, 1    ;= "story finished"
    if_flag_47             L41E0, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L41E0, 0xB2F, 0
    set_handler_55         L44F4
    run_handler_56
L41E0:
    if_flag_47             L421C, 0x453, 1    ;= "story finished"
    if_flag_47             L421C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L421C, 0xB2F, 1
    set_handler_55         L455C
    run_handler_56
L421C:
    if_flag_47             L4248, 0x453, 1    ;= "story finished"
    if_flag_47             L4248, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L45BC
    run_handler_56
L4248:
    exit_0
L424C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xD0D    ;= "Have you been to South City? If you leave from here.. Go to the gate where the Guard Tamer is, Near there is the DigiPort Task Port South. Head off to the side and you'll enter Graphics Board South."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L42AC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xD0E    ;= "So you've already entered the Championship... After you defeat all four city champions, You can finally stand at the starting line, right...? For someone like me, that's totally impossible. I can't even hope to defeat the Local Champion here, Bibir."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L430C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xD0F    ;= "Silver Tamer? I'm not surprised at all. With your strength, it was only obvious you'd get this far."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L436C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xD10    ;= "G-gold Tamer... I-I'm not surprised at all... I know you had... that kind of power in you..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L43CC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xD11    ;= "...What?! What did you say?! Kernel? Who's that?! Not that, what you said before that.. World... World Champion...?! You?! You're the World Champion?! How?!"
    textbox_close_92
    flag_set_45            0xAE9
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4434:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xD12    ;= "......... ......... Whoa! You surprised me! I had no time to react... The Digital World is in danger...? Like I care about that!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L4494:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xE9B    ;= "You're going to fight the Selectors? Well, knowing you, it makes sense. But why all alone? Is there some kind of restriction? Ah, I see, there's no one else you can rely on... Sorry, I didn't mean to be rude. Please do your best."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L44F4:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xF38    ;= "Looks like you've splendidly tackled everything that's come your way! Jeez... the nerve you have becoming such a great Tamer... Everyone around here are calling you their savior."
    textbox_close_92
    flag_set_45            0xB2F
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L455C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xF39    ;= "Hey, I heard you're perfectly fine being referred to as the savior, But aren't you doing all this work for essentially nothing? Is all that effort really worth mere praise? ...Though I guess referring to you like that suits you perfectly."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L45BC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1FA, 0xF3A    ;= "...Legend Tamer? Congrats... ...What's that mean, anyway? Don't get me wrong, I understand you've been working hard, But doesn't that mean you're now legendary? Can such young blood really handle such a title? It's usually something to look back on at the moment of death."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L461C:
    set_handler_55         L4628
    exit_0
L4628:
    call_6                 L4898
    map_unload_51          0
    warp_70                0x87, 1, 0    ;= "East City, map 2357"
L4648:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L4660:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L4700, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L46E0, 0, 0
    digireport_175         1
    jump_5                 L46E8
L46E0:
    digireport_175         0
L46E8:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L4700:
    wait_frames_11         0
    jump_1                 L4660
L4710:
    set_handler_55         L471C
    exit_0
L471C:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L4760, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L4770
L4760:
    control_on_57
    set_handler_55         0
    ret_7
L4770:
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
    spawn_slot_22          0, L7764
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L4898
    if_flag_47             L4870, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L4870:
    if_flag_47             L4898, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L4898:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L48B4:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L48E8:
    set_handler_55         L48F4
    exit_0
L48F4:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L4E84, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L4DBC, 0x577, 1
    if_flag_47             L4DBC, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L4DBC:
    if_flag_47             L4E5C, 0x453, 0    ;= "story finished"
    if_flag_47             L4DF4, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L4DF4:
    if_flag_47             L4E1C, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L4E1C:
    if_flag_47             L4E44, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L4E44:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L4E5C:
    if_flag_47             L4E84, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L4E84:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L4EA8:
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
    if_var_21              L4F94, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4F94:
    if_var_21              L4FD0, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4FD0:
    if_var_21              L50C8, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L60EC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L5BF4
L50C8:
    set_handler_55         0
    ret_7
L50D4:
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
    if_var_21              L51C0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L51C0:
    if_var_21              L5390, 0x5000, -1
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
    spawn_slot_22          0, L612C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5360, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5338, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5338:
    if_flag_47             L5360, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5360:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L5BF4
L5390:
    set_handler_55         0
    ret_7
L539C:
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
    if_var_21              L5488, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5488:
    if_var_21              L5658, 0x5000, -1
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
    spawn_slot_22          0, L616C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5628, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5600, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5600:
    if_flag_47             L5628, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5628:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L5BF4
L5658:
    set_handler_55         0
    ret_7
L5664:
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
    if_var_21              L5750, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5750:
    if_var_21              L5920, 0x5000, -1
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
    spawn_slot_22          0, L61AC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L58F0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L58C8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L58C8:
    if_flag_47             L58F0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L58F0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L5BF4
L5920:
    set_handler_55         0
    ret_7
L592C:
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
    if_var_21              L5A18, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5A18:
    if_var_21              L5BE8, 0x5000, -1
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
    spawn_slot_22          0, L61AC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5BB8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5B90, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5B90:
    if_flag_47             L5BB8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5BB8:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L5BF4
L5BE8:
    set_handler_55         0
    ret_7
L5BF4:
    var_set_19             1, 0
    music_save_97
    if_var_21              L5C2C, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L5C2C:
    if_var_21              L5C54, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L5C54:
    field_screen_153       0, 0
    if_var_21              L5CA0, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L5CA0:
    if_var_21              L5D00, 1, 0
    if_flag_47             L5CD8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5CD8:
    if_flag_47             L5D00, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5D00:
    if_var_21              L5D28, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L5D28:
    if_var_21              L5D50, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L5D50:
    if_var_21              L5D78, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L5D78:
    if_var_21              L5DA0, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L5DA0:
    if_var_21              L5DC8, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L5DC8:
    if_var_21              L5DF0, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L5DF0:
    if_var_21              L5E18, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L5E18:
    if_var_21              L5E40, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L5E40:
    if_var_21              L5E68, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L5E68:
    if_var_21              L5E90, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L5E90:
    if_var_21              L5EB8, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L5EB8:
    if_var_21              L5EE0, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L5EE0:
    if_var_21              L5F08, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L5F08:
    if_var_21              L5F30, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L5F30:
    if_var_21              L5F58, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L5F58:
    if_var_21              L5F80, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L5F80:
    if_var_21              L5FA8, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L5FA8:
    if_var_21              L5FD0, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L5FD0:
    if_var_21              L5FF8, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L5FF8:
    if_var_21              L6020, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L6020:
    if_var_21              L6048, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L6048:
    if_var_21              L6070, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L6070:
    if_var_21              L6098, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L6098:
    if_var_21              L60C0, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L60C0:
    if_var_21              L60E8, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L60E8:
    ret_7
L60EC:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L612C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L616C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L61AC:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L61EC:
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
L62C4:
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
L639C:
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
L6474:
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
L654C:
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
L6624:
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
L66FC:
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
L67D4:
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
L68AC:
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
L6984:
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
L6A5C:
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
L6B34:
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
L6C0C:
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
L6DA0:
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
L6F34:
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
    spawn_slot_22          0, L7030
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L7030:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L706C:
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
    spawn_slot_22          0, L7168
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L7168:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L71A4:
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
    spawn_slot_22          0, L740C
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L740C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L7448:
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
    spawn_slot_22          0, L76B0
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L76B0:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L76EC:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L7728:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L7764:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L77B4:
    exit_0
.data
.points  ; id, x, y
    .point 127, 264, 164
    .point 126, 288, 144
    .point 125, 304, 152
    .point 124, 288, 160
    .point 123, 272, 168
    .point 122, 256, 160
    .point 121, 264, 148
    .point 120, 328, 164
    .point 119, 296, 180
    .point 118, 312, 172
    .point 117, 352, 192
    .point 116, 448, 304
    .point 115, 288, 408
    .point 114, 264, 420
    .point 113, 248, 428
    .point 112, 384, 496
    .point 111, 240, 408
    .point 110, 224, 400
    .point 109, 248, 388
    .point 108, 264, 396
    .point 107, 264, 380
    .point 106, 280, 388
    .point 105, 224, 416
    .point 104, 288, 448
    .point 103, 560, 584
    .point 102, 608, 608
    .point 101, 624, 600
    .point 100, 560, 632
    .point 0, 432, 696
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  384, 704,  416, 720,  384, 736,  352, 720
    .area 1,  336, 200,  368, 184,  384, 192,  352, 208
    .area 2,  464, 312,  448, 320,  416, 304,  432, 296
    .area 3,  272, 456,  304, 440,  320, 448,  288, 464
    .area 4,  464, 552,  496, 536,  512, 544,  480, 560
    .area 5,  576, 640,  560, 648,  528, 632,  544, 624
