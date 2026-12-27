; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5C50, 0x5CAC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x21, 0, 0
    music_play_41          0x14    ;= "bm200: prairie and coast"
    menu_script_69         L2BA8
    if_flag_47             L0088, 0x68, 1    ;= "back after a lost battle"
    if_flag_47             L0088, 0x4B0, 1
    if_flag_47             L0088, 0x4B8, 0
    call_6                 L23A4
L0088:
    if_flag_47             L00C0, 0x44F, 1    ;= "story part 2"
    if_flag_47             L00C0, 0x4B1, 1
    if_flag_47             L00C0, 0x4B2, 0    ;= "got: Crash Site Address"
    call_6                 L1FC0
L00C0:
    stage_trigger_99       -1, L2D80
    call_6                 L01F4
    call_6                 L00FC
    player_place_54        4, 0, 0
    call_6                 L2D4C
    goto_10                L2AE0
L00FC:
    if_flag_47             L01AC, 0x44E, 1    ;= "story part 1"
    if_flag_47             L01AC, 0x495, 0
    actor_spawn_53         0x67, 0, 0xB, 0x185, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 0xC, 0x186, 1, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, 0, 0xD, 0x187, 1, 1, 7, 2, 0, 0, 0
L01AC:
    if_flag_47             L01EC, 0x7D3, 0
    actor_spawn_53         0x258, L29A8, 0x1B, 0x269, 0, 3, 7, 2, 0, 0, 0
L01EC:
    ret_7
L01F0:
    ret_7
L01F4:
    area_trigger_52        0, L2A88, 1, 0
    area_trigger_52        1, L2AB4, 1, 0
    area_trigger_52        2, L0234, 1, 0
    ret_7
L0234:
    if_flag_47             L0260, 0x495, 0
    if_flag_47             L0260, 0x44E, 1    ;= "story part 1"
    set_handler_55         L0264
    run_handler_56
L0260:
    exit_0
L0264:
    music_play_41          -1    ;= "stop"
    music_play_41          0x2D    ;= "bm500"
    flag_set_45            0x495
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
    camera_set_72          0x160, 0x1E, 0x2000, 0
    wait_camera_73         0
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_set_pose_114     8, 1, 1, 0
    actor_spawn_53         0x64, 0, 9, 0x181, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x64, 0, 0xA, 0x182, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    actor_place_77         9, -1, 0x66, 0x1000, 0
    actor_place_77         0xA, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xB, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 1, 0
    say_93                 0xB, 0x185, 0x11C    ;= "Hey, Dos, what are we gonna do? Is it gonna be usable?"
    textbox_close_92
    actor_set_pose_114     0xB, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 3, 0
    say_93                 0xC, 0x186, 0x11D    ;= "Whether its usable or not isn't the issue here. It's more about exactly how much time it's going to take to repair it. It'll be bad if we take too long. Word'll get out that we travelled to the Real World."
    textbox_close_92
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x187, 0x11E    ;= "At this point, does it really matter if we're found out? More importantly, I'm beat, and it looks like someone's coming..."
    textbox_close_92
    actor_set_pose_114     0xD, 1, 7, 0
    camera_set_72          0x160, 0x1E, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x11F    ;= "Hm? No way... those guys, could they be..?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x120    ;= "Oh, how lucky! Talk about two birds with one stone! To think we'd find both the ship AND the aliens in the same place!"
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xC, 0, 0
    actor_emote_81         0xD, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x186, 0x121    ;= "You guys again...?!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x122    ;= "Save your breath and give it up, you evildoers! Now confess! Where did you take those two?!"
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x186, 0x123    ;= "What's with that self-important attitude of yours? It's because of you guys that we ended up in this situation! If you're gonna continue bothering us, you're in for a world of hurt!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x124    ;= "... Huh? Have you forgotten that we already beat you guys once before?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    actor_emote_81         0xB, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x185, 0x125    ;= "That's just because we let our guard down before! This time we won't be holding back. You're in for it this time!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_pose_114     0xD, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x187, 0x126    ;= "Wait, Uno... Just calm down for a moment. These guys aren't our priority. We need to focus on the DigiShip and..."
    textbox_close_92
    actor_set_pose_114     0xD, 1, 7, 0
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x185, 0x127    ;= "Shut it, Tres! This isn't about reasoning, it's about strength and a fiery spirit! To deliberately rush into battle, that's what it is to be a Bandit!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 3, 0
    say_93                 0xC, 0x186, 0x128    ;= "Now, now... I haven't heard anything like that before. I'm kind of busy at the moment, you'll be fine alone, right?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x185, 0x129    ;= "Hmph, fine then! Dos! Tres! If you're gonna be like that, then I'll just have to make it an order!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    actor_emote_81         0xC, 2, 0
    actor_emote_81         0xD, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xD, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x186, 0x12A    ;= "You could have just asked us for our assistance, you know."
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x12B    ;= "Hey, ^P... Doesn't that old guy... kind of resemble Hiroyuki in a way?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 9, 8, 0xA, -1    ;= "-" | "BomberNanimon" | "Numemon" | "Devidramon" | "-"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x12
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L0C50, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x495
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L0C50:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x496
    flag_set_45            0x44F    ;= "story part 2"
    flag_clear_46          0x44E    ;= "story part 1"
    wait_frames_11         0x1E
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x12C    ;= "Looks like we won the fight once again! Now tell us where you're hiding Takuto and Yui!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    actor_emote_81         0xB, 6, 0
    actor_emote_81         0xC, 6, 0
    actor_emote_81         0xD, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x12D    ;= "...Huh? What's with that lack of reaction? Come now... don't you remember? Those two kids who were on that weird ship of yours..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    actor_emote_81         0xC, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x186, 0x12E    ;= "... So you stowed away on our ship after all. Then it must have been you kids who hit the emergency eject button!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x12F    ;= "Well now... that was all Hiroyuki's fault, let's be honest here."
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x130    ;= "Ah... Uhhh... Sorry about that. Let's continue that conversation some other time, alright...? More importantly, where are the two kids we're looking for?"
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x131    ;= "...What makes you think we know where they are? It's all your fault we're in this situation in the first place."
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x132    ;= "...But if those two are still on the DigiShip right now... Then they should be headed for South Bridge. They'll probably end up being caught by the Selectors, I bet."
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x135    ;= "Selectors...?"
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x136    ;= "They're beings that are creating a new Digital World. They're in charge of specially selecting Digimon and Tamers. ... And they delete all that they deem unnecessary for this world."
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x137    ;= "Then if we want to save Yui and Takuto... We'll just have to defeat these Selector guys!"
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x138    ;= "The Digital World is already ruled over by the Selectors. South Bridge has been completely taken over by them. I highly doubt you guys could escape, let alone defeat them. Soon, the Defrag will begin, and then everything will be over."
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x139    ;= "Defrag? What's that mean?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x13A    ;= "Its when all the unneeded stuff in the Digital World is thrown out. It means the Digital World will return to its original state. The old Digital World will be split up and destroyed, And a new Digital World will be built from it. That's a Defrag."
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x13B    ;= "Are you serious...?"
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x13C    ;= "...who knows? At the very least, it's what the Selectors are intending to do."
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x13D    ;= "You seem to know an awful lot about the situation..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x13E    ;= "Well of course. We're one of the strategic teams working with the Selectors..."
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x13F    ;= "What?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    sound_play_43          0x54    ;= "se316"
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x150, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x170, 0x1E, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x160, 0x1E, 0x8000, 0
    wait_camera_73         0
    sound_play_43          0x2764    ;= "stop se316"
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x185, 0x140    ;= "...It's begun."
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_frame_79     0xC, 0x28, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    wait_frames_11         0x5A
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    wait_frames_11         0xF
    actor_set_pose_114     0xC, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xD, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 3, 0
    say_93                 0xC, 0x186, 0x141    ;= "The newbie Selectors have arrived nearby, it appears. They must be over there if the Defrag has already begun."
    textbox_close_92
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x187, 0x142    ;= "Looks like we won't need to worry about repairing this DigiShip. Let's just hitch a ride on their theirs!"
    textbox_close_92
    actor_set_pose_114     0xD, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x143    ;= "Hey, wait! Where exactly in South Bridge could those two be?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x187, 0x144    ;= "We don't know, and even if we did, there's nothing that can be done. All we know is it's a place people don't tend to return from."
    textbox_close_92
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0x145    ;= "What...?!"
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    actor_emote_81         0xB, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    actor_set_pose_114     0xD, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x187, 0x146    ;= "What are you doing, Uno? Aren't you coming?"
    textbox_close_92
    actor_set_pose_114     0xD, 1, 7, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x185, 0x147    ;= "What were you thinking, Tres? You've said too much. These guys know too much about us, now. We can't just let them go free."
    textbox_close_92
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x187, 0x148    ;= "Leave it be, Uno. They can't do anything, anyway. There's no way these guys could ever defeat the Selectors... It's not like you can defeat these kids either, now can you?"
    textbox_close_92
    actor_set_pose_114     0xD, 1, 7, 0
    actor_emote_81         0xB, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 3, 0
    say_93                 0xC, 0x186, 0x149    ;= "L... Let's just go see how the situation is over there! Hurry up, you two!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xD, 1, 3, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_place_77         0xD, -1, 0x6A, 0x2000, 0
    actor_place_77         0xB, -1, 0x6A, 0x2000, 0
    actor_place_77         0xC, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xC, -1, 0x6B, 0x2000, 0
    actor_place_77         0xC, -1, 0x6B, 0x2000, 0
    actor_place_77         0xB, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    music_play_41          -1    ;= "stop"
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0x150    ;= "A place no one returns from... What do they mean by that? And what they said about ridding the Digital World of unneeded stuff. What exactly are they planning?"
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x151    ;= "I don't know, but... I'm getting an awful feeling about it. They gave us so much information so suddenly like that. The reason behind the Defrag... Beings called Selectors..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    actor_emote_81         8, 1, 0
    actor_emote_81         9, 1, 0
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x152    ;= "Anyway, we've found the DigiShip, we'd better contact the DigiBase."
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x195, 0x153    ;= "...Oh, ^P, I'm glad... it connected! Right now a virus has... entered the DigiBase... The situation's gone downhill..."
    textbox_close_92
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_place_77         9, -1, 0x6F, 0x2000, 0
    actor_place_77         0xA, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x195, 0x154    ;= "... ^P please... return here as quickly as you can... ... ...I've got... ... ... a.. ... bad... ... ... feeli... ... ... ... ... ..."
    textbox_close_92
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
    warp_70                0x17, 0, 0    ;= "Digibase Front, map 1103"
    ret_7
L1FC0:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6E, 0, 9, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6F, 0, 0xA, 0x181, 3, 0, 7, 2, 0, 0, 0
    flag_set_45            0x4B2    ;= "got: Crash Site Address"
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x175    ;= "Connection was lost so suddenly. I wonder what happened? C-could it be... Everyone's already been..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x176    ;= "Don't say that! There's no way something like that can happen!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x177    ;= "A... anyway... We'd better hurry and return to the DigiBase. Enter the location of the DigiShip into your Digivice!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x360, 1    ;= "Crash Site Address"
    say_93                 0, 0, 0x178    ;= "Obtained Key Item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_pose_114     8, 1, 4, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x179    ;= "I'm starting to get a bad feeling... Let's hurry back right away!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         9, -1, 0x64, 0x1000, 0
    actor_place_77         0xA, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
    ret_7
L23A4:
    layers_show_88         3, 0x1F
    music_play_41          -1    ;= "stop"
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6E, 0, 9, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6F, 0, 0xA, 0x181, 3, 0, 7, 2, 0, 0, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    var_set_19             0, 0
    spawn_slot_22          0, L26D0
    sound_play_43          0x5A    ;= "se322"
    sound_wait_44          0x5A    ;= "se322"
    wait_frames_11         5
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    party_heal_138
    music_play_41          0x14    ;= "bm200: prairie and coast"
    var_set_19             0, 1
    wait_frames_11         0x78
    slot_stop_26           0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x34, -1, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x707    ;= "Hang in there, ^P. Are you okay?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x708    ;= "We have nothing to worry about, ^P. We know you can do it!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_place_77         9, -1, 0x64, 0x1000, 0
    actor_place_77         0xA, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    flag_clear_46          0x68    ;= "back after a lost battle"
    actor_remove_83        8, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
    ret_7
L26D0:
    image_show_68          0, 1, 0x12, 0xF
L26E4:
    parent_var_get_29      0, 0
    if_var_21              L2700, 0, 0
L2700:
    if_var_21              L2994, 0, 1
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 2, 0, 0xB
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 4, 0, 0xA
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 6, 0, 9
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 8, 0, 8
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0xA, 0, 7
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0xC, 0, 6
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0xE, 0, 5
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0x10, 0, 4
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0x12, 0, 3
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0x14, 0, 2
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0x16, 0, 1
    wait_frames_11         4
    image_show_part_89     0, 1, -1, 0, 0, 0, 0x20, 0x18, 0, 0
    wait_frames_11         4
    image_show_68          0, 1, -1, 0
L2994:
    wait_frames_11         0
    jump_1                 L26E4
L29A4:
    exit_0
L29A8:
    if_flag_47             L29D8, 0x7D3, 0
    if_facing_115          L29D8, 0, 7, 0
    set_handler_55         L29DC
    run_handler_56
L29D8:
    exit_0
L29DC:
    control_off_58
    sound_play_43          0x20    ;= "se109: chest opens"
    actor_set_frame_79     0x1B, 2, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 1, -1, 0
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0xD, 3    ;= "Paralysis Heal"
    say_93                 0, 0, 0x7E8    ;= "Obtained consumable items! ^i ×^n"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x7D3
    flag_set_45            0x7D4
    control_on_57
    ret_7
L2A88:
    set_handler_55         L2A94
    exit_0
L2A94:
    call_6                 L2D30
    map_unload_51          0
    warp_70                0x1C, 2, 0    ;= "Patch Prairie, map 2001"
L2AB4:
    set_handler_55         L2AC0
    exit_0
L2AC0:
    call_6                 L2D30
    map_unload_51          0
    warp_70                0x28, 0, 0    ;= "Login Mountain, map 2044"
L2AE0:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L2AF8:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L2B98, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L2B78, 0, 0
    digireport_175         1
    jump_5                 L2B80
L2B78:
    digireport_175         0
L2B80:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L2B98:
    wait_frames_11         0
    jump_1                 L2AF8
L2BA8:
    set_handler_55         L2BB4
    exit_0
L2BB4:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L2BF8, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L2C08
L2BF8:
    control_on_57
    set_handler_55         0
    ret_7
L2C08:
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
    spawn_slot_22          0, L5BFC
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L2D30
    if_flag_47             L2D08, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L2D08:
    if_flag_47             L2D30, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L2D30:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2D4C:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2D80:
    set_handler_55         L2D8C
    exit_0
L2D8C:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L331C, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L3254, 0x577, 1
    if_flag_47             L3254, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L3254:
    if_flag_47             L32F4, 0x453, 0    ;= "story finished"
    if_flag_47             L328C, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L328C:
    if_flag_47             L32B4, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L32B4:
    if_flag_47             L32DC, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L32DC:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L32F4:
    if_flag_47             L331C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L331C:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L3340:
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
    if_var_21              L342C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L342C:
    if_var_21              L3468, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3468:
    if_var_21              L3560, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4584
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L408C
L3560:
    set_handler_55         0
    ret_7
L356C:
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
    if_var_21              L3658, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3658:
    if_var_21              L3828, 0x5000, -1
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
    spawn_slot_22          0, L45C4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L37F8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L37D0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L37D0:
    if_flag_47             L37F8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L37F8:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L408C
L3828:
    set_handler_55         0
    ret_7
L3834:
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
    if_var_21              L3920, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3920:
    if_var_21              L3AF0, 0x5000, -1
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
    spawn_slot_22          0, L4604
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3AC0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3A98, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3A98:
    if_flag_47             L3AC0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3AC0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L408C
L3AF0:
    set_handler_55         0
    ret_7
L3AFC:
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
    if_var_21              L3BE8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3BE8:
    if_var_21              L3DB8, 0x5000, -1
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
    spawn_slot_22          0, L4644
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3D88, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3D60, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3D60:
    if_flag_47             L3D88, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3D88:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L408C
L3DB8:
    set_handler_55         0
    ret_7
L3DC4:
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
    if_var_21              L3EB0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3EB0:
    if_var_21              L4080, 0x5000, -1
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
    spawn_slot_22          0, L4644
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4050, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4028, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4028:
    if_flag_47             L4050, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4050:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L408C
L4080:
    set_handler_55         0
    ret_7
L408C:
    var_set_19             1, 0
    music_save_97
    if_var_21              L40C4, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L40C4:
    if_var_21              L40EC, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L40EC:
    field_screen_153       0, 0
    if_var_21              L4138, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L4138:
    if_var_21              L4198, 1, 0
    if_flag_47             L4170, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4170:
    if_flag_47             L4198, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4198:
    if_var_21              L41C0, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L41C0:
    if_var_21              L41E8, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L41E8:
    if_var_21              L4210, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L4210:
    if_var_21              L4238, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L4238:
    if_var_21              L4260, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L4260:
    if_var_21              L4288, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L4288:
    if_var_21              L42B0, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L42B0:
    if_var_21              L42D8, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L42D8:
    if_var_21              L4300, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L4300:
    if_var_21              L4328, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L4328:
    if_var_21              L4350, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L4350:
    if_var_21              L4378, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L4378:
    if_var_21              L43A0, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L43A0:
    if_var_21              L43C8, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L43C8:
    if_var_21              L43F0, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L43F0:
    if_var_21              L4418, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L4418:
    if_var_21              L4440, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L4440:
    if_var_21              L4468, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L4468:
    if_var_21              L4490, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L4490:
    if_var_21              L44B8, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L44B8:
    if_var_21              L44E0, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L44E0:
    if_var_21              L4508, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L4508:
    if_var_21              L4530, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L4530:
    if_var_21              L4558, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L4558:
    if_var_21              L4580, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L4580:
    ret_7
L4584:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L45C4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4604:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4644:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4684:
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
L475C:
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
L4834:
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
L490C:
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
L49E4:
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
L4ABC:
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
L4B94:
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
L4C6C:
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
L4D44:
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
L4E1C:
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
L4EF4:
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
L4FCC:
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
L50A4:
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
L5238:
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
L53CC:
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
    spawn_slot_22          0, L54C8
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L54C8:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5504:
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
    spawn_slot_22          0, L5600
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5600:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L563C:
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
    spawn_slot_22          0, L58A4
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L58A4:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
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
    spawn_slot_22          0, L5B48
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5B48:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L5B84:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L5BC0:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L5BFC:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5C4C:
    exit_0
.data
.points  ; id, x, y
    .point 600, 432, 280
    .point 111, 464, 136
    .point 110, 496, 152
    .point 109, 432, 168
    .point 108, 688, 264
    .point 107, 528, 184
    .point 106, 576, 160
    .point 101, 512, 160
    .point 100, 480, 144
    .point 102, 448, 128
    .point 105, 544, 144
    .point 104, 480, 112
    .point 103, 512, 128
    .point 1, 592, 440
    .point 0, 96, 400
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 2,  464, 168,  448, 176,  416, 160,  432, 152
    .area 1,  576, 464,  545, 480,  512, 464,  544, 448
    .area 0,  80, 376,  49, 392,  16, 376,  48, 360
