; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5EF4, 0x5F44, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xAD, 0, 0
    music_play_41          0xB    ;= "bm103: East City and West City"
    menu_script_69         L2E4C
    if_flag_47             L0088, 0x451, 1    ;= "story part 4"
    if_flag_47             L0088, 0x50D, 1
    if_flag_47             L0088, 0x50E, 0
    call_6                 L027C
L0088:
    call_6                 L023C
    call_6                 L00B8
    player_place_54        4, 0, 0
    call_6                 L2FF0
    goto_10                L2D84
L00B8:
    if_flag_47             L0118, 0x451, 1    ;= "story part 4"
    if_flag_47             L0118, 0x50F, 1
    if_flag_47             L0118, 0x517, 0
    actor_spawn_53         0x67, L0998, 0x12, 0x18F, 3, 1, 7, 2, 0, 0, 0
L0118:
    actor_spawn_53         0x68, L0A08, 0x13, 0x1EE, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, L0FDC, 0x14, 0x208, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, L15B0, 0x15, 0x1F9, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, L1B84, 0x16, 0x1CC, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, L2158, 0x17, 0x209, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6D, L272C, 0x18, 0x22C, 5, 1, 7, 2, 0, 0, 0
    ret_7
L023C:
    area_trigger_52        0, L2D00, 1, 0
    area_trigger_52        1, L2D2C, 1, 0
    area_trigger_52        2, L2D58, 1, 0
    ret_7
L027C:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 9, 0x18F, 3, 0, 7, 2, 0, 0, 0
    flag_set_45            0x50E
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x66, 0x2000, 0
    wait_actor_idle_78     9, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x467    ;= "H-hey, wait a minute!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x468    ;= "Could you please reconsider going past here...? I won't talk bad about you or anything, so... Could you just go back to where you came from and relax...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x38, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x469    ;= "No, please don't be like that... If I let you pass, I'm gonna be the one to get an earful! I won't bother you, I'm not even picking a fight, so come on... You don't want to get in trouble, either now, do you...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x38, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0x3C
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x46A    ;= "...Are you really determined to pass?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x46B    ;= "Fine then...! If it's a fight you want, then it's a fight you'll get! It's too late for regrets now, alright?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x145, 0x144, -1, 0x146    ;= "-" | "ExTyranomon" | "Brachiomon" | "-" | "Cherrymon"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x1A
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L07C4, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x50E
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L07C4:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x50F
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x46C    ;= "See, I lost! It's just as I expected! Fine then, just pass already!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x46D    ;= "I've had enough of you, just leave me alone! I really hate all this fighting and violence! Just go already, go wherever you want!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xA9, 0x65, 0    ;= "West City, map 2394"
    ret_7
L0998:
    set_handler_55         L09A8
    run_handler_56
    exit_0
L09A8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x18F, 0xDB4    ;= "......... I'm not cut out for this. I'm better suited to being a Guard than being a Tamer. That's why... I've decided to leave this city!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0A08:
    if_flag_47             L0A34, 0x451, 1    ;= "story part 4"
    if_flag_47             L0A34, 0x517, 0
    set_handler_55         L0C14
    run_handler_56
L0A34:
    if_flag_47             L0A70, 0x451, 1    ;= "story part 4"
    if_flag_47             L0A70, 0x517, 1
    if_flag_47             L0A70, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L0C74
    run_handler_56
L0A70:
    if_flag_47             L0AAC, 0x451, 1    ;= "story part 4"
    if_flag_47             L0AAC, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0AAC, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L0CD4
    run_handler_56
L0AAC:
    if_flag_47             L0AE8, 0x451, 1    ;= "story part 4"
    if_flag_47             L0AE8, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0AE8, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L0D34
    run_handler_56
L0AE8:
    if_flag_47             L0B24, 0x451, 1    ;= "story part 4"
    if_flag_47             L0B24, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0B24, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L0D94
    run_handler_56
L0B24:
    if_flag_47             L0B50, 0x451, 1    ;= "story part 4"
    if_flag_47             L0B50, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L0DF4
    run_handler_56
L0B50:
    if_flag_47             L0B6C, 0x452, 1    ;= "story part 5"
    set_handler_55         L0E54
    run_handler_56
L0B6C:
    if_flag_47             L0BA8, 0x453, 1    ;= "story finished"
    if_flag_47             L0BA8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0BA8, 0xB47, 0
    set_handler_55         L0EB4
    run_handler_56
L0BA8:
    if_flag_47             L0BE4, 0x453, 1    ;= "story finished"
    if_flag_47             L0BE4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0BE4, 0xB47, 1
    set_handler_55         L0F1C
    run_handler_56
L0BE4:
    if_flag_47             L0C10, 0x453, 1    ;= "story finished"
    if_flag_47             L0C10, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L0F7C
    run_handler_56
L0C10:
    exit_0
L0C14:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xDB5    ;= "It's best you don't continue forward from here, okay? It's best you don't get involved with the Local Champion, okay? Even my kind-hearted self gets irritated eventually, you know? By the way, the most irritating thing... Is my incompetence in being able to kick those types out."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C74:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xDB6    ;= "Whoa, you actually defeated the Local Champion... I wanted to give it a try if I had the chance, but... Well, whatever. Congratulations!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0CD4:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xDB7    ;= "So you're a Bronze Tamer? Whoa! Isn't that an amazing feeling? Then defeating the Local Champion wasn't enough for you, eh? Well, whatever. Congratulations!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D34:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xDB8    ;= "So you're a Silver Tamer? That's some strength you've got! Enough skill to make it to the DigiColosseum... Well, whatever. Congratulations!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D94:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xDB9    ;= "So you're a Gold Tamer? I'm surprised you made it this far! You might become World Champion at this rate... Well, whatever. Congratulations!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0DF4:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xDBA    ;= "So you're a Platinum Tamer? Then what's with that gloomy look? The Selectors attacked and everyone was kidnapped?! Everyone at the Colosseum was...? Both Tamers and Digimon...? ...I get it, but then... Why are you hesitating? Now's your chance! Get yourself together, Platinum Tamer!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0E54:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xEB5    ;= "You're gonna face the Selectors?! That's no simple feat! ...What? By yourself?! It's unfortunate that there are no other capable Tamers, huh... But I believe you can do something, as a Platinum Tamer! I seem enthused by this...? N-not at all!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0EB4:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xF81    ;= "You defeated the Selectors? That's incredible! Not to mention you rescued the kidnapped Tamers and Digimon! I'm in shock! Truly I am!"
    textbox_close_92
    flag_set_45            0xB47
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0F1C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xF82    ;= "I had no idea you'd manage to defeat the Selectors on your own. I don't think anyone believed such a thing was possible."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0F7C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1EE, 0xF83    ;= "I heard that you'd become a Legendary Tamer. And that you'd gone and become a star in the sky. But of course a story like that can't be true, can it? Such a rank actually exists? Huh..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0FDC:
    if_flag_47             L1008, 0x451, 1    ;= "story part 4"
    if_flag_47             L1008, 0x517, 0
    set_handler_55         L11E8
    run_handler_56
L1008:
    if_flag_47             L1044, 0x451, 1    ;= "story part 4"
    if_flag_47             L1044, 0x517, 1
    if_flag_47             L1044, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1248
    run_handler_56
L1044:
    if_flag_47             L1080, 0x451, 1    ;= "story part 4"
    if_flag_47             L1080, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1080, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L12A8
    run_handler_56
L1080:
    if_flag_47             L10BC, 0x451, 1    ;= "story part 4"
    if_flag_47             L10BC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L10BC, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1308
    run_handler_56
L10BC:
    if_flag_47             L10F8, 0x451, 1    ;= "story part 4"
    if_flag_47             L10F8, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L10F8, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1368
    run_handler_56
L10F8:
    if_flag_47             L1124, 0x451, 1    ;= "story part 4"
    if_flag_47             L1124, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L13C8
    run_handler_56
L1124:
    if_flag_47             L1140, 0x452, 1    ;= "story part 5"
    set_handler_55         L1428
    run_handler_56
L1140:
    if_flag_47             L117C, 0x453, 1    ;= "story finished"
    if_flag_47             L117C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L117C, 0xB48, 0
    set_handler_55         L1488
    run_handler_56
L117C:
    if_flag_47             L11B8, 0x453, 1    ;= "story finished"
    if_flag_47             L11B8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L11B8, 0xB48, 1
    set_handler_55         L14F0
    run_handler_56
L11B8:
    if_flag_47             L11E4, 0x453, 1    ;= "story finished"
    if_flag_47             L11E4, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1550
    run_handler_56
L11E4:
    exit_0
L11E8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xDBB    ;= "Hey, new Tamer. Make yourself at home. ...While I say that, that's really the only thing to do here. After all, you can't go and fight the Local Champion..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1248:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xDBC    ;= "You defeated the Local Champion? Is that so... Thank you! I wonder if the Tamers here will brighten up a little, now?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L12A8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xDBD    ;= "You become a Bronze Tamer, huh? If only the Tamers here felt a little bit of pressure to progress, too..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1308:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xDBE    ;= "You become a Silver Tamer, huh? That might be something good. We can put pressure on the Tamers here by saying... 'Even the newbie who just arrived has become a Silver Tamer!'♪"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1368:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xDBF    ;= "You become a Gold Tamer, huh? Now this may be a little too much... I know you hoped to motivate the Tamers here, ^P, but... Gold Rank just isn't a reality for them."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L13C8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xDC0    ;= "The Colosseum was attacked? And...? The Tamers and Digimon? They were all kidnapped?! ......... It's too bad, if you came here looking for help... You came to the wrong place..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1428:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xEB6    ;= "You're going to go fight the Selectors all by yourself? That's pretty difficult to do... But you're the only one who can! It's useless to ask the Tamers around here for help, you know? No doubt they'll just get spooked."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1488:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xF84    ;= "...You really defeated the Selectors? By yourself...? Sorry, but that didn't happen. It's simply impossible. I'm not saying I don't believe you, but... I just don't want to hear such an incredible story..."
    textbox_close_92
    flag_set_45            0xB48
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L14F0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xF85    ;= "You're always doing all sorts of things all by yourself. For that, I'm grateful to you... ......... In that case, I guess we're not really needed, are we?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1550:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x208, 0xF86    ;= "Legend Tamer, you say? Hmmm... How does it feel to be unrivaled in the Digital World? Do you feel all-powerful? Or do you feel like it's no big deal? I guess we can't understand. We're not you, after all."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L15B0:
    if_flag_47             L15DC, 0x451, 1    ;= "story part 4"
    if_flag_47             L15DC, 0x517, 0
    set_handler_55         L17BC
    run_handler_56
L15DC:
    if_flag_47             L1618, 0x451, 1    ;= "story part 4"
    if_flag_47             L1618, 0x517, 1
    if_flag_47             L1618, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L181C
    run_handler_56
L1618:
    if_flag_47             L1654, 0x451, 1    ;= "story part 4"
    if_flag_47             L1654, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1654, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L187C
    run_handler_56
L1654:
    if_flag_47             L1690, 0x451, 1    ;= "story part 4"
    if_flag_47             L1690, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1690, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L18DC
    run_handler_56
L1690:
    if_flag_47             L16CC, 0x451, 1    ;= "story part 4"
    if_flag_47             L16CC, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L16CC, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L193C
    run_handler_56
L16CC:
    if_flag_47             L16F8, 0x451, 1    ;= "story part 4"
    if_flag_47             L16F8, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L199C
    run_handler_56
L16F8:
    if_flag_47             L1714, 0x452, 1    ;= "story part 5"
    set_handler_55         L19FC
    run_handler_56
L1714:
    if_flag_47             L1750, 0x453, 1    ;= "story finished"
    if_flag_47             L1750, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1750, 0xB49, 0
    set_handler_55         L1A5C
    run_handler_56
L1750:
    if_flag_47             L178C, 0x453, 1    ;= "story finished"
    if_flag_47             L178C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L178C, 0xB49, 1
    set_handler_55         L1AC4
    run_handler_56
L178C:
    if_flag_47             L17B8, 0x453, 1    ;= "story finished"
    if_flag_47             L17B8, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1B24
    run_handler_56
L17B8:
    exit_0
L17BC:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xDC1    ;= "It'd be nice to live in a place like this on occasion. Leaving in peace and quiet, just relaxing the day away... ...Is what I originally thought... But honestly, I'm over it all, now."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L181C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xDC2    ;= "What? You defeated the Local Champion? What happened to him, then? He went to the DigiColosseum...? He's someone I can never hope to understand..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L187C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xDC3    ;= "Heh... It's great that you're participating in the Championship... This city doesn't have any conflict, So Digimon don't get the chance to Digivolve or Devolve. It's a big problem for us Digimon."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L18DC:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xDC4    ;= "Heh... It's great that you're participating in the Championship... This city doesn't have any conflict, So Digimon don't get the chance to Digivolve or Devolve. It's a big problem for us Digimon."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L193C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xDC5    ;= "Heh... It's great that you're participating in the Championship... This city doesn't have any conflict, So Digimon don't get the chance to Digivolve or Devolve. It's a big problem for us Digimon."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L199C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xDC6    ;= "You've entered the Championship, right? Is it true that the Colosseum was attacked...? ...So it was true... That's terrible... Well, I'm glad at least you made it out safely."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L19FC:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xEB7    ;= "You're going after the Selectors?! After you managed to escape the Colosseum unharmed... You're just going right back into danger on purpose...? Being a Platinum Tamer sure is tough..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A5C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xF87    ;= "Is it really true that you defeated the Selectors all by yourself? There's no way you could come out of that unscathed... And yet here you are... Is this what it means to be a Platinum Tamer? Hmmm..."
    textbox_close_92
    flag_set_45            0xB49
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1AC4:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xF88    ;= "About that rumor of you defeating the Selectors... So that wasn't a joke after all, huh."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B24:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1F9, 0xF89    ;= "Legend Tamer? I've heard that somewhere... Wait, you're the one who became the Legend Tamer? ......... ......... Huh..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B84:
    if_flag_47             L1BB0, 0x451, 1    ;= "story part 4"
    if_flag_47             L1BB0, 0x517, 0
    set_handler_55         L1D90
    run_handler_56
L1BB0:
    if_flag_47             L1BEC, 0x451, 1    ;= "story part 4"
    if_flag_47             L1BEC, 0x517, 1
    if_flag_47             L1BEC, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1DF0
    run_handler_56
L1BEC:
    if_flag_47             L1C28, 0x451, 1    ;= "story part 4"
    if_flag_47             L1C28, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1C28, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1E50
    run_handler_56
L1C28:
    if_flag_47             L1C64, 0x451, 1    ;= "story part 4"
    if_flag_47             L1C64, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1C64, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1EB0
    run_handler_56
L1C64:
    if_flag_47             L1CA0, 0x451, 1    ;= "story part 4"
    if_flag_47             L1CA0, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1CA0, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1F10
    run_handler_56
L1CA0:
    if_flag_47             L1CCC, 0x451, 1    ;= "story part 4"
    if_flag_47             L1CCC, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L1F70
    run_handler_56
L1CCC:
    if_flag_47             L1CE8, 0x452, 1    ;= "story part 5"
    set_handler_55         L1FD0
    run_handler_56
L1CE8:
    if_flag_47             L1D24, 0x453, 1    ;= "story finished"
    if_flag_47             L1D24, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1D24, 0xB4A, 0
    set_handler_55         L2030
    run_handler_56
L1D24:
    if_flag_47             L1D60, 0x453, 1    ;= "story finished"
    if_flag_47             L1D60, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1D60, 0xB4A, 1
    set_handler_55         L2098
    run_handler_56
L1D60:
    if_flag_47             L1D8C, 0x453, 1    ;= "story finished"
    if_flag_47             L1D8C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L20F8
    run_handler_56
L1D8C:
    exit_0
L1D90:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xDC7    ;= "Hmmm hmmm hmmm♪ ......... What? Was I humming just now?! Not good... I'm beginning to lose myself... I wasn't originally like this..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1DF0:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xDC8    ;= "You won against the Champion? Good job!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1E50:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xDC9    ;= "You became a Bronze Tamer? Good job!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1EB0:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xDCA    ;= "You became a Silver Tamer? Good job!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F10:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xDCB    ;= "You became a Gold Tamer? Good job!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F70:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xDCC    ;= "You became a PlatinumTamer? Good job! Then aren't you gonna go save your friends from the Selectors? Don't let everyone down, we're all supporting you, you hear?"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1FD0:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xEB8    ;= "You're gonna fight the Selectors?! You're pretty brave! If you don't, there's no one else who can do it... Then the Digital World will fall into the hands of the Selectors! I see, so you'll do it. Thank you, really♪"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2030:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xF8A    ;= "You defeat the Selectors?! I see! Great job! You really are incredible! Nothing to sneeze at indeed! You even went and rescued all those who were kidnapped, huh?! I see... Everyone's glad that they chose to believe in you! We're so thankful you've been here for us!"
    textbox_close_92
    flag_set_45            0xB4A
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2098:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xF8B    ;= "I know I've said this many times, but you're truly incredible! Wonderful, powerful, you're an amazing person! I can't help but feel proud of you, despite not knowing you!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L20F8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1CC, 0xF8C    ;= "You became a Legend Tamer? That's great! That's a Tamer Rank I haven't heard much about, but... It must be a pretty major step up, since it's you receiving it! So of course I'm gonna congratulate you, ^P!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2158:
    if_flag_47             L2184, 0x451, 1    ;= "story part 4"
    if_flag_47             L2184, 0x517, 0
    set_handler_55         L2364
    run_handler_56
L2184:
    if_flag_47             L21C0, 0x451, 1    ;= "story part 4"
    if_flag_47             L21C0, 0x517, 1
    if_flag_47             L21C0, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L23C4
    run_handler_56
L21C0:
    if_flag_47             L21FC, 0x451, 1    ;= "story part 4"
    if_flag_47             L21FC, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L21FC, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L2424
    run_handler_56
L21FC:
    if_flag_47             L2238, 0x451, 1    ;= "story part 4"
    if_flag_47             L2238, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L2238, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L2484
    run_handler_56
L2238:
    if_flag_47             L2274, 0x451, 1    ;= "story part 4"
    if_flag_47             L2274, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L2274, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L24E4
    run_handler_56
L2274:
    if_flag_47             L22A0, 0x451, 1    ;= "story part 4"
    if_flag_47             L22A0, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L2544
    run_handler_56
L22A0:
    if_flag_47             L22BC, 0x452, 1    ;= "story part 5"
    set_handler_55         L25A4
    run_handler_56
L22BC:
    if_flag_47             L22F8, 0x453, 1    ;= "story finished"
    if_flag_47             L22F8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L22F8, 0xB4B, 0
    set_handler_55         L2604
    run_handler_56
L22F8:
    if_flag_47             L2334, 0x453, 1    ;= "story finished"
    if_flag_47             L2334, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2334, 0xB4B, 1
    set_handler_55         L266C
    run_handler_56
L2334:
    if_flag_47             L2360, 0x453, 1    ;= "story finished"
    if_flag_47             L2360, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L26CC
    run_handler_56
L2360:
    exit_0
L2364:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xDCD    ;= "Just a little from here is North City and then after that... It's finally the World Championship at the DigiColosseum! ...That's what I think, anyway."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L23C4:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xDCE    ;= "You defeated the Local Champion? I'm happy for you... I don't think it's a bad thing this city doesn't have conflict... But to prevent people from going forward is just too much."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2424:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xDCF    ;= "You made it to the DigiColosseum already? For us, who are mostly retired, it's hard to believe that. It doesn't make sense, but we're a little jealous..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2484:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xDD0    ;= "You're a Silver Tamer, now? That's no big surprise. You were different from the others here from the beginning."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L24E4:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xDD1    ;= "You're a Gold Tamer, now? That's quite the feat. Looks like you've been working hard at the DigiColosseum."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2544:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xDD2    ;= "Hey, about the Selectors attacking the DigiColosseum... I wonder where the kidnapped Tamers have gone... They couldn't have been erased... Could they...?!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L25A4:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xEB9    ;= "You'll confront the Selectors? That sounds promising, but... Aren't there any other reliable Tamers around...? I think that going alone is just too dangerous..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2604:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xF8D    ;= "I heard the rumor about you defeating the Selectors... But to think you did such a thing all by yourself... Hmmm... Well, it's certainly something I'm grateful to you for... But coming from me, it just sounds like a terrible joke..."
    textbox_close_92
    flag_set_45            0xB4B
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L266C:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xF8E    ;= "I was pretty rude to you before, wasn't I? I really must thank you for saving the Digital World. Me, as well as everyone else... We're all thankful."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L26CC:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x209, 0xF8F    ;= "You ranked up to Legend Tamer?! Well, I guess its not that surprising considering it's you after all... But why you... I just don't get it at all."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L272C:
    if_flag_47             L2758, 0x451, 1    ;= "story part 4"
    if_flag_47             L2758, 0x517, 0
    set_handler_55         L2938
    run_handler_56
L2758:
    if_flag_47             L2794, 0x451, 1    ;= "story part 4"
    if_flag_47             L2794, 0x517, 1
    if_flag_47             L2794, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L2998
    run_handler_56
L2794:
    if_flag_47             L27D0, 0x451, 1    ;= "story part 4"
    if_flag_47             L27D0, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L27D0, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L29F8
    run_handler_56
L27D0:
    if_flag_47             L280C, 0x451, 1    ;= "story part 4"
    if_flag_47             L280C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L280C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L2A58
    run_handler_56
L280C:
    if_flag_47             L2848, 0x451, 1    ;= "story part 4"
    if_flag_47             L2848, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L2848, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2AB8
    run_handler_56
L2848:
    if_flag_47             L2874, 0x451, 1    ;= "story part 4"
    if_flag_47             L2874, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L2B18
    run_handler_56
L2874:
    if_flag_47             L2890, 0x452, 1    ;= "story part 5"
    set_handler_55         L2B78
    run_handler_56
L2890:
    if_flag_47             L28CC, 0x453, 1    ;= "story finished"
    if_flag_47             L28CC, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L28CC, 0xB4C, 0
    set_handler_55         L2BD8
    run_handler_56
L28CC:
    if_flag_47             L2908, 0x453, 1    ;= "story finished"
    if_flag_47             L2908, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2908, 0xB4C, 1
    set_handler_55         L2C40
    run_handler_56
L2908:
    if_flag_47             L2934, 0x453, 1    ;= "story finished"
    if_flag_47             L2934, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L2CA0
    run_handler_56
L2934:
    exit_0
L2938:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xDD3    ;= "Oh, you're a Tamer? Me too! I've got my Digivice and I'm raring to go! The problem is that the Local Champion doesn't wanna fight... And now my Digimon have wandered off somewhere..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2998:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xDD4    ;= "The Local Champion has finally opened up, you say? Don't go saying that now... Not after everyone's lost their motivation, Digimon, Digivices... Everyone and everything's already gone..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L29F8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xDD5    ;= "Ahaha... You're a Bronze Tamer...? Ahahaha... Of course you have... How vexing...!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2A58:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xDD6    ;= "Ohhh, you're a Silver Tamer now? Ahaha... It's just too much. I bet you're the talk of the town."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2AB8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xDD7    ;= "Whaaat? Since when did you become a Gold Tamer? AhahahaaaACHOO! ......... Sorry, my bad. I couldn't help but sneeze out of frustration♪"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2B18:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xDD8    ;= "You're a Platinum Tamer now? Ahahahahaha... Selectors? What the heck is that?! I don't know what you're on about! Surely dear Platinum Tamer can do something about it, right?! Hmph!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2B78:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xEBA    ;= "Hm? So you've decided to fight the Selectors? As the World Champion Platinum Tamer, You should be able to handle it, no problem!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2BD8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xF90    ;= "Ahahaha... So you're saying you're some super Tamer who managed to beat the Selectors AND save everyone?? Bwahahaha! What's up with that?! That's ridiculous! You think I'd just stand here in shock and awe hearing that?? Keh... Hahahaha! Don't make me laugh! I'm not jealous at all! Not one bit!"
    textbox_close_92
    flag_set_45            0xB4C
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2C40:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xF91    ;= "So you're gonna go to the Colosseum and get Legend Rank? Now now now! Aren't you already a legend?? Isn't that enough?! If you keep annoying me like this, I'm gonna explode!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2CA0:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22C, 0xF92    ;= "Legend Tamer, huh? I'm happy for you. C...congratulations... Congra... tulations... Congratulations, Congratulations, Congratulations, Congratulations. ........."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2D00:
    set_handler_55         L2D0C
    exit_0
L2D0C:
    call_6                 L2FD4
    map_unload_51          0
    warp_70                0xAC, 0, 0    ;= "West City, map 2397"
L2D2C:
    set_handler_55         L2D38
    exit_0
L2D38:
    call_6                 L2FD4
    map_unload_51          0
    warp_70                0xA0, 5, 0    ;= "Access Glacier, map 2385"
L2D58:
    set_handler_55         L2D64
    exit_0
L2D64:
    call_6                 L2FD4
    map_unload_51          0
    warp_70                0xA8, 0, 0    ;= "West City, map 2393"
L2D84:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L2D9C:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L2E3C, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L2E1C, 0, 0
    digireport_175         1
    jump_5                 L2E24
L2E1C:
    digireport_175         0
L2E24:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L2E3C:
    wait_frames_11         0
    jump_1                 L2D9C
L2E4C:
    set_handler_55         L2E58
    exit_0
L2E58:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L2E9C, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L2EAC
L2E9C:
    control_on_57
    set_handler_55         0
    ret_7
L2EAC:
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
    spawn_slot_22          0, L5EA0
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L2FD4
    if_flag_47             L2FAC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L2FAC:
    if_flag_47             L2FD4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L2FD4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2FF0:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3024:
    set_handler_55         L3030
    exit_0
L3030:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L35C0, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L34F8, 0x577, 1
    if_flag_47             L34F8, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L34F8:
    if_flag_47             L3598, 0x453, 0    ;= "story finished"
    if_flag_47             L3530, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L3530:
    if_flag_47             L3558, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3558:
    if_flag_47             L3580, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L3580:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L3598:
    if_flag_47             L35C0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L35C0:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L35E4:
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
    if_var_21              L36D0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L36D0:
    if_var_21              L370C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L370C:
    if_var_21              L3804, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4828
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L4330
L3804:
    set_handler_55         0
    ret_7
L3810:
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
    if_var_21              L38FC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L38FC:
    if_var_21              L3ACC, 0x5000, -1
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
    spawn_slot_22          0, L4868
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3A9C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3A74, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3A74:
    if_flag_47             L3A9C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3A9C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4330
L3ACC:
    set_handler_55         0
    ret_7
L3AD8:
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
    if_var_21              L3BC4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3BC4:
    if_var_21              L3D94, 0x5000, -1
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
    spawn_slot_22          0, L48A8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3D64, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3D3C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3D3C:
    if_flag_47             L3D64, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3D64:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4330
L3D94:
    set_handler_55         0
    ret_7
L3DA0:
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
    if_var_21              L3E8C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3E8C:
    if_var_21              L405C, 0x5000, -1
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
    spawn_slot_22          0, L48E8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L402C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4004, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4004:
    if_flag_47             L402C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L402C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4330
L405C:
    set_handler_55         0
    ret_7
L4068:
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
    if_var_21              L4154, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4154:
    if_var_21              L4324, 0x5000, -1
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
    spawn_slot_22          0, L48E8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L42F4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L42CC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L42CC:
    if_flag_47             L42F4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L42F4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4330
L4324:
    set_handler_55         0
    ret_7
L4330:
    var_set_19             1, 0
    music_save_97
    if_var_21              L4368, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L4368:
    if_var_21              L4390, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L4390:
    field_screen_153       0, 0
    if_var_21              L43DC, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L43DC:
    if_var_21              L443C, 1, 0
    if_flag_47             L4414, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4414:
    if_flag_47             L443C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L443C:
    if_var_21              L4464, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L4464:
    if_var_21              L448C, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L448C:
    if_var_21              L44B4, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L44B4:
    if_var_21              L44DC, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L44DC:
    if_var_21              L4504, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L4504:
    if_var_21              L452C, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L452C:
    if_var_21              L4554, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L4554:
    if_var_21              L457C, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L457C:
    if_var_21              L45A4, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L45A4:
    if_var_21              L45CC, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L45CC:
    if_var_21              L45F4, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L45F4:
    if_var_21              L461C, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L461C:
    if_var_21              L4644, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L4644:
    if_var_21              L466C, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L466C:
    if_var_21              L4694, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L4694:
    if_var_21              L46BC, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L46BC:
    if_var_21              L46E4, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L46E4:
    if_var_21              L470C, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L470C:
    if_var_21              L4734, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L4734:
    if_var_21              L475C, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L475C:
    if_var_21              L4784, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L4784:
    if_var_21              L47AC, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L47AC:
    if_var_21              L47D4, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L47D4:
    if_var_21              L47FC, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L47FC:
    if_var_21              L4824, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L4824:
    ret_7
L4828:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4868:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L48A8:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L48E8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4928:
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
L4A00:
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
L4AD8:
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
L4BB0:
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
L4C88:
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
L4D60:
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
L4E38:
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
L4F10:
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
L4FE8:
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
L50C0:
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
L5198:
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
L5270:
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
L5348:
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
L54DC:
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
L5670:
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
    spawn_slot_22          0, L576C
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L576C:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L57A8:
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
    spawn_slot_22          0, L58A4
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L58A4:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L58E0:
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
    spawn_slot_22          0, L5B48
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5B48:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L5B84:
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
    spawn_slot_22          0, L5DEC
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5DEC:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L5E28:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L5E64:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L5EA0:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5EF0:
    exit_0
.data
.points  ; id, x, y
    .point 109, 128, 640
    .point 108, 288, 496
    .point 107, 240, 408
    .point 106, 448, 400
    .point 105, 480, 384
    .point 104, 512, 192
    .point 103, 240, 168
    .point 102, 192, 192
    .point 101, 160, 208
    .point 100, 96, 240
    .point 0, 640, 96
    .point 1, 624, 696
    .point 2, 112, 232
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  640, 64,  672, 48,  736, 80,  704, 96
    .area 1,  624, 728,  688, 696,  720, 712,  656, 744
    .area 2,  16, 248,  48, 232,  112, 264,  80, 280
