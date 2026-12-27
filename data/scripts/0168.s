; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6348, 0x6392, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xAC, 0, 0
    music_play_41          0xB    ;= "bm103: East City and West City"
    menu_script_69         L32A0
    if_flag_47             L0088, 0x451, 1    ;= "story part 4"
    if_flag_47             L0088, 0x50C, 1
    if_flag_47             L0088, 0x50D, 0
    call_6                 L024C
L0088:
    call_6                 L020C
    call_6                 L00B8
    player_place_54        4, 0, 0
    call_6                 L3444
    goto_10                L31D8
L00B8:
    actor_spawn_53         0x66, L0888, 0x12, 0x207, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L0E5C, 0x13, 0x228, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L1430, 0x14, 0x205, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, L1A04, 0x15, 0x229, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, L1FD8, 0x16, 0x206, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, L25AC, 0x17, 0x204, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, L2B80, 0x18, 0x22A, 3, 1, 7, 2, 0, 0, 0
    ret_7
L020C:
    area_trigger_52        0, L3154, 1, 0
    area_trigger_52        1, L3180, 1, 0
    area_trigger_52        2, L31AC, 1, 0
    ret_7
L024C:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 9, 0x207, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_spawn_53         0x67, 0, 0xA, 0x228, 5, 0, 7, 2, 0, 0, 0
    flag_set_45            0x50D
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_emote_81         9, 4, 0
    actor_emote_81         0xA, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x207, 0x45E    ;= "Hey there, where'd you come from?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x228, 0x45F    ;= "You came from the Real World and arrived at North Bridge? That's quite rare... so you're a newbie Tamer, then? You know, I used to also be a Tamer... a long time ago."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x228, 0x460    ;= "Though I probably can't call myself a Tamer anymore... Since I lost my Digivice after not paying attention to it for a while."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x207, 0x461    ;= "It seems like my ex-Tamer still has their Digivice, I think. Though they don't appear to keep any Digimon, anymore."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x207, 0x462    ;= "Could it be..? You're... Hoping to become the World Champion...?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x228, 0x463    ;= "Then that means you've come here to fight the Local Champion, right?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x207, 0x464    ;= "Ahhh, that's unfortunate..."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x228, 0x465    ;= "It's complicated, but while he's technically here, you can't see him..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x207, 0x466    ;= "Well, you'll understand once you go there."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xA8, 0x65, 0    ;= "West City, map 2393"
    ret_7
L0888:
    if_flag_47             L08B4, 0x451, 1    ;= "story part 4"
    if_flag_47             L08B4, 0x517, 0
    set_handler_55         L0A94
    run_handler_56
L08B4:
    if_flag_47             L08F0, 0x451, 1    ;= "story part 4"
    if_flag_47             L08F0, 0x517, 1
    if_flag_47             L08F0, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L0AF4
    run_handler_56
L08F0:
    if_flag_47             L092C, 0x451, 1    ;= "story part 4"
    if_flag_47             L092C, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L092C, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L0B54
    run_handler_56
L092C:
    if_flag_47             L0968, 0x451, 1    ;= "story part 4"
    if_flag_47             L0968, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0968, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L0BB4
    run_handler_56
L0968:
    if_flag_47             L09A4, 0x451, 1    ;= "story part 4"
    if_flag_47             L09A4, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L09A4, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L0C14
    run_handler_56
L09A4:
    if_flag_47             L09D0, 0x451, 1    ;= "story part 4"
    if_flag_47             L09D0, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L0C74
    run_handler_56
L09D0:
    if_flag_47             L09EC, 0x452, 1    ;= "story part 5"
    set_handler_55         L0CD4
    run_handler_56
L09EC:
    if_flag_47             L0A28, 0x453, 1    ;= "story finished"
    if_flag_47             L0A28, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0A28, 0xB40, 0
    set_handler_55         L0D34
    run_handler_56
L0A28:
    if_flag_47             L0A64, 0x453, 1    ;= "story finished"
    if_flag_47             L0A64, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0A64, 0xB40, 1
    set_handler_55         L0D9C
    run_handler_56
L0A64:
    if_flag_47             L0A90, 0x453, 1    ;= "story finished"
    if_flag_47             L0A90, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L0DFC
    run_handler_56
L0A90:
    exit_0
L0A94:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xD8A    ;= "The Tamers that disappeared from Motherboard Continent...? A number of them should be here on Graphics Board Continent! But... probably not ALL of them... Because there aren't that many Tamers living in the Cities..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0AF4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xD8B    ;= "So you dragged the Local Champion out...? I'm more surprised about that than about your victory over him. That was no easy feat."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0B54:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xD8C    ;= "It's obvious you'd at least become a Bronze Tamer. I'm not surprised at all. I can only give my congratulations."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0BB4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xD8D    ;= "It was only obvious you'd reach Silver Rank. I'm not surprised at all. I can only give my congratulations."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C14:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xD8E    ;= "It was only obvious you'd reach Gold Rank. I'm not surprised at all. I can only give my congratulations. My only role here is to give you my congratulations."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C74:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xD8F    ;= "I'm not surprised about you becoming a Platinum Tamer... And about the Selectors attacking the DigiColosseum... But something within my heart stirs... Still, I feel pathetic for not going to fight, despite that..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0CD4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xEAE    ;= "I see, you're going to challenge the Selectors. Of course I'm not surprised, considering it's you. But while thinking about it... I can't help but hate myself for being so useless..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D34:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xF6C    ;= "What...?! You finally defeated the Selectors?! Even for a Platinum Tamer, it's quite the feat!"
    textbox_close_92
    flag_set_45            0xB40
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D9C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xF6D    ;= "But in the end... everything happened because of you... Awakened that shut-away, sent away the evil, Saved all our comrades, and took back our world. ...Everything was your doing."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0DFC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x207, 0xF6E    ;= "You're a Legend Tamer? Great job. Such a rank suits you just perfectly."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0E5C:
    if_flag_47             L0E88, 0x451, 1    ;= "story part 4"
    if_flag_47             L0E88, 0x517, 0
    set_handler_55         L1068
    run_handler_56
L0E88:
    if_flag_47             L0EC4, 0x451, 1    ;= "story part 4"
    if_flag_47             L0EC4, 0x517, 1
    if_flag_47             L0EC4, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L10C8
    run_handler_56
L0EC4:
    if_flag_47             L0F00, 0x451, 1    ;= "story part 4"
    if_flag_47             L0F00, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0F00, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1128
    run_handler_56
L0F00:
    if_flag_47             L0F3C, 0x451, 1    ;= "story part 4"
    if_flag_47             L0F3C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0F3C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1188
    run_handler_56
L0F3C:
    if_flag_47             L0F78, 0x451, 1    ;= "story part 4"
    if_flag_47             L0F78, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0F78, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L11E8
    run_handler_56
L0F78:
    if_flag_47             L0FA4, 0x451, 1    ;= "story part 4"
    if_flag_47             L0FA4, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L1248
    run_handler_56
L0FA4:
    if_flag_47             L0FC0, 0x452, 1    ;= "story part 5"
    set_handler_55         L12A8
    run_handler_56
L0FC0:
    if_flag_47             L0FFC, 0x453, 1    ;= "story finished"
    if_flag_47             L0FFC, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0FFC, 0xB41, 0
    set_handler_55         L1308
    run_handler_56
L0FFC:
    if_flag_47             L1038, 0x453, 1    ;= "story finished"
    if_flag_47             L1038, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1038, 0xB41, 1
    set_handler_55         L1370
    run_handler_56
L1038:
    if_flag_47             L1064, 0x453, 1    ;= "story finished"
    if_flag_47             L1064, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L13D0
    run_handler_56
L1064:
    exit_0
L1068:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xD90    ;= "Tamers do often come here, one after the other... But maybe it's because they can't fight the Local Champion... That they often wander off before we even realize it... Where did they go? I'm afraid I have no idea,"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L10C8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xD91    ;= "What...? The one who defeated the Local Champion... is you? Putting that aside, how did you get past the door?? You called BanchoLeomon...? Ah, his original partner! That's incredible! That was a brilliant idea♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1128:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xD92    ;= "So you've become a Bronze Tamer! Congratulations!♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1188:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xD93    ;= "So you've become a Silver Tamer! Congratulations!♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L11E8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xD94    ;= "So you've become a Gold Tamer! Congratulations!♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1248:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xD95    ;= "So you've become a Platinum Tamer! Congratulations!♪ The Colosseum was destroyed by the Selectors...? Congratu...♪ ......... WHAAAT?!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L12A8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xEAF    ;= "You're gonna go fight and defeat the Selectors, aren't you? Congratulations!♪ ......... Yeah! I'm gonna celebrate right here and now! Because I know for a fact that you won't lose, ^P! And when you come back, I'll congratulate you again and again! Good luck out there!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1308:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xF6F    ;= "I heard a terrible rumor from those who saw you beat the Selectors. That all the people and Digimon who were erased by the Erasers, They were all mixed together and turned into new Erasers... Whether thats true or not... I don't want to know..."
    textbox_close_92
    flag_set_45            0xB41
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1370:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xF70    ;= "There's something I thought was kind of stranger. Those who left the town without fighting the Local Champion... Just where on earth did those Tamers go...? It seems they didn't return to Motherboard Continent... Were they kidnapped by the Selectors...?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L13D0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x228, 0xF71    ;= "Legend Tamer rank huh... A Tamer of legend... Congratulations. Though it feels a little bittersweet. It seems you've reached the end of your journey."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1430:
    if_flag_47             L145C, 0x451, 1    ;= "story part 4"
    if_flag_47             L145C, 0x517, 0
    set_handler_55         L163C
    run_handler_56
L145C:
    if_flag_47             L1498, 0x451, 1    ;= "story part 4"
    if_flag_47             L1498, 0x517, 1
    if_flag_47             L1498, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L169C
    run_handler_56
L1498:
    if_flag_47             L14D4, 0x451, 1    ;= "story part 4"
    if_flag_47             L14D4, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L14D4, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L16FC
    run_handler_56
L14D4:
    if_flag_47             L1510, 0x451, 1    ;= "story part 4"
    if_flag_47             L1510, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1510, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L175C
    run_handler_56
L1510:
    if_flag_47             L154C, 0x451, 1    ;= "story part 4"
    if_flag_47             L154C, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L154C, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L17BC
    run_handler_56
L154C:
    if_flag_47             L1578, 0x451, 1    ;= "story part 4"
    if_flag_47             L1578, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L181C
    run_handler_56
L1578:
    if_flag_47             L1594, 0x452, 1    ;= "story part 5"
    set_handler_55         L187C
    run_handler_56
L1594:
    if_flag_47             L15D0, 0x453, 1    ;= "story finished"
    if_flag_47             L15D0, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L15D0, 0xB42, 0
    set_handler_55         L18DC
    run_handler_56
L15D0:
    if_flag_47             L160C, 0x453, 1    ;= "story finished"
    if_flag_47             L160C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L160C, 0xB42, 1
    set_handler_55         L1944
    run_handler_56
L160C:
    if_flag_47             L1638, 0x453, 1    ;= "story finished"
    if_flag_47             L1638, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L19A4
    run_handler_56
L1638:
    exit_0
L163C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xD96    ;= "Young Tamer... You'd better turn back without a fuss. If you proceed, you'll regret it. This place is not like what you're expecting!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L169C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xD97    ;= "Young Tamer! I see you were able to meet the Local Champion. You defeated him...? Already?! Whaaaat?!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L16FC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xD98    ;= "Young Tamer, I see you are working hard. Hm? You're a Bronze Tamer? What's the hurry?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L175C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xD99    ;= "Young Tamer, how have you been? S...Silver Tamer?! When did that happen?!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L17BC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xD9A    ;= "Young Tamer, I see you have grown a little. G...Gold Tamer?! You've grown too much!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L181C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xD9B    ;= "Oh, young Tamer. Did you say the Selectors attacked the DigiColosseum or something? And the Tamers and Digimon there were all kidnapped...? I have no idea what we should do... Please save them, ^P! I'm begging you!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L187C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xEB0    ;= "Ah, the young Tamer is now the best Tamer in the world. Is it finally time to teach those Selectors a lesson? I know for sure you have the strength to do just that. Defeat those Selectors in a single blow and save the world!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L18DC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xF72    ;= "Ah, young Tamer. Or should I say strongest Tamer in the world? You're our savior, there's no doubt about that."
    textbox_close_92
    flag_set_45            0xB42
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1944:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xF73    ;= "I'm incredibly indebted to you and all, but... The problem is that no one stood up to help you out. They just pushed everything onto you without making an effort. They're the worst... Of course, that includes myself."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L19A4:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x205, 0xF74    ;= "It was totally obvious you'd become a Legend Tamer. A clear outcome in the end. Anyway... Congrats, ^P!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A04:
    if_flag_47             L1A30, 0x451, 1    ;= "story part 4"
    if_flag_47             L1A30, 0x517, 0
    set_handler_55         L1C10
    run_handler_56
L1A30:
    if_flag_47             L1A6C, 0x451, 1    ;= "story part 4"
    if_flag_47             L1A6C, 0x517, 1
    if_flag_47             L1A6C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1C70
    run_handler_56
L1A6C:
    if_flag_47             L1AA8, 0x451, 1    ;= "story part 4"
    if_flag_47             L1AA8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1AA8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1CD0
    run_handler_56
L1AA8:
    if_flag_47             L1AE4, 0x451, 1    ;= "story part 4"
    if_flag_47             L1AE4, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1AE4, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1D30
    run_handler_56
L1AE4:
    if_flag_47             L1B20, 0x451, 1    ;= "story part 4"
    if_flag_47             L1B20, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1B20, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1D90
    run_handler_56
L1B20:
    if_flag_47             L1B4C, 0x451, 1    ;= "story part 4"
    if_flag_47             L1B4C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L1DF0
    run_handler_56
L1B4C:
    if_flag_47             L1B68, 0x452, 1    ;= "story part 5"
    set_handler_55         L1E50
    run_handler_56
L1B68:
    if_flag_47             L1BA4, 0x453, 1    ;= "story finished"
    if_flag_47             L1BA4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1BA4, 0xB43, 0
    set_handler_55         L1EB0
    run_handler_56
L1BA4:
    if_flag_47             L1BE0, 0x453, 1    ;= "story finished"
    if_flag_47             L1BE0, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1BE0, 0xB43, 1
    set_handler_55         L1F18
    run_handler_56
L1BE0:
    if_flag_47             L1C0C, 0x453, 1    ;= "story finished"
    if_flag_47             L1C0C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1F78
    run_handler_56
L1C0C:
    exit_0
L1C10:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xD9C    ;= "......... I'm so sleepy... It's so warm and peaceful. But I have nothing in particular to do... On the other hand, it's cold outside so I have no intention of leaving... I wasn't like this when I first came here... If you stay here long enough, you'll become like me..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1C70:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xD9D    ;= "This is a nice place. Everyone here is so friendly. Nothing awful happens here... And yet... I feel like by being here, I'm becoming more forgetful..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1CD0:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xD9E    ;= "This is a nice place. Everyone here is so friendly. Nothing awful happens here... And yet... I feel like by being here, I'm becoming more forgetful..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D30:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xD9F    ;= "I feel like I forget about a lot while I've been here. But I've forgotten what I originally forgot... I don't think it was anything of significance, though... But I can't help but wonder if there was something important..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D90:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xDA0    ;= "I feel like I forget about a lot while I've been here. But I've forgotten what I originally forgot... I don't think it was anything of significance, though... But I can't help but wonder if there was something important..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1DF0:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xDA1    ;= "Even if you tell me the Selectors attacked the DigiColosseum... The best Tamers in the Digital World were there, right...? So there's not much we can do in comparison, is there...?"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1E50:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xEB1    ;= "Do you know where those guys who attacked the Colosseum went? I see... well, regardless, good luck... I wish I could offer some kind words or advice or something..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1EB0:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xF75    ;= "You defeated the Selectors who attacked the Colosseum? I see... and you also saved all those who'd been kidnapped..."
    textbox_close_92
    flag_set_45            0xB43
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F18:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xF76    ;= "You truly are something♪"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F78:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x229, 0xF77    ;= "You've become a Legend Tamer...? You truly are an incredible Tamer♪"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1FD8:
    if_flag_47             L2004, 0x451, 1    ;= "story part 4"
    if_flag_47             L2004, 0x517, 0
    set_handler_55         L21E4
    run_handler_56
L2004:
    if_flag_47             L2040, 0x451, 1    ;= "story part 4"
    if_flag_47             L2040, 0x517, 1
    if_flag_47             L2040, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L2244
    run_handler_56
L2040:
    if_flag_47             L207C, 0x451, 1    ;= "story part 4"
    if_flag_47             L207C, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L207C, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L22A4
    run_handler_56
L207C:
    if_flag_47             L20B8, 0x451, 1    ;= "story part 4"
    if_flag_47             L20B8, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L20B8, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L2304
    run_handler_56
L20B8:
    if_flag_47             L20F4, 0x451, 1    ;= "story part 4"
    if_flag_47             L20F4, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L20F4, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2364
    run_handler_56
L20F4:
    if_flag_47             L2120, 0x451, 1    ;= "story part 4"
    if_flag_47             L2120, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L23C4
    run_handler_56
L2120:
    if_flag_47             L213C, 0x452, 1    ;= "story part 5"
    set_handler_55         L2424
    run_handler_56
L213C:
    if_flag_47             L2178, 0x453, 1    ;= "story finished"
    if_flag_47             L2178, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2178, 0xB44, 0
    set_handler_55         L2484
    run_handler_56
L2178:
    if_flag_47             L21B4, 0x453, 1    ;= "story finished"
    if_flag_47             L21B4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L21B4, 0xB44, 1
    set_handler_55         L24EC
    run_handler_56
L21B4:
    if_flag_47             L21E0, 0x453, 1    ;= "story finished"
    if_flag_47             L21E0, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L254C
    run_handler_56
L21E0:
    exit_0
L21E4:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xDA2    ;= "It's so hot here... I feel so heavy and sluggish... Both Tamers and Digimon just laze around here... You should hurry and leave here as soon as possible, okay?"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2244:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xDA3    ;= "You beat the Local Champion? That's great! Then you should move onto the next area right away! You should absolutely never stay in this place, okay?"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L22A4:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xDA4    ;= "What a relief... You should be fine now, right? After all, you made it to the DigiColosseum and are fighting well. You won't become like the useless Tamers here."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2304:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xDA5    ;= "You're working hard, aren't you! But as a Silver Tamer... You'd better not come here again... You should keep going, else you'll become useless like everyone here."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2364:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xDA6    ;= "You're a Gold Tamer? You've worked really hard, huh! I mean, aren't you an amazing veteran Tamer, now♪"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L23C4:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xDA7    ;= "The Selectors kidnapped the Tamers from the DigiColosseum?! What are you gonna do? Fight the Selectors? I see... You sure are an amazing veteran Tamer..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2424:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xEB2    ;= "You're going to fight the Selectors?! All by yourself?! ...I see... You're not really just an amazing Tamer anymore... ...You're absolutely incredible!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2484:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xF78    ;= "You defeated the Selectors?! All by yourself?! ...Wait... WHAT?! The Bandits helped you?! Hrmmm... I find that seriously difficult to believe... Anyway, you really did an incredible thing."
    textbox_close_92
    flag_set_45            0xB44
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L24EC:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xF79    ;= "I'm at a loss for words. All I can say is well done. You truly are... The number one Tamer of the Digital World♪"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L254C:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x206, 0xF7A    ;= "I already heard you've become a Legend Tamer♪ It was only a matter of time before you'd attain that rank though. Congratulations, ^P! You'll go down in history!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L25AC:
    if_flag_47             L25D8, 0x451, 1    ;= "story part 4"
    if_flag_47             L25D8, 0x517, 0
    set_handler_55         L27B8
    run_handler_56
L25D8:
    if_flag_47             L2614, 0x451, 1    ;= "story part 4"
    if_flag_47             L2614, 0x517, 1
    if_flag_47             L2614, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L2818
    run_handler_56
L2614:
    if_flag_47             L2650, 0x451, 1    ;= "story part 4"
    if_flag_47             L2650, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L2650, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L2878
    run_handler_56
L2650:
    if_flag_47             L268C, 0x451, 1    ;= "story part 4"
    if_flag_47             L268C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L268C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L28D8
    run_handler_56
L268C:
    if_flag_47             L26C8, 0x451, 1    ;= "story part 4"
    if_flag_47             L26C8, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L26C8, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2938
    run_handler_56
L26C8:
    if_flag_47             L26F4, 0x451, 1    ;= "story part 4"
    if_flag_47             L26F4, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L2998
    run_handler_56
L26F4:
    if_flag_47             L2710, 0x452, 1    ;= "story part 5"
    set_handler_55         L29F8
    run_handler_56
L2710:
    if_flag_47             L274C, 0x453, 1    ;= "story finished"
    if_flag_47             L274C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L274C, 0xB45, 0
    set_handler_55         L2A58
    run_handler_56
L274C:
    if_flag_47             L2788, 0x453, 1    ;= "story finished"
    if_flag_47             L2788, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2788, 0xB45, 1
    set_handler_55         L2AC0
    run_handler_56
L2788:
    if_flag_47             L27B4, 0x453, 1    ;= "story finished"
    if_flag_47             L27B4, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L2B20
    run_handler_56
L27B4:
    exit_0
L27B8:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xDA8    ;= "In times of peace, we must prepare for battle. Even while my master lazes, I'll protect them from harm! That is a knights duty! ......... The only issue is, I have no clue where my Tamer is..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2818:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xDA9    ;= "My Tamer was pretty strict, you know. After we came to this city, they changed, little by little... By the time I realized he changed was the last time I saw him here. By then, I was too late... He was a 37 year old guy wearing a straw hat, vest, and shorts. He somehow became a different type of strict..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2878:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xDAA    ;= "My Tamer was pretty strict, you know. After we came to this city, they changed, little by little... By the time I realized he changed was the last time I saw him here. By then, I was too late... He was a 37 year old guy wearing a straw hat, vest, and shorts. He somehow became a different type of strict..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L28D8:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xDAB    ;= "My Tamer was pretty strict, you know. After we came to this city, they changed, little by little... By the time I realized he changed was the last time I saw him here. By then, I was too late... He was a 37 year old guy wearing a straw hat, vest, and shorts. He somehow became a different type of strict..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2938:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xDAC    ;= "My Tamer was pretty strict, you know. After we came to this city, they changed, little by little... By the time I realized he changed was the last time I saw him here. By then, I was too late... He was a 37 year old guy wearing a straw hat, vest, and shorts. He somehow became a different type of strict..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2998:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xDAD    ;= "...Championship? I see, so you participated in it... ...Hey, wait a minute, then that means... Could it be you're the one... Who defeated the Champion here long ago?!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L29F8:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xEB3    ;= "My Tamer had gone off somewhere for a while, now... But after hearing your story, it seems he had a change of heart. The 37 year old useless human has started to become more serious... Well, only a little more serious, but that's okay. Just changing from shorts to pants makes me feel a little relieved. In any case, I must thank you for this, ^P!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2A58:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xF7B    ;= "It seems hearing that you defeated the Selectors... My Tamer seems to have changed. ...In a bad way..."
    textbox_close_92
    flag_set_45            0xB45
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2AC0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xF7C    ;= "My 37 year old Tamer in the shorts... They went off somewhere and never came back... ...It doesn't matter anymore."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2B20:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x204, 0xF7D    ;= "Congratulations on becoming a Legend Tamer. My own Tamer wants to congratulate you, too. But they returned to the Real World in search of a job... ......... A-anyway, let's move on from that topic..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2B80:
    if_flag_47             L2BAC, 0x451, 1    ;= "story part 4"
    if_flag_47             L2BAC, 0x517, 0
    set_handler_55         L2D8C
    run_handler_56
L2BAC:
    if_flag_47             L2BE8, 0x451, 1    ;= "story part 4"
    if_flag_47             L2BE8, 0x517, 1
    if_flag_47             L2BE8, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L2DEC
    run_handler_56
L2BE8:
    if_flag_47             L2C24, 0x451, 1    ;= "story part 4"
    if_flag_47             L2C24, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L2C24, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L2E4C
    run_handler_56
L2C24:
    if_flag_47             L2C60, 0x451, 1    ;= "story part 4"
    if_flag_47             L2C60, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L2C60, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L2EAC
    run_handler_56
L2C60:
    if_flag_47             L2C9C, 0x451, 1    ;= "story part 4"
    if_flag_47             L2C9C, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L2C9C, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2F0C
    run_handler_56
L2C9C:
    if_flag_47             L2CC8, 0x451, 1    ;= "story part 4"
    if_flag_47             L2CC8, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L2F6C
    run_handler_56
L2CC8:
    if_flag_47             L2CE4, 0x452, 1    ;= "story part 5"
    set_handler_55         L2FCC
    run_handler_56
L2CE4:
    if_flag_47             L2D20, 0x453, 1    ;= "story finished"
    if_flag_47             L2D20, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2D20, 0xB46, 0
    set_handler_55         L302C
    run_handler_56
L2D20:
    if_flag_47             L2D5C, 0x453, 1    ;= "story finished"
    if_flag_47             L2D5C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2D5C, 0xB46, 1
    set_handler_55         L3094
    run_handler_56
L2D5C:
    if_flag_47             L2D88, 0x453, 1    ;= "story finished"
    if_flag_47             L2D88, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L30F4
    run_handler_56
L2D88:
    exit_0
L2D8C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xDAE    ;= "Ever since you came marching into West City, The residents here just can't settle down. It's so cold outside, but I couldn't help but wonder... If it was okay to stay in here in carefree comfort... Eventually I just got used to it, and couldn't bring myself to move."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2DEC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xDAF    ;= "You defeated the Local Champion?! Wow! You're amazing! To be able to stand face to face with that hermit, of all people..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2E4C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xDB0    ;= "I see... You've been working hard, haven't you? While I'm fine with this town being so peaceful and calm... I believe there's such a thing as being TOO peaceful..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2EAC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xDB1    ;= "I see... You've been working hard, haven't you? While I'm fine with this town being so peaceful and calm... I believe there's such a thing as being TOO peaceful..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2F0C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xDB2    ;= "I see... You've been working hard, haven't you? While I'm fine with this town being so peaceful and calm... I believe there's such a thing as being TOO peaceful..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2F6C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xDB3    ;= "Attacked by the Selectors? Who was kidnapped?! E...Everyone?! You mean ALL of the Digimon and Tamers at the DigiColosseum?! W-w-what should we do?! There's nothing we can do?! After all, there isn't a Tamer here that's strong enough to... ......... .........Wait, there's one right here. You'll rescue them, won't you? No one else can do it! You're the only one who can!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2FCC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xEB4    ;= "Usually everyone in this city, including me, are all so run down... But after hearing your story, they're brimming with energy. I also began to ask myself... is is really okay to be so idle...? But I guess the same goes for you idling around here."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L302C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xF7E    ;= "I heard you defeated the Selectors all on your own, ^P. I think since then, the Tamers here have rethought their purpose in life. Many of them have decided to go back to training again. ...Hm? What about the other half...? I dunno, maybe they decided to retire from being Tamers?"
    textbox_close_92
    flag_set_45            0xB46
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3094:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xF7F    ;= "I'm also going to return to the Real World for a bit. But I plan to return to the Digital World, of course. Ummm... I'm not really sure what I should say but... Thank you, ^P, for opening my eyes."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L30F4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x22A, 0xF80    ;= "Legend Tamer huh? You truly are amazing! I wonder if the Tamers here could achieve such a feat if they tried? You think so? Ahahahaha! That's a good one!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3154:
    set_handler_55         L3160
    exit_0
L3160:
    call_6                 L3428
    map_unload_51          0
    warp_70                0xA9, 2, 0    ;= "West City, map 2394"
L3180:
    set_handler_55         L318C
    exit_0
L318C:
    call_6                 L3428
    map_unload_51          0
    warp_70                0x9F, 4, 0    ;= "Access Glacier, map 2384"
L31AC:
    set_handler_55         L31B8
    exit_0
L31B8:
    call_6                 L3428
    map_unload_51          0
    warp_70                0xAD, 0, 0    ;= "West Shop, map 2398"
L31D8:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L31F0:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L3290, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L3270, 0, 0
    digireport_175         1
    jump_5                 L3278
L3270:
    digireport_175         0
L3278:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L3290:
    wait_frames_11         0
    jump_1                 L31F0
L32A0:
    set_handler_55         L32AC
    exit_0
L32AC:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L32F0, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L3300
L32F0:
    control_on_57
    set_handler_55         0
    ret_7
L3300:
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
    spawn_slot_22          0, L62F4
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L3428
    if_flag_47             L3400, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L3400:
    if_flag_47             L3428, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L3428:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L3444:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3478:
    set_handler_55         L3484
    exit_0
L3484:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L3A14, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L394C, 0x577, 1
    if_flag_47             L394C, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L394C:
    if_flag_47             L39EC, 0x453, 0    ;= "story finished"
    if_flag_47             L3984, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L3984:
    if_flag_47             L39AC, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L39AC:
    if_flag_47             L39D4, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L39D4:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L39EC:
    if_flag_47             L3A14, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3A14:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L3A38:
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
    if_var_21              L3B24, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3B24:
    if_var_21              L3B60, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3B60:
    if_var_21              L3C58, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4C7C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L4784
L3C58:
    set_handler_55         0
    ret_7
L3C64:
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
    if_var_21              L3D50, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3D50:
    if_var_21              L3F20, 0x5000, -1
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
    spawn_slot_22          0, L4CBC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3EF0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3EC8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3EC8:
    if_flag_47             L3EF0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3EF0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4784
L3F20:
    set_handler_55         0
    ret_7
L3F2C:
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
    if_var_21              L4018, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4018:
    if_var_21              L41E8, 0x5000, -1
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
    spawn_slot_22          0, L4CFC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L41B8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4190, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4190:
    if_flag_47             L41B8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L41B8:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4784
L41E8:
    set_handler_55         0
    ret_7
L41F4:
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
    if_var_21              L42E0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L42E0:
    if_var_21              L44B0, 0x5000, -1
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
    spawn_slot_22          0, L4D3C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4480, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4458, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4458:
    if_flag_47             L4480, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4480:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4784
L44B0:
    set_handler_55         0
    ret_7
L44BC:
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
    if_var_21              L45A8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L45A8:
    if_var_21              L4778, 0x5000, -1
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
    spawn_slot_22          0, L4D3C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4748, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4720, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4720:
    if_flag_47             L4748, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4748:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4784
L4778:
    set_handler_55         0
    ret_7
L4784:
    var_set_19             1, 0
    music_save_97
    if_var_21              L47BC, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L47BC:
    if_var_21              L47E4, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L47E4:
    field_screen_153       0, 0
    if_var_21              L4830, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L4830:
    if_var_21              L4890, 1, 0
    if_flag_47             L4868, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4868:
    if_flag_47             L4890, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4890:
    if_var_21              L48B8, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L48B8:
    if_var_21              L48E0, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L48E0:
    if_var_21              L4908, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L4908:
    if_var_21              L4930, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L4930:
    if_var_21              L4958, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L4958:
    if_var_21              L4980, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L4980:
    if_var_21              L49A8, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L49A8:
    if_var_21              L49D0, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L49D0:
    if_var_21              L49F8, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L49F8:
    if_var_21              L4A20, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L4A20:
    if_var_21              L4A48, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L4A48:
    if_var_21              L4A70, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L4A70:
    if_var_21              L4A98, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L4A98:
    if_var_21              L4AC0, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L4AC0:
    if_var_21              L4AE8, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L4AE8:
    if_var_21              L4B10, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L4B10:
    if_var_21              L4B38, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L4B38:
    if_var_21              L4B60, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L4B60:
    if_var_21              L4B88, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L4B88:
    if_var_21              L4BB0, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L4BB0:
    if_var_21              L4BD8, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L4BD8:
    if_var_21              L4C00, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L4C00:
    if_var_21              L4C28, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L4C28:
    if_var_21              L4C50, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L4C50:
    if_var_21              L4C78, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L4C78:
    ret_7
L4C7C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4CBC:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4CFC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4D3C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4D7C:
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
L4E54:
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
L4F2C:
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
L5004:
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
L50DC:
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
L51B4:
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
L528C:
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
L5364:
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
L543C:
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
L5514:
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
L55EC:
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
L56C4:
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
L579C:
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
L5930:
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
L5AC4:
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
    spawn_slot_22          0, L5BC0
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5BC0:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5BFC:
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
    spawn_slot_22          0, L5CF8
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5CF8:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5D34:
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
    spawn_slot_22          0, L5F9C
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5F9C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L5FD8:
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
    spawn_slot_22          0, L6240
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L6240:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L627C:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L62B8:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L62F4:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6344:
    exit_0
.data
.points  ; id, x, y
    .point 108, 400, 200
    .point 107, 448, 272
    .point 106, 320, 304
    .point 105, 512, 464
    .point 104, 384, 464
    .point 103, 240, 568
    .point 102, 208, 584
    .point 101, 256, 592
    .point 100, 480, 704
    .point 0, 656, 136
    .point 1, 464, 696
    .point 2, 528, 424
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  656, 104,  688, 88,  752, 120,  720, 136
    .area 1,  464, 728,  528, 696,  560, 712,  496, 744
    .area 2,  544, 384,  576, 368,  640, 400,  608, 416
