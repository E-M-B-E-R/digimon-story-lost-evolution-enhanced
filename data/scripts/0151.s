; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6E54, 0x6EA4, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x9B, 0, 0
    music_play_41          0xE    ;= "bm106: South City and North City"
    menu_script_69         L3DAC
    stage_trigger_99       -1, L3F84
    call_6                 L0210
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L3F50
    goto_10                L3CE4
L008C:
    actor_spawn_53         0x64, L1530, 0x12, 0x21D, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, L0250, 0x13, 0x21E, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, L1BB8, 0x14, 0x21F, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L2240, 0x15, 0x220, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L28C8, 0x16, 0x23C, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, L2F50, 0x17, 0x23D, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, L35D8, 0x18, 0x23E, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, L07F8, 0x19, 0x221, 5, 1, 7, 2, 0, 0, 0
    ret_7
L0210:
    area_trigger_52        0, L3C60, 1, 0
    area_trigger_52        1, L3C8C, 1, 0
    area_trigger_52        2, L3CB8, 1, 0
    ret_7
L0250:
    if_flag_47             L028C, 0x451, 1    ;= "story part 4"
    if_flag_47             L028C, 0x500, 1
    if_flag_47             L028C, 0x501, 0
    set_handler_55         L04A8
    run_handler_56
L028C:
    if_flag_47             L02C8, 0x451, 1    ;= "story part 4"
    if_flag_47             L02C8, 0x502, 1
    if_flag_47             L02C8, 0x50C, 0
    set_handler_55         L0DA0
    run_handler_56
L02C8:
    if_flag_47             L0304, 0x451, 1    ;= "story part 4"
    if_flag_47             L0304, 0x50C, 1
    if_flag_47             L0304, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L0E00
    run_handler_56
L0304:
    if_flag_47             L0340, 0x451, 1    ;= "story part 4"
    if_flag_47             L0340, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0340, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L0E60
    run_handler_56
L0340:
    if_flag_47             L037C, 0x451, 1    ;= "story part 4"
    if_flag_47             L037C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L037C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L0EC0
    run_handler_56
L037C:
    if_flag_47             L03B8, 0x451, 1    ;= "story part 4"
    if_flag_47             L03B8, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L03B8, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L0F20
    run_handler_56
L03B8:
    if_flag_47             L03E4, 0x451, 1    ;= "story part 4"
    if_flag_47             L03E4, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L0F80
    run_handler_56
L03E4:
    if_flag_47             L0400, 0x452, 1    ;= "story part 5"
    set_handler_55         L0FE0
    run_handler_56
L0400:
    if_flag_47             L043C, 0x453, 1    ;= "story finished"
    if_flag_47             L043C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L043C, 0xB36, 0
    set_handler_55         L1040
    run_handler_56
L043C:
    if_flag_47             L0478, 0x453, 1    ;= "story finished"
    if_flag_47             L0478, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0478, 0xB36, 1
    set_handler_55         L10A8
    run_handler_56
L0478:
    if_flag_47             L04A4, 0x453, 1    ;= "story finished"
    if_flag_47             L04A4, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1108
    run_handler_56
L04A4:
    exit_0
L04A8:
    flag_set_45            0x501
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_set_pose_114     0x13, 3, -1, 0
    wait_frames_11         0xA
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    actor_face_actor_106   0x13, 0, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x21E, 0x429    ;= "To purposefully select me out of all the Numemon, nume... Do you wanna get hurt that badly, eh, nume?!"
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    actor_emote_81         0, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x21E, 0x42A    ;= "As you wish! I'll defeat you with my most powerful technique, nume!"
    textbox_close_92
    actor_set_pose_114     0x13, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x6D, -1, 0x6E, -1, -1    ;= "Numemon" | "-" | "Moonmon" | "-" | "-"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x19
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L0720, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x501
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L0720:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x502
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x21E, 0x42B    ;= "I was the one who got hurt, nume! This isn't how it's supposed to go! I won't forget this, nume!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    party_actors_place_125
    control_on_57
    ret_7
L07F8:
    if_flag_47             L0834, 0x451, 1    ;= "story part 4"
    if_flag_47             L0834, 0x500, 1
    if_flag_47             L0834, 0x503, 0
    set_handler_55         L0A50
    run_handler_56
L0834:
    if_flag_47             L0870, 0x451, 1    ;= "story part 4"
    if_flag_47             L0870, 0x50C, 0
    if_flag_47             L0870, 0x504, 1
    set_handler_55         L1168
    run_handler_56
L0870:
    if_flag_47             L08AC, 0x451, 1    ;= "story part 4"
    if_flag_47             L08AC, 0x50C, 1
    if_flag_47             L08AC, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L11C8
    run_handler_56
L08AC:
    if_flag_47             L08E8, 0x451, 1    ;= "story part 4"
    if_flag_47             L08E8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L08E8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1228
    run_handler_56
L08E8:
    if_flag_47             L0924, 0x451, 1    ;= "story part 4"
    if_flag_47             L0924, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0924, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1288
    run_handler_56
L0924:
    if_flag_47             L0960, 0x451, 1    ;= "story part 4"
    if_flag_47             L0960, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0960, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L12E8
    run_handler_56
L0960:
    if_flag_47             L098C, 0x451, 1    ;= "story part 4"
    if_flag_47             L098C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L1348
    run_handler_56
L098C:
    if_flag_47             L09A8, 0x452, 1    ;= "story part 5"
    set_handler_55         L13A8
    run_handler_56
L09A8:
    if_flag_47             L09E4, 0x453, 1    ;= "story finished"
    if_flag_47             L09E4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L09E4, 0xB3C, 0
    set_handler_55         L1408
    run_handler_56
L09E4:
    if_flag_47             L0A20, 0x453, 1    ;= "story finished"
    if_flag_47             L0A20, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L0A20, 0xB3C, 1
    set_handler_55         L1470
    run_handler_56
L0A20:
    if_flag_47             L0A4C, 0x453, 1    ;= "story finished"
    if_flag_47             L0A4C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L14D0
    run_handler_56
L0A4C:
    exit_0
L0A50:
    flag_set_45            0x503
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_set_pose_114     0x19, 3, -1, 0
    wait_frames_11         0xA
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    actor_face_actor_106   0x19, 0, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x19, 4, -1, 0
    say_93                 0x19, 0x221, 0x42C    ;= "There are both Numemon who fight and those who don't, nume. Do you know why that is, nume?"
    textbox_close_92
    actor_set_pose_114     0x19, 3, -1, 0
    actor_emote_81         0, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x19, 4, -1, 0
    say_93                 0x19, 0x221, 0x42D    ;= "There probably isn't a difference. I just zoned out for a bit, nume. And now I've decided! I'm gonna fight you, right here and now!"
    textbox_close_92
    actor_set_pose_114     0x19, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, -1, 0x6F, -1, 0x70    ;= "-" | "-" | "Numemon" | "-" | "Chibomon"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x19
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L0CC8, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x503
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L0CC8:
    image_show_68          1, 0, 0x10, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x504
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x19, 4, -1, 0
    say_93                 0x19, 0x221, 0x42E    ;= "That wasn't as scary or painful as I expected, nume! Remember this! Next time we fight, nume... I'll have become much stronger, nume!"
    textbox_close_92
    actor_set_pose_114     0x19, 1, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    party_actors_place_125
    control_on_57
    ret_7
L0DA0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xD41    ;= "Winning or losing, that doesn't matter. You're making progress, that's the most important thing. That's good, right?! That's it for now. Go out and do as you please!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L0E00:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xD42    ;= "So the Local Champion has accepted defeat?! ... I see, nume... Then we have no other option but to accept it as well, nume."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L0E60:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xD43    ;= "So you ranked up Bronze? Many long to do the same... You went and did it over at the DigiColosseum, huh? I felt so irritated, but now I somehow feel relieved, nume. It makes sense now, for me to lose to such a Tamer."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L0EC0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xD44    ;= "Wait, nume... You're a Silver Tamer now?! Hmmm... well, to get that far was inevitable, nume! After all, you beat Tres, nume!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L0F20:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xD45    ;= "What's this?! You're a Gold Tamer now?! You sure are strong, nume! But don't go getting carried away, now! You're ranking up too quickly, nume! Come on, give me some of that talent!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L0F80:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xD46    ;= "What? The DigiColosseum was attacked by the Selectors? Don't tell me the Bandits were there, nume?! They were?! But then do you know what happened to them?! If you don't know, then sorry! Hurry and get on the case, nume!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L0FE0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xEA3    ;= "You're going to save all the kidnapped Tamers, nume? Well, as a Platinum Tamer, that was an obvious outcome! Oh, and about you becoming a Platinum Tamer... Everyone knew you'd reach that rank someday!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1040:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xF4C    ;= "Don't get carried away now, what with everyone praising you, nume! It's still way too early for you to be making such a smug face! 250 million years too early, nume! You should start all over, beginning at the planktonic stage, nume."
    textbox_close_92
    flag_set_45            0xB36
    actor_set_pose_114     0x13, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L10A8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xF4D    ;= "......... I understand now, nume. No matter what people say, no matter what people think, You really are our savior, nume."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1108:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x21E, 0xF4E    ;= "Legend Tamer? Who cares about that, nume. Who you are, where you came from, none of that matters to us, nume. To us Numemon you're simply a Tamer. But... ......... We're thankful that you saved us, and the Bandits, nume."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L1168:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xD6A    ;= "It doesn't matter whether we win or lose, nume! We already decided we won't run away again, nume! Why, you ask? That's simple. There's nowhere left to run to, nume!"
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L11C8:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xD6B    ;= "The Local Champion sure was strong, wasn't she, nume? Of course, it was obvious, nume. That person... Is our pride and joy, nume!"
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1228:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xD6C    ;= "Putting aside the Bronze thing, you madei t to the DigiColosseum? You have some talent, nume... I feel beyond jealous... It's kinda exhausting, nume..."
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1288:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xD6D    ;= "'I'm a Silver Tamer now'... You say that so casually, nume... Do you know how many Tamers achieve that rank, nume...? And do you know how irritating it is to have you brag in our faces?"
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L12E8:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xD6E    ;= "...*Cough*! I... I see... you're a Gold Tamer, now, nume? It's too frustrating... I almost attacked you, nume..."
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1348:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xD6F    ;= "......... ......... We knew something would happen at the DigiColosseum, nume. But us and the Bandits knew from the very start. That's why that person decided to leave the Numemon here. Because we're not strong enough, nume."
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L13A8:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xEA9    ;= "...So you're off to fight the Selectors... The Union knew this would happen from the very beginning... That's why they gave you the title of Platinum Tamer. Whether that means it was a trap, or it represented their expectation..."
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1408:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xF5E    ;= "I've heard all sorts of rumors about you, ^P. That you stopped the Digital World from becoming one, nume. Though whether that's a good thing or not... I have no idea, nume."
    textbox_close_92
    flag_set_45            0xB3C
    actor_set_pose_114     0x19, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1470:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xF5F    ;= "To bring the world together as one, The Selectors made use of strong Digimon, As well as turning Tamers into Erasers, nume... It's just horrible... It'd be all over if they erased us weak Numemon, nume..."
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L14D0:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x221, 0xF60    ;= "Congratulations on becoming a Legend Tamer. So you've finally become legendary, nume. Though you're quite young for a legend."
    textbox_close_92
    actor_set_pose_114     0x19, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1530:
    if_flag_47             L156C, 0x451, 1    ;= "story part 4"
    if_flag_47             L156C, 0x50C, 0
    if_flag_47             L156C, 0xAEC, 0
    set_handler_55         L1788
    run_handler_56
L156C:
    if_flag_47             L15A8, 0x451, 1    ;= "story part 4"
    if_flag_47             L15A8, 0x50C, 0
    if_flag_47             L15A8, 0xAEC, 1
    set_handler_55         L17F0
    run_handler_56
L15A8:
    if_flag_47             L15E4, 0x451, 1    ;= "story part 4"
    if_flag_47             L15E4, 0x50C, 1
    if_flag_47             L15E4, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1850
    run_handler_56
L15E4:
    if_flag_47             L1620, 0x451, 1    ;= "story part 4"
    if_flag_47             L1620, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1620, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L18B0
    run_handler_56
L1620:
    if_flag_47             L165C, 0x451, 1    ;= "story part 4"
    if_flag_47             L165C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L165C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1910
    run_handler_56
L165C:
    if_flag_47             L1698, 0x451, 1    ;= "story part 4"
    if_flag_47             L1698, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1698, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1970
    run_handler_56
L1698:
    if_flag_47             L16C4, 0x451, 1    ;= "story part 4"
    if_flag_47             L16C4, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L19D0
    run_handler_56
L16C4:
    if_flag_47             L16E0, 0x452, 1    ;= "story part 5"
    set_handler_55         L1A30
    run_handler_56
L16E0:
    if_flag_47             L171C, 0x453, 1    ;= "story finished"
    if_flag_47             L171C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L171C, 0xB35, 0
    set_handler_55         L1A90
    run_handler_56
L171C:
    if_flag_47             L1758, 0x453, 1    ;= "story finished"
    if_flag_47             L1758, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1758, 0xB35, 1
    set_handler_55         L1AF8
    run_handler_56
L1758:
    if_flag_47             L1784, 0x453, 1    ;= "story finished"
    if_flag_47             L1784, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1B58
    run_handler_56
L1784:
    exit_0
L1788:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD3A    ;= "Hey... Do you know my Tamer? We promised to meet here on Graphics Board Continent, but... I wonder where they went..."
    textbox_close_92
    flag_set_45            0xAEC
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L17F0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD3B    ;= "As I thought, nume... My Tamer has been erased, too..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1850:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD3C    ;= "So you beat the Local Champion... I see, you're not one to be taken lightly, nume... You must be skilled to be able to defeat that person..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L18B0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD3D    ;= "You became a Bronze Tamer, nume? You mean to say you entered the Championship...? Then what are you doing wandering around here??"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1910:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD3E    ;= "You're a Silver Tamer, now? What are you doing here, then? If you have time to be messing around in Numemon City... Then you should battle! Fight and aim for a higher rank, nume!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1970:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD3F    ;= "You're a Gold Tamer...? That's some impressive talent... So you weren't just some ordinary Tamer, nume... Since you're not, you have to work harder than everyone else. As a talented person, that's your responsibility!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L19D0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xD40    ;= "What? The Union's Tamers and Digimon were all wiped out?! ...Hmph! Don't say such stupid things! You're still here, aren't you, nume?! So long as you're still here, even if everyone else is gone... You can't call that being 'Wiped out', nume!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A30:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xEA2    ;= "So long as we have a Platinum Tamer, I know things'll work out! I'm sure all the kidnapped Tamers are waiting, knowing that! Hurry and go get them, nume!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A90:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xF49    ;= "So it was you who saved the Digital World after all, huh? There's no doubt that what you did was a good thing, nume. No offence, but the fact it was you who did it is kinda boring... I was hoping the Bandits would be the ones to save the world, nume."
    textbox_close_92
    flag_set_45            0xB35
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1AF8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xF4A    ;= "You did well, nume. You really worked hard, nume. Thank you for that, nume."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B58:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x21D, 0xF4B    ;= "You became a Legend Tamer, nume? That's no easy feat huh? Well done, nume."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1BB8:
    if_flag_47             L1BF4, 0x451, 1    ;= "story part 4"
    if_flag_47             L1BF4, 0x50C, 0
    if_flag_47             L1BF4, 0xAED, 0
    set_handler_55         L1E10
    run_handler_56
L1BF4:
    if_flag_47             L1C30, 0x451, 1    ;= "story part 4"
    if_flag_47             L1C30, 0x50C, 0
    if_flag_47             L1C30, 0xAED, 1
    set_handler_55         L1E78
    run_handler_56
L1C30:
    if_flag_47             L1C6C, 0x451, 1    ;= "story part 4"
    if_flag_47             L1C6C, 0x50C, 1
    if_flag_47             L1C6C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1ED8
    run_handler_56
L1C6C:
    if_flag_47             L1CA8, 0x451, 1    ;= "story part 4"
    if_flag_47             L1CA8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L1CA8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1F38
    run_handler_56
L1CA8:
    if_flag_47             L1CE4, 0x451, 1    ;= "story part 4"
    if_flag_47             L1CE4, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1CE4, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1F98
    run_handler_56
L1CE4:
    if_flag_47             L1D20, 0x451, 1    ;= "story part 4"
    if_flag_47             L1D20, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1D20, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1FF8
    run_handler_56
L1D20:
    if_flag_47             L1D4C, 0x451, 1    ;= "story part 4"
    if_flag_47             L1D4C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L2058
    run_handler_56
L1D4C:
    if_flag_47             L1D68, 0x452, 1    ;= "story part 5"
    set_handler_55         L20B8
    run_handler_56
L1D68:
    if_flag_47             L1DA4, 0x453, 1    ;= "story finished"
    if_flag_47             L1DA4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1DA4, 0xB37, 0
    set_handler_55         L2118
    run_handler_56
L1DA4:
    if_flag_47             L1DE0, 0x453, 1    ;= "story finished"
    if_flag_47             L1DE0, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1DE0, 0xB37, 1
    set_handler_55         L2180
    run_handler_56
L1DE0:
    if_flag_47             L1E0C, 0x453, 1    ;= "story finished"
    if_flag_47             L1E0C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L21E0
    run_handler_56
L1E0C:
    exit_0
L1E10:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD47    ;= "Yo, nume! I can't hear youuu! I SAID YO, NUME! What's with that sour face?"
    textbox_close_92
    flag_set_45            0xAED
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1E78:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD48    ;= "With determination, passion and pride! That's how we Numemon learned to survive, nume!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1ED8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD49    ;= "Yo, nume! Nu nu nu nu?! I really can't believe you beat the Local Champion... But since we got the message, I have no choice but to believe it... Hrrrmph!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F38:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD4A    ;= "Yo, nume! What're you going on about? Bronze Tamers aren't that rare, you know! The Tamers who took care of us... Their ranks are even higher than mere Bronze, nume! Hyaaah!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F98:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD4B    ;= "Yo, nume! So you're Silver rank, now! If you think that'd freak us out, you're so wrong, nume! Our Tamers have a much higher rank than that! You've got a long way to go!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1FF8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD4C    ;= "Yo, nume! You look as arrogant as always! How cheeky of you to rank up to Gold, nume! Our Tamers have that rank, too! Still, that's quite impressive. Great job! Way to go!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2058:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xD4D    ;= "Yo, nume! Why do you look so gloomy? The Tamers and Digimon were taken from the DigiColosseum?! Then what are you doing messing around out here?! You're the number one Tamer in the Digital World now, nume! If you're not gonna fight now, then when will you?! Go now and wreck those Selectors, nume!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L20B8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xEA4    ;= "Hey, nume! You've got a veteran look about you, nume! I'm not at all surprised that you've become a Platinum Tamer! You can surely stand up to the Selectors, now! Go on! Make them pay!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2118:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xF4F    ;= "Hey there, nume! You did great out there, nume! Defeating the Selectors, saving our comrades, nume! There couldn't have been a better outcome, nume! Alright! Yeah! Great job!"
    textbox_close_92
    flag_set_45            0xB37
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2180:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xF50    ;= "I know we Numemon have said a lot of harsh things, but... Deep down, we always knew you could do it♪"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L21E0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x21F, 0xF51    ;= "Legend Tamer? Congratulations on that, nume... But are you still out here looking for a fight...? There's no one else who can hope to stand up to you, nume."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2240:
    if_flag_47             L227C, 0x451, 1    ;= "story part 4"
    if_flag_47             L227C, 0x50C, 0
    if_flag_47             L227C, 0xAEE, 0
    set_handler_55         L2498
    run_handler_56
L227C:
    if_flag_47             L22B8, 0x451, 1    ;= "story part 4"
    if_flag_47             L22B8, 0x50C, 0
    if_flag_47             L22B8, 0xAEE, 1
    set_handler_55         L2500
    run_handler_56
L22B8:
    if_flag_47             L22F4, 0x451, 1    ;= "story part 4"
    if_flag_47             L22F4, 0x50C, 1
    if_flag_47             L22F4, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L2560
    run_handler_56
L22F4:
    if_flag_47             L2330, 0x451, 1    ;= "story part 4"
    if_flag_47             L2330, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L2330, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L25C0
    run_handler_56
L2330:
    if_flag_47             L236C, 0x451, 1    ;= "story part 4"
    if_flag_47             L236C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L236C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L2620
    run_handler_56
L236C:
    if_flag_47             L23A8, 0x451, 1    ;= "story part 4"
    if_flag_47             L23A8, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L23A8, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2680
    run_handler_56
L23A8:
    if_flag_47             L23D4, 0x451, 1    ;= "story part 4"
    if_flag_47             L23D4, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L26E0
    run_handler_56
L23D4:
    if_flag_47             L23F0, 0x452, 1    ;= "story part 5"
    set_handler_55         L2740
    run_handler_56
L23F0:
    if_flag_47             L242C, 0x453, 1    ;= "story finished"
    if_flag_47             L242C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L242C, 0xB38, 0
    set_handler_55         L27A0
    run_handler_56
L242C:
    if_flag_47             L2468, 0x453, 1    ;= "story finished"
    if_flag_47             L2468, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2468, 0xB38, 1
    set_handler_55         L2808
    run_handler_56
L2468:
    if_flag_47             L2494, 0x453, 1    ;= "story finished"
    if_flag_47             L2494, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L2868
    run_handler_56
L2494:
    exit_0
L2498:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD4E    ;= "Huh? You... Are you a Tamer, nume? Wow! It's been a while since we've seen a Tamer around here!"
    textbox_close_92
    flag_set_45            0xAEE
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2500:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD4F    ;= "This place is Numemon City. It's full of Numemon only, nume. What could a Tamer like you want here? Did you come here to pick a fight or something, nume?"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2560:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD50    ;= "Whoa! I can't believe it, nume! You've earned my respect! I mean, you managed to defeat the Local Champion, nume??! But keep this in mind... A Numemon never forgets a grudge, nume."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L25C0:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD51    ;= "Uwah! You're a Bronze Tamer now, nume?! No wonder, after all, you're the one who made enemies of the Numemon and wrought havoc on Numemon City, nume♪"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2620:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD52    ;= "Whether you're Silver or Gold, that doesn't matter. Those who defeat the Champion are enemies of the Numemon. Well, if you become the World Champion... Then we Numemon will accept you."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2680:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD53    ;= "Whether you're Silver or Gold, that doesn't matter. Those who defeat the Champion are enemies of the Numemon. Well, if you become the World Champion... Then we Numemon will accept you."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L26E0:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xD54    ;= "Heeeh, you've become the World Champion...? I won't say more than 'awesome', but I respect you, seriously, nume. Do you plan to attack the Selectors now? Then allow me to call you brother from now on, nume!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2740:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xEA5    ;= "Ah, the World Champion! Incredible job! I'm going to call you my brother from now on, nume! Now you're about to fight the Selectors, you say, nume?! And all by yourself?! That's truly incredible, nume! You never cease to impress me!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L27A0:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xF52    ;= "Oh! If it isn't the brand new savior of the Digital World, nume! Despite that title, I'm still going to call you brother! I knew you'd go and defeat the Selectors with ease, nume! Ain't that cool! Super cool! Heh, my excitement level has doubled, nume!"
    textbox_close_92
    flag_set_45            0xB38
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2808:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xF53    ;= "Rumor has it you're aiming to become a Legend Tamer, nume. Is that true? ...It is, nume?! In that case, is it also true, That a Legend Tamer needs a statue erected at the library?"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2868:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x220, 0xF54    ;= "Whoa... you became a Legend Tamer, nume?! You do suddenly give off the feeling of being a well travelled individual! What do you say I get to erecting that statue at the library, nume?"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L28C8:
    if_flag_47             L2904, 0x451, 1    ;= "story part 4"
    if_flag_47             L2904, 0x50C, 0
    if_flag_47             L2904, 0xAEF, 0
    set_handler_55         L2B20
    run_handler_56
L2904:
    if_flag_47             L2940, 0x451, 1    ;= "story part 4"
    if_flag_47             L2940, 0x50C, 0
    if_flag_47             L2940, 0xAEF, 1
    set_handler_55         L2B88
    run_handler_56
L2940:
    if_flag_47             L297C, 0x451, 1    ;= "story part 4"
    if_flag_47             L297C, 0x50C, 1
    if_flag_47             L297C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L2BE8
    run_handler_56
L297C:
    if_flag_47             L29B8, 0x451, 1    ;= "story part 4"
    if_flag_47             L29B8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L29B8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L2C48
    run_handler_56
L29B8:
    if_flag_47             L29F4, 0x451, 1    ;= "story part 4"
    if_flag_47             L29F4, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L29F4, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L2CA8
    run_handler_56
L29F4:
    if_flag_47             L2A30, 0x451, 1    ;= "story part 4"
    if_flag_47             L2A30, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L2A30, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L2D08
    run_handler_56
L2A30:
    if_flag_47             L2A5C, 0x451, 1    ;= "story part 4"
    if_flag_47             L2A5C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L2D68
    run_handler_56
L2A5C:
    if_flag_47             L2A78, 0x452, 1    ;= "story part 5"
    set_handler_55         L2DC8
    run_handler_56
L2A78:
    if_flag_47             L2AB4, 0x453, 1    ;= "story finished"
    if_flag_47             L2AB4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2AB4, 0xB39, 0
    set_handler_55         L2E28
    run_handler_56
L2AB4:
    if_flag_47             L2AF0, 0x453, 1    ;= "story finished"
    if_flag_47             L2AF0, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L2AF0, 0xB39, 1
    set_handler_55         L2E90
    run_handler_56
L2AF0:
    if_flag_47             L2B1C, 0x453, 1    ;= "story finished"
    if_flag_47             L2B1C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L2EF0
    run_handler_56
L2B1C:
    exit_0
L2B20:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD55    ;= "Nume Nume Numeme♪ Nume Numeme♪"
    textbox_close_92
    flag_set_45            0xAEF
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2B88:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD56    ;= "...Whip!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2BE8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD57    ;= "Whiiips... Ow... my head hurts, nume... Please don't try to talk to me about complex stuff right now..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2C48:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD58    ;= "...B-bronze?! ......... So you made it to the DigiColosseum, nume... Then it's only natural we lost to you..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2CA8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD59    ;= "...Silver?! You're a Silver Tamer now?! What's with that incredibly fast rise in rank?!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2D08:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD5A    ;= "...What?! You're a Gold Tamer now, nume?! Why the heck are you bragging about pointless stuff?! I'll never acknowledge you, nume! I'm not listening to you, nume!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2D68:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xD5B    ;= "I know what happened at the DigiColosseum... But I didn't want to know... I refuse to believe it!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2DC8:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xEA6    ;= "Not only are you going to take on the Selectors... But you're doing it all alone? You're unbelieveable, you know!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2E28:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xF55    ;= "This is just between us, but... That 'big sister' Numemon... She's no 'big sister', but instead just a plain old 'mother', yeah...? I get it, but there's no need to go telling everyone about it, nume. If she wants to be called 'big sister', then let her be. That's the unspoken rule here in Numemon City, nume... That's just how it is..."
    textbox_close_92
    flag_set_45            0xB39
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2E90:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xF56    ;= "From now on, instead of calling me 'Number 1'... I'd like you to refer to me as 'Revolution'! ...What, you're saying it doesn't sound right, nume?!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2EF0:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x23C, 0xF57    ;= "What's with all this talk about becoming a Legend, nume? When I think of an incredible and unique legend... I certainly don't think of a squishy pipsqueak like you, nume!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2F50:
    if_flag_47             L2F8C, 0x451, 1    ;= "story part 4"
    if_flag_47             L2F8C, 0x50C, 0
    if_flag_47             L2F8C, 0xAF0, 0
    set_handler_55         L31A8
    run_handler_56
L2F8C:
    if_flag_47             L2FC8, 0x451, 1    ;= "story part 4"
    if_flag_47             L2FC8, 0x50C, 0
    if_flag_47             L2FC8, 0xAF0, 1
    set_handler_55         L3210
    run_handler_56
L2FC8:
    if_flag_47             L3004, 0x451, 1    ;= "story part 4"
    if_flag_47             L3004, 0x50C, 1
    if_flag_47             L3004, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L3270
    run_handler_56
L3004:
    if_flag_47             L3040, 0x451, 1    ;= "story part 4"
    if_flag_47             L3040, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L3040, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L32D0
    run_handler_56
L3040:
    if_flag_47             L307C, 0x451, 1    ;= "story part 4"
    if_flag_47             L307C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L307C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L3330
    run_handler_56
L307C:
    if_flag_47             L30B8, 0x451, 1    ;= "story part 4"
    if_flag_47             L30B8, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L30B8, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L3390
    run_handler_56
L30B8:
    if_flag_47             L30E4, 0x451, 1    ;= "story part 4"
    if_flag_47             L30E4, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L33F0
    run_handler_56
L30E4:
    if_flag_47             L3100, 0x452, 1    ;= "story part 5"
    set_handler_55         L3450
    run_handler_56
L3100:
    if_flag_47             L313C, 0x453, 1    ;= "story finished"
    if_flag_47             L313C, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L313C, 0xB3A, 0
    set_handler_55         L34B0
    run_handler_56
L313C:
    if_flag_47             L3178, 0x453, 1    ;= "story finished"
    if_flag_47             L3178, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L3178, 0xB3A, 1
    set_handler_55         L3518
    run_handler_56
L3178:
    if_flag_47             L31A4, 0x453, 1    ;= "story finished"
    if_flag_47             L31A4, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L3578
    run_handler_56
L31A4:
    exit_0
L31A8:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD5C    ;= "We are Team Numemon and we will never give up! But we're just taking a tiiiny break right now, nume!"
    textbox_close_92
    flag_set_45            0xAF0
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3210:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD5D    ;= "Please wait, nume! Wait for me, nume!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3270:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD5E    ;= "The Champion has been defeated?! Numemememe... I see... So that's how it is, nume... I guess the fight has come to an end for Team Numemon..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L32D0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD5F    ;= "I know that you're a Bronze Tamer now and all, nume... But why go out of your way to come here and boast about it...? Are you actually that interested in Numemon City, nume...?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3330:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD60    ;= "I know that you're a Silver Tamer now and all, nume... But why go out of your way to come here and boast about it...? Do you actually want to live in Numemon City, nume...?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3390:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD61    ;= "I know that you're a Gold Tamer now and all, nume... But why go out of your way to come here and boast about it...? Are you actually obsessed with Numemon City, nume...?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L33F0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xD62    ;= "I know that you're a Platinum Tamer now and all, nume... But just what are you doing here, nume? You've gotta stand and fight! Face them without running, nume! If you won't fight, then why did you become so strong?!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3450:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xEA7    ;= "While I understand that you're going to fight the Selectors... What are you doing wasting time wandering around Numemon City? Did you come here looking for praise from the Numemon, nume? ...Then I'll praise you all you want! You're amazing! Incredible, nume! So cool it annoys me, nume!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L34B0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xF58    ;= "Just between you and me... Numemon Number 1 has gone a bit strange, nume... I'm hoping it wasn't some side effect from the doping earlier, but I'm worried it might be, and that'd be all our fault, nume..."
    textbox_close_92
    flag_set_45            0xB3A
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3518:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xF59    ;= "I heard big sis Numemon and Number 1 got into a fight, nume... Just a little longer and it would have becoming quite the scene... Their voices were raised, and they were going at it like crazy! I have no clue why, nume!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3578:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x23D, 0xF5A    ;= "So you became a Legend Tamer? Like that matters to me, nume... Though I can't help but be jelaous of everyone fawning over you..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L35D8:
    if_flag_47             L3614, 0x451, 1    ;= "story part 4"
    if_flag_47             L3614, 0x50C, 0
    if_flag_47             L3614, 0xAF1, 0
    set_handler_55         L3830
    run_handler_56
L3614:
    if_flag_47             L3650, 0x451, 1    ;= "story part 4"
    if_flag_47             L3650, 0x50C, 0
    if_flag_47             L3650, 0xAF1, 1
    set_handler_55         L3898
    run_handler_56
L3650:
    if_flag_47             L368C, 0x451, 1    ;= "story part 4"
    if_flag_47             L368C, 0x50C, 1
    if_flag_47             L368C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L38F8
    run_handler_56
L368C:
    if_flag_47             L36C8, 0x451, 1    ;= "story part 4"
    if_flag_47             L36C8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L36C8, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L3958
    run_handler_56
L36C8:
    if_flag_47             L3704, 0x451, 1    ;= "story part 4"
    if_flag_47             L3704, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L3704, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L39B8
    run_handler_56
L3704:
    if_flag_47             L3740, 0x451, 1    ;= "story part 4"
    if_flag_47             L3740, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L3740, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L3A18
    run_handler_56
L3740:
    if_flag_47             L376C, 0x451, 1    ;= "story part 4"
    if_flag_47             L376C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L3A78
    run_handler_56
L376C:
    if_flag_47             L3788, 0x452, 1    ;= "story part 5"
    set_handler_55         L3AD8
    run_handler_56
L3788:
    if_flag_47             L37C4, 0x453, 1    ;= "story finished"
    if_flag_47             L37C4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L37C4, 0xB3B, 0
    set_handler_55         L3B38
    run_handler_56
L37C4:
    if_flag_47             L3800, 0x453, 1    ;= "story finished"
    if_flag_47             L3800, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L3800, 0xB3B, 1
    set_handler_55         L3BA0
    run_handler_56
L3800:
    if_flag_47             L382C, 0x453, 1    ;= "story finished"
    if_flag_47             L382C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L3C00
    run_handler_56
L382C:
    exit_0
L3830:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD63    ;= "Grrr! So you've made it this far, nume. In that case, fighting is impossible for Numemon #1, nume!"
    textbox_close_92
    flag_set_45            0xAF1
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3898:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD64    ;= "No matter what happens now... Numemon #1 refuses to fight you anymore, nume!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L38F8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD65    ;= "The Local Champion lost? Then could it be... Because we, Team Numemon, were completely useless...?"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3958:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD66    ;= "You're a Bronze Tamer? ........ You can be whatever rank you like, be it Bronze or Broccoli, nume. Allow me to give you the title of 'Numemon Tamer', if you want."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L39B8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD67    ;= "You're a Silver Tamer? ........ You can be whatever rank you like, be it Silver or Silicon gel, nume. Allow me to give you the title of 'Numemon Gel', if you want."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3A18:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD68    ;= "You're a Gold Tamer? ........ You can be whatever rank you like, be it Gold or Orichalcum, nume. Additionally, the only thing that won't break is a Numemon's heart!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3A78:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xD69    ;= "...I wanted to go, nume. We all wanted to go with the Bandits, nume... We wanted to stand and fight with them at the DigiColosseum! Even if we were defeated or kidnapped, It's alright so long as we're together, nume! It's so unfair..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3AD8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xEA8    ;= "You're gonna fight the Selectors, nume...? You can fight the Selectors or cicadas for all I care... All I can do is swallow my bitter thoughts and cheer you on, nume. Hooray! Hooray! Pla-ti-num! Ta-mer!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3B38:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xF5B    ;= "It's a little weird to refer to Numemon as 'Number 1'♪ Same for 'Number 2', I can't help but be bothered by it♪"
    textbox_close_92
    flag_set_45            0xB3B
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3BA0:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xF5C    ;= "I'm sick of using those names♪"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3C00:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x23E, 0xF5D    ;= "You certainly don't look like you've achieved Legend Tamer rank, nume. But I'll congratulate you, since everyone's so proud of you♪"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3C60:
    set_handler_55         L3C6C
    exit_0
L3C6C:
    call_6                 L3F34
    map_unload_51          0
    warp_70                0x96, 1, 0    ;= "South City, map 2373"
L3C8C:
    set_handler_55         L3C98
    exit_0
L3C98:
    call_6                 L3F34
    map_unload_51          0
    warp_70                0x9A, 0, 0    ;= "South City, map 2377"
L3CB8:
    set_handler_55         L3CC4
    exit_0
L3CC4:
    call_6                 L3F34
    map_unload_51          0
    warp_70                0x91, 1, 0    ;= "Thriller Ruins, map 2368"
L3CE4:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L3CFC:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L3D9C, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L3D7C, 0, 0
    digireport_175         1
    jump_5                 L3D84
L3D7C:
    digireport_175         0
L3D84:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L3D9C:
    wait_frames_11         0
    jump_1                 L3CFC
L3DAC:
    set_handler_55         L3DB8
    exit_0
L3DB8:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L3DFC, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L3E0C
L3DFC:
    control_on_57
    set_handler_55         0
    ret_7
L3E0C:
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
    spawn_slot_22          0, L6E00
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L3F34
    if_flag_47             L3F0C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L3F0C:
    if_flag_47             L3F34, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L3F34:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L3F50:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3F84:
    set_handler_55         L3F90
    exit_0
L3F90:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L4520, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L4458, 0x577, 1
    if_flag_47             L4458, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L4458:
    if_flag_47             L44F8, 0x453, 0    ;= "story finished"
    if_flag_47             L4490, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L4490:
    if_flag_47             L44B8, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L44B8:
    if_flag_47             L44E0, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L44E0:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L44F8:
    if_flag_47             L4520, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L4520:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L4544:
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
    if_var_21              L4630, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4630:
    if_var_21              L466C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L466C:
    if_var_21              L4764, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L5788
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L5290
L4764:
    set_handler_55         0
    ret_7
L4770:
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
    if_var_21              L485C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L485C:
    if_var_21              L4A2C, 0x5000, -1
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
    spawn_slot_22          0, L57C8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L49FC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L49D4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L49D4:
    if_flag_47             L49FC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L49FC:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L5290
L4A2C:
    set_handler_55         0
    ret_7
L4A38:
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
    if_var_21              L4B24, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4B24:
    if_var_21              L4CF4, 0x5000, -1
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
    spawn_slot_22          0, L5808
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4CC4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4C9C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4C9C:
    if_flag_47             L4CC4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4CC4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L5290
L4CF4:
    set_handler_55         0
    ret_7
L4D00:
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
    if_var_21              L4DEC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4DEC:
    if_var_21              L4FBC, 0x5000, -1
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
    spawn_slot_22          0, L5848
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4F8C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4F64, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4F64:
    if_flag_47             L4F8C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4F8C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L5290
L4FBC:
    set_handler_55         0
    ret_7
L4FC8:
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
    if_var_21              L50B4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L50B4:
    if_var_21              L5284, 0x5000, -1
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
    spawn_slot_22          0, L5848
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5254, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L522C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L522C:
    if_flag_47             L5254, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5254:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L5290
L5284:
    set_handler_55         0
    ret_7
L5290:
    var_set_19             1, 0
    music_save_97
    if_var_21              L52C8, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L52C8:
    if_var_21              L52F0, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L52F0:
    field_screen_153       0, 0
    if_var_21              L533C, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L533C:
    if_var_21              L539C, 1, 0
    if_flag_47             L5374, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5374:
    if_flag_47             L539C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L539C:
    if_var_21              L53C4, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L53C4:
    if_var_21              L53EC, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L53EC:
    if_var_21              L5414, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L5414:
    if_var_21              L543C, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L543C:
    if_var_21              L5464, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L5464:
    if_var_21              L548C, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L548C:
    if_var_21              L54B4, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L54B4:
    if_var_21              L54DC, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L54DC:
    if_var_21              L5504, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L5504:
    if_var_21              L552C, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L552C:
    if_var_21              L5554, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L5554:
    if_var_21              L557C, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L557C:
    if_var_21              L55A4, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L55A4:
    if_var_21              L55CC, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L55CC:
    if_var_21              L55F4, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L55F4:
    if_var_21              L561C, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L561C:
    if_var_21              L5644, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L5644:
    if_var_21              L566C, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L566C:
    if_var_21              L5694, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L5694:
    if_var_21              L56BC, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L56BC:
    if_var_21              L56E4, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L56E4:
    if_var_21              L570C, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L570C:
    if_var_21              L5734, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L5734:
    if_var_21              L575C, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L575C:
    if_var_21              L5784, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L5784:
    ret_7
L5788:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L57C8:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5808:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5848:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5888:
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
L5960:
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
L5A38:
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
L5B10:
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
L5BE8:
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
L5CC0:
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
L5D98:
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
L5E70:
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
L5F48:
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
L6020:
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
L60F8:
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
L61D0:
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
L62A8:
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
L643C:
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
L65D0:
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
    spawn_slot_22          0, L66CC
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L66CC:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6708:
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
    spawn_slot_22          0, L6804
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L6804:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6840:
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
    spawn_slot_22          0, L6AA8
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L6AA8:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L6AE4:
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
    spawn_slot_22          0, L6D4C
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L6D4C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L6D88:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L6DC4:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L6E00:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6E50:
    exit_0
.data
.points  ; id, x, y
    .point 109, 496, 584
    .point 108, 304, 296
    .point 107, 480, 576
    .point 106, 320, 464
    .point 105, 384, 464
    .point 104, 352, 448
    .point 103, 608, 384
    .point 102, 144, 424
    .point 101, 320, 304
    .point 100, 384, 176
    .point 2, 160, 220
    .point 1, 656, 584
    .point 0, 576, 80
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  640, 80,  576, 48,  608, 32,  672, 64
    .area 1,  656, 552,  688, 536,  752, 568,  720, 584
    .area 2,  0, 176,  64, 144,  96, 160,  32, 192
