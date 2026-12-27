; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5018, 0x5056, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xCB, 0, 0
    music_play_41          0x12    ;= "bm110: Colosseum Lobby"
    menu_script_69         L1F70
    call_6                 L0504
    call_6                 L0080
    player_place_54        4, 0, 0
    call_6                 L2114
    goto_10                L1EA8
L0080:
    if_flag_47             L00D0, 0x451, 1    ;= "story part 4"
    if_flag_47             L00D0, 0x529, 0
    actor_spawn_53         0x64, L0530, 0x12, 0x191, 3, 1, 7, 2, 0, 0, 0
L00D0:
    if_flag_47             L0110, 0x453, 1    ;= "story finished"
    actor_spawn_53         0x64, L0530, 0x12, 0x191, 3, 1, 7, 2, 0, 0, 0
L0110:
    if_flag_47             L0160, 0x451, 1    ;= "story part 4"
    if_flag_47             L0160, 0x529, 0
    actor_spawn_53         0x65, L0960, 0x13, 0x18B, 3, 1, 7, 2, 0, 0, 0
L0160:
    if_flag_47             L01A0, 0x453, 1    ;= "story finished"
    actor_spawn_53         0x65, L0960, 0x13, 0x18B, 3, 1, 7, 2, 0, 0, 0
L01A0:
    if_flag_47             L01F0, 0x451, 1    ;= "story part 4"
    if_flag_47             L01F0, 0x529, 0
    actor_spawn_53         0x66, L0D90, 0x14, 0x190, 3, 1, 7, 2, 0, 0, 0
L01F0:
    if_flag_47             L0230, 0x453, 1    ;= "story finished"
    actor_spawn_53         0x66, L0D90, 0x14, 0x190, 3, 1, 7, 2, 0, 0, 0
L0230:
    if_flag_47             L0280, 0x451, 1    ;= "story part 4"
    if_flag_47             L0280, 0x529, 0
    actor_spawn_53         0x67, L5014, 0x15, 0x1EA, 3, 1, 7, 2, 0, 0, 0
L0280:
    if_flag_47             L02C0, 0x453, 1    ;= "story finished"
    actor_spawn_53         0x67, L5014, 0x15, 0x1EA, 3, 1, 7, 2, 0, 0, 0
L02C0:
    if_flag_47             L0310, 0x451, 1    ;= "story part 4"
    if_flag_47             L0310, 0x529, 0
    actor_spawn_53         0x68, L11C0, 0x16, 0x216, 5, 1, 7, 2, 0, 0, 0
L0310:
    if_flag_47             L0350, 0x453, 1    ;= "story finished"
    actor_spawn_53         0x68, L11C0, 0x16, 0x216, 5, 1, 7, 2, 0, 0, 0
L0350:
    if_flag_47             L03A0, 0x451, 1    ;= "story part 4"
    if_flag_47             L03A0, 0x529, 0
    actor_spawn_53         0x69, L15F0, 0x17, 0x18C, 5, 1, 7, 2, 0, 0, 0
L03A0:
    if_flag_47             L03E0, 0x453, 1    ;= "story finished"
    actor_spawn_53         0x69, L15F0, 0x17, 0x18C, 5, 1, 7, 2, 0, 0, 0
L03E0:
    if_flag_47             L0430, 0x451, 1    ;= "story part 4"
    if_flag_47             L0430, 0x529, 0
    actor_spawn_53         0x6A, L1A20, 0x18, 0x194, 5, 1, 7, 2, 0, 0, 0
L0430:
    if_flag_47             L0470, 0x453, 1    ;= "story finished"
    actor_spawn_53         0x6A, L1A20, 0x18, 0x194, 5, 1, 7, 2, 0, 0, 0
L0470:
    if_flag_47             L04C0, 0x451, 1    ;= "story part 4"
    if_flag_47             L04C0, 0x529, 0
    actor_spawn_53         0x6B, L5014, 0x19, 0x1F3, 5, 1, 7, 2, 0, 0, 0
L04C0:
    if_flag_47             L0500, 0x453, 1    ;= "story finished"
    actor_spawn_53         0x6B, L5014, 0x19, 0x1F3, 5, 1, 7, 2, 0, 0, 0
L0500:
    ret_7
L0504:
    area_trigger_52        0, L1E50, 1, 0
    area_trigger_52        1, L1E7C, 1, 0
    ret_7
L0530:
    if_flag_47             L055C, 0x451, 1    ;= "story part 4"
    if_flag_47             L055C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L06B8
    run_handler_56
L055C:
    if_flag_47             L0598, 0x451, 1    ;= "story part 4"
    if_flag_47             L0598, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0598, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L0718
    run_handler_56
L0598:
    if_flag_47             L05D4, 0x451, 1    ;= "story part 4"
    if_flag_47             L05D4, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L05D4, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L0778
    run_handler_56
L05D4:
    if_flag_47             L0610, 0x451, 1    ;= "story part 4"
    if_flag_47             L0610, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0610, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L07D8
    run_handler_56
L0610:
    if_flag_47             L064C, 0x453, 1    ;= "story finished"
    if_flag_47             L064C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L064C, 0xB5D, 0
    set_handler_55         L0838
    run_handler_56
L064C:
    if_flag_47             L0688, 0x453, 1    ;= "story finished"
    if_flag_47             L0688, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0688, 0xB5D, 1
    set_handler_55         L08A0
    run_handler_56
L0688:
    if_flag_47             L06B4, 0x453, 1    ;= "story finished"
    if_flag_47             L06B4, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L0900
    run_handler_56
L06B4:
    exit_0
L06B8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xE41    ;= "What's with that puzzled look? Are you saying you don't understand why I'm here? ...Fine, I'll tell you. It'd not like you'll remember anything about me, anyway."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0718:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xE42    ;= "It's always difficult to accept defeat, isn't it! But this isn't the end! I'm going to reinvent myself! Just call me the 62 year old rookie, Crea!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0778:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xE43    ;= "So you're a Silver Tamer now? That's pretty rough on me. Why? Because it's ridiculous that I lost to such a Novice Tamer! Come now! Aim for something higher! Try for Gold or Platinum!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L07D8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xE44    ;= "So you're a Gold Tamer, now? That's more like it! Rather than losing to some pathetic unknown Tamer... I'd rather lose to some incredible Tamer of great skill. That's what I believe anyway. Can you understand that? It's fine if you can't."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0838:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xFC4    ;= "I've just been meandering about not knowing what's going on. My head's pounding, my memories are gone... All I know is that you saved us."
    textbox_close_92
    flag_set_45            0xB5D
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L08A0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xFC5    ;= "Saying this as a rookie Tamer to a veteran Tamer, I must thank you for saving us, ^P. ...What's with that spaced out look? You may be a veteran, but you've still got further you can go! You can aim to become a Legend Tamer now! I'm looking forward to it♪"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0900:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x191, 0xFC6    ;= "You did it, ^P, You're finally a Legend Tamer. With that, you've now become a goal for everyone else. Be a good Tamer, just like me."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0960:
    if_flag_47             L098C, 0x451, 1    ;= "story part 4"
    if_flag_47             L098C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L0AE8
    run_handler_56
L098C:
    if_flag_47             L09C8, 0x451, 1    ;= "story part 4"
    if_flag_47             L09C8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L09C8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L0B48
    run_handler_56
L09C8:
    if_flag_47             L0A04, 0x451, 1    ;= "story part 4"
    if_flag_47             L0A04, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0A04, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L0BA8
    run_handler_56
L0A04:
    if_flag_47             L0A40, 0x451, 1    ;= "story part 4"
    if_flag_47             L0A40, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0A40, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L0C08
    run_handler_56
L0A40:
    if_flag_47             L0A7C, 0x453, 1    ;= "story finished"
    if_flag_47             L0A7C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0A7C, 0xB5E, 0
    set_handler_55         L0C68
    run_handler_56
L0A7C:
    if_flag_47             L0AB8, 0x453, 1    ;= "story finished"
    if_flag_47             L0AB8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0AB8, 0xB5E, 1
    set_handler_55         L0CD0
    run_handler_56
L0AB8:
    if_flag_47             L0AE4, 0x453, 1    ;= "story finished"
    if_flag_47             L0AE4, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L0D30
    run_handler_56
L0AE4:
    exit_0
L0AE8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xE45    ;= "Hm...? Are you ^P...? I heard rumors that you were an incredible Tamer. But even an incredible Tamer can't win every battle. I suggest you keep that in mind."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0B48:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xE46    ;= "I knew you could do it ^P. But I think Bronze Rank is just the starting line for you."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0BA8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xE47    ;= "So you're a Silver Tamer now? Congratulations, ^P. Now we're rivals! The real battle starts now!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C08:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xE48    ;= "You really are an amazing Tamer, just like I thought. I used to belive winning and losing had nothing to do with talent... But I was wrong. To be able to seize victory at every step, That's the very essence needed to become an amazing Tamer."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C68:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xFC7    ;= "Oh, ^P... Thank you for saving us. But it seems I'm the only one who remembers that... After all, I was the last one that was erased. If you hadn't come to save us, I'd be an Eraser right now... It's all thanks to you that I'm standing here right now. To think I once considered you a rival... Seems I was too conceited."
    textbox_close_92
    flag_set_45            0xB5E
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0CD0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xFC8    ;= "It's a little strange, I still have pieces of my memory... The time when I was being controlled by the Selectors, When I was swallowed up by some sort of machine... ...I suddenly felt overwhelmingly at peace... The fact I still remember that... It's really scary..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D30:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x18B, 0xFC9    ;= "Congratulations on ranking up to Legend Tamer Rank♪ It was a natural progression for someone like you. Everyone here knew you could do it!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D90:
    if_flag_47             L0DBC, 0x451, 1    ;= "story part 4"
    if_flag_47             L0DBC, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L0F18
    run_handler_56
L0DBC:
    if_flag_47             L0DF8, 0x451, 1    ;= "story part 4"
    if_flag_47             L0DF8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0DF8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L0F78
    run_handler_56
L0DF8:
    if_flag_47             L0E34, 0x451, 1    ;= "story part 4"
    if_flag_47             L0E34, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0E34, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L0FD8
    run_handler_56
L0E34:
    if_flag_47             L0E70, 0x451, 1    ;= "story part 4"
    if_flag_47             L0E70, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0E70, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1038
    run_handler_56
L0E70:
    if_flag_47             L0EAC, 0x453, 1    ;= "story finished"
    if_flag_47             L0EAC, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0EAC, 0xB5F, 0
    set_handler_55         L1098
    run_handler_56
L0EAC:
    if_flag_47             L0EE8, 0x453, 1    ;= "story finished"
    if_flag_47             L0EE8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0EE8, 0xB5F, 1
    set_handler_55         L1100
    run_handler_56
L0EE8:
    if_flag_47             L0F14, 0x453, 1    ;= "story finished"
    if_flag_47             L0F14, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1160
    run_handler_56
L0F14:
    exit_0
L0F18:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xE49    ;= "Ahhh... ugh... I'm just not at the top of my game. I just need to bring out that voice from deep inside, If not, I'll never win!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0F78:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xE4A    ;= "......... ......... Good luck! Good luck to me!♪"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0FD8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xE4B    ;= "Uwaaaah! I'm exhausted! I just can't regain my energy, even after all this time. ...I say that like I've accepted it, but... But I just can't stand what I've become!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1038:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xE4C    ;= "This is just between us, but once things calm down... And this championship is over... I want to return to the Real World and stay on my father's farm. And marry my childhood friend, who's waiting there for me."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1098:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xFCA    ;= "I made a light-hearted comment about how When the Championships were over, I was considering Getting married and taking over the DigiFarm... ...I almost became a real deal dead fragment! That was a close one!"
    textbox_close_92
    flag_set_45            0xB5F
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1100:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xFCB    ;= "When I was kidnapped by the Selectors, I had a weird dream... I suddenly grew a bunch of legs, and my tongue shot way out! It was pretty gross. It really freaked me out. ...It sure was a weird dream, huh?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1160:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x190, 0xFCC    ;= "You became a Legend Tamer...? Unbelieveable... ...But I guess not really. It is YOU after all, ^P. ......... ......... I'm at a bit of a loss for words right now."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L11C0:
    if_flag_47             L11EC, 0x451, 1    ;= "story part 4"
    if_flag_47             L11EC, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1348
    run_handler_56
L11EC:
    if_flag_47             L1228, 0x451, 1    ;= "story part 4"
    if_flag_47             L1228, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1228, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L13A8
    run_handler_56
L1228:
    if_flag_47             L1264, 0x451, 1    ;= "story part 4"
    if_flag_47             L1264, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1264, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1408
    run_handler_56
L1264:
    if_flag_47             L12A0, 0x451, 1    ;= "story part 4"
    if_flag_47             L12A0, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L12A0, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1468
    run_handler_56
L12A0:
    if_flag_47             L12DC, 0x453, 1    ;= "story finished"
    if_flag_47             L12DC, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L12DC, 0xB61, 0
    set_handler_55         L14C8
    run_handler_56
L12DC:
    if_flag_47             L1318, 0x453, 1    ;= "story finished"
    if_flag_47             L1318, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1318, 0xB61, 1
    set_handler_55         L1530
    run_handler_56
L1318:
    if_flag_47             L1344, 0x453, 1    ;= "story finished"
    if_flag_47             L1344, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1590
    run_handler_56
L1344:
    exit_0
L1348:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xE4D    ;= "I still haven't trained enough! Uwhoooooooooooa! Sorry, I lost control just then. Please don't ask why."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L13A8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xE4E    ;= "I still haven't trained enough! Uwhoooooooooooa! Sorry, I lost control just then. Please don't ask why."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1408:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xE4F    ;= "I still haven't trained enough! Uwhoooooooooooa! Sorry, I lost control just then. Please don't ask why."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1468:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xE50    ;= "I still haven't trained enough! Uwhoooooooooooa! Sorry, I lost control just then. Please don't ask why."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L14C8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xFCD    ;= "I don't think I trained hard enough. No matter how much I cry about it, nothing will change. So I need to get over it. No matter how many times it takes, I'll keep getting back up... Until the day I can finally be your equal in battle."
    textbox_close_92
    flag_set_45            0xB61
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1530:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xFCE    ;= "Oh, I forgot to say this before... Thank you, ^P. If you weren't here... Those at the Colosseum would have never been rescued... ......... You really are a great Tamer. You're aiming for Legend rank, right? Good luck, World Champ!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1590:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x216, 0xFCF    ;= "Congratulations, ^P. There isn't a Tamer in the world who can stand against you now. Which also means if we keep chasing your shadow, We'll reach the top someday, too! It's always motivating to have a goal♪ So please battle with us again when you have the time!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L15F0:
    if_flag_47             L161C, 0x451, 1    ;= "story part 4"
    if_flag_47             L161C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1778
    run_handler_56
L161C:
    if_flag_47             L1658, 0x451, 1    ;= "story part 4"
    if_flag_47             L1658, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1658, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L17D8
    run_handler_56
L1658:
    if_flag_47             L1694, 0x451, 1    ;= "story part 4"
    if_flag_47             L1694, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1694, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1838
    run_handler_56
L1694:
    if_flag_47             L16D0, 0x451, 1    ;= "story part 4"
    if_flag_47             L16D0, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L16D0, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1898
    run_handler_56
L16D0:
    if_flag_47             L170C, 0x453, 1    ;= "story finished"
    if_flag_47             L170C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L170C, 0xB62, 0
    set_handler_55         L18F8
    run_handler_56
L170C:
    if_flag_47             L1748, 0x453, 1    ;= "story finished"
    if_flag_47             L1748, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1748, 0xB62, 1
    set_handler_55         L1960
    run_handler_56
L1748:
    if_flag_47             L1774, 0x453, 1    ;= "story finished"
    if_flag_47             L1774, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L19C0
    run_handler_56
L1774:
    exit_0
L1778:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xE51    ;= "...Hey, ^P. Thanks for coming. And... sorry. Please don't ask me why I'm apologizing..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L17D8:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xE52    ;= "That was a really great battle, ^P. And... sorry. Please don't ask me why I'm apologizing..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1838:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xE53    ;= "That was a really great battle, ^P. And... sorry. Please don't ask me why I'm apologizing..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1898:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xE54    ;= "That was a really great battle, ^P. And... sorry. Please don't ask me why I'm apologizing..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L18F8:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xFD0    ;= "Great job out there, ^P. I thought it was all over when I got kidnapped by the Selectors... I was just a pathetic, useless Tamer who lost their memory... Once we regained conciousness, we all returned here... And heard about what happened from the Colosseum staff. That you had defeated the Selectors, ^P. ...Thank you, ^P. From the bottom of my heart."
    textbox_close_92
    flag_set_45            0xB62
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1960:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xFD1    ;= "........ By the way, ^P, It seems the odds of winning right now are 2 to 1... ...Hm? What am I talking about...? I'm talking about your odds of ranking up to Legend Rank. ...What? You haven't even registered yet?? Everyone's betting on you, so do your best out there♪"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L19C0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18C, 0xFD2    ;= "Oh, you did it, ^P! Legend Tamer rank! Now there's no doubt you're the greatest Tamer in the world. ......... ......... ...Oh, no it's nothing... Don't worry about it. I just felt a little discouraged, looking at myself in comparison..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A20:
    if_flag_47             L1A4C, 0x451, 1    ;= "story part 4"
    if_flag_47             L1A4C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1BA8
    run_handler_56
L1A4C:
    if_flag_47             L1A88, 0x451, 1    ;= "story part 4"
    if_flag_47             L1A88, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1A88, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1C08
    run_handler_56
L1A88:
    if_flag_47             L1AC4, 0x451, 1    ;= "story part 4"
    if_flag_47             L1AC4, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1AC4, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1C68
    run_handler_56
L1AC4:
    if_flag_47             L1B00, 0x451, 1    ;= "story part 4"
    if_flag_47             L1B00, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1B00, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1CC8
    run_handler_56
L1B00:
    if_flag_47             L1B3C, 0x453, 1    ;= "story finished"
    if_flag_47             L1B3C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1B3C, 0xB63, 0
    set_handler_55         L1D28
    run_handler_56
L1B3C:
    if_flag_47             L1B78, 0x453, 1    ;= "story finished"
    if_flag_47             L1B78, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1B78, 0xB63, 1
    set_handler_55         L1D90
    run_handler_56
L1B78:
    if_flag_47             L1BA4, 0x453, 1    ;= "story finished"
    if_flag_47             L1BA4, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1DF0
    run_handler_56
L1BA4:
    exit_0
L1BA8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xE55    ;= "Don't tell me you're planning to enter the Championship, too? Sorry, but the champion's already been decided... ...It'll be yours truly! ......... What's with that weird face? Jeez, just remember what I said!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1C08:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xE56    ;= "Oh, you became a Bronze Tamer? Why are you so happy with such a low rank? Such a low rank really doesn't have any meaning in the first place. ...Hm? My rank...? ......... B... B... Bro... Broooooooooon...! Aw, jeez! It doesn't matter!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1C68:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xE57    ;= "Oh, you became a Silver Tamer? Heh heh, if you intend to brag, then you're too late! I just won a match myself, just before, and... Became a Silver Taaamerrr! ......... Why are you looking at me like I'm crazy? How rude!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1CC8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xE58    ;= "...Enough. I'll stop being a Tamer. Beelzemon was the only one who stood out and it was stupid. Now I will... Yes... I'll become Beelzemon! I'll wear a jacket, wield guns, and ride a bike! ......... Why are you looking at me with such a shocked look? Jeez, just leave me alone!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D28:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xFD3    ;= "Oh, it's the savior of the Digital World... You defeated the Selectors all by yourself, and saved everyone, huh? ...Meanwhile, what am I doing? I can't do a single thing. I just got kidnapped and rescued. And to top things off, I lost the battle... 'You fought well' ...? What? Is that a message? From who?? 'Who knows'... Jeez..."
    textbox_close_92
    flag_set_45            0xB63
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D90:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xFD4    ;= "...Sniff... sniff... I-I'm not crying, okay? O-of course I'm not crying! ...Sniff... It's been so long since someone acknowledged me... My nose is just hurting a little, okay?"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1DF0:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x194, 0xFD5    ;= "......... Ah, sorry, I zoned out there. Though it's pretty obvious to see I was in thought, if you looked. The battle to become a Legend Tamer is incredibly tough, How did you manage to rank up so easily...? Hmph... How boring... But whatever... Congrats. It pains me to say this, but you really are the best Tamer♪"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1E50:
    set_handler_55         L1E5C
    exit_0
L1E5C:
    call_6                 L20F8
    map_unload_51          0
    warp_70                0xC6, 1, 0    ;= "Colosseum Lobby, map 2427"
L1E7C:
    set_handler_55         L1E88
    exit_0
L1E88:
    call_6                 L20F8
    map_unload_51          0
    warp_70                0xC6, 0, 0    ;= "Colosseum Lobby, map 2427"
L1EA8:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L1EC0:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L1F60, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L1F40, 0, 0
    digireport_175         1
    jump_5                 L1F48
L1F40:
    digireport_175         0
L1F48:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L1F60:
    wait_frames_11         0
    jump_1                 L1EC0
L1F70:
    set_handler_55         L1F7C
    exit_0
L1F7C:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L1FC0, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L1FD0
L1FC0:
    control_on_57
    set_handler_55         0
    ret_7
L1FD0:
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
    spawn_slot_22          0, L4FC4
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L20F8
    if_flag_47             L20D0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L20D0:
    if_flag_47             L20F8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L20F8:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2114:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2148:
    set_handler_55         L2154
    exit_0
L2154:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L26E4, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L261C, 0x577, 1
    if_flag_47             L261C, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L261C:
    if_flag_47             L26BC, 0x453, 0    ;= "story finished"
    if_flag_47             L2654, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L2654:
    if_flag_47             L267C, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L267C:
    if_flag_47             L26A4, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L26A4:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L26BC:
    if_flag_47             L26E4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L26E4:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L2708:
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
    if_var_21              L27F4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L27F4:
    if_var_21              L2830, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2830:
    if_var_21              L2928, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L394C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L3454
L2928:
    set_handler_55         0
    ret_7
L2934:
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
    if_var_21              L2A20, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2A20:
    if_var_21              L2BF0, 0x5000, -1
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
    spawn_slot_22          0, L398C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2BC0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2B98, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2B98:
    if_flag_47             L2BC0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2BC0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3454
L2BF0:
    set_handler_55         0
    ret_7
L2BFC:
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
    if_var_21              L2CE8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2CE8:
    if_var_21              L2EB8, 0x5000, -1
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
    spawn_slot_22          0, L39CC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2E88, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2E60, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2E60:
    if_flag_47             L2E88, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2E88:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3454
L2EB8:
    set_handler_55         0
    ret_7
L2EC4:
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
    if_var_21              L2FB0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2FB0:
    if_var_21              L3180, 0x5000, -1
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
    spawn_slot_22          0, L3A0C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3150, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3128, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3128:
    if_flag_47             L3150, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3150:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3454
L3180:
    set_handler_55         0
    ret_7
L318C:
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
    if_var_21              L3278, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3278:
    if_var_21              L3448, 0x5000, -1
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
    spawn_slot_22          0, L3A0C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3418, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L33F0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L33F0:
    if_flag_47             L3418, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3418:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3454
L3448:
    set_handler_55         0
    ret_7
L3454:
    var_set_19             1, 0
    music_save_97
    if_var_21              L348C, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L348C:
    if_var_21              L34B4, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L34B4:
    field_screen_153       0, 0
    if_var_21              L3500, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L3500:
    if_var_21              L3560, 1, 0
    if_flag_47             L3538, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3538:
    if_flag_47             L3560, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3560:
    if_var_21              L3588, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L3588:
    if_var_21              L35B0, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L35B0:
    if_var_21              L35D8, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L35D8:
    if_var_21              L3600, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L3600:
    if_var_21              L3628, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L3628:
    if_var_21              L3650, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L3650:
    if_var_21              L3678, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L3678:
    if_var_21              L36A0, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L36A0:
    if_var_21              L36C8, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L36C8:
    if_var_21              L36F0, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L36F0:
    if_var_21              L3718, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L3718:
    if_var_21              L3740, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L3740:
    if_var_21              L3768, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L3768:
    if_var_21              L3790, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L3790:
    if_var_21              L37B8, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L37B8:
    if_var_21              L37E0, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L37E0:
    if_var_21              L3808, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L3808:
    if_var_21              L3830, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L3830:
    if_var_21              L3858, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L3858:
    if_var_21              L3880, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L3880:
    if_var_21              L38A8, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L38A8:
    if_var_21              L38D0, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L38D0:
    if_var_21              L38F8, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L38F8:
    if_var_21              L3920, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L3920:
    if_var_21              L3948, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L3948:
    ret_7
L394C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L398C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L39CC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3A0C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3A4C:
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
L3B24:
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
L3BFC:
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
L3CD4:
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
L3DAC:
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
L3E84:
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
L3F5C:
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
L4034:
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
L410C:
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
L41E4:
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
L42BC:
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
L4394:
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
L446C:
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
L4600:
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
L4794:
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
    spawn_slot_22          0, L4890
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L4890:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L48CC:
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
    spawn_slot_22          0, L49C8
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L49C8:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4A04:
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
    spawn_slot_22          0, L4C6C
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L4C6C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L4CA8:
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
    spawn_slot_22          0, L4F10
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L4F10:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L4F4C:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L4F88:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L4FC4:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5014:
    exit_0
.data
.points  ; id, x, y
    .point 107, 600, 96
    .point 106, 616, 152
    .point 105, 536, 112
    .point 103, 232, 72
    .point 102, 296, 88
    .point 101, 216, 128
    .point 100, 168, 152
    .point 104, 488, 88
    .point 0, 360, 360
    .point 1, 72, 216
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  296, 376,  328, 360,  360, 376,  328, 392
    .area 1,  8, 232,  40, 216,  72, 232,  40, 248
