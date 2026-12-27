; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5098, 0x50C4, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xBF, 0, 0
    music_play_41          0xE    ;= "bm106: South City and North City"
    menu_script_69         L1FF0
    stage_trigger_99       -1, L21C8
    call_6                 L0180
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L2194
    goto_10                L1F28
L008C:
    actor_spawn_53         0x64, L01AC, 0x12, 0x20A, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L0780, 0x13, 0x22D, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L0D54, 0x14, 0x22E, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L1328, 0x15, 0x20B, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L18FC, 0x16, 0x22F, 7, 1, 7, 2, 0, 0, 0
    ret_7
L0180:
    area_trigger_52        0, L1ED0, 1, 0
    area_trigger_52        1, L1EFC, 1, 0
    ret_7
L01AC:
    if_flag_47             L01D8, 0x451, 1    ;= "story part 4"
    if_flag_47             L01D8, 0x522, 0
    set_handler_55         L03B8
    run_handler_56
L01D8:
    if_flag_47             L0214, 0x451, 1    ;= "story part 4"
    if_flag_47             L0214, 0x522, 1
    if_flag_47             L0214, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L0418
    run_handler_56
L0214:
    if_flag_47             L0250, 0x451, 1    ;= "story part 4"
    if_flag_47             L0250, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0250, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L0478
    run_handler_56
L0250:
    if_flag_47             L028C, 0x451, 1    ;= "story part 4"
    if_flag_47             L028C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L028C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L04D8
    run_handler_56
L028C:
    if_flag_47             L02C8, 0x451, 1    ;= "story part 4"
    if_flag_47             L02C8, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L02C8, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L0538
    run_handler_56
L02C8:
    if_flag_47             L02F4, 0x451, 1    ;= "story part 4"
    if_flag_47             L02F4, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L0598
    run_handler_56
L02F4:
    if_flag_47             L0310, 0x452, 1    ;= "story part 5"
    set_handler_55         L05F8
    run_handler_56
L0310:
    if_flag_47             L034C, 0x453, 1    ;= "story finished"
    if_flag_47             L034C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L034C, 0xB4E, 0
    set_handler_55         L0658
    run_handler_56
L034C:
    if_flag_47             L0388, 0x453, 1    ;= "story finished"
    if_flag_47             L0388, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0388, 0xB4E, 1
    set_handler_55         L06C0
    run_handler_56
L0388:
    if_flag_47             L03B4, 0x453, 1    ;= "story finished"
    if_flag_47             L03B4, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L0720
    run_handler_56
L03B4:
    exit_0
L03B8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xDE4    ;= "I'll tell you about North City's curse. No one can leave here without losing something important. If someone manages to... I couldn't forgive them!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0418:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xDE5    ;= "Are you the Tamer who defeated the Local Champion? Here's a prediction for you. You'll lose something bigger than anyone else. If you don't, I won't forgive you!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0478:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xDE6    ;= "Are you the one who became a Bronze Tamer? Here's a prediction for you. Your luck ends here! If it doesn't, I won't forgive you!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L04D8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xDE7    ;= "Are you the one who became a Silver Tamer? Here's a prediction for you. Your luck ends here! If it doesn't, I won't forgive you!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0538:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xDE8    ;= "Are you the one who became a Gold Tamer? Here's a prediction for you. Your luck ends here! If it doesn't, I won't forgive you!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0598:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xDE9    ;= "Are you the one who won the Championship...? Hmph, if you can win that with luck, you should be fine. You're strong, right?! Don't lose to those Selectors! Go and give them a hard punch right to the face!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L05F8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xEBD    ;= "Whether by dumb luck, or momentum, If you're gonna win, you're gonna win! That's what I predict. You'll destroy them, and return back safely! If you don't, I'll never forgive you!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0658:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xF97    ;= "If it isn't the Super Tamer who defeated the Selectors all alone. Just as I predicted. It was more than just luck. You won using your own strength!"
    textbox_close_92
    flag_set_45            0xB4E
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L06C0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xF98    ;= "Who're you gonna beat next? There's no one left, right? ...Huh? There's a Legend Tamer rank battle at the Colosseum...? I guess in that case your enemies will be legendary."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0720:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x20A, 0xF99    ;= "What the? You're already a Legend Tamer? I guess that was expected, considering it's you. ...Good job, ^P."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0780:
    if_flag_47             L07AC, 0x451, 1    ;= "story part 4"
    if_flag_47             L07AC, 0x522, 0
    set_handler_55         L098C
    run_handler_56
L07AC:
    if_flag_47             L07E8, 0x451, 1    ;= "story part 4"
    if_flag_47             L07E8, 0x522, 1
    if_flag_47             L07E8, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L09EC
    run_handler_56
L07E8:
    if_flag_47             L0824, 0x451, 1    ;= "story part 4"
    if_flag_47             L0824, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0824, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L0A4C
    run_handler_56
L0824:
    if_flag_47             L0860, 0x451, 1    ;= "story part 4"
    if_flag_47             L0860, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0860, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L0AAC
    run_handler_56
L0860:
    if_flag_47             L089C, 0x451, 1    ;= "story part 4"
    if_flag_47             L089C, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L089C, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L0B0C
    run_handler_56
L089C:
    if_flag_47             L08C8, 0x451, 1    ;= "story part 4"
    if_flag_47             L08C8, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L0B6C
    run_handler_56
L08C8:
    if_flag_47             L08E4, 0x452, 1    ;= "story part 5"
    set_handler_55         L0BCC
    run_handler_56
L08E4:
    if_flag_47             L0920, 0x453, 1    ;= "story finished"
    if_flag_47             L0920, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0920, 0xB4F, 0
    set_handler_55         L0C2C
    run_handler_56
L0920:
    if_flag_47             L095C, 0x453, 1    ;= "story finished"
    if_flag_47             L095C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L095C, 0xB4F, 1
    set_handler_55         L0C94
    run_handler_56
L095C:
    if_flag_47             L0988, 0x453, 1    ;= "story finished"
    if_flag_47             L0988, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L0CF4
    run_handler_56
L0988:
    exit_0
L098C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xDEA    ;= "Hm? A newbie, eh? So long as I'm here, I won't allow you to continue forward! ......... Just joking! When I first arrived in this city, I was told the same thing by an older Tamer. I didn't understand it at the time, but I do now. That neither of us could ever hope to have continued forward."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L09EC:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xDEB    ;= "Oh, so you defeated the Local Champion? That means you must have defeated Idearu, too? Ahhh... Not letting anyone pass is what that guy prides himself on."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0A4C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xDEC    ;= "It must have been rough reaching Bronze Rank, huh? At first, I was fine no matter what challenges I faced, but... Recently I've been more and more troubled... This must be how it feels to fail as a Tamer, huh...?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0AAC:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xDED    ;= "The fact you've reached Silver Rank means you've won twice, right...? What's more, you won against the tough Tamers at the Colosseum... I was thinking about trying to attack from behind, but... I'll stop that for today."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0B0C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xDEE    ;= "You're a Gold Tamer now...? So you won four times?? What? Your opponent in the Gold Tamer match was Arville?! ......... Ah, my heart skipped a beat there. A long time ago, she was weaker than me... I even used to call her a greenhorn..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0B6C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xDEF    ;= "I heard the DigiColosseum was attacked by the Selectors. They kidnapped everyone who participated in the Championship... I'd like to say 'serves them right!' and feel at ease, but... One of those Tamers over there is a friend of mine... I don't know anything about what happened over there, but... That person is a precious friend of mine! I'll do anything! So please go and rescue them!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0BCC:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xEBE    ;= "Hey, if you find a Tamer named Arvil among the kidnapped... Please let me know, okay? You really are something..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C2C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xF9A    ;= "Thank you for defeating the Selectors, ^P. Did those kidnapped from the colosseum return, too? Really? I'm glad..."
    textbox_close_92
    flag_set_45            0xB4F
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C94:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xF9B    ;= "You saved someone precious to me... Someone that means more than the world to me. An old friend of mine who was kidnapped by the Selectors... Back when I was a diligent young Tamer."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0CF4:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x22D, 0xF9C    ;= "Legend Tamer...? That means you can't possibly go any higher, right? That's great news! Just you wait, ^P! I'll do my best to catch up to you, and maybe one day...! ...Just joking! But I'd like to go back to trying my best again. Thank you for motivating me, ^P♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D54:
    if_flag_47             L0D80, 0x451, 1    ;= "story part 4"
    if_flag_47             L0D80, 0x522, 0
    set_handler_55         L0F60
    run_handler_56
L0D80:
    if_flag_47             L0DBC, 0x451, 1    ;= "story part 4"
    if_flag_47             L0DBC, 0x522, 1
    if_flag_47             L0DBC, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L0FC0
    run_handler_56
L0DBC:
    if_flag_47             L0DF8, 0x451, 1    ;= "story part 4"
    if_flag_47             L0DF8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0DF8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1020
    run_handler_56
L0DF8:
    if_flag_47             L0E34, 0x451, 1    ;= "story part 4"
    if_flag_47             L0E34, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0E34, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1080
    run_handler_56
L0E34:
    if_flag_47             L0E70, 0x451, 1    ;= "story part 4"
    if_flag_47             L0E70, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0E70, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L10E0
    run_handler_56
L0E70:
    if_flag_47             L0E9C, 0x451, 1    ;= "story part 4"
    if_flag_47             L0E9C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L1140
    run_handler_56
L0E9C:
    if_flag_47             L0EB8, 0x452, 1    ;= "story part 5"
    set_handler_55         L11A0
    run_handler_56
L0EB8:
    if_flag_47             L0EF4, 0x453, 1    ;= "story finished"
    if_flag_47             L0EF4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0EF4, 0xB50, 0
    set_handler_55         L1200
    run_handler_56
L0EF4:
    if_flag_47             L0F30, 0x453, 1    ;= "story finished"
    if_flag_47             L0F30, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0F30, 0xB50, 1
    set_handler_55         L1268
    run_handler_56
L0F30:
    if_flag_47             L0F5C, 0x453, 1    ;= "story finished"
    if_flag_47             L0F5C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L12C8
    run_handler_56
L0F5C:
    exit_0
L0F60:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xDF0    ;= "Damn... I'm so close... But I just can't close that gap... See that Guard Tamer standing before the Champion? He looks so weak, and yet I can't manage to beat him! Just what is my issue... What? 'That's just life'? Why don't you just shut up!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0FC0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xDF1    ;= "What?! You defeated the Champion?! Damn it! Shut up! Stop talking to me! People talking about their successes hits me hard!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1020:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xDF2    ;= "Shut up! Don't go telling me you ranked up or something! People talking about their successes makes my blood boil! If you say any more, My hearts gonna give out!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1080:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xDF3    ;= "Go away! Don't tell me you became a Silver Tamer! People talking about their successes shatters my pride! Others' successes are my downfall!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L10E0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xDF4    ;= "Stop it! Don't tell me you've become a Gold Tamer! If I hear one more thing about you... ......... ...Don't you get it, yet?? My heart's already shattered, my pride turned to dust... So please don't talk about Tamer Ranks anymore... If you do, I'll start rolling on the ground kicking and screaming!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1140:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xDF5    ;= "......... Is that so? That's good. So there are no more Elite Tamers... I don't have to hear any success stories anymore... ...You're still here, though."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L11A0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xEBF    ;= "I see, you're going to save them... I'm glad. The Elite Tamers have all been kidnapped... I can't be looking out for others if they get into trouble. ...Good luck, ^P."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1200:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xF9D    ;= "......... ......... I did say 'Go beat the Selectors!' before, didn't I? Something about 'Please go and rescue everyone!'... But to think you actually did it, all by yourself... How in the world did you do that?"
    textbox_close_92
    flag_set_45            0xB50
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1268:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xF9E    ;= "Everytime I hear stories about your struggles... I can't help but feel jealous! So just quit it already! If you don't... I'm gonna start rolling on the floor and crying!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L12C8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x22E, 0xF9F    ;= "Shut it! I don't wanna hear about you ranking up again! I don't have the patience to hear about your antics anymore!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1328:
    if_flag_47             L1354, 0x451, 1    ;= "story part 4"
    if_flag_47             L1354, 0x522, 0
    set_handler_55         L1534
    run_handler_56
L1354:
    if_flag_47             L1390, 0x451, 1    ;= "story part 4"
    if_flag_47             L1390, 0x522, 1
    if_flag_47             L1390, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1594
    run_handler_56
L1390:
    if_flag_47             L13CC, 0x451, 1    ;= "story part 4"
    if_flag_47             L13CC, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L13CC, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L15F4
    run_handler_56
L13CC:
    if_flag_47             L1408, 0x451, 1    ;= "story part 4"
    if_flag_47             L1408, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1408, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1654
    run_handler_56
L1408:
    if_flag_47             L1444, 0x451, 1    ;= "story part 4"
    if_flag_47             L1444, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1444, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L16B4
    run_handler_56
L1444:
    if_flag_47             L1470, 0x451, 1    ;= "story part 4"
    if_flag_47             L1470, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L1714
    run_handler_56
L1470:
    if_flag_47             L148C, 0x452, 1    ;= "story part 5"
    set_handler_55         L1774
    run_handler_56
L148C:
    if_flag_47             L14C8, 0x453, 1    ;= "story finished"
    if_flag_47             L14C8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L14C8, 0xB51, 0
    set_handler_55         L17D4
    run_handler_56
L14C8:
    if_flag_47             L1504, 0x453, 1    ;= "story finished"
    if_flag_47             L1504, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1504, 0xB51, 1
    set_handler_55         L183C
    run_handler_56
L1504:
    if_flag_47             L1530, 0x453, 1    ;= "story finished"
    if_flag_47             L1530, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L189C
    run_handler_56
L1530:
    exit_0
L1534:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xDF6    ;= "......... ......... Get lost."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1594:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xDF7    ;= "Don't talk to me anymore unless you want your throat ripped out."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L15F4:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xDF8    ;= "Like I care! Who you won against! What rank you are! I just don't care!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1654:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xDF9    ;= "Like I care! Who you won against! What rank you are! I just don't care!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L16B4:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xDFA    ;= "Like I care! Who you won against! What rank you are! I just don't care!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1714:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xDFB    ;= "The new Tamer Union got crushed by the Selectors, too? ......... Hahahaha... Mwahahahahaha! Serves them right!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1774:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xEC0    ;= "Who cares! Why do you go around challenging others?! Just leave me alone!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L17D4:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xFA0    ;= "Like I care! As if I care that you defeated the Selectors all by your... ...Wait, what?! You... That's incredible..."
    textbox_close_92
    flag_set_45            0xB51
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L183C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xFA1    ;= "While I'd love to be happy about you defeating the Selectors... It leaves us pondering what we should be doing, now..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L189C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x20B, 0xFA2    ;= "Like I care! As if I care who you defeat or what rank you are! I don't care in the least! But I will admit... reaching Legend rank is pretty incredible..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L18FC:
    if_flag_47             L1928, 0x451, 1    ;= "story part 4"
    if_flag_47             L1928, 0x522, 0
    set_handler_55         L1B08
    run_handler_56
L1928:
    if_flag_47             L1964, 0x451, 1    ;= "story part 4"
    if_flag_47             L1964, 0x522, 1
    if_flag_47             L1964, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1B68
    run_handler_56
L1964:
    if_flag_47             L19A0, 0x451, 1    ;= "story part 4"
    if_flag_47             L19A0, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L19A0, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1BC8
    run_handler_56
L19A0:
    if_flag_47             L19DC, 0x451, 1    ;= "story part 4"
    if_flag_47             L19DC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L19DC, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1C28
    run_handler_56
L19DC:
    if_flag_47             L1A18, 0x451, 1    ;= "story part 4"
    if_flag_47             L1A18, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1A18, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1C88
    run_handler_56
L1A18:
    if_flag_47             L1A44, 0x451, 1    ;= "story part 4"
    if_flag_47             L1A44, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L1CE8
    run_handler_56
L1A44:
    if_flag_47             L1A60, 0x452, 1    ;= "story part 5"
    set_handler_55         L1D48
    run_handler_56
L1A60:
    if_flag_47             L1A9C, 0x453, 1    ;= "story finished"
    if_flag_47             L1A9C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1A9C, 0xB52, 0
    set_handler_55         L1DA8
    run_handler_56
L1A9C:
    if_flag_47             L1AD8, 0x453, 1    ;= "story finished"
    if_flag_47             L1AD8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1AD8, 0xB52, 1
    set_handler_55         L1E10
    run_handler_56
L1AD8:
    if_flag_47             L1B04, 0x453, 1    ;= "story finished"
    if_flag_47             L1B04, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1E70
    run_handler_56
L1B04:
    exit_0
L1B08:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xDFC    ;= "This is North City, The city of hell! All people do here is writhe in pain and agony! ...Hm? It's just me? No way..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B68:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xDFD    ;= "I-It's not my fault that I never get rewarded! Surely it's someone elses fault! It's gotta be someone somewhere! Hm? When I mean somewhere, I mean where! When I mean someone, I mean who is it?! Who is it?! Where are you?!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1BC8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xDFE    ;= "B... ron... ze? Sorry, I don't understand... ......... Actually, I don't want to. Seeing other people happy makes me feel like crying..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1C28:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xDFF    ;= "S... il... ver? Sorry, I don't understand... ......... Actually, I don't want to. Seeing other people happy makes me feel like crying..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1C88:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xE00    ;= "G... ol... d? Sorry, I don't understand... ......... Actually, I don't want to. Seeing other people happy makes me feel like crying..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1CE8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xE01    ;= "When someone tells you their happy story... It feels like you're chewing on aluminium foil, doesn't it? That's why when I heard what happened over at the Colosseum... I thought I would feel a little happier... ...Hey, ^P... You're gonna save them, right? Good luck, then. I'll be cheering for you!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D48:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xEC1    ;= "Making others happy is a heavy burden to carry, but... Disappointing them is just as heavy, isn't it? ...Hey, ^P. Good luck out there. Really. I'll be cheering for you."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1DA8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xFA3    ;= "You defeated the Selectors?! I see... you did it... You actually won... Should I sing your praises or make a snide remark? Even I don't know what to say."
    textbox_close_92
    flag_set_45            0xB52
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1E10:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xFA4    ;= "I'm only gonna say this once so listen up... Thank you, ^P... For saving the world... Due to that, it feels like my heart's gonna shatter..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1E70:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x22F, 0xFA5    ;= "Leg...end? Sorry, I don't understand. .......... It's not like I want to understand! Seeing you, who's always a step ahead... It just makes me want to cry..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1ED0:
    set_handler_55         L1EDC
    exit_0
L1EDC:
    call_6                 L2178
    map_unload_51          0
    warp_70                0xBC, 1, 0    ;= "North City, map 2414"
L1EFC:
    set_handler_55         L1F08
    exit_0
L1F08:
    call_6                 L2178
    map_unload_51          0
    warp_70                0xB5, 0, 0    ;= "Proxy Island, map 2407"
L1F28:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L1F40:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L1FE0, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L1FC0, 0, 0
    digireport_175         1
    jump_5                 L1FC8
L1FC0:
    digireport_175         0
L1FC8:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L1FE0:
    wait_frames_11         0
    jump_1                 L1F40
L1FF0:
    set_handler_55         L1FFC
    exit_0
L1FFC:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L2040, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L2050
L2040:
    control_on_57
    set_handler_55         0
    ret_7
L2050:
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
    spawn_slot_22          0, L5044
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L2178
    if_flag_47             L2150, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L2150:
    if_flag_47             L2178, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L2178:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2194:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L21C8:
    set_handler_55         L21D4
    exit_0
L21D4:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L2764, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L269C, 0x577, 1
    if_flag_47             L269C, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L269C:
    if_flag_47             L273C, 0x453, 0    ;= "story finished"
    if_flag_47             L26D4, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L26D4:
    if_flag_47             L26FC, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L26FC:
    if_flag_47             L2724, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L2724:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L273C:
    if_flag_47             L2764, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2764:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L2788:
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
    if_var_21              L2874, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2874:
    if_var_21              L28B0, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L28B0:
    if_var_21              L29A8, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L39CC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L34D4
L29A8:
    set_handler_55         0
    ret_7
L29B4:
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
    if_var_21              L2AA0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2AA0:
    if_var_21              L2C70, 0x5000, -1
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
    spawn_slot_22          0, L3A0C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2C40, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2C18, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2C18:
    if_flag_47             L2C40, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2C40:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L34D4
L2C70:
    set_handler_55         0
    ret_7
L2C7C:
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
    if_var_21              L2D68, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2D68:
    if_var_21              L2F38, 0x5000, -1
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
    spawn_slot_22          0, L3A4C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2F08, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2EE0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2EE0:
    if_flag_47             L2F08, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2F08:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L34D4
L2F38:
    set_handler_55         0
    ret_7
L2F44:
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
    if_var_21              L3030, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3030:
    if_var_21              L3200, 0x5000, -1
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
    spawn_slot_22          0, L3A8C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L31D0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L31A8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L31A8:
    if_flag_47             L31D0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L31D0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L34D4
L3200:
    set_handler_55         0
    ret_7
L320C:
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
    if_var_21              L32F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L32F8:
    if_var_21              L34C8, 0x5000, -1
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
    spawn_slot_22          0, L3A8C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3498, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3470, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3470:
    if_flag_47             L3498, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3498:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L34D4
L34C8:
    set_handler_55         0
    ret_7
L34D4:
    var_set_19             1, 0
    music_save_97
    if_var_21              L350C, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L350C:
    if_var_21              L3534, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L3534:
    field_screen_153       0, 0
    if_var_21              L3580, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L3580:
    if_var_21              L35E0, 1, 0
    if_flag_47             L35B8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L35B8:
    if_flag_47             L35E0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L35E0:
    if_var_21              L3608, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L3608:
    if_var_21              L3630, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L3630:
    if_var_21              L3658, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L3658:
    if_var_21              L3680, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L3680:
    if_var_21              L36A8, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L36A8:
    if_var_21              L36D0, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L36D0:
    if_var_21              L36F8, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L36F8:
    if_var_21              L3720, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L3720:
    if_var_21              L3748, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L3748:
    if_var_21              L3770, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L3770:
    if_var_21              L3798, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L3798:
    if_var_21              L37C0, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L37C0:
    if_var_21              L37E8, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L37E8:
    if_var_21              L3810, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L3810:
    if_var_21              L3838, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L3838:
    if_var_21              L3860, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L3860:
    if_var_21              L3888, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L3888:
    if_var_21              L38B0, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L38B0:
    if_var_21              L38D8, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L38D8:
    if_var_21              L3900, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L3900:
    if_var_21              L3928, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L3928:
    if_var_21              L3950, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L3950:
    if_var_21              L3978, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L3978:
    if_var_21              L39A0, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L39A0:
    if_var_21              L39C8, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L39C8:
    ret_7
L39CC:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3A0C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3A4C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3A8C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3ACC:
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
L3BA4:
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
L3C7C:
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
L3D54:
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
L3E2C:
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
L3F04:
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
L3FDC:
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
L40B4:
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
L418C:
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
L4264:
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
L433C:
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
L4414:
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
L44EC:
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
L4680:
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
L4814:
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
    spawn_slot_22          0, L4910
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L4910:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L494C:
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
    spawn_slot_22          0, L4A48
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L4A48:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4A84:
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
    spawn_slot_22          0, L4CEC
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L4CEC:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L4D28:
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
    spawn_slot_22          0, L4F90
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L4F90:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L4FCC:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L5008:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L5044:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5094:
    exit_0
.data
.points  ; id, x, y
    .point 104, 448, 448
    .point 103, 400, 296
    .point 102, 288, 240
    .point 101, 128, 240
    .point 100, 416, 176
    .point 0, 224, 80
    .point 1, 112, 680
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  224, 48,  160, 80,  128, 64,  192, 32
    .area 1,  16, 696,  48, 680,  112, 712,  80, 728
