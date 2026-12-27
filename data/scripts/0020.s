; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6A24, 0x6B4C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x18, 0, 0
    music_play_41          0x14    ;= "bm200: prairie and coast"
    menu_script_69         L397C
    if_flag_47             L0078, 0x492, 0
    if_flag_47             L0078, 0x44E, 1    ;= "story part 1"
    call_6                 L05E8
L0078:
    if_flag_47             L00A0, 0x453, 1    ;= "story finished"
    if_flag_47             L00A0, 0x486, 1
    call_6                 L17C0
L00A0:
    stage_trigger_99       -1, L3B54
    call_6                 L0580
    call_6                 L00DC
    player_place_54        4, 0, 0
    call_6                 L3B20
    goto_10                L38B4
L00DC:
    if_flag_47             L0174, 0xB9C, 1    ;= "quest 48 started: Password Quest: UlforceVeedramon!"
    if_flag_47             L0174, 0xB9D, 0    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    if_flag_47             L0144, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x86, L2588, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    jump_5                 L0174
L0144:
    actor_spawn_53         0x86, L19B4, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L0174:
    if_flag_47             L020C, 0xBA3, 1    ;= "quest 49 started: Password Quest: Craniamon!"
    if_flag_47             L020C, 0xBA4, 0    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    if_flag_47             L01DC, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x86, L2588, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    jump_5                 L020C
L01DC:
    actor_spawn_53         0x86, L19B4, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L020C:
    if_flag_47             L02A4, 0xBAA, 1    ;= "quest 50 started: Password Quest: Examon!"
    if_flag_47             L02A4, 0xBAB, 0    ;= "quest 50 step 2 done: Password Quest: Examon!"
    if_flag_47             L0274, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x86, L2588, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    jump_5                 L02A4
L0274:
    actor_spawn_53         0x86, L19B4, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L02A4:
    if_flag_47             L033C, 0xBB1, 1    ;= "quest 51 started: Password Quest: Aegisdramon!"
    if_flag_47             L033C, 0xBB2, 0    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    if_flag_47             L030C, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x86, L2588, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    jump_5                 L033C
L030C:
    actor_spawn_53         0x86, L19B4, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L033C:
    if_flag_47             L038C, 0x44E, 1    ;= "story part 1"
    if_flag_47             L038C, 0x494, 1
    actor_spawn_53         0x76, L315C, 0x12, 0x1AD, 5, 1, 7, 2, 0, 0, 0
L038C:
    if_flag_47             L03DC, 0x44E, 1    ;= "story part 1"
    if_flag_47             L03DC, 0x494, 1
    actor_spawn_53         0x74, L3280, 0x13, 0x1AE, 1, 1, 7, 2, 0, 0, 0
L03DC:
    if_flag_47             L042C, 0x44E, 1    ;= "story part 1"
    if_flag_47             L042C, 0x494, 1
    actor_spawn_53         0x77, L33A4, 0x14, 0x1AF, 5, 1, 7, 2, 0, 0, 0
L042C:
    if_flag_47             L047C, 0x44E, 1    ;= "story part 1"
    if_flag_47             L047C, 0x494, 1
    actor_spawn_53         0x73, L6A20, 0x15, 0x268, 1, 1, 7, 2, 0, 0, 0
L047C:
    if_flag_47             L04BC, 0x5E1, 1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    actor_spawn_53         0x191, L6A20, 0x16, 0x1B4, 3, 1, 7, 2, 0, 0, 0
L04BC:
    if_flag_47             L04FC, 0x679, 1    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    actor_spawn_53         0x190, L34C8, 0x17, 0x1CB, 5, 1, 7, 2, 0, 0, 0
L04FC:
    if_flag_47             L053C, 0x742, 1    ;= "quest 38 finished: The big family gathering? Chicchimon's family."
    actor_spawn_53         0x192, L35DC, 0x18, 0x1D8, 7, 1, 7, 2, 0, 0, 0
L053C:
    if_flag_47             L057C, 0x749, 1    ;= "quest 36 finished: Sending a reply! Mermaidmon's feelings!"
    actor_spawn_53         0x193, L36F0, 0x19, 0x1F5, 3, 1, 7, 2, 0, 0, 0
L057C:
    ret_7
L0580:
    area_trigger_52        0, L3830, 1, 0
    area_trigger_52        1, L3804, 1, 0
    area_trigger_52        2, L385C, 1, 0
    area_trigger_52        3, L3888, 1, 0
    area_trigger_52        4, L1458, 1, 0
    ret_7
L05E8:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         1, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, 0, 0xD, 0x195, 3, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xD, 0x14, -1, 0
    flag_set_45            0x492
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_spawn_53         0x64, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x64, 0, 0xA, 0x182, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x64, 0, 0xB, 0x196, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_spawn_53         0x64, 0, 0xC, 0x1A1, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 5, 0
    actor_place_77         9, -1, 0x66, 0x1000, 0
    actor_place_77         0xA, -1, 0x65, 0x1000, 0
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    actor_place_77         0xC, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xC, 3, 5, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    camera_look_at_74      0xD, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xD, 0
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xD, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xD, 3, 3, 0
    actor_place_77         0xD, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xD, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0x1E
    actor_set_pose_114     0xD, 3, 1, 0
    wait_frames_11         0x1E
    actor_emote_81         0xD, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_place_77         0xD, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 1, 0
    camera_set_72          0x182, 0x8E, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x195, 0xB8    ;= "Welcome back, Gabumon! I'm glad you returned safely! ...And you've brought Agumon back with you?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x196, 0xB9    ;= "I went to the Real World! On the way back, I ran into Gabumon."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x1A1, 0xBA    ;= "I was gathering Plates that could be added to the Evolution Tree, But... something attacked me and ended up stealing them all... I didn't get to see their face, but I'm sure it was those Bandits."
    textbox_close_92
    actor_set_pose_114     0xC, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x195, 0xBB    ;= "That's terrible... But what exactly is their goal in stealing the Plates...? The only place they can be used is on the Tree, inside the DigiBase. ...Oh? Agumon, who're those humans with you?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    actor_place_77         0xB, -1, 0x6D, 0x1000, 0
    actor_place_77         0xC, -1, 0x6E, 0x1000, 0
    actor_place_77         0xD, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xB, 3, 1, 0
    actor_set_pose_114     0xC, 3, 1, 0
    wait_actor_idle_78     0xD, 0
    camera_set_72          0x190, 0x8C, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, 1, 0
    say_93                 0xB, 0x196, 0xBC    ;= "I met in them in the Real World. This is Asuka, Hiroyuki, And this is my Tamer, ^P! They came to help us!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, 1, 0
    actor_set_frame_79     0xD, 0x2E, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x195, 0xBD    ;= "Is that right?! Amazing! I can't believe it...! I thought there were no more Tamers here... Are you really willing to help us out??"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0xBE    ;= "Of course! Just leave it all to us! Rest assured, with us on board, you've got nothin' to worry about!"
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, 3, 0
    say_93                 0xA, 0x182, 0xBF    ;= "There you go again, saying things so carelessly... It was your fault we ended up being ejected from that ship..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, 3, 0
    actor_emote_81         9, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, 5, 0
    say_93                 0xA, 0x182, 0xC0    ;= "Hey, you mentioned those Bandits before, right? Do you happen to know where we can find them?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0xC1    ;= "There are two young kids who may be with them right now. They might be somewhere on their DigiShip."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     0xC, 3, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x195, 0xC2    ;= "Even when we don't want to see them, they tend to show up. However, we don't exactly know where they could be right now... We can return to the DigiBase and I'll do some investigating."
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0xC3    ;= "Could you also help us find a DigiShip of our own? If we need to travel far, or if these children want to return home, We'll need a DigiShip."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     0xB, 3, 1, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x195, 0xC4    ;= "I understand, I'll look into that too. But for now, everyone, please feel free to rest up in the DigiBase. ...Alright?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xD, 3, 7, 0
    camera_set_72          0x40, 0x20, 0x2000, 0
    wait_camera_73         0
    actor_place_77         0xD, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x70, 0x6000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x71, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x195, 0xC5    ;= "Everyone, welcome to our DigiBase!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0xF
    actor_place_at_75      0xD, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xD, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_place_77         9, -1, 0x64, 0x1000, 0
    actor_place_77         0xA, -1, 0x64, 0x1000, 0
    actor_place_77         0xB, -1, 0x65, 0x1000, 0
    actor_place_77         0xC, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_place_at_75      9, 0, -32, -32, 0, 0
    actor_place_at_75      0xA, 0, -32, -32, 0, 0
    actor_place_77         0xB, -1, 0x64, 0x1000, 0
    actor_place_77         0xC, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_place_at_75      0xB, 0, -32, -32, 0, 0
    actor_place_at_75      0xC, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    wait_frames_11         0x1E
    actor_place_77         8, -1, 0x69, 0x1000, 0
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
    music_play_41          -1    ;= "stop"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
    ret_7
L1458:
    if_flag_47             L1484, 0x453, 1    ;= "story finished"
    if_flag_47             L1484, 0x486, 0
    set_handler_55         L1488
    run_handler_56
L1484:
    exit_0
L1488:
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x16, 3, 3, 0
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
    actor_place_77         0, -1, 0x8C, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x1B4, 0x7E0    ;= "Oh, ^P! Thanks for all your hard work out there! And of course, thank you for saving the Digital World! So, would you like to see something good...?"
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    choice_110             1, 0, 1, 0x7E2, 0x7E3, 0x7E2, 0x7E1    ;= "Yes!" | "No thanks..." | "Yes!" | "Do you want to see something good?"
    if_var_21              L16AC, 0, 0
    flag_set_45            0x486
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x1B4, 0x7E5    ;= "You got it! Then look closely now!"
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                0x15E, 0, 0    ;= "Heritage Cape, map 6500"
L16AC:
    if_var_21              L1708, 0, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x1B4, 0x7E4    ;= "Is that so? That's too bad... If you ever want to see, feel free to come back again!"
    textbox_close_92
    actor_set_pose_114     0x16, 3, -1, 0
L1708:
    actor_place_77         0, -1, 0x8D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    actor_set_pose_114     0x16, 1, 3, 0
    party_actors_place_125
    control_on_57
    set_handler_55         0
    ret_7
L17C0:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x8C, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x191, 0, 9, 0x1B4, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 3, 0
    flag_clear_46          0x486
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1B4, 0x7E6    ;= "What do you think? Wasn't that super interesting?! If you wanna see it again, just come back and talk to me!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         8, -1, 0x8D, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x14, 0x8D, 0    ;= "Digibase Front, map 1100"
    ret_7
L19B4:
    if_flag_47             L19E0, 0xB9C, 1    ;= "quest 48 started: Password Quest: UlforceVeedramon!"
    if_flag_47             L19E0, 0xB9D, 0    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    set_handler_55         L1AD8
    run_handler_56
L19E0:
    if_flag_47             L19FC, 0xB9D, 1    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    set_handler_55         L1D24
    run_handler_56
L19FC:
    if_flag_47             L1A28, 0xBA3, 1    ;= "quest 49 started: Password Quest: Craniamon!"
    if_flag_47             L1A28, 0xBA4, 0    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    set_handler_55         L1D84
    run_handler_56
L1A28:
    if_flag_47             L1A44, 0xBA4, 1    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    set_handler_55         L1FD0
    run_handler_56
L1A44:
    if_flag_47             L1A70, 0xBAA, 1    ;= "quest 50 started: Password Quest: Examon!"
    if_flag_47             L1A70, 0xBAB, 0    ;= "quest 50 step 2 done: Password Quest: Examon!"
    set_handler_55         L2030
    run_handler_56
L1A70:
    if_flag_47             L1A8C, 0xBAB, 1    ;= "quest 50 step 2 done: Password Quest: Examon!"
    set_handler_55         L227C
    run_handler_56
L1A8C:
    if_flag_47             L1AB8, 0xBB1, 1    ;= "quest 51 started: Password Quest: Aegisdramon!"
    if_flag_47             L1AB8, 0xBB2, 0    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    set_handler_55         L22DC
    run_handler_56
L1AB8:
    if_flag_47             L1AD4, 0xBB2, 1    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    set_handler_55         L2528
    run_handler_56
L1AD4:
    exit_0
L1AD8:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB1D    ;= "Hey, ^P. I heard you had completed all your training up until now. Before we battle, I have one thing I'd like to warn you about... I am no longer the Shuu you once knew! There is something I've come to realize about battle... Everything relies on raw speed!"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L1B68, 0x4EA, 0
    battle_enemies_101     0x180, -1, -1, 0x184, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L1B68:
    if_flag_47             L1BA0, 0x4EA, 1
    if_flag_47             L1BA0, 0x517, 0
    battle_enemies_101     0x181, -1, -1, 0x185, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L1BA0:
    if_flag_47             L1BD8, 0x517, 1
    if_flag_47             L1BD8, 0x52A, 0
    battle_enemies_101     0x182, -1, -1, 0x186, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L1BD8:
    if_flag_47             L1C00, 0x52A, 1
    battle_enemies_101     0x183, -1, -1, 0x187, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L1C00:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L1C98, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L1C70, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1C70:
    if_flag_47             L1C98, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L1C98:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB1E    ;= "That was amazing! Well done, ^P! Hm? How to restore UFVeedramon? You should look for the Blue Patch in Patch Prarie. Once you've found it, hand it over to UFVeedramon."
    textbox_close_92
    flag_set_45            0xB9D    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D24:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB1F    ;= "I can't believe it... I thought with raw speed, I could win everything... I just feel devastated to lose like this..."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D84:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB29    ;= "Hey, ^P. If you were born anew, would you still choose me? I got some iron-clad defensive skills, after all! Such strong defense is extremely useful during battle, you know! But I'm sure you've heard all about the importance of defense, right?"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L1E14, 0x4EA, 0
    battle_enemies_101     -1, 0x18C, 0x188, 0x190, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L1E14:
    if_flag_47             L1E4C, 0x4EA, 1
    if_flag_47             L1E4C, 0x517, 0
    battle_enemies_101     -1, 0x18D, 0x189, 0x191, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L1E4C:
    if_flag_47             L1E84, 0x517, 1
    if_flag_47             L1E84, 0x52A, 0
    battle_enemies_101     -1, 0x18E, 0x18A, 0x192, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L1E84:
    if_flag_47             L1EAC, 0x52A, 1
    battle_enemies_101     -1, 0x18F, 0x18B, 0x193, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L1EAC:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L1F44, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L1F1C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1F1C:
    if_flag_47             L1F44, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L1F44:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB2A    ;= "Not bad... You really destroyed me. Hm? You want to know how to restore Craniamon? In that case, I suggest you go and find a Black Patch! In order to find one, you first gotta go to Login Mountain, Then you'll find a deep tunnel, in there should be the Patch! Once you find it, hand it over to Craniamon!"
    textbox_close_92
    flag_set_45            0xBA4    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1FD0:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB2B    ;= "No matter how tough the defense... If they can't fight back, they may as well just be some boulder, eh?"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2030:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB35    ;= "Hey, ^P! Perfect timing! I've been hoping to show you this new technique I got! And now I'll get to beat you with it! No-one can escape it, this super wide-range attack... I dub it... Wide Attack!"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L20C0, 0x4EA, 0
    battle_enemies_101     0x198, -1, 0x194, -1, 0x19C    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L20C0:
    if_flag_47             L20F8, 0x4EA, 1
    if_flag_47             L20F8, 0x517, 0
    battle_enemies_101     0x199, -1, 0x195, -1, 0x19D    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L20F8:
    if_flag_47             L2130, 0x517, 1
    if_flag_47             L2130, 0x52A, 0
    battle_enemies_101     0x19A, -1, 0x196, -1, 0x19E    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L2130:
    if_flag_47             L2158, 0x52A, 1
    battle_enemies_101     0x19B, -1, 0x197, -1, 0x19F    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L2158:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L21F0, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L21C8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L21C8:
    if_flag_47             L21F0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L21F0:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB36    ;= "Why'd I lose...? I bet it's due to the name I gave it. What's that? You want to know how to restore Examon...? Well first I think you should go find the Red Patch at Login Mountain. Then return here and hand it over to Examon. Now where was Login Mountain, again...? Ah... I forgot!"
    textbox_close_92
    flag_set_45            0xBAB    ;= "quest 50 step 2 done: Password Quest: Examon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L227C:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB37    ;= "Even if you have an attack with such a vast range... It's just some flashy technique if it doesn't have power behind it."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L22DC:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB41    ;= "Well if it isn't ^P. You've come all this way... ...Only to face defeat against me. I'm different now, I no longer have any doubts. The best defense is a good offense! I believe in those words, and now I'll prove them to you!"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L236C, 0x4EA, 0
    battle_enemies_101     -1, 0x1A4, 0x1A0, -1, 0x1A8    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L236C:
    if_flag_47             L23A4, 0x4EA, 1
    if_flag_47             L23A4, 0x517, 0
    battle_enemies_101     -1, 0x1A5, 0x1A1, -1, 0x1A9    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L23A4:
    if_flag_47             L23DC, 0x517, 1
    if_flag_47             L23DC, 0x52A, 0
    battle_enemies_101     -1, 0x1A6, 0x1A2, -1, 0x1AA    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L23DC:
    if_flag_47             L2404, 0x52A, 1
    battle_enemies_101     -1, 0x1A7, 0x1A3, -1, 0x1AB    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L2404:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L249C, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L2474, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L2474:
    if_flag_47             L249C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L249C:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB42    ;= "……… ...How to restore Aegisdramon? In that case you'll need a Yellow Patch. First dive into the fountain over at Packet Coast. Then find the Patch and bring it back to Aegisdramon. That's all."
    textbox_close_92
    flag_set_45            0xBB2    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2528:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB43    ;= "Even if I focus solely on pure, raw power... Without a good defense, it's useless. I'm still a little stunned..."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2588:
    if_flag_47             L25B4, 0xB9C, 1    ;= "quest 48 started: Password Quest: UlforceVeedramon!"
    if_flag_47             L25B4, 0xB9D, 0    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    set_handler_55         L26AC
    run_handler_56
L25B4:
    if_flag_47             L25D0, 0xB9D, 1    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    set_handler_55         L28F8
    run_handler_56
L25D0:
    if_flag_47             L25FC, 0xBA3, 1    ;= "quest 49 started: Password Quest: Craniamon!"
    if_flag_47             L25FC, 0xBA4, 0    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    set_handler_55         L2958
    run_handler_56
L25FC:
    if_flag_47             L2618, 0xBA4, 1    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    set_handler_55         L2BA4
    run_handler_56
L2618:
    if_flag_47             L2644, 0xBAA, 1    ;= "quest 50 started: Password Quest: Examon!"
    if_flag_47             L2644, 0xBAB, 0    ;= "quest 50 step 2 done: Password Quest: Examon!"
    set_handler_55         L2C04
    run_handler_56
L2644:
    if_flag_47             L2660, 0xBAB, 1    ;= "quest 50 step 2 done: Password Quest: Examon!"
    set_handler_55         L2E50
    run_handler_56
L2660:
    if_flag_47             L268C, 0xBB1, 1    ;= "quest 51 started: Password Quest: Aegisdramon!"
    if_flag_47             L268C, 0xBB2, 0    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    set_handler_55         L2EB0
    run_handler_56
L268C:
    if_flag_47             L26A8, 0xBB2, 1    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    set_handler_55         L30FC
    run_handler_56
L26A8:
    exit_0
L26AC:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB20    ;= "Oh, ^P! So you've completed all your training up until now, huh? Before we battle, I have one thing I better warn you about... I am no longer the Kizuna you once knew! There is something I've come to realize when it comes to battle... Everything hinges on raw speed!"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L273C, 0x4EA, 0
    battle_enemies_101     0x180, -1, -1, 0x184, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L273C:
    if_flag_47             L2774, 0x4EA, 1
    if_flag_47             L2774, 0x517, 0
    battle_enemies_101     0x181, -1, -1, 0x185, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L2774:
    if_flag_47             L27AC, 0x517, 1
    if_flag_47             L27AC, 0x52A, 0
    battle_enemies_101     0x182, -1, -1, 0x186, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L27AC:
    if_flag_47             L27D4, 0x52A, 1
    battle_enemies_101     0x183, -1, -1, 0x187, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L27D4:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L286C, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L2844, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L2844:
    if_flag_47             L286C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L286C:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB21    ;= "That was amazing! You did well, ^P! Huh? You want to know how to restore UFVeedramon? You should look for the Blue Patch in Patch Prarie! Once you've found it, go hand it over to UFVeedramon."
    textbox_close_92
    flag_set_45            0xB9D    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L28F8:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB22    ;= "I don't believe it... I thought with raw speed, I would win everything... I just feel terrible, losing like this..."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2958:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB2C    ;= "Hey, ^P. If you were reborn, would you still choose me? I got some iron-clad defensive skills, you know! Such strong defense is extremely useful during battle, you see! But I'm sure you've heard all about the importance of defense, right?"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L29E8, 0x4EA, 0
    battle_enemies_101     -1, 0x18C, 0x188, 0x190, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L29E8:
    if_flag_47             L2A20, 0x4EA, 1
    if_flag_47             L2A20, 0x517, 0
    battle_enemies_101     -1, 0x18D, 0x189, 0x191, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L2A20:
    if_flag_47             L2A58, 0x517, 1
    if_flag_47             L2A58, 0x52A, 0
    battle_enemies_101     -1, 0x18E, 0x18A, 0x192, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L2A58:
    if_flag_47             L2A80, 0x52A, 1
    battle_enemies_101     -1, 0x18F, 0x18B, 0x193, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L2A80:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L2B18, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L2AF0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L2AF0:
    if_flag_47             L2B18, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2B18:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB2D    ;= "You're pretty good... Alright, you got me. Hm? You want to know how to restore Craniamon? In that case, you should go and find a Black Patch! In order to find one, you first need to go to Login Mountain, Then you'll find a deep tunnel, in there should be the Patch! Once you find it, go give it to Craniamon!"
    textbox_close_92
    flag_set_45            0xBA4    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2BA4:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB2E    ;= "No matter how tough the defense... If they can't fight back, they're as useful as a stone in a field."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2C04:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB38    ;= "Hey, ^P! Great timing! I've been hoping to show you this new technique! And now I'll get to beat you with it! This is great! No-one can escape it, this super wide-range attack... I call it... Wide Attack!"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L2C94, 0x4EA, 0
    battle_enemies_101     0x198, -1, 0x194, -1, 0x19C    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L2C94:
    if_flag_47             L2CCC, 0x4EA, 1
    if_flag_47             L2CCC, 0x517, 0
    battle_enemies_101     0x199, -1, 0x195, -1, 0x19D    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L2CCC:
    if_flag_47             L2D04, 0x517, 1
    if_flag_47             L2D04, 0x52A, 0
    battle_enemies_101     0x19A, -1, 0x196, -1, 0x19E    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L2D04:
    if_flag_47             L2D2C, 0x52A, 1
    battle_enemies_101     0x19B, -1, 0x197, -1, 0x19F    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L2D2C:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L2DC4, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L2D9C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L2D9C:
    if_flag_47             L2DC4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2DC4:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB39    ;= "I lost...? It must be the lame name I gave it. What's that? You want to know how to restore Examon...? Well first I think you should go find the Red Patch at Login Mountain. Then return here and hand it over to Examon. Where was Login Mountain, again...? Oops... I forgot!"
    textbox_close_92
    flag_set_45            0xBAB    ;= "quest 50 step 2 done: Password Quest: Examon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2E50:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB3A    ;= "Even if you have an attack with such a vast range... It's just some flashy technique if it doesn't have power behind it."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L2EB0:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB44    ;= "Well if it isn't ^P. You've come all this way... ...Only to face defeat against me. I'm different now, you know? I no longer have any doubts. The best defense is a good offense! I believe in those words, and I'll prove it!"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L2F40, 0x4EA, 0
    battle_enemies_101     -1, 0x1A4, 0x1A0, -1, 0x1A8    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L2F40:
    if_flag_47             L2F78, 0x4EA, 1
    if_flag_47             L2F78, 0x517, 0
    battle_enemies_101     -1, 0x1A5, 0x1A1, -1, 0x1A9    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L2F78:
    if_flag_47             L2FB0, 0x517, 1
    if_flag_47             L2FB0, 0x52A, 0
    battle_enemies_101     -1, 0x1A6, 0x1A2, -1, 0x1AA    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L2FB0:
    if_flag_47             L2FD8, 0x52A, 1
    battle_enemies_101     -1, 0x1A7, 0x1A3, -1, 0x1AB    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L2FD8:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L3070, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L3048, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L3048:
    if_flag_47             L3070, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3070:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB45    ;= "……… ...How to restore Aegisdramon? You'll need a Yellow Patch. First dive into the fountain over at Packet Coast. Then find the Patch and bring it back to Aegisdramon. That's all..."
    textbox_close_92
    flag_set_45            0xBB2    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L30FC:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB46    ;= "Even if I focus solely on pure, raw power... Without a good defense, it's all pointless... I'm still a little speechless..."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L315C:
    if_flag_47             L3188, 0x44E, 1    ;= "story part 1"
    if_flag_47             L3188, 0xAA8, 0
    set_handler_55         L31B8
    run_handler_56
L3188:
    if_flag_47             L31B4, 0x44E, 1    ;= "story part 1"
    if_flag_47             L31B4, 0xAA8, 1
    set_handler_55         L3220
    run_handler_56
L31B4:
    exit_0
L31B8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1AD, 0xBC9    ;= "Hey, you there! This is the Sukamon Army's territory! No one is allowed to pass! Go play Tamer somewhere else!"
    textbox_close_92
    flag_set_45            0xAA8
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3220:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1AD, 0xBCA    ;= "...Wha? A crashed DigiShip? That ain't this way, you know. It's over at Patch Prairie. Just go straight from the DigiBase, and a bit to the left. How do I know that...? It doesn't matter."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3280:
    if_flag_47             L32AC, 0x44E, 1    ;= "story part 1"
    if_flag_47             L32AC, 0xAA9, 0
    set_handler_55         L32DC
    run_handler_56
L32AC:
    if_flag_47             L32D8, 0x44E, 1    ;= "story part 1"
    if_flag_47             L32D8, 0xAA9, 1
    set_handler_55         L3344
    run_handler_56
L32D8:
    exit_0
L32DC:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1AE, 0xBCB    ;= "Are you the novice Tamer Terriermon's been talking about? You're out searching for a DigiShip...? ...Jeez, you brought back some bad memories..."
    textbox_close_92
    flag_set_45            0xAA9
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L3344:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1AE, 0xBCC    ;= "A decent DigiShip doesn't exist, anymore. There's just one lying in pieces over at Patch Prairie."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L33A4:
    if_flag_47             L33D0, 0x44E, 1    ;= "story part 1"
    if_flag_47             L33D0, 0xAAA, 0
    set_handler_55         L3400
    run_handler_56
L33D0:
    if_flag_47             L33FC, 0x44E, 1    ;= "story part 1"
    if_flag_47             L33FC, 0xAAA, 1
    set_handler_55         L3468
    run_handler_56
L33FC:
    exit_0
L3400:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1AF, 0xBCD    ;= "How dare you try and pass by us, you newbie! We, the Sukamon Army, will not allow it!"
    textbox_close_92
    flag_set_45            0xAAA
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3468:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1AF, 0xBCE    ;= "You're looking for a crashed DigiShip...? T-t-that's not something the Sukamon Army will allow...! W-well, it's not like the ship's in this direction, anyway... If you're looking for it... why not try over in Patch Prairie?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L34C8:
    if_flag_47             L34E4, 0xB89, 0
    set_handler_55         L3514
    run_handler_56
L34E4:
    if_flag_47             L3510, 0x453, 1    ;= "story finished"
    if_flag_47             L3510, 0xB89, 1
    set_handler_55         L357C
    run_handler_56
L3510:
    exit_0
L3514:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x1CB, 0xEE9    ;= "Whoa, ^P! This Golden Apple is so delicious it feels like my teeth'll break! I better head to a dentist! See you around!"
    textbox_close_92
    flag_set_45            0xB89
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L357C:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x1CB, 0xEEA    ;= "Like I said, I don't have any fun facts for you!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L35DC:
    if_flag_47             L35F8, 0xB8A, 0
    set_handler_55         L3628
    run_handler_56
L35F8:
    if_flag_47             L3624, 0x453, 1    ;= "story finished"
    if_flag_47             L3624, 0xB8A, 1
    set_handler_55         L3690
    run_handler_56
L3624:
    exit_0
L3628:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x1D8, 0xEEB    ;= "Thank you for your help, ^P. Our family is carefree like always, but I'm feeling tired. I think I'm gonna take a rest here for a little while."
    textbox_close_92
    flag_set_45            0xB8A
    actor_set_pose_114     0x18, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L3690:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x1D8, 0xEEC    ;= "It seems like Ancient Digimon have started to appear, again. This is... all thanks to you, isn't it, ^P?"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L36F0:
    if_flag_47             L370C, 0xB8B, 0
    set_handler_55         L373C
    run_handler_56
L370C:
    if_flag_47             L3738, 0x453, 1    ;= "story finished"
    if_flag_47             L3738, 0xB8B, 1
    set_handler_55         L37A4
    run_handler_56
L3738:
    exit_0
L373C:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x19, 0x1F5, 0xEED    ;= "^P... I came here to soothe my soul... Please talk with me regularly, okay...?"
    textbox_close_92
    flag_set_45            0xB8B
    actor_set_pose_114     0x19, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L37A4:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x19, 0x1F5, 0xEEE    ;= "I think I'm pretty cool with all these bandages wrapped around me."
    textbox_close_92
    actor_set_pose_114     0x19, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3804:
    set_handler_55         L3810
    exit_0
L3810:
    call_6                 L3B04
    map_unload_51          0
    warp_70                0x15, 1, 0    ;= "Heritage Cape, map 1101"
L3830:
    set_handler_55         L383C
    exit_0
L383C:
    call_6                 L3B04
    map_unload_51          0
    warp_70                8, 0, 0    ;= "Yggdrasil Room, map 1002"
L385C:
    set_handler_55         L3868
    exit_0
L3868:
    call_6                 L3B04
    map_unload_51          0
    warp_70                0x1B, 0, 0    ;= "Patch Prairie, map 2000"
L3888:
    set_handler_55         L3894
    exit_0
L3894:
    call_6                 L3B04
    map_unload_51          0
    warp_70                0x1F, 0, 0    ;= "Packet Coast, map 2020"
L38B4:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L38CC:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L396C, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L394C, 0, 0
    digireport_175         1
    jump_5                 L3954
L394C:
    digireport_175         0
L3954:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L396C:
    wait_frames_11         0
    jump_1                 L38CC
L397C:
    set_handler_55         L3988
    exit_0
L3988:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L39CC, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L39DC
L39CC:
    control_on_57
    set_handler_55         0
    ret_7
L39DC:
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
    spawn_slot_22          0, L69D0
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L3B04
    if_flag_47             L3ADC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L3ADC:
    if_flag_47             L3B04, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L3B04:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L3B20:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3B54:
    set_handler_55         L3B60
    exit_0
L3B60:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L40F0, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L4028, 0x577, 1
    if_flag_47             L4028, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L4028:
    if_flag_47             L40C8, 0x453, 0    ;= "story finished"
    if_flag_47             L4060, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L4060:
    if_flag_47             L4088, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L4088:
    if_flag_47             L40B0, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L40B0:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L40C8:
    if_flag_47             L40F0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L40F0:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L4114:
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
    if_var_21              L4200, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4200:
    if_var_21              L423C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L423C:
    if_var_21              L4334, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L5358
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L4E60
L4334:
    set_handler_55         0
    ret_7
L4340:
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
    if_var_21              L442C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L442C:
    if_var_21              L45FC, 0x5000, -1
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
    spawn_slot_22          0, L5398
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L45CC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L45A4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L45A4:
    if_flag_47             L45CC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L45CC:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4E60
L45FC:
    set_handler_55         0
    ret_7
L4608:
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
    if_var_21              L46F4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L46F4:
    if_var_21              L48C4, 0x5000, -1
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
    spawn_slot_22          0, L53D8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4894, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L486C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L486C:
    if_flag_47             L4894, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4894:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4E60
L48C4:
    set_handler_55         0
    ret_7
L48D0:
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
    if_var_21              L49BC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L49BC:
    if_var_21              L4B8C, 0x5000, -1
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
    spawn_slot_22          0, L5418
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4B5C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4B34, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4B34:
    if_flag_47             L4B5C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4B5C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4E60
L4B8C:
    set_handler_55         0
    ret_7
L4B98:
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
    if_var_21              L4C84, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4C84:
    if_var_21              L4E54, 0x5000, -1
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
    spawn_slot_22          0, L5418
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4E24, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4DFC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4DFC:
    if_flag_47             L4E24, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4E24:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4E60
L4E54:
    set_handler_55         0
    ret_7
L4E60:
    var_set_19             1, 0
    music_save_97
    if_var_21              L4E98, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L4E98:
    if_var_21              L4EC0, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L4EC0:
    field_screen_153       0, 0
    if_var_21              L4F0C, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L4F0C:
    if_var_21              L4F6C, 1, 0
    if_flag_47             L4F44, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4F44:
    if_flag_47             L4F6C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4F6C:
    if_var_21              L4F94, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L4F94:
    if_var_21              L4FBC, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L4FBC:
    if_var_21              L4FE4, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L4FE4:
    if_var_21              L500C, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L500C:
    if_var_21              L5034, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L5034:
    if_var_21              L505C, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L505C:
    if_var_21              L5084, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L5084:
    if_var_21              L50AC, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L50AC:
    if_var_21              L50D4, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L50D4:
    if_var_21              L50FC, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L50FC:
    if_var_21              L5124, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L5124:
    if_var_21              L514C, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L514C:
    if_var_21              L5174, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L5174:
    if_var_21              L519C, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L519C:
    if_var_21              L51C4, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L51C4:
    if_var_21              L51EC, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L51EC:
    if_var_21              L5214, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L5214:
    if_var_21              L523C, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L523C:
    if_var_21              L5264, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L5264:
    if_var_21              L528C, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L528C:
    if_var_21              L52B4, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L52B4:
    if_var_21              L52DC, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L52DC:
    if_var_21              L5304, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L5304:
    if_var_21              L532C, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L532C:
    if_var_21              L5354, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L5354:
    ret_7
L5358:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5398:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L53D8:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5418:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5458:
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
L5530:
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
L5608:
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
L56E0:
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
L57B8:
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
L5890:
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
L5968:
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
L5A40:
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
L5B18:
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
L5BF0:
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
L5CC8:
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
L5DA0:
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
L5E78:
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
L600C:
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
L61A0:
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
    spawn_slot_22          0, L629C
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L629C:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L62D8:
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
    spawn_slot_22          0, L63D4
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L63D4:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6410:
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
    spawn_slot_22          0, L6678
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L6678:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L66B4:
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
    spawn_slot_22          0, L691C
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L691C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L6958:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L6994:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L69D0:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6A20:
    exit_0
.data
.points  ; id, x, y
    .point 403, 432, 152
    .point 402, 384, 416
    .point 401, 112, 312
    .point 400, 640, 256
    .point 141, 160, 336
    .point 140, 128, 320
    .point 139, 384, 304
    .point 137, 224, 192
    .point 138, 288, 256
    .point 136, 176, 168
    .point 135, 448, 304
    .point 134, 432, 312
    .point 133, 416, 320
    .point 132, 512, 336
    .point 131, 656, 424
    .point 130, 480, 352
    .point 129, 416, 176
    .point 128, 144, 296
    .point 117, 240, 392
    .point 122, 352, 352
    .point 121, 320, 336
    .point 120, 336, 344
    .point 127, 400, 296
    .point 124, 368, 328
    .point 125, 384, 320
    .point 126, 400, 312
    .point 115, 208, 408
    .point 119, 256, 400
    .point 118, 224, 384
    .point 116, 224, 400
    .point 111, 512, 256
    .point 110, 544, 272
    .point 109, 480, 240
    .point 108, 480, 272
    .point 114, 192, 160
    .point 113, 240, 184
    .point 112, 304, 248
    .point 107, 496, 344
    .point 106, 336, 264
    .point 104, 528, 264
    .point 103, 496, 248
    .point 101, 512, 224
    .point 102, 576, 256
    .point 100, 544, 240
    .point 105, 416, 304
    .point 0, 224, 176
    .point 1, 640, 192
    .point 2, 640, 416
    .point 3, 176, 424
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 4,  96, 336,  160, 304,  176, 312,  112, 344
    .area 3,  176, 440,  145, 456,  112, 440,  144, 424
    .area 2,  720, 440,  689, 456,  656, 440,  688, 424
    .area 1,  719, 168,  688, 184,  655, 168,  687, 152
    .area 0,  143, 168,  206, 136,  239, 152,  175, 184
