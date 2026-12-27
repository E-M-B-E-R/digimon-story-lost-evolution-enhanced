; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6200, 0x6244, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x88, 0, 0
    music_play_41          0xB    ;= "bm103: East City and West City"
    menu_script_69         L3158
    call_6                 L01D4
    call_6                 L0080
    player_place_54        4, 0, 0
    call_6                 L32FC
    goto_10                L3090
L0080:
    actor_spawn_53         0x64, L0228, 0x12, 0x1F5, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L08B0, 0x13, 0x202, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L0F38, 0x14, 0x1E9, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L15C0, 0x15, 0x203, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L1C48, 0x16, 0x224, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, L22D0, 0x17, 0x225, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, L2958, 0x18, 0x226, 3, 1, 7, 2, 0, 0, 0
    ret_7
L01D4:
    area_trigger_52        0, L2FE0, 1, 0
    area_trigger_52        1, L300C, 1, 0
    area_trigger_52        2, L3038, 1, 0
    area_trigger_52        3, L3064, 1, 0
    ret_7
L0228:
    if_flag_47             L0264, 0x451, 1    ;= "story part 4"
    if_flag_47             L0264, 0x4FA, 0
    if_flag_47             L0264, 0xADE, 0
    set_handler_55         L0480
    run_handler_56
L0264:
    if_flag_47             L02A0, 0x451, 1    ;= "story part 4"
    if_flag_47             L02A0, 0x4FA, 0
    if_flag_47             L02A0, 0xADE, 1
    set_handler_55         L04E8
    run_handler_56
L02A0:
    if_flag_47             L02DC, 0x451, 1    ;= "story part 4"
    if_flag_47             L02DC, 0x4FA, 1
    if_flag_47             L02DC, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L0548
    run_handler_56
L02DC:
    if_flag_47             L0318, 0x451, 1    ;= "story part 4"
    if_flag_47             L0318, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0318, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L05A8
    run_handler_56
L0318:
    if_flag_47             L0354, 0x451, 1    ;= "story part 4"
    if_flag_47             L0354, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0354, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L0608
    run_handler_56
L0354:
    if_flag_47             L0390, 0x451, 1    ;= "story part 4"
    if_flag_47             L0390, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0390, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L0668
    run_handler_56
L0390:
    if_flag_47             L03BC, 0x451, 1    ;= "story part 4"
    if_flag_47             L03BC, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L06C8
    run_handler_56
L03BC:
    if_flag_47             L03D8, 0x452, 1    ;= "story part 5"
    set_handler_55         L0728
    run_handler_56
L03D8:
    if_flag_47             L0414, 0x453, 1    ;= "story finished"
    if_flag_47             L0414, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0414, 0xB27, 0
    set_handler_55         L0788
    run_handler_56
L0414:
    if_flag_47             L0450, 0x453, 1    ;= "story finished"
    if_flag_47             L0450, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0450, 0xB27, 1
    set_handler_55         L07F0
    run_handler_56
L0450:
    if_flag_47             L047C, 0x453, 1    ;= "story finished"
    if_flag_47             L047C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L0850
    run_handler_56
L047C:
    exit_0
L0480:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD0    ;= "A long time ago... I was a Tamer, too... ...As if anyone would believe that! Stuuupid! Is your head nothing more than a mannequin for decorations? A display stand for a set of goggles with nothing inside?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    flag_set_45            0xADE
    control_on_57
    set_handler_55         0
    ret_7
L04E8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD1    ;= "Jeez you're annoying! Just stop talking to me, already!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0548:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD2    ;= "You beat the Local Champion...? Fine, whatever! Just stop talking to me, already!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L05A8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD3    ;= "You became a Bronze Tamer...? Fine, whatever! Just stop talking to me, already!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0608:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD4    ;= "You became a Silver Tamer...? Fine, whatever! Just stop talking to me, already!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0668:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD5    ;= "You became a Gold Tamer...? Just shut up already! Don't talk to me! Don't look at me with those sparkling eyes! Don't talk to me about your success story! You're so annoying! I'm begging you, just leave me alone!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L06C8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xCD6    ;= "Have you finally become a Platinum Tamer...? What's that? The DigiColosseum was attacked? And the Tamers and Digimon...? They were all kidnapped...? ......... Hmph, well it's not like I can do anything about it anyway... You should go save them. You're a Platinum Tamer, right?!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0728:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xE93    ;= "Enough already, just shut up and stop talking to me. Whenever I listen to you, I just end up feeling miserable. You're gonna fight the Selectors? Well, that makes sense. Not like there's anyone else in this world who can do it."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0788:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xF20    ;= "You decided to show your face, huh, you pathetic 'savior'! Hey, come on now! Whats with that glum look!? Be happy for once! You defeated the Selectors!"
    textbox_close_92
    flag_set_45            0xB27
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L07F0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xF21    ;= "It's okay to raise your head high and be proud once in a while, okay? You're just too perfect, so keep that advice in mind. ...If there's any issue, it's that you're too perfect... In other words... How do I put this... Since you never fail, hearing your stories is kinda boring, you get me?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0850:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1F5, 0xF22    ;= "This time it's Legend Rank...? You've gotta be kidding me... Why is it only you who has such crazy level strength? ...Because you're a legend? I think you've got it backwards..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L08B0:
    if_flag_47             L08EC, 0x451, 1    ;= "story part 4"
    if_flag_47             L08EC, 0x4FA, 0
    if_flag_47             L08EC, 0xADF, 0
    set_handler_55         L0B08
    run_handler_56
L08EC:
    if_flag_47             L0928, 0x451, 1    ;= "story part 4"
    if_flag_47             L0928, 0x4FA, 0
    if_flag_47             L0928, 0xADF, 1
    set_handler_55         L0B70
    run_handler_56
L0928:
    if_flag_47             L0964, 0x451, 1    ;= "story part 4"
    if_flag_47             L0964, 0x4FA, 1
    if_flag_47             L0964, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L0BD0
    run_handler_56
L0964:
    if_flag_47             L09A0, 0x451, 1    ;= "story part 4"
    if_flag_47             L09A0, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L09A0, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L0C30
    run_handler_56
L09A0:
    if_flag_47             L09DC, 0x451, 1    ;= "story part 4"
    if_flag_47             L09DC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L09DC, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L0C90
    run_handler_56
L09DC:
    if_flag_47             L0A18, 0x451, 1    ;= "story part 4"
    if_flag_47             L0A18, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0A18, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L0CF0
    run_handler_56
L0A18:
    if_flag_47             L0A44, 0x451, 1    ;= "story part 4"
    if_flag_47             L0A44, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L0D50
    run_handler_56
L0A44:
    if_flag_47             L0A60, 0x452, 1    ;= "story part 5"
    set_handler_55         L0DB0
    run_handler_56
L0A60:
    if_flag_47             L0A9C, 0x453, 1    ;= "story finished"
    if_flag_47             L0A9C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0A9C, 0xB28, 0
    set_handler_55         L0E10
    run_handler_56
L0A9C:
    if_flag_47             L0AD8, 0x453, 1    ;= "story finished"
    if_flag_47             L0AD8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0AD8, 0xB28, 1
    set_handler_55         L0E78
    run_handler_56
L0AD8:
    if_flag_47             L0B04, 0x453, 1    ;= "story finished"
    if_flag_47             L0B04, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L0ED8
    run_handler_56
L0B04:
    exit_0
L0B08:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCD7    ;= "What's a brat like you doing here? If you don't wanna get hurt, then you'd better leave right now. If you don't, you'll just become a weak adult like the others here!"
    textbox_close_92
    flag_set_45            0xADF
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0B70:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCD8    ;= "Please, just go."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0BD0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCD9    ;= "You beat the Local Champion of this city...?! For a brat, you're pretty strong..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C30:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCDA    ;= "A brat like you made it to Bronze Tamer rank?! Well, I guess most Tamers here are old and unmotivated..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C90:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCDB    ;= "A brat like you made it to Silver Tamer rank?! You don't look that strong, but I guess looks can be deceiving..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0CF0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCDC    ;= "A brat like you made it to Gold Tamer rank?! Uhmmm... I'm sorry for calling you a brat, before..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D50:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xCDD    ;= "Hey, don't tell me you're a Platinum Tamer, now...?! ......... ...What? The Selectors? I'm in shock right now, so it's best you hold off on any stories..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0DB0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xE94    ;= "For a tiny kid like you to become a Platinum Tamer... Not to mention, you're off to fight the Selectors on your own... Is this some kind of fairytale?! It's so exciting, I can barely comprehend it!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0E10:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xF23    ;= "Such a tiny Tamer managed to beat the Selectors...?? So you're the savior of the Digital World... No matter how hard I look, you're still just a pipsqueak to me..."
    textbox_close_92
    flag_set_45            0xB28
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0E78:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xF24    ;= "So you're our savior, huh... I can't even comprehend it... 'What part are you confused about' you ask... Even if I ask questions, I doubt it'll help..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0ED8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x202, 0xF25    ;= "Oh, ^P, You've become a Legend Tamer? Congratulations. You've reached the final rank. There's no rank past Legend... And for the most part, there's no one else to fight, is there...?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0F38:
    if_flag_47             L0F74, 0x451, 1    ;= "story part 4"
    if_flag_47             L0F74, 0x4FA, 0
    if_flag_47             L0F74, 0xAE0, 0
    set_handler_55         L1190
    run_handler_56
L0F74:
    if_flag_47             L0FB0, 0x451, 1    ;= "story part 4"
    if_flag_47             L0FB0, 0x4FA, 0
    if_flag_47             L0FB0, 0xAE0, 1
    set_handler_55         L11F8
    run_handler_56
L0FB0:
    if_flag_47             L0FEC, 0x451, 1    ;= "story part 4"
    if_flag_47             L0FEC, 0x4FA, 1
    if_flag_47             L0FEC, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1258
    run_handler_56
L0FEC:
    if_flag_47             L1028, 0x451, 1    ;= "story part 4"
    if_flag_47             L1028, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1028, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L12B8
    run_handler_56
L1028:
    if_flag_47             L1064, 0x451, 1    ;= "story part 4"
    if_flag_47             L1064, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1064, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1318
    run_handler_56
L1064:
    if_flag_47             L10A0, 0x451, 1    ;= "story part 4"
    if_flag_47             L10A0, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L10A0, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1378
    run_handler_56
L10A0:
    if_flag_47             L10CC, 0x451, 1    ;= "story part 4"
    if_flag_47             L10CC, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L13D8
    run_handler_56
L10CC:
    if_flag_47             L10E8, 0x452, 1    ;= "story part 5"
    set_handler_55         L1438
    run_handler_56
L10E8:
    if_flag_47             L1124, 0x453, 1    ;= "story finished"
    if_flag_47             L1124, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1124, 0xB29, 0
    set_handler_55         L1498
    run_handler_56
L1124:
    if_flag_47             L1160, 0x453, 1    ;= "story finished"
    if_flag_47             L1160, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1160, 0xB29, 1
    set_handler_55         L1500
    run_handler_56
L1160:
    if_flag_47             L118C, 0x453, 1    ;= "story finished"
    if_flag_47             L118C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1560
    run_handler_56
L118C:
    exit_0
L1190:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCDE    ;= "Hey, did you hear? There are only two types of Tamers in this city. Those who have separated with their Digimon, and those who will. The ones who don't are those who never had Partners to begin with!"
    textbox_close_92
    flag_set_45            0xAE0
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L11F8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCDF    ;= "The only ones who haven't separated from their partners here... Are the Local Champion, and that one Guard Tamer. I don't really know why, and I don't want to know."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1258:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCE0    ;= "So the Local Champion separated from their Partner, too? Separating and throwing away, that's all you hear around here... Hm? There are those who can stick together, too? ...That's good to hear!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L12B8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCE1    ;= "What is it? You're a Bronze Tamer? So have you changed? ...You haven't, huh? Hmmm... how boring."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1318:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCE2    ;= "What is it? You're a Silver Tamer? So have you changed? ...So you haven't, huh? You just gotta tell me you've changed, even if it's a lie!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1378:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCE3    ;= "What is it? You're a Gold Tamer? So have you changed? ...So you haven't, huh? That's just a lie, though, isn't it?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L13D8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xCE4    ;= "What is it? You're a Platinum Tamer? So have you changed? You haven't, but the Selectors attacked the DigiColosseum? Hey, why do you say that with such a straight face?! That's terrible! This isn't the time or place to be messing around!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1438:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xE95    ;= "Hey, did you know? There are two types of Tamers in this world. A Tamer who accomplishes things, and one who doesn't. When someone says they'll try, but it's impossible, Or that they can do it if they just try, That's all just a lie. But of course, I'm sure you already know that, huh?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1498:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xF26    ;= "So you've become the savior. Has anything changed since then? Too many people are praising you? ...The heck is that? That's certainly not a complaint I hear often..."
    textbox_close_92
    flag_set_45            0xB29
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1500:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xF27    ;= "Isn't being called 'savior' all the time kinda troublesome? I mean, first of all, how do you even react to that?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1560:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E9, 0xF28    ;= "So you've become a Legend Rank. Has anything changed since then? ...I see, things have changed, huh, ^P? For a Digimon, change just means you're living and thriving. That's why I'm glad you've changed."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L15C0:
    if_flag_47             L15FC, 0x451, 1    ;= "story part 4"
    if_flag_47             L15FC, 0x4FA, 0
    if_flag_47             L15FC, 0xAE1, 0
    set_handler_55         L1818
    run_handler_56
L15FC:
    if_flag_47             L1638, 0x451, 1    ;= "story part 4"
    if_flag_47             L1638, 0x4FA, 0
    if_flag_47             L1638, 0xAE1, 1
    set_handler_55         L1880
    run_handler_56
L1638:
    if_flag_47             L1674, 0x451, 1    ;= "story part 4"
    if_flag_47             L1674, 0x4FA, 1
    if_flag_47             L1674, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L18E0
    run_handler_56
L1674:
    if_flag_47             L16B0, 0x451, 1    ;= "story part 4"
    if_flag_47             L16B0, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L16B0, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1940
    run_handler_56
L16B0:
    if_flag_47             L16EC, 0x451, 1    ;= "story part 4"
    if_flag_47             L16EC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L16EC, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L19A0
    run_handler_56
L16EC:
    if_flag_47             L1728, 0x451, 1    ;= "story part 4"
    if_flag_47             L1728, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1728, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1A00
    run_handler_56
L1728:
    if_flag_47             L1754, 0x451, 1    ;= "story part 4"
    if_flag_47             L1754, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L1A60
    run_handler_56
L1754:
    if_flag_47             L1770, 0x452, 1    ;= "story part 5"
    set_handler_55         L1AC0
    run_handler_56
L1770:
    if_flag_47             L17AC, 0x453, 1    ;= "story finished"
    if_flag_47             L17AC, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L17AC, 0xB2A, 0
    set_handler_55         L1B20
    run_handler_56
L17AC:
    if_flag_47             L17E8, 0x453, 1    ;= "story finished"
    if_flag_47             L17E8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L17E8, 0xB2A, 1
    set_handler_55         L1B88
    run_handler_56
L17E8:
    if_flag_47             L1814, 0x453, 1    ;= "story finished"
    if_flag_47             L1814, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1BE8
    run_handler_56
L1814:
    exit_0
L1818:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCE5    ;= "I am the best Angewomon in the Digital World. There is no doubt about that. I am the most fierce, the most frightening, the most narrow-minded, and the most childish."
    textbox_close_92
    flag_set_45            0xAE1
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1880:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCE6    ;= "Since coming here, I learned something new about myself. That my kindness has its limits. And that limit is unexpectedly small."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L18E0:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCE7    ;= "So you were the one who defeated the Local Champion. But you plan on moving forward instead of sticking around, right? I thought you would. Only losers will remain in this kind of place, after all."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1940:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCE8    ;= "A Bronze Tamer huh... You're just full of surprises. Entering the DigiColosseum is nothing but an empty dream here... Not to mention even getting a Tamer Rank..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L19A0:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCE9    ;= "You've made it to Silver Tamer, so what are you doing here...? This place doesn't have anything a Silver Tamer would need, nor anything for a Silver Tamer to do... You should go back to where you're needed."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A00:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCEA    ;= "So you ranked up to Gold Tamer at the DigiColosseum... And even made it to the final match of the Championships... ......... Your words stir something within my heart..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A60:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xCEB    ;= "I heard a rumor that the DigiColosseum was attacked... But I'm not worried at all, because we have a Platinum Tamer, As well as the World Champion right here! You'll help save all those who've been kidnapped, right?"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1AC0:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xE96    ;= "I knew you'd go and rescue them. Just as I thought, you're the Tamer who will save the world. Please hurry and return to where you belong. That place is not here."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B20:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xF29    ;= "I knew you could do it. You came here in order to save the Digital World, after all. You're our savior and our guardian angel... ...Hm? That's supposed to be my duty...?"
    textbox_close_92
    flag_set_45            0xB2A
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B88:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xF2A    ;= "So I heard you were aiming to become a Legend Tamer... Since it's you, I know you can do it! I'm sure everyone else thinks the same! You're already a legend!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1BE8:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x203, 0xF2B    ;= "I knew you'd become a Legend Tamer. ...It really suits you a lot more than I expected. Setting aside your strength, you're just too young, serious, and kind."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1C48:
    if_flag_47             L1C84, 0x451, 1    ;= "story part 4"
    if_flag_47             L1C84, 0x4FA, 0
    if_flag_47             L1C84, 0xAE2, 0
    set_handler_55         L1EA0
    run_handler_56
L1C84:
    if_flag_47             L1CC0, 0x451, 1    ;= "story part 4"
    if_flag_47             L1CC0, 0x4FA, 0
    if_flag_47             L1CC0, 0xAE2, 1
    set_handler_55         L1F08
    run_handler_56
L1CC0:
    if_flag_47             L1CFC, 0x451, 1    ;= "story part 4"
    if_flag_47             L1CFC, 0x4FA, 1
    if_flag_47             L1CFC, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1F68
    run_handler_56
L1CFC:
    if_flag_47             L1D38, 0x451, 1    ;= "story part 4"
    if_flag_47             L1D38, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1D38, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1FC8
    run_handler_56
L1D38:
    if_flag_47             L1D74, 0x451, 1    ;= "story part 4"
    if_flag_47             L1D74, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1D74, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L2028
    run_handler_56
L1D74:
    if_flag_47             L1DB0, 0x451, 1    ;= "story part 4"
    if_flag_47             L1DB0, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1DB0, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2088
    run_handler_56
L1DB0:
    if_flag_47             L1DDC, 0x451, 1    ;= "story part 4"
    if_flag_47             L1DDC, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L20E8
    run_handler_56
L1DDC:
    if_flag_47             L1DF8, 0x452, 1    ;= "story part 5"
    set_handler_55         L2148
    run_handler_56
L1DF8:
    if_flag_47             L1E34, 0x453, 1    ;= "story finished"
    if_flag_47             L1E34, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1E34, 0xB2B, 0
    set_handler_55         L21A8
    run_handler_56
L1E34:
    if_flag_47             L1E70, 0x453, 1    ;= "story finished"
    if_flag_47             L1E70, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1E70, 0xB2B, 1
    set_handler_55         L2210
    run_handler_56
L1E70:
    if_flag_47             L1E9C, 0x453, 1    ;= "story finished"
    if_flag_47             L1E9C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L2270
    run_handler_56
L1E9C:
    exit_0
L1EA0:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCEC    ;= "Hey, did you hear? It's just a rumor, but... Apparently the Local Champion has changed, again... From a cynical old man, to a cynical middle aged man, And now this time it's a cynical young girl... So to sum it up... Everyone in this city is cynical, don't you think?"
    textbox_close_92
    flag_set_45            0xAE2
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F08:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCED    ;= "In the end, only useless Tamers who don't continue moving ahead... Will stay and laze around this place... But if you go through the gate behind me and keep going... It seems you can reach Graphics Board South."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F68:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCEE    ;= "Hey, did you hear? The Local Champion changed again. ...What? You defeated them...? Huh... So that means you're the new Local Champion... You're leaving the position to the Guard Tamer?! What a waste..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1FC8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCEF    ;= "Hey, I heard a rumor that you made it to Bronze Tamer... Is that true? Oh, so it is true. As I thought, you're on a different level to those in this city."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2028:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCF0    ;= "Hey, I heard a rumor that you made it to Silver Tamer... Is that true? Whoa, so it is true. You shine so brightly now, I can't see anything else in front of me."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2088:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCF1    ;= "Hey, I heard a rumor that you made it to Gold Tamer... Is that true? Wow! So it is true. I'm at a loss for words, now..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L20E8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xCF2    ;= "Hey, I heard a rumor that you made it to Platinum Tamer... Is that true? ...But you don't look so happy about such an achievement... Your friends got kidnapped and you're gonna fight the Selectors? Platinum Tamers really are on a totally different level..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2148:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xE97    ;= "Hey, according to rumors, you're going to fight the Selectors?? W-wha?! That's true? I can't believe it... No matter what they said, I just thought it was a simple rumor..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L21A8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xF2C    ;= "Hey, ^P I heard this rumor... They say you're the savior that protected the Digital World? What's with that expression? So is it true? Or was it a lie??"
    textbox_close_92
    flag_set_45            0xB2B
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2210:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xF2D    ;= "Heeeh... So it's true you defeated the Selectors' boss... Isn't that incredible♪ You really are the savior... ...What? You fought together with the Bandits...? Urmmm... considering their image, that sounds pretty weird..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2270:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x224, 0xF2E    ;= "Legend Tamer... You mean you're a legendary Tamer...? I see... Is that the number one Tamer rank...? I don't really get it but... That's great! Congratulations!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L22D0:
    if_flag_47             L230C, 0x451, 1    ;= "story part 4"
    if_flag_47             L230C, 0x4FA, 0
    if_flag_47             L230C, 0xAE3, 0
    set_handler_55         L2528
    run_handler_56
L230C:
    if_flag_47             L2348, 0x451, 1    ;= "story part 4"
    if_flag_47             L2348, 0x4FA, 0
    if_flag_47             L2348, 0xAE3, 1
    set_handler_55         L2590
    run_handler_56
L2348:
    if_flag_47             L2384, 0x451, 1    ;= "story part 4"
    if_flag_47             L2384, 0x4FA, 1
    if_flag_47             L2384, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L25F0
    run_handler_56
L2384:
    if_flag_47             L23C0, 0x451, 1    ;= "story part 4"
    if_flag_47             L23C0, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L23C0, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L2650
    run_handler_56
L23C0:
    if_flag_47             L23FC, 0x451, 1    ;= "story part 4"
    if_flag_47             L23FC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L23FC, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L26B0
    run_handler_56
L23FC:
    if_flag_47             L2438, 0x451, 1    ;= "story part 4"
    if_flag_47             L2438, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L2438, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2710
    run_handler_56
L2438:
    if_flag_47             L2464, 0x451, 1    ;= "story part 4"
    if_flag_47             L2464, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L2770
    run_handler_56
L2464:
    if_flag_47             L2480, 0x452, 1    ;= "story part 5"
    set_handler_55         L27D0
    run_handler_56
L2480:
    if_flag_47             L24BC, 0x453, 1    ;= "story finished"
    if_flag_47             L24BC, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L24BC, 0xB2C, 0
    set_handler_55         L2830
    run_handler_56
L24BC:
    if_flag_47             L24F8, 0x453, 1    ;= "story finished"
    if_flag_47             L24F8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L24F8, 0xB2C, 1
    set_handler_55         L2898
    run_handler_56
L24F8:
    if_flag_47             L2524, 0x453, 1    ;= "story finished"
    if_flag_47             L2524, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L28F8
    run_handler_56
L2524:
    exit_0
L2528:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF3    ;= "Thank ya so much! Really, thank ya!"
    textbox_close_92
    flag_set_45            0xAE3
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2590:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF4    ;= "I'm so sorry, I can't do anything here... I'm ashamed to face my friend who showed me the way out."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L25F0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF5    ;= "So you beat the Local Champion of East City, huh... That's pretty incredible... It's no easy feat!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2650:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF6    ;= "While I understand you've become a Bronze Tamer... Could you please leave me alone for a little while...? When I hear about you, I feel a pain deep in my chest..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L26B0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF7    ;= "O-oh, I'm surprised... I knew you were amazing... But to think you're already a Silver Tamer...? ......... I'm gonna be honest with you... I'm extremely envious of you."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2710:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF8    ;= "You're already a Gold Tamer? That's really impressive. You're amazing, indeed. ...... In contrast, it makes me wonder... Just what am I doing, here? What am I waiting for?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2770:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xCF9    ;= "......... ...I'm the worst... The new Tamer Union was attacked by the Selectors... When I heard the news... I felt relieved... Even though the reason I'm no good as a Tamer... Isn't because everyone else is better than me..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L27D0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xE98    ;= "I see, so you're going to fight the Selectors? Of course, as a Platinum Tamer, it was only obvious you would... But even if you weren't, I think you would have gone, regardless."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2830:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xF2F    ;= "So not only are you a Platinum Tamer and World Champion... But I heard you surpassed that and became something bigger. What was it called again... Local... God? No? Then... some sort of new Selector...? ...No? What was it... hmmm..."
    textbox_close_92
    flag_set_45            0xB2C
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2898:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xF30    ;= "You defeated the Selectors and saved the Digital World... And so you're a savior? Ah, I see now... So it's kind of like being a part-time god, right?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L28F8:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x17, 0x225, 0xF31    ;= "Legend Tamer...? The legendary tamer rank, huh... Aren't you becoming more and more like some sort of god...?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2958:
    if_flag_47             L2994, 0x451, 1    ;= "story part 4"
    if_flag_47             L2994, 0x4FA, 0
    if_flag_47             L2994, 0xAE4, 0
    set_handler_55         L2BB0
    run_handler_56
L2994:
    if_flag_47             L29D0, 0x451, 1    ;= "story part 4"
    if_flag_47             L29D0, 0x4FA, 0
    if_flag_47             L29D0, 0xAE4, 1
    set_handler_55         L2C18
    run_handler_56
L29D0:
    if_flag_47             L2A0C, 0x451, 1    ;= "story part 4"
    if_flag_47             L2A0C, 0x4FA, 1
    if_flag_47             L2A0C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L2C78
    run_handler_56
L2A0C:
    if_flag_47             L2A48, 0x451, 1    ;= "story part 4"
    if_flag_47             L2A48, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L2A48, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L2CD8
    run_handler_56
L2A48:
    if_flag_47             L2A84, 0x451, 1    ;= "story part 4"
    if_flag_47             L2A84, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L2A84, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L2D38
    run_handler_56
L2A84:
    if_flag_47             L2AC0, 0x451, 1    ;= "story part 4"
    if_flag_47             L2AC0, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L2AC0, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2D98
    run_handler_56
L2AC0:
    if_flag_47             L2AEC, 0x451, 1    ;= "story part 4"
    if_flag_47             L2AEC, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L2DF8
    run_handler_56
L2AEC:
    if_flag_47             L2B08, 0x452, 1    ;= "story part 5"
    set_handler_55         L2E58
    run_handler_56
L2B08:
    if_flag_47             L2B44, 0x453, 1    ;= "story finished"
    if_flag_47             L2B44, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2B44, 0xB2D, 0
    set_handler_55         L2EB8
    run_handler_56
L2B44:
    if_flag_47             L2B80, 0x453, 1    ;= "story finished"
    if_flag_47             L2B80, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2B80, 0xB2D, 1
    set_handler_55         L2F20
    run_handler_56
L2B80:
    if_flag_47             L2BAC, 0x453, 1    ;= "story finished"
    if_flag_47             L2BAC, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L2F80
    run_handler_56
L2BAC:
    exit_0
L2BB0:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xCFA    ;= "What is this restless feeling? I just can't calm down... After defeating the Local Champion I feel I have no strength to go on. Yet I can't just return to where I used to be. I'm just left standing here feeling irritated forever."
    textbox_close_92
    flag_set_45            0xAE4
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2C18:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xCFB    ;= "Apparently, when people first come to this city, they get irritated, But after a while, they suddenly start to feel better. But if that happens, their humanity is gone... or so I heard."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2C78:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xCFC    ;= "You beat the Local Champion? Stop joking around! I've fought that Tamer before! How can any decent Tamer beat a monster like him!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2CD8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xCFD    ;= "Ah, so the rumor was true... The Local Champion here was defeated and ran away, And the Tamer who beat him had also beat another Local Champion. Now that Tamer is fighting over at the DigiColosseum... You're that Tamer, aren't you?"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2D38:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xCFE    ;= "This is something that I heard from an older Tamer, but... He said that Silver Tamers weren't so rare years ago... But they sure are now..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2D98:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xCFF    ;= "Did you come here to boast about becoming a Gold Tamer? How do you think we'd feel when we heard something like that? You don't know? Of course you wouldn't."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2DF8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xD00    ;= "The incredible Tamers at the DigiColosseum were all kidnapped? By the Selectors?? They got the Bronze, Silver and Gold Tamers...? Ha...Hahaha... What are you going on about...?"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2E58:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xE99    ;= "You're gonna fight the Selectors? I dunno what to say... There's nothing I can do, and I'm not the type to give out praise. Ahhh, your coolness level is just off the charts! It's too much!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2EB8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xF32    ;= "You beat the Selectors? Congratulations... Hm? My reaction was pathetic? Well, it's nothing to do with me. The Selectors never came to this town full of good-for-nothings. Felt like the match was over before I even reached the bleachers."
    textbox_close_92
    flag_set_45            0xB2D
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2F20:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xF33    ;= "What are we supposed to do now...?"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2F80:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x226, 0xF34    ;= "I see... you're a Legend Tamer, as in the legendary rank, huh? Meanwhile, as for me... ......... I've given up here, and decided to return to the Real World! My true place just doesn't seem to be here! ...But then again, it doesn't seem to be in the Real World, either..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2FE0:
    set_handler_55         L2FEC
    exit_0
L2FEC:
    call_6                 L32E0
    map_unload_51          0
    warp_70                0x83, 1, 0    ;= "East City, map 2353"
L300C:
    set_handler_55         L3018
    exit_0
L3018:
    call_6                 L32E0
    map_unload_51          0
    warp_70                0x87, 0, 0    ;= "East City, map 2357"
L3038:
    set_handler_55         L3044
    exit_0
L3044:
    call_6                 L32E0
    map_unload_51          0
    warp_70                0x7F, 4, 0    ;= "Task Canyon, map 2349"
L3064:
    set_handler_55         L3070
    exit_0
L3070:
    call_6                 L32E0
    map_unload_51          0
    warp_70                0x88, 0, 0    ;= "East Shop, map 2358"
L3090:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L30A8:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L3148, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L3128, 0, 0
    digireport_175         1
    jump_5                 L3130
L3128:
    digireport_175         0
L3130:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L3148:
    wait_frames_11         0
    jump_1                 L30A8
L3158:
    set_handler_55         L3164
    exit_0
L3164:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L31A8, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L31B8
L31A8:
    control_on_57
    set_handler_55         0
    ret_7
L31B8:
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
    spawn_slot_22          0, L61AC
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L32E0
    if_flag_47             L32B8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L32B8:
    if_flag_47             L32E0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L32E0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L32FC:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3330:
    set_handler_55         L333C
    exit_0
L333C:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L38CC, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L3804, 0x577, 1
    if_flag_47             L3804, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L3804:
    if_flag_47             L38A4, 0x453, 0    ;= "story finished"
    if_flag_47             L383C, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L383C:
    if_flag_47             L3864, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3864:
    if_flag_47             L388C, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L388C:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L38A4:
    if_flag_47             L38CC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L38CC:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L38F0:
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
    if_var_21              L39DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L39DC:
    if_var_21              L3A18, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3A18:
    if_var_21              L3B10, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4B34
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L463C
L3B10:
    set_handler_55         0
    ret_7
L3B1C:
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
    if_var_21              L3C08, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3C08:
    if_var_21              L3DD8, 0x5000, -1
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
    spawn_slot_22          0, L4B74
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3DA8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3D80, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3D80:
    if_flag_47             L3DA8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3DA8:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L463C
L3DD8:
    set_handler_55         0
    ret_7
L3DE4:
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
    if_var_21              L3ED0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3ED0:
    if_var_21              L40A0, 0x5000, -1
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
    spawn_slot_22          0, L4BB4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4070, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4048, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4048:
    if_flag_47             L4070, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4070:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L463C
L40A0:
    set_handler_55         0
    ret_7
L40AC:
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
    if_var_21              L4198, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4198:
    if_var_21              L4368, 0x5000, -1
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
    spawn_slot_22          0, L4BF4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4338, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4310, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4310:
    if_flag_47             L4338, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4338:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L463C
L4368:
    set_handler_55         0
    ret_7
L4374:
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
    if_var_21              L4460, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4460:
    if_var_21              L4630, 0x5000, -1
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
    spawn_slot_22          0, L4BF4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4600, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L45D8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L45D8:
    if_flag_47             L4600, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4600:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L463C
L4630:
    set_handler_55         0
    ret_7
L463C:
    var_set_19             1, 0
    music_save_97
    if_var_21              L4674, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L4674:
    if_var_21              L469C, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L469C:
    field_screen_153       0, 0
    if_var_21              L46E8, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L46E8:
    if_var_21              L4748, 1, 0
    if_flag_47             L4720, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4720:
    if_flag_47             L4748, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4748:
    if_var_21              L4770, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L4770:
    if_var_21              L4798, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L4798:
    if_var_21              L47C0, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L47C0:
    if_var_21              L47E8, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L47E8:
    if_var_21              L4810, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L4810:
    if_var_21              L4838, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L4838:
    if_var_21              L4860, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L4860:
    if_var_21              L4888, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L4888:
    if_var_21              L48B0, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L48B0:
    if_var_21              L48D8, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L48D8:
    if_var_21              L4900, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L4900:
    if_var_21              L4928, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L4928:
    if_var_21              L4950, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L4950:
    if_var_21              L4978, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L4978:
    if_var_21              L49A0, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L49A0:
    if_var_21              L49C8, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L49C8:
    if_var_21              L49F0, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L49F0:
    if_var_21              L4A18, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L4A18:
    if_var_21              L4A40, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L4A40:
    if_var_21              L4A68, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L4A68:
    if_var_21              L4A90, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L4A90:
    if_var_21              L4AB8, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L4AB8:
    if_var_21              L4AE0, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L4AE0:
    if_var_21              L4B08, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L4B08:
    if_var_21              L4B30, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L4B30:
    ret_7
L4B34:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4B74:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4BB4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4BF4:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4C34:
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
L4D0C:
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
L4DE4:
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
L4EBC:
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
L4F94:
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
L506C:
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
L5144:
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
L521C:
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
L52F4:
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
L53CC:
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
L54A4:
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
L557C:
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
L5654:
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
L57E8:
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
L597C:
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
    spawn_slot_22          0, L5A78
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5A78:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5AB4:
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
    spawn_slot_22          0, L5BB0
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5BB0:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5BEC:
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
    spawn_slot_22          0, L5E54
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5E54:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L5E90:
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
    spawn_slot_22          0, L60F8
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L60F8:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L6134:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L6170:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L61AC:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L61FC:
    exit_0
.data
.points  ; id, x, y
    .point 106, 288, 552
    .point 105, 144, 544
    .point 103, 576, 408
    .point 104, 544, 424
    .point 102, 208, 336
    .point 100, 368, 224
    .point 101, 560, 240
    .point 0, 224, 80
    .point 1, 672, 272
    .point 2, 672, 576
    .point 3, 480, 208
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  224, 48,  160, 80,  128, 64,  192, 32
    .area 1,  752, 248,  721, 264,  688, 248,  720, 232
    .area 2,  656, 600,  720, 568,  752, 584,  688, 616
    .area 3,  496, 168,  528, 152,  592, 184,  560, 200
