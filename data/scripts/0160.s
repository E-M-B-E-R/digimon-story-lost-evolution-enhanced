; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x41DC, 0x4238, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xA4, 0, 0
    music_play_41          0x19    ;= "bm205: glacier and sea"
    menu_script_69         L1134
    stage_trigger_99       -1, L130C
    call_6                 L01A0
    call_6                 L008C
    player_place_54        4, 0, 0
    call_6                 L12D8
    goto_10                L106C
L008C:
    if_flag_47             L00CC, 0x511, 1
    actor_spawn_53         0x196, L0A08, 0x16, 0x24F, 5, 1, 7, 2, 0, 0, 0
L00CC:
    if_flag_47             L010C, 0x511, 0
    actor_spawn_53         0x190, L41D8, 0x15, 0x24F, 1, 1, 7, 2, 0, 0, 0
L010C:
    if_flag_47             L015C, 0x70C, 1    ;= "quest 30 step 2 done: This time for sure! Dracmon!"
    if_flag_47             L015C, 0x70D, 0    ;= "quest 30 step 3 done: This time for sure! Dracmon!"
    actor_spawn_53         0x191, L07B8, 0x12, 0x1BB, 3, 1, 7, 2, 0, 0, 0
L015C:
    if_flag_47             L019C, 0x819, 0    ;= "got: Medicine α"
    actor_spawn_53         0x258, L0E8C, 0x1B, 0x269, 3, 3, 7, 2, 0, 0, 0
L019C:
    ret_7
L01A0:
    area_trigger_52        0, L0F64, 1, 0
    area_trigger_52        1, L0F90, 1, 0
    area_trigger_52        2, L0FBC, 1, 0
    area_trigger_52        3, L0FE8, 1, 0
    area_trigger_52        4, L1014, 1, 0
    area_trigger_52        5, L1040, 1, 0
    area_trigger_52        6, L0244, 1, 0
    area_trigger_52        7, L04FC, 1, 0
    ret_7
L0244:
    if_flag_47             L0260, 0x511, 0
    set_handler_55         L0264
    run_handler_56
L0260:
    exit_0
L0264:
    control_off_58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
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
    actor_place_77         0, -1, 0x192, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 3, 0
    actor_emote_81         0x15, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x15, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x15, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x24F, 0x7DE    ;= "Stop right there! The path beyond here is connected to Graphics Board North, That's where North City is... And you don't have the skill to pass! If you want to proceed to Graphics Board North... Return to West City and defeat the Local Champion first!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    actor_emote_81         0, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x193, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_set_pose_114     0x15, 1, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L04FC:
    if_flag_47             L0518, 0x511, 0
    set_handler_55         L051C
    run_handler_56
L0518:
    exit_0
L051C:
    control_off_58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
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
    actor_place_77         0, -1, 0x194, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    actor_emote_81         0x15, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x15, 0
    wait_frames_11         0x3C
    actor_emote_81         0x15, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x15, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x24F, 0x7DF    ;= "I...I was just spacing out a bit because it's so cold! T-t-t-the back gate of West City is just past here! Go get the key for the city and enter from the front gate, instead. ......Achoo!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    actor_emote_81         0, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x195, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L07B8:
    if_flag_47             L07E4, 0x70C, 1    ;= "quest 30 step 2 done: This time for sure! Dracmon!"
    if_flag_47             L07E4, 0x70D, 0    ;= "quest 30 step 3 done: This time for sure! Dracmon!"
    set_handler_55         L0804
    run_handler_56
L07E4:
    if_flag_47             L0800, 0x70D, 1    ;= "quest 30 step 3 done: This time for sure! Dracmon!"
    set_handler_55         L09A8
    run_handler_56
L0800:
    exit_0
L0804:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1BB, 0xA57    ;= "You sure are persistent! Chasing me all across the world! Are you making fun of me because I can't Digivolve?! I'm strong as I am, you know! Guess I'll show you with my claws!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x4E, -1, -1, -1    ;= "-" | "Dracumon" | "-" | "-" | "-"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0xA
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L091C, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L08F4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L08F4:
    if_flag_47             L091C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L091C:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1BB, 0xA58    ;= "Ugh... Grrr! If only I could Digivolve... Then I'd make everyone become my follower... I wouldn't be alone... No matter what I have to do, I WILL Digivolve...! Go away, or I'll bite you...!"
    textbox_close_92
    flag_set_45            0x70D    ;= "quest 30 step 3 done: This time for sure! Dracmon!"
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L09A8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1BB, 0xA59    ;= "I'll beat you when I become the world's strongest Digimon...! Go away, or I'll bite you...!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L0A08:
    if_flag_47             L0A34, 0x451, 1    ;= "story part 4"
    if_flag_47             L0A34, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L0B8C
    run_handler_56
L0A34:
    if_flag_47             L0A70, 0x451, 1    ;= "story part 4"
    if_flag_47             L0A70, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0A70, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L0BEC
    run_handler_56
L0A70:
    if_flag_47             L0AAC, 0x451, 1    ;= "story part 4"
    if_flag_47             L0AAC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L0AAC, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L0C4C
    run_handler_56
L0AAC:
    if_flag_47             L0AE8, 0x451, 1    ;= "story part 4"
    if_flag_47             L0AE8, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L0AE8, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L0CAC
    run_handler_56
L0AE8:
    if_flag_47             L0B14, 0x451, 1    ;= "story part 4"
    if_flag_47             L0B14, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L0D0C
    run_handler_56
L0B14:
    if_flag_47             L0B30, 0x452, 1    ;= "story part 5"
    set_handler_55         L0D6C
    run_handler_56
L0B30:
    if_flag_47             L0B5C, 0x453, 1    ;= "story finished"
    if_flag_47             L0B5C, 0x465, 0    ;= "Tamer Rank 5"
    set_handler_55         L0DCC
    run_handler_56
L0B5C:
    if_flag_47             L0B88, 0x453, 1    ;= "story finished"
    if_flag_47             L0B88, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L0E2C
    run_handler_56
L0B88:
    exit_0
L0B8C:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xD85    ;= "You're going to Graphics Board North...? B...but... that place is... ......... Fine, you can go wherever you want. If you find a warm place, that's Graphics Board North. Asking me about other places is pointless. It's so... so cold... I can't even think anymore..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0BEC:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xD86    ;= "I think we'd become happy if the Selectors were gone... Then the Union will stop having that tournament. And I won't have to check everyone who comes here... I can go back to someplace warm, and live dripping with sweat. I'll spend the year wearing short sleeves and shorts!♪"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0C4C:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xD87    ;= "Silver Tamer? Doesn't matter one bit to me. Some day you guys'll defeat the Selectors. So long as they exist, I can't move from this spot... It's been so cold I can't help but feel sleepy... But then my snot freezes and I can't breathe, so I wake up."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0CAC:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xD88    ;= "You're a Gold Tamer? Not much longer now, then. I'm sure you can challenge the Selectors now that you're Gold... What I'm saying is... go get them! And hurry, please release me from this place..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D0C:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xD89    ;= "You're the World Champion?! Then everyone's gonna go fight the Selectors now, right?! ...No? I'm begging you, please, I'm so cold... I'm at my limit..."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D6C:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xEAD    ;= "Hey, Platinum Tamer... No, more like 'Final' Tamer. While those unfit have fled, or lost the fight, nume... The last one the Digital World can now call on... ...It's probably you, nume."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0DCC:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xF6A    ;= "Yo, ^P! Or should I call you 'savior'? Defeating the Selectors, saving the Digital World. You've done some incredible things! Will I, too, finally be released from this desolate prison...?"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0E2C:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x24F, 0xF6B    ;= "Legend Tamer? Congrats, ^P. ......... ......... I received a message from the Union earlier... People are starting to return, so I need to remain here for now. ......... ........."
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0E8C:
    if_flag_47             L0EBC, 0x819, 0    ;= "got: Medicine α"
    if_facing_115          L0EBC, 0, 0xC1, 0
    set_handler_55         L0EC0
    run_handler_56
L0EBC:
    exit_0
L0EC0:
    control_off_58
    sound_play_43          0x20    ;= "se109: chest opens"
    actor_set_frame_79     0x1B, 5, 1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     0x1B, 4, -1, 0
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          3, 3    ;= "Medicine α"
    say_93                 0, 0, 0x7E8    ;= "Obtained consumable items! ^i ×^n"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x819    ;= "got: Medicine α"
    control_on_57
    ret_7
L0F64:
    set_handler_55         L0F70
    exit_0
L0F70:
    call_6                 L12BC
    map_unload_51          0
    warp_70                0xA1, 2, 0    ;= "Access Glacier, map 2386"
L0F90:
    set_handler_55         L0F9C
    exit_0
L0F9C:
    call_6                 L12BC
    map_unload_51          0
    warp_70                0xA2, 1, 0    ;= "Access Glacier, map 2387"
L0FBC:
    set_handler_55         L0FC8
    exit_0
L0FC8:
    call_6                 L12BC
    map_unload_51          0
    warp_70                0x9E, 4, 0    ;= "Access Glacier, map 2383"
L0FE8:
    set_handler_55         L0FF4
    exit_0
L0FF4:
    call_6                 L12BC
    map_unload_51          0
    warp_70                0x9F, 1, 0    ;= "Access Glacier, map 2384"
L1014:
    set_handler_55         L1020
    exit_0
L1020:
    call_6                 L12BC
    map_unload_51          0
    warp_70                0x9F, 0, 0    ;= "Access Glacier, map 2384"
L1040:
    set_handler_55         L104C
    exit_0
L104C:
    call_6                 L12BC
    map_unload_51          0
    warp_70                0xA9, 1, 0    ;= "West City, map 2394"
L106C:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L1084:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L1124, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L1104, 0, 0
    digireport_175         1
    jump_5                 L110C
L1104:
    digireport_175         0
L110C:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L1124:
    wait_frames_11         0
    jump_1                 L1084
L1134:
    set_handler_55         L1140
    exit_0
L1140:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L1184, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L1194
L1184:
    control_on_57
    set_handler_55         0
    ret_7
L1194:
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
    spawn_slot_22          0, L4188
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L12BC
    if_flag_47             L1294, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L1294:
    if_flag_47             L12BC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L12BC:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L12D8:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L130C:
    set_handler_55         L1318
    exit_0
L1318:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L18A8, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L17E0, 0x577, 1
    if_flag_47             L17E0, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L17E0:
    if_flag_47             L1880, 0x453, 0    ;= "story finished"
    if_flag_47             L1818, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L1818:
    if_flag_47             L1840, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L1840:
    if_flag_47             L1868, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L1868:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1880:
    if_flag_47             L18A8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L18A8:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L18CC:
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
    if_var_21              L19B8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L19B8:
    if_var_21              L19F4, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L19F4:
    if_var_21              L1AEC, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L2B10
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L2618
L1AEC:
    set_handler_55         0
    ret_7
L1AF8:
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
    if_var_21              L1BE4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L1BE4:
    if_var_21              L1DB4, 0x5000, -1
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
    spawn_slot_22          0, L2B50
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L1D84, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L1D5C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L1D5C:
    if_flag_47             L1D84, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L1D84:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L2618
L1DB4:
    set_handler_55         0
    ret_7
L1DC0:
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
    if_var_21              L1EAC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L1EAC:
    if_var_21              L207C, 0x5000, -1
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
    spawn_slot_22          0, L2B90
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L204C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L2024, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L2024:
    if_flag_47             L204C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L204C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L2618
L207C:
    set_handler_55         0
    ret_7
L2088:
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
    if_var_21              L2174, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L2174:
    if_var_21              L2344, 0x5000, -1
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
    spawn_slot_22          0, L2BD0
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L2314, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L22EC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L22EC:
    if_flag_47             L2314, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2314:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L2618
L2344:
    set_handler_55         0
    ret_7
L2350:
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
    if_var_21              L243C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L243C:
    if_var_21              L260C, 0x5000, -1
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
    spawn_slot_22          0, L2BD0
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L25DC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L25B4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L25B4:
    if_flag_47             L25DC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L25DC:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L2618
L260C:
    set_handler_55         0
    ret_7
L2618:
    var_set_19             1, 0
    music_save_97
    if_var_21              L2650, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L2650:
    if_var_21              L2678, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L2678:
    field_screen_153       0, 0
    if_var_21              L26C4, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L26C4:
    if_var_21              L2724, 1, 0
    if_flag_47             L26FC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L26FC:
    if_flag_47             L2724, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L2724:
    if_var_21              L274C, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L274C:
    if_var_21              L2774, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L2774:
    if_var_21              L279C, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L279C:
    if_var_21              L27C4, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L27C4:
    if_var_21              L27EC, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L27EC:
    if_var_21              L2814, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L2814:
    if_var_21              L283C, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L283C:
    if_var_21              L2864, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L2864:
    if_var_21              L288C, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L288C:
    if_var_21              L28B4, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L28B4:
    if_var_21              L28DC, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L28DC:
    if_var_21              L2904, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L2904:
    if_var_21              L292C, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L292C:
    if_var_21              L2954, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L2954:
    if_var_21              L297C, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L297C:
    if_var_21              L29A4, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L29A4:
    if_var_21              L29CC, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L29CC:
    if_var_21              L29F4, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L29F4:
    if_var_21              L2A1C, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L2A1C:
    if_var_21              L2A44, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L2A44:
    if_var_21              L2A6C, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L2A6C:
    if_var_21              L2A94, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L2A94:
    if_var_21              L2ABC, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L2ABC:
    if_var_21              L2AE4, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L2AE4:
    if_var_21              L2B0C, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L2B0C:
    ret_7
L2B10:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L2B50:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L2B90:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L2BD0:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L2C10:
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
L2CE8:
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
L2DC0:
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
L2E98:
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
L2F70:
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
L3048:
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
L3120:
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
L31F8:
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
L32D0:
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
L33A8:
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
L3480:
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
L3558:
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
L3630:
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
L37C4:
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
L3958:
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
    spawn_slot_22          0, L3A54
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L3A54:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3A90:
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
    spawn_slot_22          0, L3B8C
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L3B8C:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L3BC8:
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
    spawn_slot_22          0, L3E30
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L3E30:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L3E6C:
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
    spawn_slot_22          0, L40D4
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L40D4:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L4110:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L414C:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L4188:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L41D8:
    exit_0
.data
.points  ; id, x, y
    .point 600, 384, 352
    .point 406, 272, 248
    .point 405, 240, 184
    .point 404, 208, 200
    .point 403, 144, 184
    .point 402, 176, 200
    .point 401, 448, 320
    .point 400, 192, 208
    .point 300, 120, 92
    .point 0, 367, 72
    .point 1, 672, 128
    .point 2, 672, 528
    .point 3, 432, 696
    .point 4, 96, 592
    .point 5, 96, 80
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 7,  192, 192,  208, 184,  240, 200,  224, 208
    .area 6,  192, 192,  160, 208,  144, 200,  176, 184
    .area 5,  80, 56,  49, 72,  16, 56,  48, 40
    .area 4,  80, 616,  49, 632,  16, 616,  48, 600
    .area 3,  416, 720,  385, 736,  352, 720,  384, 704
    .area 2,  752, 552,  721, 568,  688, 552,  720, 536
    .area 1,  752, 104,  721, 120,  688, 104,  720, 88
    .area 0,  448, 48,  417, 64,  384, 48,  416, 32
