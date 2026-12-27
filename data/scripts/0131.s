; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5410, 0x543C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x87, 0, 0
    music_play_41          0xB    ;= "bm103: East City and West City"
    menu_script_69         L2368
    call_6                 L0174
    call_6                 L0080
    player_place_54        4, 0, 0
    call_6                 L250C
    goto_10                L22A0
L0080:
    actor_spawn_53         0x64, L01A0, 0x12, 0x1FF, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L0828, 0x13, 0x222, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L0EB0, 0x14, 0x223, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L1538, 0x15, 0x200, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L1BC0, 0x16, 0x201, 1, 1, 7, 2, 0, 0, 0
    ret_7
L0174:
    area_trigger_52        0, L2248, 1, 0
    area_trigger_52        1, L2274, 1, 0
    ret_7
L01A0:
    if_flag_47             L01DC, 0x451, 1    ;= "story part 4"
    if_flag_47             L01DC, 0x4FA, 0
    if_flag_47             L01DC, 0xAD9, 0
    set_handler_55         L03F8
    run_handler_56
L01DC:
    if_flag_47             L0218, 0x451, 1    ;= "story part 4"
    if_flag_47             L0218, 0x4FA, 0
    if_flag_47             L0218, 0xAD9, 1
    set_handler_55         L0460
    run_handler_56
L0218:
    if_flag_47             L0254, 0x451, 1    ;= "story part 4"
    if_flag_47             L0254, 0x4FA, 1
    if_flag_47             L0254, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L04C0
    run_handler_56
L0254:
    if_flag_47             L0290, 0x451, 1    ;= "story part 4"
    if_flag_47             L0290, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0290, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L0520
    run_handler_56
L0290:
    if_flag_47             L02CC, 0x451, 1    ;= "story part 4"
    if_flag_47             L02CC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L02CC, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L0580
    run_handler_56
L02CC:
    if_flag_47             L0308, 0x451, 1    ;= "story part 4"
    if_flag_47             L0308, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0308, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L05E0
    run_handler_56
L0308:
    if_flag_47             L0334, 0x451, 1    ;= "story part 4"
    if_flag_47             L0334, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L0640
    run_handler_56
L0334:
    if_flag_47             L0350, 0x452, 1    ;= "story part 5"
    set_handler_55         L06A0
    run_handler_56
L0350:
    if_flag_47             L038C, 0x453, 1    ;= "story finished"
    if_flag_47             L038C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L038C, 0xB22, 0
    set_handler_55         L0700
    run_handler_56
L038C:
    if_flag_47             L03C8, 0x453, 1    ;= "story finished"
    if_flag_47             L03C8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L03C8, 0xB22, 1
    set_handler_55         L0768
    run_handler_56
L03C8:
    if_flag_47             L03F4, 0x453, 1    ;= "story finished"
    if_flag_47             L03F4, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L07C8
    run_handler_56
L03F4:
    exit_0
L03F8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCAD    ;= "Ha-ha! You've come, young one! ......... Now turn yourself around and leave!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    flag_set_45            0xAD9
    control_on_57
    set_handler_55         0
    ret_7
L0460:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCAE    ;= "Leave. Leave. Leave. Leave. Leave. Leave. Leave. Leave. Leave. ...How many times was that?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L04C0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCAF    ;= "You blew through that place in no time! Even though they were the Local Champion... Well... I guess that's how it is."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0520:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCB0    ;= "What? You entered the DigiColosseum? Then that means you beat all four Local Champions? That's pretty incredible, you know."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0580:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCB1    ;= "What? You entered the DigiColosseum? Then that means you beat all four Local Champions? That's pretty incredible, you know."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L05E0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCB2    ;= "Gold Tamer...?! You...?! It's true... You really must be a chosen Tamer..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0640:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xCB3    ;= "Weren't you over at the DigiColosseum? Then is that rumor really true? That all the Tamers were erased by the Selectors...? That's a lie right? Right?! Please tell me it's a lie...!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L06A0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xE8E    ;= "You're gonna fight the Selectors all by yourself?! What nonsense are you on about? Ahahahaha! ...Huh? You're serious??"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0700:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xF11    ;= "So it's true that you defeated the Selectors... You're just full of surprises, aren't you... Then that means the rumor calling you our savior... That was legit, it wasn't a joke like I had thought!"
    textbox_close_92
    flag_set_45            0xB22
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0768:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xF12    ;= "Hey there, savior. ......... No matter how much I say it, it still feels odd to say... I bet its weird for you to hear it, too, huh??"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L07C8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1FF, 0xF13    ;= "Ah, you're a Legend Tamer. I see, that's wonderful. I'm not surprised by anything I hear about you, anymore. But that's probably the fault of those who tell me about you. Rather than 'savior', I'd prefer to call you a Legend."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0828:
    if_flag_47             L0864, 0x451, 1    ;= "story part 4"
    if_flag_47             L0864, 0x4FA, 0
    if_flag_47             L0864, 0xADA, 0
    set_handler_55         L0A80
    run_handler_56
L0864:
    if_flag_47             L08A0, 0x451, 1    ;= "story part 4"
    if_flag_47             L08A0, 0x4FA, 0
    if_flag_47             L08A0, 0xADA, 1
    set_handler_55         L0AE8
    run_handler_56
L08A0:
    if_flag_47             L08DC, 0x451, 1    ;= "story part 4"
    if_flag_47             L08DC, 0x4FA, 1
    if_flag_47             L08DC, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L0B48
    run_handler_56
L08DC:
    if_flag_47             L0918, 0x451, 1    ;= "story part 4"
    if_flag_47             L0918, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0918, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L0BA8
    run_handler_56
L0918:
    if_flag_47             L0954, 0x451, 1    ;= "story part 4"
    if_flag_47             L0954, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0954, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L0C08
    run_handler_56
L0954:
    if_flag_47             L0990, 0x451, 1    ;= "story part 4"
    if_flag_47             L0990, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0990, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L0C68
    run_handler_56
L0990:
    if_flag_47             L09BC, 0x451, 1    ;= "story part 4"
    if_flag_47             L09BC, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L0CC8
    run_handler_56
L09BC:
    if_flag_47             L09D8, 0x452, 1    ;= "story part 5"
    set_handler_55         L0D28
    run_handler_56
L09D8:
    if_flag_47             L0A14, 0x453, 1    ;= "story finished"
    if_flag_47             L0A14, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0A14, 0xB23, 0
    set_handler_55         L0D88
    run_handler_56
L0A14:
    if_flag_47             L0A50, 0x453, 1    ;= "story finished"
    if_flag_47             L0A50, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0A50, 0xB23, 1
    set_handler_55         L0DF0
    run_handler_56
L0A50:
    if_flag_47             L0A7C, 0x453, 1    ;= "story finished"
    if_flag_47             L0A7C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L0E50
    run_handler_56
L0A7C:
    exit_0
L0A80:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCB4    ;= "Hmmm... What? You're a Tamer? Coming here now, just what have you come to do? Whether you're some coward, or some Tamer Elite... Regardless, you're still disgusting!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    flag_set_45            0xADA
    control_on_57
    set_handler_55         0
    ret_7
L0AE8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCB5    ;= "You should hurry and leave."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0B48:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCB6    ;= "Hmph, while you can say you beat the Local Champion... But I heard she was one of your pals from the Real World. So she must have gone easy on you! Right?! I'm sure of it!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0BA8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCB7    ;= "You made it to Bronze Rank at the DigiColosseum?! What's up with that?! You must have used some sort of trick! Y-yeah... I'm sure of it...!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C08:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCB8    ;= "You made it to Silver Rank at the DigiColosseum?! What's up with that?! You must have used some sort of trick! Y-yeah... I'm sure of it...!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C68:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCB9    ;= "You ranked up again...? What's with that prideful look?! G-Gold Tamer?! ......... Shut up and leave me alone! Just go away!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0CC8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xCBA    ;= "Hey, what are you doing here?! You went to the DigiColosseum? I don't know what that is! If you're here, then you must have lost, right?! ......... World Champion?! Platinum Tamer?! ......... .........Hmph."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D28:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xE8F    ;= "What are you doing in a place like this? You're gonna fight the Selectors? Then go on, do it! ...Wait, you mean to tell me you're going all by yourself? A...are you stupid? You're just showing off, now..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D88:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xF14    ;= "What's with you? I heard, you know... That you defeated the Selectors, and saved the world all by yourself. What kind of sick joke is this... ...What? You couldn't have done it all alone...? Then who... The Bandits?!"
    textbox_close_92
    flag_set_45            0xB23
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0DF0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xF15    ;= "The Bandits were just the Selectors' lap dogs, weren't they? They saved you, and helped you defeat the Selectors, you say...? What kind of weird joke is that..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0E50:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x222, 0xF16    ;= "You're a Legend Tamer, I see. I can't even bring myself to laugh. I barely understand the concept of a Platinum Tamer, I've never even heard of such a legendary Tamer!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0EB0:
    if_flag_47             L0EEC, 0x451, 1    ;= "story part 4"
    if_flag_47             L0EEC, 0x4FA, 0
    if_flag_47             L0EEC, 0xADB, 0
    set_handler_55         L1108
    run_handler_56
L0EEC:
    if_flag_47             L0F28, 0x451, 1    ;= "story part 4"
    if_flag_47             L0F28, 0x4FA, 0
    if_flag_47             L0F28, 0xADB, 1
    set_handler_55         L1170
    run_handler_56
L0F28:
    if_flag_47             L0F64, 0x451, 1    ;= "story part 4"
    if_flag_47             L0F64, 0x4FA, 1
    if_flag_47             L0F64, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L11D0
    run_handler_56
L0F64:
    if_flag_47             L0FA0, 0x451, 1    ;= "story part 4"
    if_flag_47             L0FA0, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0FA0, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1230
    run_handler_56
L0FA0:
    if_flag_47             L0FDC, 0x451, 1    ;= "story part 4"
    if_flag_47             L0FDC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0FDC, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1290
    run_handler_56
L0FDC:
    if_flag_47             L1018, 0x451, 1    ;= "story part 4"
    if_flag_47             L1018, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1018, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L12F0
    run_handler_56
L1018:
    if_flag_47             L1044, 0x451, 1    ;= "story part 4"
    if_flag_47             L1044, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L1350
    run_handler_56
L1044:
    if_flag_47             L1060, 0x452, 1    ;= "story part 5"
    set_handler_55         L13B0
    run_handler_56
L1060:
    if_flag_47             L109C, 0x453, 1    ;= "story finished"
    if_flag_47             L109C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L109C, 0xB24, 0
    set_handler_55         L1410
    run_handler_56
L109C:
    if_flag_47             L10D8, 0x453, 1    ;= "story finished"
    if_flag_47             L10D8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L10D8, 0xB24, 1
    set_handler_55         L1478
    run_handler_56
L10D8:
    if_flag_47             L1104, 0x453, 1    ;= "story finished"
    if_flag_47             L1104, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L14D8
    run_handler_56
L1104:
    exit_0
L1108:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCBB    ;= "Jeez, you're really persistent coming here again, aren't you. Just seeing a newbie Tamer makes me irritated... ......... It's like seeing my embarassing past self..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    flag_set_45            0xADB
    control_on_57
    set_handler_55         0
    ret_7
L1170:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCBC    ;= "Just go away already, and don't come back."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L11D0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCBD    ;= "That newbie who just came here... They must have done something strange to the Champion, right? Like putting thumb tacks in their shoes... Or a wet rag into their coffee..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1230:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCBE    ;= "You ranked up at the DigiColosseum...? Ah, I see. Good for you. You're amazing. Reaaally."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1290:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCBF    ;= "You ranked up at the DigiColosseum...? Ah, I see. Good for you. You're amazing. Reaaally."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L12F0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCC0    ;= "You ranked up at the DigiColosseum...? Ah, I see. Good for you. You're amazing. Reaaally."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1350:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xCC1    ;= "The new Tamer Union at the DigiColosseum was annihilated? W-what?! By who?! The Selectors?! Really?! ...Hey wait, what are you doing standing around here...?! You're strong, aren't you?! Go and destroy those Selectors!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L13B0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xE90    ;= "Hey, are you going off to face the Selectors? It really is incredible that you're actually going to do it. And without a single complaint. You really are something."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1410:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xF17    ;= "So you beat the Selectors and saved the world...? Ah yes, I see, I see. Very good. You're amazing. Really. You really don't need to go around bragging about it."
    textbox_close_92
    flag_set_45            0xB24
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1478:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xF18    ;= "Where did you get such powerful motivation? Even just entering the Colossem is nothing but a dream for me."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L14D8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x223, 0xF19    ;= "Guh...! Legend Tamer? ...Hmph, guess it was natural. Going from a savior to a legend, What's next for you? A King? Or possibly... A demon lord...?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1538:
    if_flag_47             L1574, 0x451, 1    ;= "story part 4"
    if_flag_47             L1574, 0x4FA, 0
    if_flag_47             L1574, 0xADC, 0
    set_handler_55         L1790
    run_handler_56
L1574:
    if_flag_47             L15B0, 0x451, 1    ;= "story part 4"
    if_flag_47             L15B0, 0x4FA, 0
    if_flag_47             L15B0, 0xADC, 1
    set_handler_55         L17F8
    run_handler_56
L15B0:
    if_flag_47             L15EC, 0x451, 1    ;= "story part 4"
    if_flag_47             L15EC, 0x4FA, 1
    if_flag_47             L15EC, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1858
    run_handler_56
L15EC:
    if_flag_47             L1628, 0x451, 1    ;= "story part 4"
    if_flag_47             L1628, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1628, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L18B8
    run_handler_56
L1628:
    if_flag_47             L1664, 0x451, 1    ;= "story part 4"
    if_flag_47             L1664, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1664, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1918
    run_handler_56
L1664:
    if_flag_47             L16A0, 0x451, 1    ;= "story part 4"
    if_flag_47             L16A0, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L16A0, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1978
    run_handler_56
L16A0:
    if_flag_47             L16CC, 0x451, 1    ;= "story part 4"
    if_flag_47             L16CC, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L19D8
    run_handler_56
L16CC:
    if_flag_47             L16E8, 0x452, 1    ;= "story part 5"
    set_handler_55         L1A38
    run_handler_56
L16E8:
    if_flag_47             L1724, 0x453, 1    ;= "story finished"
    if_flag_47             L1724, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1724, 0xB25, 0
    set_handler_55         L1A98
    run_handler_56
L1724:
    if_flag_47             L1760, 0x453, 1    ;= "story finished"
    if_flag_47             L1760, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1760, 0xB25, 1
    set_handler_55         L1B00
    run_handler_56
L1760:
    if_flag_47             L178C, 0x453, 1    ;= "story finished"
    if_flag_47             L178C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1B60
    run_handler_56
L178C:
    exit_0
L1790:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC2    ;= "This place is pretty gloomy, don't you think? That's because the serious Tamers already moved on. Only those who're gloomy remain here, now."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    flag_set_45            0xADC
    control_on_57
    set_handler_55         0
    ret_7
L17F8:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC3    ;= "It's a good idea to get out of this city as soon as possible. If you stay here too long, you'll start rotting away, too. It won't be anyone's fault but your own..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1858:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC4    ;= "Whoa... You beat the Local Champion? Aw... I thought I was gonna be the one to beat them! ...Sorry, that's just a lie."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L18B8:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC5    ;= "You entered the Championship at the DigiColosseum? Whoa... It feels like we're living in two different worlds, now..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1918:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC6    ;= "You entered the Championship at the DigiColosseum? Whoa... It feels like we're living in two different worlds, now..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1978:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC7    ;= "'I've become a Gold Tamer' ...Really, now? Saying something so amazing with such a straight face..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L19D8:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xCC8    ;= "...Hm? What's up with you...? What's with that strange look? Did something happen? I see... All the Tamers at the DigiColosseum were wiped out... ...WHAT?! They were wiped out?! What do you mean by that?!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A38:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xE91    ;= "If it isn't the Platinum Tamer... what are you doing here? You're always up to something, so what is it this time? You're off to defeat the Selectors' boss? Heh, I guess I shouldn't be surprised."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A98:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xF1A    ;= "Oh, the Platinum Tamer is here! What did you do this time? ...You beat the Selectors?! Really?! You really cannot help doing so many things..."
    textbox_close_92
    flag_set_45            0xB25
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B00:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xF1B    ;= "Whenever you show up you startle me! This is bad for my heart! So please, slow down?"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B60:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x200, 0xF1C    ;= "So you're a Legend Tamer now... Isn't that the end, then? There's no more ranks or activities for you to do, right? All that's really left would be something world-destroying... ......... ......... I'm just gonna tell you this, but you should quit before that... Since once you decide to do something, you'll never quit!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1BC0:
    if_flag_47             L1BFC, 0x451, 1    ;= "story part 4"
    if_flag_47             L1BFC, 0x4FA, 0
    if_flag_47             L1BFC, 0xADD, 0
    set_handler_55         L1E18
    run_handler_56
L1BFC:
    if_flag_47             L1C38, 0x451, 1    ;= "story part 4"
    if_flag_47             L1C38, 0x4FA, 0
    if_flag_47             L1C38, 0xADD, 1
    set_handler_55         L1E80
    run_handler_56
L1C38:
    if_flag_47             L1C74, 0x451, 1    ;= "story part 4"
    if_flag_47             L1C74, 0x4FA, 1
    if_flag_47             L1C74, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1EE0
    run_handler_56
L1C74:
    if_flag_47             L1CB0, 0x451, 1    ;= "story part 4"
    if_flag_47             L1CB0, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1CB0, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1F40
    run_handler_56
L1CB0:
    if_flag_47             L1CEC, 0x451, 1    ;= "story part 4"
    if_flag_47             L1CEC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1CEC, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1FA0
    run_handler_56
L1CEC:
    if_flag_47             L1D28, 0x451, 1    ;= "story part 4"
    if_flag_47             L1D28, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1D28, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2000
    run_handler_56
L1D28:
    if_flag_47             L1D54, 0x451, 1    ;= "story part 4"
    if_flag_47             L1D54, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L2060
    run_handler_56
L1D54:
    if_flag_47             L1D70, 0x452, 1    ;= "story part 5"
    set_handler_55         L20C0
    run_handler_56
L1D70:
    if_flag_47             L1DAC, 0x453, 1    ;= "story finished"
    if_flag_47             L1DAC, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1DAC, 0xB26, 0
    set_handler_55         L2120
    run_handler_56
L1DAC:
    if_flag_47             L1DE8, 0x453, 1    ;= "story finished"
    if_flag_47             L1DE8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1DE8, 0xB26, 1
    set_handler_55         L2188
    run_handler_56
L1DE8:
    if_flag_47             L1E14, 0x453, 1    ;= "story finished"
    if_flag_47             L1E14, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L21E8
    run_handler_56
L1E14:
    exit_0
L1E18:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCC9    ;= "A Tamer new to Graphics Board Continent... His eyes had that same shine that yours do..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    flag_set_45            0xADD
    control_on_57
    set_handler_55         0
    ret_7
L1E80:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCCA    ;= "Tamers like you who come here tend to change... First they come all fired up, then they start to feel dazzled... But then they start wavering... Feeling suddenly dizzy... And then they end up becoming useless."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1EE0:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCCB    ;= "Hmmm... So you defeated the Local Champion. I had no doubt that someone of your caliber could do it... But I can't help but feel frustrated."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F40:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCCC    ;= "You're a Bronze Tamer, now? That's great, but... Why'd it have to be you who struggled to the DigiColosseum?!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1FA0:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCCD    ;= "What?! Could you be... A Silver Tamer?! You have some incredible motivation to reach this level..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L2000:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCCE    ;= "What... you're already a Gold Tamer, now...? I could see potential in you when we originally first met, but... I never expected you'd come this far..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L2060:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xCCF    ;= "The Union at the DigiColosseum was attacked by the Selectors? And on top of that, the Digimon and Tamers were...? ......... They were all eliminated?! ...This is it. The Digital World is finished...!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L20C0:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xE92    ;= "What... you're finally a Platinum Tamer? You're no ordinary Tamer... But there's a limit to everything. ...What?! You're gonna fight the Selectors?! All by yourself?! I guess at this point, all I can say is 'Do whatever you want'."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L2120:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xF1D    ;= "So you're the savior of the Digital World... You utterly wiped the floor with those Selectors. And to do it all by yourself, at that... Have you always been like that? That level of strength is weird!"
    textbox_close_92
    flag_set_45            0xB26
    actor_set_pose_114     0x16, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L2188:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xF1E    ;= "What will you do, now? There's no one left to fight... The Legend Tamer battle over at the Colosseum...? That legendary Tamer rank?! You can become a living legend?! It was such an obscure legend though!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L21E8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x201, 0xF1F    ;= "...Legend Tamer, huh? Yeah... of course. I knew it from the start, that you'd leave your mark. Whether it be through a legacy, or through a legend... Congratulations, ^P. Your reputation will last forever."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L2248:
    set_handler_55         L2254
    exit_0
L2254:
    call_6                 L24F0
    map_unload_51          0
    warp_70                0x7E, 3, 0    ;= "Task Canyon, map 2348"
L2274:
    set_handler_55         L2280
    exit_0
L2280:
    call_6                 L24F0
    map_unload_51          0
    warp_70                0x84, 0, 0    ;= "East City, map 2354"
L22A0:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L22B8:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L2358, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L2338, 0, 0
    digireport_175         1
    jump_5                 L2340
L2338:
    digireport_175         0
L2340:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L2358:
    wait_frames_11         0
    jump_1                 L22B8
L2368:
    set_handler_55         L2374
    exit_0
L2374:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L23B8, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L23C8
L23B8:
    control_on_57
    set_handler_55         0
    ret_7
L23C8:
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
    spawn_slot_22          0, L53BC
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L24F0
    if_flag_47             L24C8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L24C8:
    if_flag_47             L24F0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L24F0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L250C:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2540:
    set_handler_55         L254C
    exit_0
L254C:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L2ADC, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L2A14, 0x577, 1
    if_flag_47             L2A14, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L2A14:
    if_flag_47             L2AB4, 0x453, 0    ;= "story finished"
    if_flag_47             L2A4C, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L2A4C:
    if_flag_47             L2A74, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2A74:
    if_flag_47             L2A9C, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L2A9C:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L2AB4:
    if_flag_47             L2ADC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2ADC:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L2B00:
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
    if_var_21              L2BEC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2BEC:
    if_var_21              L2C28, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2C28:
    if_var_21              L2D20, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L3D44
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L384C
L2D20:
    set_handler_55         0
    ret_7
L2D2C:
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
    if_var_21              L2E18, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2E18:
    if_var_21              L2FE8, 0x5000, -1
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
    spawn_slot_22          0, L3D84
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2FB8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2F90, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2F90:
    if_flag_47             L2FB8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2FB8:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L384C
L2FE8:
    set_handler_55         0
    ret_7
L2FF4:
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
    if_var_21              L30E0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L30E0:
    if_var_21              L32B0, 0x5000, -1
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
    spawn_slot_22          0, L3DC4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3280, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3258, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3258:
    if_flag_47             L3280, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3280:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L384C
L32B0:
    set_handler_55         0
    ret_7
L32BC:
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
    if_var_21              L33A8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L33A8:
    if_var_21              L3578, 0x5000, -1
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
    spawn_slot_22          0, L3E04
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3548, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3520, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3520:
    if_flag_47             L3548, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3548:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L384C
L3578:
    set_handler_55         0
    ret_7
L3584:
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
    if_var_21              L3670, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3670:
    if_var_21              L3840, 0x5000, -1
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
    spawn_slot_22          0, L3E04
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3810, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L37E8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L37E8:
    if_flag_47             L3810, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3810:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L384C
L3840:
    set_handler_55         0
    ret_7
L384C:
    var_set_19             1, 0
    music_save_97
    if_var_21              L3884, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L3884:
    if_var_21              L38AC, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L38AC:
    field_screen_153       0, 0
    if_var_21              L38F8, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L38F8:
    if_var_21              L3958, 1, 0
    if_flag_47             L3930, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3930:
    if_flag_47             L3958, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3958:
    if_var_21              L3980, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L3980:
    if_var_21              L39A8, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L39A8:
    if_var_21              L39D0, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L39D0:
    if_var_21              L39F8, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L39F8:
    if_var_21              L3A20, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L3A20:
    if_var_21              L3A48, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L3A48:
    if_var_21              L3A70, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L3A70:
    if_var_21              L3A98, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L3A98:
    if_var_21              L3AC0, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L3AC0:
    if_var_21              L3AE8, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L3AE8:
    if_var_21              L3B10, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L3B10:
    if_var_21              L3B38, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L3B38:
    if_var_21              L3B60, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L3B60:
    if_var_21              L3B88, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L3B88:
    if_var_21              L3BB0, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L3BB0:
    if_var_21              L3BD8, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L3BD8:
    if_var_21              L3C00, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L3C00:
    if_var_21              L3C28, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L3C28:
    if_var_21              L3C50, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L3C50:
    if_var_21              L3C78, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L3C78:
    if_var_21              L3CA0, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L3CA0:
    if_var_21              L3CC8, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L3CC8:
    if_var_21              L3CF0, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L3CF0:
    if_var_21              L3D18, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L3D18:
    if_var_21              L3D40, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L3D40:
    ret_7
L3D44:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3D84:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3DC4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3E04:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3E44:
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
L3F1C:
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
L3FF4:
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
L40CC:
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
L41A4:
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
L427C:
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
L4354:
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
L442C:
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
L4504:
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
L45DC:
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
L46B4:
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
L478C:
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
L4864:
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
L49F8:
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
L4B8C:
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
    spawn_slot_22          0, L4C88
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L4C88:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4CC4:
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
    spawn_slot_22          0, L4DC0
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L4DC0:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4DFC:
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
    spawn_slot_22          0, L5064
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5064:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L50A0:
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
    spawn_slot_22          0, L5308
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5308:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L5344:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L5380:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L53BC:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L540C:
    exit_0
.data
.points  ; id, x, y
    .point 104, 81, 368
    .point 103, 176, 224
    .point 102, 305, 176
    .point 101, 336, 160
    .point 100, 481, 232
    .point 0, 624, 136
    .point 1, 240, 440
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  752, 88,  721, 104,  688, 88,  720, 72
    .area 1,  304, 440,  336, 456,  272, 488,  240, 472
