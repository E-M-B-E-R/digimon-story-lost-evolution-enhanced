; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x4DE4, 0x4E70, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x1E, 0, 0
    music_play_41          0xA    ;= "bm102: Tamer Town"
    menu_script_69         L1D3C
    call_6                 L0274
    call_6                 L0080
    player_place_54        4, 0, 0
    call_6                 L1EE0
    goto_10                L1C74
L0080:
    if_flag_47             L00E0, 0x450, 1    ;= "story part 3"
    if_flag_47             L00E0, 0x4D9, 1
    if_flag_47             L00E0, 0x4DA, 0
    actor_spawn_53         0x6B, 0, 9, 0x181, 3, 0, 7, 2, 0, 0, 0
L00E0:
    actor_spawn_53         0x1F5, L4DE0, 0x1A, 0x270, 0, 2, 0xC, 2, 0, 0, 0
    actor_spawn_53         0x1F4, L4DE0, 0x19, 0x271, 5, 3, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L0BF4, 0x14, 0x1A8, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L0D20, 0x15, 0x1A7, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L4DE0, 0x16, 0x1C5, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L4DE0, 0x17, 0x1C4, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x64, L0E54, 0x18, 0x1AB, 1, 1, 7, 2, 0, 0, 0
    if_flag_47             L0270, 0x4DA, 1
    actor_spawn_53         0x190, L17F4, 0x1B, 0x250, 1, 1, 7, 2, 0, 0, 0
L0270:
    ret_7
L0274:
    area_trigger_52        0, L1BF0, 1, 0
    area_trigger_52        1, L1C1C, 1, 0
    area_trigger_52        2, L1C48, 1, 0
    area_trigger_52        4, L1034, 3, 0
    area_trigger_52        5, L15F4, 3, 0
    area_trigger_52        7, L02F0, 1, 0
    ret_7
L02F0:
    if_flag_47             L032C, 0x450, 1    ;= "story part 3"
    if_flag_47             L032C, 0x4D9, 1
    if_flag_47             L032C, 0x4DA, 0
    set_handler_55         L0330
    run_handler_56
L032C:
    exit_0
L0330:
    flag_set_45            0x4DA
    flag_set_45            0x9BB
    area_unlock_118        7
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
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
    actor_place_77         0, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_spawn_53         0x6F, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_place_77         8, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    actor_wait_anim_80     9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x32E    ;= "I wonder what everyones doing right now? I bet Asuka's mad..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x2A, -1, 0
    actor_wait_anim_80     9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x32F    ;= "...Well, I'll worry about that later... The current problem is how I'm going to beat this boredom. Should I try fishing...? Nah, that's kinda difficult, I can't be bothered."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x2A, -1, 0
    actor_wait_anim_80     9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x330    ;= "...Oh, I just thought of a good idea! I'll register a Digimon and let it fish for me instead. Now, I just need a Digivice..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x2A, -1, 0
    actor_wait_anim_80     9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    music_play_41          -1    ;= "stop"
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x28, -1, 0
    actor_wait_anim_80     9, 0
    actor_set_pose_114     9, 1, 5, 0
    music_play_41          0x2F    ;= "bm502"
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x331    ;= "Oh, ^P! You came for me?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         9, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     9, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x332    ;= "I got really reaaaaally lost, you know! As soon as I got here, a red Digimon suddenly chased after me! I ran away, but ended up getting lost and finding this place. ...Hey wait, where's Asuka? Isn't she with you? ...Huh!? She was kidnapped?! By who?! WarGrowlmon and Kuwagamon...? Could they be... the red Digimon from before...!?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x333    ;= "......Hey, ^P. I came here because I heard a rumor. There was a small tamer seen arguing with the Selectors. At a place known as Limit Valley, here in South Bridge, I just had to see... if it was Yui... That's what caused me to act, but I just ended up in this sorry state... So I'm relying on you, ^P! Could you take me to that Limit Valley place?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x334    ;= "Oh, that reminds me, ^P. Whenever you want to go back, here's the DigiPort address. Be sure to put it in your Digivice, you got that?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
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
    give_item_121          0x3A7, 1    ;= "Tamer Town Address"
    say_93                 0, 0, 0x335    ;= "Obtained a Key Item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x336    ;= "Alright now! Let's head to Limit Valley, ^P!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x1A, 0x6D, 0    ;= "Tamer Town, map 1202"
    ret_7
L0BF4:
    if_flag_47             L0C10, 0xACB, 0
    set_handler_55         L0C30
    run_handler_56
L0C10:
    if_flag_47             L0C2C, 0xACB, 1
    set_handler_55         L0C98
    run_handler_56
L0C2C:
    exit_0
L0C30:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1A8, 0xC20    ;= "Has your DigiFarm gotten bigger? If you want to raise good Digimon, first you'll need a good DigiFarm!"
    textbox_close_92
    flag_set_45            0xACB
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C98:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1A8, 0xC21    ;= "This is the Farm Shop! Do you see anything you need?"
    textbox_close_92
    field_screen_153       3, 0
    shop_open_120          2
    music_play_41          0xA    ;= "bm102: Tamer Town"
    field_screen_153       0, 0
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D20:
    if_flag_47             L0D3C, 0xACC, 0
    set_handler_55         L0D5C
    run_handler_56
L0D3C:
    if_flag_47             L0D58, 0xACC, 1
    set_handler_55         L0DC4
    run_handler_56
L0D58:
    exit_0
L0D5C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1A7, 0xC22    ;= "Anytime you need anything, I'll be here for you! I am the Item Shop Digimon and an ally of justice! The name's Pandamon!"
    textbox_close_92
    flag_set_45            0xACC
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0DC4:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1A7, 0xC23    ;= "Welcome to the Item Shop! Do you need anything?"
    textbox_close_92
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    field_screen_153       3, 0
    shop_open_120          1
    music_play_41          0xA    ;= "bm102: Tamer Town"
    field_screen_153       0, 0
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0E54:
    if_flag_47             L0E9C, 0x49D, 0
    if_flag_47             L0E80, 0xACE, 0
    set_handler_55         L0EBC
    run_handler_56
L0E80:
    if_flag_47             L0E9C, 0xACE, 1
    set_handler_55         L0F24
    run_handler_56
L0E9C:
    if_flag_47             L0EB8, 0x49D, 1
    set_handler_55         L0FAC
    run_handler_56
L0EB8:
    exit_0
L0EBC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x1AB, 0xC26    ;= "Don't tell me you've already forgotten about repairing? Repairing is how you will fix this world! The world needs you, and you need tools!"
    textbox_close_92
    flag_set_45            0xACE
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0F24:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x1AB, 0xC27    ;= "This is the Repair Tool Shop! Do you see anything you need?"
    textbox_close_92
    field_screen_153       3, 0
    shop_open_120          3
    music_play_41          0xA    ;= "bm102: Tamer Town"
    field_screen_153       0, 0
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0FAC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x1AB, 0xC28    ;= "This is the Repair Tool Shop! Do you see anything you need? How about this new product? A Tera Hammer! It can shatter Crystal Bugs into a million pieces!"
    textbox_close_92
    field_screen_153       3, 0
    shop_open_120          0xB
    music_play_41          0xA    ;= "bm102: Tamer Town"
    field_screen_153       0, 0
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L1034:
    if_facing_115          L1054, 0, 0xC1, 0
    set_handler_55         L1058
    run_handler_56
L1054:
    exit_0
L1058:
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
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    camera_look_at_74      0x16, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0x16, 0
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7BA    ;= "I can tell you about what you can do through wireless communication!"
    textbox_close_92
    var_set_19             0, 2
    var_set_19             1, 2
    var_set_19             2, 2
L119C:
    choice_110             v0, 0, 4, 0x7BB, 0x7BC, 0x7BD, 0x7BB    ;= "I want to know about link battles, Digimon trading, and training." | "I want to know about matching Digimon." | "I have no questions" | "I want to know about link battles, Digimon trading, and training."
    if_var_21              L137C, 0, 0
L11CC:
    choice_110             v1, 1, 4, 0x7BE, 0x7BF, 0x7C0, 0x7BE    ;= "I want to know about link battles and Digimon trading." | "I want to know about training." | "Back" | "I want to know about link battles and Digimon trading."
    if_var_21              L12A4, 1, 0
L11FC:
    choice_110             v2, 2, 4, 0x7C4, 0x7C5, 0x7C6, 0x7C4    ;= "I want to know about link battles." | "I want to know about Digimon trading." | "Back" | "I want to know about link battles."
    if_var_21              L1250, 2, 0
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D0    ;= "Using DS wireless and Wi-Fi communication, You can battle your friends! There are four rules in place during link battles: No.1, you cannot scan the opponent Digimon! No.2, the maximum number of Digimon in a match is 3 vs 3! No.3, you cannot use any consumables during battle! And lastly, No.4, the person who emerges victorious... Will earn more Tamer Points than the one who lost the battle!"
    textbox_close_92
L1250:
    if_var_21              L1284, 2, 1
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D1    ;= "Along with that, using DS Wireless communication, You can also exchange Digimon with another person. But there'll be times when you can't exchange, so be careful! You can't trade a Digimon when it's still just an egg, Nor when it's in your party, or when it's out on a job, And also not when its training. It's also not possible when they become part of a request."
    textbox_close_92
L1284:
    if_var_21              L129C, 2, 2
    jump_2                 L12A4
L129C:
    jump_1                 L11FC
L12A4:
    if_var_21              L135C, 1, 1
L12B4:
    choice_110             v2, 2, 4, 0x7C7, 0x7C8, 0x7C9, 0x7C7    ;= "I want to know about sending out and receiving Digimon from training." | "I want to know if there's anything special about training." | "Back" | "I want to know about sending out and receiving Digimon from training."
    if_var_21              L1308, 2, 0
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D2    ;= "After you trade a Digimon via DS Wireless communication... You can have your Digimon train at your friend's DigiFarm♪ But you can only leave one Digimon at a time! When a Digimon is out training at a friend's DigiFarm... It will display a special mark on the Digimon List showing it's training♪ After it's done training, just select the 'Return from Training' option, And your Digimon will return safe and sound. You can see the results of it's training on a report, too!"
    textbox_close_92
L1308:
    if_var_21              L133C, 2, 1
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D3    ;= "During training, there are some special controls you can use. If you're unable to contact your partner, Or if your training data is somehow lost... You can call your Digimon back to your own farm By going to the Digimon List and selecting that option. It works the same for your partner's Digimon. They're able to call back their Digimon from your farm, By accessing their own Digimon List and selecting the option. But if you cancel the training before it's done, You won't receive a training report from your friend."
    textbox_close_92
L133C:
    if_var_21              L1354, 2, 2
    jump_2                 L135C
L1354:
    jump_1                 L12B4
L135C:
    if_var_21              L1374, 1, 2
    jump_2                 L137C
L1374:
    jump_1                 L11CC
L137C:
    if_var_21              L153C, 0, 1
L138C:
    choice_110             v1, 1, 4, 0x7C1, 0x7C2, 0x7C3, 0x7C1    ;= "I want to know about matching." | "I want to know about Digiegg family trees." | "Back" | "I want to know about matching."
    if_var_21              L1464, 1, 0
L13BC:
    choice_110             v2, 2, 4, 0x7CA, 0x7CB, 0x7CC, 0x7CA    ;= "I want to know about matching." | "I want to know how matching works." | "Back" | "I want to know about matching."
    if_var_21              L1410, 2, 0
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D4    ;= "Matching is a process that involves bringing two Digimon together... And creating a Digimon's Egg, or in other words, a Digiegg! You can't get a Digiegg if you don't perform Matching! And when it comes to a Digimon born from a Digiegg, It'll inherit the abilities of the Digimon paired together!"
    textbox_close_92
L1410:
    if_var_21              L1444, 2, 1
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D5    ;= "In order to perform Matching... You do it via DS Wireless or Wi-Fi communication. You can choose to match Digimon with either a friend, Or anyone else through Wi-Fi. When you've connected, your partner's farm will be displayed... So pick whichever Digimon you like from their farm! After that,select your own Digimon to start Matching! Then a Digiegg will be made! However... You can't perform Matching if there are no Digimon in the farm."
    textbox_close_92
L1444:
    if_var_21              L145C, 2, 2
    jump_2                 L1464
L145C:
    jump_1                 L13BC
L1464:
    if_var_21              L151C, 1, 1
L1474:
    choice_110             v2, 2, 4, 0x7CD, 0x7CE, 0x7CF, 0x7CD    ;= "I want to know about family trees." | "I want to know about Digieggs." | "Back" | "I want to know about family trees."
    if_var_21              L14C8, 2, 0
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D6    ;= "A Digimon born from a Digiegg has a family tree, Which records up to two generations. In other words, put in human terms... Their grandfather and grandmother will be recorded there!"
    textbox_close_92
L14C8:
    if_var_21              L14FC, 2, 1
    textbox_open_90        0, 2, 0
    say_93                 0x16, 0x1C5, 0x7D7    ;= "Digieggs hatch at the island farm of the DigiFarm. Digimon born from Digieggs are stronger than usual. The condition of hatching is different for each egg... So try checking out the Digiegg at the farm! You can also buy Digiegg colors at the shop♪"
    textbox_close_92
L14FC:
    if_var_21              L1514, 2, 2
    jump_2                 L151C
L1514:
    jump_1                 L1474
L151C:
    if_var_21              L1534, 1, 2
    jump_2                 L153C
L1534:
    jump_1                 L138C
L153C:
    if_var_21              L1554, 0, 2
    jump_2                 L155C
L1554:
    jump_1                 L119C
L155C:
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_place_77         0, -1, 0xCB, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    set_handler_55         0
    ret_7
L15F4:
    if_facing_115          L1614, 0, 0xC1, 0
    set_handler_55         L1618
    run_handler_56
L1614:
    exit_0
L1618:
    control_off_58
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
    actor_set_pose_114     0, 1, 7, 0
    choice_110             1, 0, 1, 0x7B8, 0x7B9, 0x7B8, 0x7B7    ;= "Yes" | "No" | "Yes" | "Turn on DS Wireless and Wi-Fi communications?"
    if_var_21              L1744, 0, 0
    wait_frames_11         0xF
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    party_heal_138
    field_screen_153       3, 0
    wireless_open_185
    field_screen_153       0, 0
L1744:
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_place_77         0, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0xF
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    if_var_21              L17E4, 0, 1
    party_actors_place_125
L17E4:
    control_on_57
    set_handler_55         0
    ret_7
L17F4:
    set_handler_55         L1804
    run_handler_56
    exit_0
L1804:
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 1, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    actor_face_actor_106   0x1B, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x1B, 0x250, 0x87E    ;= "Do you want to know about the Tools Andromon sells?"
    textbox_close_92
    var_set_19             0, 2
    var_set_19             1, 2
    if_flag_47             L18C0, 0x49D, 0
    var_set_19             2, 1
L18C0:
    if_flag_47             L18DC, 0x49D, 1
    var_set_19             2, 2
L18DC:
    choice_110             v0, 0, 4, 0x87F, 0x885, 0x88B, 0x87F    ;= "I want to know about the Tools I've recently received." | "I want to know about higher-level versions of my current Tools." | "I have no questions" | "I want to know about the Tools I've recently received."
    if_var_21              L1A6C, 0, 0
L190C:
    if_flag_47             L193C, 0x49D, 0
    choice_110             v2, 2, 2, 0x880, 0x882, 0x880, 0x880    ;= "Tell me about the Giga Pick" | "Back" | "Tell me about the Giga Pick" | "Tell me about the Giga Pick"
L193C:
    if_flag_47             L196C, 0x49D, 1
    choice_110             v2, 2, 4, 0x880, 0x881, 0x882, 0x880    ;= "Tell me about the Giga Pick" | "Tell me about the Tera Hammer" | "Back" | "Tell me about the Giga Pick"
L196C:
    if_var_21              L19C8, 2, 0
    image_show_68          1, 0, 0x80, 8
    textbox_open_90        0, 7, 0
    say_93                 0x1B, 0x250, 0x883    ;= "The Giga Pick uses vibration to destroy the spot you touch, As well as damage the surrounding area. You can use it by holding your touch on a spot for a long time, But its range is quite large, so be careful when using it, okay?"
    textbox_close_92
    image_show_68          1, 0, -1, 0
L19C8:
    if_var_21              L1A4C, 2, 1
    if_flag_47             L19F0, 0x49D, 0
    jump_2                 L1A6C
L19F0:
    if_flag_47             L1A4C, 0x49D, 1
    image_show_68          1, 0, 0x79, 8
    textbox_open_90        0, 7, 0
    say_93                 0x1B, 0x250, 0x884    ;= "The Tera Hammer is a tool that causes heavy damage, Not only to wherever you touch, but also a wide surrounding area. It's especially useful when you have large areas to destroy. It destroys Bugs with a bang in a single hit. But if you use it too much, you'll smash the Plate to pieces..."
    textbox_close_92
    image_show_68          1, 0, -1, 0
L1A4C:
    if_var_21              L1A64, 2, 2
    jump_2                 L1A6C
L1A64:
    jump_1                 L190C
L1A6C:
    if_var_21              L1B74, 0, 1
L1A7C:
    choice_110             v1, 1, 4, 0x886, 0x887, 0x888, 0x886    ;= "Tell me about Polymer Putty" | "Tell me about the Double Cleaner" | "Back" | "Tell me about Polymer Putty"
    if_var_21              L1AF8, 1, 0
    image_show_68          1, 0, 0x7E, 8
    textbox_open_90        0, 7, 0
    say_93                 0x1B, 0x250, 0x889    ;= "Polymer Putty is a higher quality version of Putty. It can easily fix a DigiPlate that's covered in damage! This Putty is much easier to remove than the regular Putty, So there's no need to worry about accidently scraping the Plate!"
    textbox_close_92
    image_show_68          1, 0, -1, 0
L1AF8:
    if_var_21              L1B54, 1, 1
    image_show_68          1, 0, 0x7D, 8
    textbox_open_90        0, 7, 0
    say_93                 0x1B, 0x250, 0x88A    ;= "The Double Cleaner is a much more powerful Cleaner! Its ability to clean up dirt is much, much stronger! Unlike the regular Cleaner, It can remove even the most stubborn dirty spots with ease!♪"
    textbox_close_92
    image_show_68          1, 0, -1, 0
L1B54:
    if_var_21              L1B6C, 1, 2
    jump_2                 L1B74
L1B6C:
    jump_1                 L1A7C
L1B74:
    if_var_21              L1B8C, 0, 2
    jump_2                 L1B94
L1B8C:
    jump_1                 L18DC
L1B94:
    actor_set_pose_114     0x1B, 1, 1, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 1, -1, 0
    field_screen_153       0, 0
    control_on_57
    set_handler_55         0
    ret_7
L1BF0:
    set_handler_55         L1BFC
    exit_0
L1BFC:
    call_6                 L1EC4
    map_unload_51          0
    warp_70                0x18, 0, 0    ;= "Tamer Town Port, map 1200"
L1C1C:
    set_handler_55         L1C28
    exit_0
L1C28:
    call_6                 L1EC4
    map_unload_51          0
    warp_70                0x51, 3, 0    ;= "Register Jungle, map 2202"
L1C48:
    set_handler_55         L1C54
    exit_0
L1C54:
    call_6                 L1EC4
    map_unload_51          0
    warp_70                0x19, 0, 0    ;= "Tamer Town, map 1201"
L1C74:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L1C8C:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L1D2C, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L1D0C, 0, 0
    digireport_175         1
    jump_5                 L1D14
L1D0C:
    digireport_175         0
L1D14:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L1D2C:
    wait_frames_11         0
    jump_1                 L1C8C
L1D3C:
    set_handler_55         L1D48
    exit_0
L1D48:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L1D8C, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L1D9C
L1D8C:
    control_on_57
    set_handler_55         0
    ret_7
L1D9C:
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
    spawn_slot_22          0, L4D90
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L1EC4
    if_flag_47             L1E9C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L1E9C:
    if_flag_47             L1EC4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L1EC4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L1EE0:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L1F14:
    set_handler_55         L1F20
    exit_0
L1F20:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L24B0, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L23E8, 0x577, 1
    if_flag_47             L23E8, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L23E8:
    if_flag_47             L2488, 0x453, 0    ;= "story finished"
    if_flag_47             L2420, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L2420:
    if_flag_47             L2448, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2448:
    if_flag_47             L2470, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L2470:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L2488:
    if_flag_47             L24B0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L24B0:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L24D4:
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
    if_var_21              L25C0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L25C0:
    if_var_21              L25FC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L25FC:
    if_var_21              L26F4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L3718
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L3220
L26F4:
    set_handler_55         0
    ret_7
L2700:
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
    if_var_21              L27EC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L27EC:
    if_var_21              L29BC, 0x5000, -1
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
    spawn_slot_22          0, L3758
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L298C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2964, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2964:
    if_flag_47             L298C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L298C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3220
L29BC:
    set_handler_55         0
    ret_7
L29C8:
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
    if_var_21              L2AB4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2AB4:
    if_var_21              L2C84, 0x5000, -1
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
    spawn_slot_22          0, L3798
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2C54, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2C2C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2C2C:
    if_flag_47             L2C54, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2C54:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3220
L2C84:
    set_handler_55         0
    ret_7
L2C90:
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
    if_var_21              L2D7C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2D7C:
    if_var_21              L2F4C, 0x5000, -1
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
    spawn_slot_22          0, L37D8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2F1C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2EF4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2EF4:
    if_flag_47             L2F1C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2F1C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3220
L2F4C:
    set_handler_55         0
    ret_7
L2F58:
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
    if_var_21              L3044, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3044:
    if_var_21              L3214, 0x5000, -1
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
    spawn_slot_22          0, L37D8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L31E4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L31BC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L31BC:
    if_flag_47             L31E4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L31E4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3220
L3214:
    set_handler_55         0
    ret_7
L3220:
    var_set_19             1, 0
    music_save_97
    if_var_21              L3258, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L3258:
    if_var_21              L3280, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L3280:
    field_screen_153       0, 0
    if_var_21              L32CC, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L32CC:
    if_var_21              L332C, 1, 0
    if_flag_47             L3304, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3304:
    if_flag_47             L332C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L332C:
    if_var_21              L3354, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L3354:
    if_var_21              L337C, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L337C:
    if_var_21              L33A4, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L33A4:
    if_var_21              L33CC, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L33CC:
    if_var_21              L33F4, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L33F4:
    if_var_21              L341C, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L341C:
    if_var_21              L3444, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L3444:
    if_var_21              L346C, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L346C:
    if_var_21              L3494, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L3494:
    if_var_21              L34BC, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L34BC:
    if_var_21              L34E4, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L34E4:
    if_var_21              L350C, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L350C:
    if_var_21              L3534, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L3534:
    if_var_21              L355C, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L355C:
    if_var_21              L3584, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L3584:
    if_var_21              L35AC, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L35AC:
    if_var_21              L35D4, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L35D4:
    if_var_21              L35FC, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L35FC:
    if_var_21              L3624, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L3624:
    if_var_21              L364C, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L364C:
    if_var_21              L3674, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L3674:
    if_var_21              L369C, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L369C:
    if_var_21              L36C4, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L36C4:
    if_var_21              L36EC, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L36EC:
    if_var_21              L3714, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L3714:
    ret_7
L3718:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3758:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3798:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L37D8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3818:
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
L38F0:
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
L39C8:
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
L3AA0:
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
L3B78:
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
L3C50:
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
L3D28:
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
L3E00:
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
L3ED8:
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
L3FB0:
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
L4088:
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
L4160:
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
L4238:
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
L43CC:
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
L4560:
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
    spawn_slot_22          0, L465C
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L465C:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4698:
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
    spawn_slot_22          0, L4794
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L4794:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L47D0:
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
    spawn_slot_22          0, L4A38
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L4A38:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L4A74:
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
    spawn_slot_22          0, L4CDC
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L4CDC:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L4D18:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L4D54:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L4D90:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4DE0:
    exit_0
.data
.points  ; id, x, y
    .point 510, 608, 608
    .point 501, 656, 600
    .point 500, 592, 600
    .point 400, 336, 632
    .point 203, 368, 520
    .point 202, 352, 512
    .point 201, 320, 544
    .point 200, 304, 536
    .point 111, 416, 176
    .point 110, 528, 232
    .point 109, 560, 216
    .point 108, 576, 208
    .point 107, 656, 168
    .point 106, 128, 320
    .point 105, 96, 336
    .point 104, 264, 504
    .point 103, 312, 480
    .point 102, 432, 520
    .point 101, 480, 544
    .point 100, 304, 616
    .point 0, 672, 592
    .point 1, 144, 696
    .point 2, 96, 176
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 7,  416, 160,  448, 176,  408, 196,  376, 180
    .area 0,  752, 568,  721, 584,  688, 568,  720, 552
    .area 1,  224, 720,  193, 736,  160, 720,  192, 704
    .area 2,  80, 200,  49, 216,  16, 200,  48, 184
    .area 3,  320, 272,  288, 256,  304, 248,  336, 264
    .area 4,  336, 520,  320, 512,  352, 496,  368, 504
    .area 5,  288, 544,  272, 536,  304, 520,  320, 528
    .area 6,  608, 624,  592, 616,  624, 600,  640, 608
