; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x8748, 0x87FE, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xCA, 0, 0
    music_play_41          0x12    ;= "bm110: Colosseum Lobby"
    menu_script_69         L56A0
    call_6                 L03F4
    call_6                 L0080
    player_place_54        4, 0, 0
    call_6                 L5844
    goto_10                L55D8
L0080:
    if_flag_47             L0248, 0x451, 1    ;= "story part 4"
    if_flag_47             L0248, 0x522, 1
    if_flag_47             L0248, 0x523, 0
    actor_spawn_53         0x78, 0, 9, 0x18F, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, 0, 0xA, 0x244, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, 0, 0xB, 0x245, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xC, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xD, 0x233, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x75, 0, 0xE, 0x234, 3, 0, 7, 2, 0, 0, 0
    if_flag_47             L0218, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x77, 0, 0xF, 0x17D, 1, 0, 7, 2, 0, 0, 0
    jump_5                 L0248
L0218:
    actor_spawn_53         0x77, 0, 0xF, 0x17C, 1, 0, 7, 2, 0, 0, 0
L0248:
    if_flag_47             L03F0, 0x523, 1
    actor_spawn_53         0x6A, L8744, 0x12, 0x244, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, L8744, 0x13, 0x245, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, L8744, 0x14, 0x1A7, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, L8744, 0x15, 0x233, 7, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x75, L8744, 0x16, 0x234, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, L4410, 0x17, 0x18F, 5, 1, 7, 2, 0, 0, 0
    if_flag_47             L03C0, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x77, L4F34, 0x19, 0x17D, 1, 1, 7, 2, 0, 0, 0
    jump_5                 L03F0
L03C0:
    actor_spawn_53         0x77, L4948, 0x18, 0x17C, 1, 1, 7, 2, 0, 0, 0
L03F0:
    ret_7
L03F4:
    area_trigger_52        0, L5520, 1, 0
    area_trigger_52        1, L554C, 1, 0
    area_trigger_52        2, L5578, 3, 0
    area_trigger_52        3, L55AC, 1, 0
    area_trigger_52        4, L4184, 3, 0
    area_trigger_52        5, L0DBC, 3, 0
    area_trigger_52        6, L33B0, 3, 0
    area_trigger_52        7, L2AB4, 1, 0
    area_trigger_52        8, L31FC, 1, 0
    area_trigger_52        9, L04C0, 1, 0
    ret_7
L04C0:
    if_flag_47             L04FC, 0x451, 1    ;= "story part 4"
    if_flag_47             L04FC, 0x522, 1
    if_flag_47             L04FC, 0x523, 0
    set_handler_55         L051C
    run_handler_56
L04FC:
    if_flag_47             L0518, 0x45F, 1
    set_handler_55         L0BC8
    run_handler_56
L0518:
    exit_0
L051C:
    flag_set_45            0x523
    flag_set_45            0x459
    control_off_58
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
    actor_place_77         0, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x79, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_emote_81         8, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x52E    ;= "Hm? Could it be..? You're... ^P...? Do you remember me? I'm Lumor. We fought at West City."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x52F    ;= "You know everyone here's watching you closely, right? They say you've got the most promise as future World Champion! But I mean, I knew you were Champion material all along! It was pretty easy to tell from our battle! I have no doubt you'll make your way through this... And earn the rank of Platinum Tamer!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x530    ;= "If you're wondering what's so special about this Championship... It's that they're using this Colosseum itself, copied from the system of the original Tamer Union! Here, winning battles repeatedly raises your Tamer Ranking. And to get certified and recognised by the Tamer Union... That's the ultimate honor for a Tamer!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    camera_look_at_74      0xA, 0, 0, 0x2800, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    say_93                 9, 0x18F, 0x531    ;= "When you're ready to register for the Championship, Just talk to Minomon at the counter over there. But he won't let you enter if you don't have enough Tamer Points. You've not been assigned a Tamer Rank yet, have you, ^P? Okay, then you'll need to win the first round... Do that, and you'll earn your first rank - Bronze Rank!"
    textbox_close_92
    camera_look_at_74      0xB, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    say_93                 9, 0x18F, 0x532    ;= "You should really go speak to the Darkdramon behind the counter too. I hear you'll be able to receive some really cool rewards, If you win your match and officially raise your rank!"
    textbox_close_92
    camera_look_at_74      0xC, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    say_93                 9, 0x18F, 0x533    ;= "Oh, and since the matches take place back-to-back with no breaks, Be careful not to waste your MP while battling, okay? Make sure to stock up on healing items with Pandamon over there, And prepare thoroughly before you head in to your match!"
    textbox_close_92
    camera_look_at_74      0xD, 0, 0, 0x3000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    say_93                 9, 0x18F, 0x534    ;= "Once you've completed your entry for the Championship... Speak to the Guide Staff, and they will bring you to the Battle Stage."
    textbox_close_92
    camera_look_at_74      8, 0, 0, 0x3000, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x535    ;= "I really should warn you, though... Once you're registered, you can't leave the Colosseum until it's over. If you want to leave the area, you need to talk to Minomon again."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x18F, 0x536    ;= "Alright then, good luck out there!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         9, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    actor_remove_83        0xF, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xC6, 0x7B, 0    ;= "Colosseum Lobby, map 2427"
    ret_7
L0BC8:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x558    ;= "Wait a minute!"
    textbox_close_92
    actor_place_77         0, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    wait_frames_11         0xF
    camera_look_at_74      0x12, 0, 0, 0x3000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x559    ;= "You can't leave here! Competitors with upcoming battles can't exit the Colosseum... If you want to leave, you've gotta go cancel your entry, remember?"
    textbox_close_92
    camera_look_at_74      0, 0, 0, 0x3000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x7C, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 1, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    control_on_57
    ret_7
L0DBC:
    if_facing_115          L0E08, 0, 7, 0
    if_flag_47             L0DEC, 0x45F, 0
    set_handler_55         L0E0C
    run_handler_56
L0DEC:
    if_flag_47             L0E08, 0x45F, 1
    set_handler_55         L272C
    run_handler_56
L0E08:
    exit_0
L0E0C:
    control_off_58
    if_flag_47             L0E48, 0x453, 1    ;= "story finished"
    if_flag_47             L0E48, 0x546, 1
    if_flag_47             L0E48, 0x465, 0    ;= "Tamer Rank 5"
    flag_set_45            0x472
L0E48:
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    camera_look_at_74      0x12, 0, 0, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L0F78, 0x451, 1    ;= "story part 4"
    if_flag_47             L0F78, 0x464, 0    ;= "Tamer Rank 4"
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x537    ;= "Hi there! This is the Entry Desk for the World Championship, Which doubles as the Tamer Ranking Battle Series! Would you like to challenge the World Championship?"
    textbox_close_92
L0F78:
    if_flag_47             L0FAC, 0x453, 1    ;= "story finished"
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x537    ;= "Hi there! This is the Entry Desk for the World Championship, Which doubles as the Tamer Ranking Battle Series! Would you like to challenge the World Championship?"
    textbox_close_92
L0FAC:
    if_flag_47             L0FF0, 0x453, 0    ;= "story finished"
    if_flag_47             L0FF0, 0x464, 1    ;= "Tamer Rank 4"
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x538    ;= "^P! You've gotta help, we're under attack by Erasers! You're a Platinum Tamer, so... you can save everyone, right? Right?!"
    textbox_close_92
L0FF0:
    if_flag_47             L13D4, 0x451, 1    ;= "story part 4"
    if_flag_47             L13D4, 0x461, 0    ;= "Tamer Rank 1"
    var_get_info_133       3, 0, -1
    if_var_21              L12C4, 0x4000, 0x61A8
    choice_110             1, 1, 1, 0x53A, 0x53B, 0x53A, 0x539    ;= "Enter" | "Don't enter" | "Enter" | "Would you like to enter Round 1 of the Championship?"
    if_var_21              L119C, 1, 0
    flag_set_45            0x45F
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x550    ;= "Alright! I'll enter you into the system now, okay? ............................. ............................. Okay, entry processed! Don't forget, while you're entered you cannot exit the Colosseum. Don't go forgetting now, okay?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x551    ;= "Good luck!"
    textbox_close_92
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L119C:
    if_var_21              L12BC, 1, 1
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54F    ;= "Come again when you're ready for the challenge, alright?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L12BC:
    jump_5                 L13D4
L12C4:
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54A    ;= "Hm? Looks like you don't have enough Tamer Points. In order to challenge Round 1 of the Championship, And to take part in the Bronze Rank Up Battle, You need at least 25,000 Tamer Points, okay?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L13D4:
    if_flag_47             L17C8, 0x451, 1    ;= "story part 4"
    if_flag_47             L17C8, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L17C8, 0x462, 0    ;= "Tamer Rank 2"
    var_get_info_133       3, 0, -1
    if_var_21              L16B8, 0x4000, 0x6B6C
    choice_110             1, 1, 1, 0x53D, 0x53E, 0x53D, 0x53C    ;= "Enter" | "Don't enter" | "Enter" | "Would you like to enter Round 2 of the Championship?"
    if_var_21              L1590, 1, 0
    flag_set_45            0x45F
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x550    ;= "Alright! I'll enter you into the system now, okay? ............................. ............................. Okay, entry processed! Don't forget, while you're entered you cannot exit the Colosseum. Don't go forgetting now, okay?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x551    ;= "Good luck!"
    textbox_close_92
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L1590:
    if_var_21              L16B0, 1, 1
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54F    ;= "Come again when you're ready for the challenge, alright?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L16B0:
    jump_5                 L17C8
L16B8:
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54B    ;= "Hm? Looks like you don't have enough Tamer Points. In order to challenge Round 2 of the Championship, And to take part in the Silver Rank Up Battle, You need at least 27,500 Tamer Points, alright?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L17C8:
    if_flag_47             L1BBC, 0x451, 1    ;= "story part 4"
    if_flag_47             L1BBC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1BBC, 0x463, 0    ;= "Tamer Rank 3"
    var_get_info_133       3, 0, -1
    if_var_21              L1AAC, 0x4000, 0x927C
    choice_110             1, 1, 1, 0x540, 0x541, 0x540, 0x53F    ;= "Enter" | "Don't enter" | "Enter" | "Would you like to enter Round 3, the Championship Semifinals?"
    if_var_21              L1984, 1, 0
    flag_set_45            0x45F
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x550    ;= "Alright! I'll enter you into the system now, okay? ............................. ............................. Okay, entry processed! Don't forget, while you're entered you cannot exit the Colosseum. Don't go forgetting now, okay?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x551    ;= "Good luck!"
    textbox_close_92
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L1984:
    if_var_21              L1AA4, 1, 1
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54F    ;= "Come again when you're ready for the challenge, alright?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L1AA4:
    jump_5                 L1BBC
L1AAC:
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54C    ;= "Hm? Looks like you don't have enough Tamer Points. In order to challenge Round 3, the Semifinals of the Championship, And to take part in the Gold Rank Up Battle, You need at least 37,500 Tamer Points, got that?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L1BBC:
    if_flag_47             L1FB0, 0x451, 1    ;= "story part 4"
    if_flag_47             L1FB0, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1FB0, 0x464, 0    ;= "Tamer Rank 4"
    var_get_info_133       3, 0, -1
    if_var_21              L1EA0, 0x4000, 0xE09C
    choice_110             1, 1, 1, 0x543, 0x544, 0x543, 0x542    ;= "Enter" | "Don't enter" | "Enter" | "Enter the Final Round of the Championships?"
    if_var_21              L1D78, 1, 0
    flag_set_45            0x45F
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x550    ;= "Alright! I'll enter you into the system now, okay? ............................. ............................. Okay, entry processed! Don't forget, while you're entered you cannot exit the Colosseum. Don't go forgetting now, okay?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x551    ;= "Good luck!"
    textbox_close_92
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L1D78:
    if_var_21              L1E98, 1, 1
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54F    ;= "Come again when you're ready for the challenge, alright?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L1E98:
    jump_5                 L1FB0
L1EA0:
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54D    ;= "Hm? Looks like you don't have enough Tamer Points. In order to challenge the Final Round of the Championship, And to take part in the Platinum Rank Up Battle, You need at least 57,500 Tamer Points, you see?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L1FB0:
    if_flag_47             L20BC, 0x453, 0    ;= "story finished"
    if_flag_47             L20BC, 0x464, 1    ;= "Tamer Rank 4"
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L20BC:
    if_flag_47             L21EC, 0x453, 1    ;= "story finished"
    if_flag_47             L21EC, 0x546, 0
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x545    ;= "You're looking for a Rank Up Battle for higher than Platinum Tamer...? There seems to be a Rank called Legend Tamer, but... No Tamers have entered, and there are no opponents to fight... It looks like that rank hasn't been opened in a very long time. In other words, even the rank itself is little more than a legend. I heard that a legend sleeps on Archive Island, but... I don't think anyone knows the details behind it..."
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L21EC:
    if_flag_47             L25E0, 0x453, 1    ;= "story finished"
    if_flag_47             L25E0, 0x546, 1
    if_flag_47             L25E0, 0x465, 0    ;= "Tamer Rank 5"
    var_get_info_133       3, 0, -1
    if_var_21              L24D0, 0x4000, 0x1F20C
    choice_110             1, 1, 1, 0x547, 0x548, 0x547, 0x546    ;= "Enter" | "Don't enter" | "Enter" | "Would you like to enter the Rank Up Battle for Legend Tamer Rank?"
    if_var_21              L23A8, 1, 0
    flag_set_45            0x45F
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x550    ;= "Alright! I'll enter you into the system now, okay? ............................. ............................. Okay, entry processed! Don't forget, while you're entered you cannot exit the Colosseum. Don't go forgetting now, okay?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x551    ;= "Good luck!"
    textbox_close_92
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L23A8:
    if_var_21              L24C8, 1, 1
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54F    ;= "Come again when you're ready for the challenge, alright?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L24C8:
    jump_5                 L25E0
L24D0:
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x54E    ;= "Hm? Looks like you don't have enough Tamer Points. In order to take part in the Platinum Rank Up Battle, The amount of Tamer Points you need is... 127,500 Points, okay?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L25E0:
    if_flag_47             L2720, 0x453, 1    ;= "story finished"
    if_flag_47             L2720, 0x546, 1
    if_flag_47             L2720, 0x465, 1    ;= "Tamer Rank 5"
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x549    ;= "Huh? You're the Legendary Tamer, ^P, aren't you? You know you can't enter more Rank Up Battles here, right? There's no rank higher than yours, after all."
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L2720:
    party_actors_place_125
    control_on_57
    ret_7
L272C:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    camera_look_at_74      0x12, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x552    ;= "Huh...? You'd like to cancel your entry?"
    textbox_close_92
    choice_110             1, 2, 1, 0x554, 0x555, 0x554, 0x553    ;= "Cancel it" | "Don't cancel it" | "Cancel it" | "Would you like to cancel your entry?"
    if_var_21              L2988, 2, 0
    flag_clear_46          0x45F
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x557    ;= "Okay! I'll cancel your entry right away... .............................. .............................. Cancellation processed! When you want to try again, just come back here, alright?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L2988:
    if_var_21              L2AA8, 2, 1
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    textbox_open_90        0, 0, 0
    say_93                 0x12, 0x244, 0x556    ;= "Talk to me whenever you want to cancel your entry, alright?"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
L2AA8:
    party_actors_place_125
    control_on_57
    ret_7
L2AB4:
    if_flag_47             L2AD0, 0x45F, 0
    set_handler_55         L2AF0
    run_handler_56
L2AD0:
    if_flag_47             L2AEC, 0x45F, 1
    set_handler_55         L2CC0
    run_handler_56
L2AEC:
    exit_0
L2AF0:
    control_off_58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, 0x17B, 3, 0, 7, 2
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x233, 0x55A    ;= "The only ones allowed to pass here and enter the Battle Stage... Are those Tamers who have registered for the Championships."
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    actor_set_frame_79     0, 0x29, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    control_on_57
    ret_7
L2CC0:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, 0x17B, 3, 0, 7, 2
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x233, 0x55B    ;= "It looks like you've signed up for the Championships."
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    actor_set_frame_79     0, 0x29, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x233, 0x55C    ;= "Are you ready to go?"
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    choice_110             1, 3, 1, 0x55E, 0x55F, 0x55E, 0x55D    ;= "Let's go!" | "Wait" | "Let's go!" | "Ready to enter the Battle Stage?"
    if_var_21              L30D0, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x233, 0x561    ;= "Then please, come this way."
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    actor_place_77         0x15, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     0x15, 0
    actor_set_pose_114     0x15, 1, 5, 0
    actor_place_77         0, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x233, 0x562    ;= "Using this portal, you can make your way to the Battle Stage. Good luck!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    actor_change_sprite_132 0, 0, 0x17E, 3, 0, 7, 2
    actor_place_77         0, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L31C0
    actor_change_sprite_132 0, 0, -1, 4, 0, 7, 2
    actor_remove_83        0, 0
    slot_wait_27           0
    wait_frames_11         0xF
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    map_unload_51          0
    warp_70                0xC8, 0x64, 0    ;= "Battle Stage, map 2429"
L30D0:
    if_var_21              L31BC, 3, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x15, 4, -1, 0
    say_93                 0x15, 0x233, 0x560    ;= "Understood. When you've finished preparing, just come talk to me."
    textbox_close_92
    actor_set_pose_114     0x15, 1, -1, 0
    actor_set_frame_79     0, 0x29, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    control_on_57
L31BC:
    ret_7
L31C0:
    obj_create_at_point_128 0, 0x9D5, 0, 0x6E, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L31FC:
    set_handler_55         L320C
    run_handler_56
    exit_0
L320C:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x72, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, 0x17B, 7, 0, 7, 2
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x16, 4, -1, 0
    say_93                 0x16, 0x234, 0x563    ;= "This portal is currently in use. If you want to access the Stage, Could you please use the portal on the opposite side?"
    textbox_close_92
    actor_set_pose_114     0x16, 1, -1, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x74, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    control_on_57
    ret_7
L33B0:
    if_facing_115          L33FC, 0, 7, 0
    if_flag_47             L33E0, 0x461, 1    ;= "Tamer Rank 1"
    set_handler_55         L3400
    run_handler_56
L33E0:
    if_flag_47             L33FC, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L3F78
    run_handler_56
L33FC:
    exit_0
L3400:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    camera_look_at_74      0x13, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x564    ;= "So you've come, ^P! Allow me to check your data!"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    if_flags_all_48        L35EC, 3, 0x461, 1, 0x462, 0, 0x467, 1    ;= "Tamer Rank 1" | "Tamer Rank 2" | "?"
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x56B    ;= "I don't have any rewards to give you... Come again some other time..."
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
L35EC:
    if_flags_all_48        L3754, 2, 0x461, 1, 0x467, 0    ;= "Tamer Rank 1" | "?"
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x565    ;= "Congratulations! With this, you've achieved the rank of Bronze Tamer! Here's a reward from the new Tamer Union for your achievement!"
    textbox_close_92
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0xB1, 1    ;= "Arukeni-Armor"
    say_93                 0, 0, 0x56C    ;= "Obtained a piece of Equipment! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x467
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x571    ;= "Well done! Keep it up!"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
L3754:
    if_flags_all_48        L37D0, 3, 0x462, 1, 0x463, 0, 0x468, 1    ;= "Tamer Rank 2" | "Tamer Rank 3" | "?"
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x56B    ;= "I don't have any rewards to give you... Come again some other time..."
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
L37D0:
    if_flags_all_48        L3938, 2, 0x462, 1, 0x468, 0    ;= "Tamer Rank 2" | "?"
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x566    ;= "You did it! You got that Silver Tamer rank in no time! Here's a reward from the new Tamer Union for your achievement!"
    textbox_close_92
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0xBB, 1    ;= "Saint's Robe"
    say_93                 0, 0, 0x56D    ;= "Obtained a piece of Equipment! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x468
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x571    ;= "Well done! Keep it up!"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
L3938:
    if_flags_all_48        L39B4, 3, 0x463, 1, 0x464, 0, 0x469, 1    ;= "Tamer Rank 3" | "Tamer Rank 4" | "?"
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x56B    ;= "I don't have any rewards to give you... Come again some other time..."
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
L39B4:
    if_flags_all_48        L3B1C, 2, 0x463, 1, 0x469, 0    ;= "Tamer Rank 3" | "?"
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x567    ;= "That's amazing! You've achieved the rank of Gold Tamer! Here's a reward from the new Tamer Union for your achievement!"
    textbox_close_92
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0xA7, 1    ;= "Andro-Suit"
    say_93                 0, 0, 0x56E    ;= "Obtained a piece of Equipment! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x469
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x571    ;= "Well done! Keep it up!"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
L3B1C:
    if_flags_all_48        L3B98, 3, 0x464, 1, 0x465, 0, 0x46A, 1    ;= "Tamer Rank 4" | "Tamer Rank 5" | "?"
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x56B    ;= "I don't have any rewards to give you... Come again some other time..."
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
L3B98:
    if_flags_all_48        L3D00, 2, 0x464, 1, 0x46A, 0    ;= "Tamer Rank 4" | "?"
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x568    ;= "Incredible! You've finally reached Platinum Tamer rank! Here's a reward from the new Tamer Union for your achievement!"
    textbox_close_92
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0xD9, 1    ;= "Holy Ring"
    say_93                 0, 0, 0x56F    ;= "Obtained a piece of Equipment! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x46A
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x571    ;= "Well done! Keep it up!"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
L3D00:
    if_flags_all_48        L3D74, 2, 0x465, 1, 0x46B, 1    ;= "Tamer Rank 5" | "?"
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x56A    ;= "Hey, you're already a Legend Tamer, aren't you? I don't have anything else to give you... really, it's your turn now!"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
L3D74:
    if_flags_all_48        L3EDC, 2, 0x465, 1, 0x46B, 0    ;= "Tamer Rank 5" | "?"
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x569    ;= "I... can't believe it... You've achieved Legend Tamer rank... Here's a reward from the new Tamer Union for your achievement!"
    textbox_close_92
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x33, 1    ;= "Legendary Sword"
    say_93                 0, 0, 0x570    ;= "Obtained a piece of Equipment! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x46B
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x571    ;= "Well done! Keep it up!"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
L3EDC:
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L3F78:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    camera_look_at_74      0x13, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 0x13, 0x245, 0x572    ;= "Sorry, but we don't have any rewards for a Novice Tamer. Come back when you've achieved Bronze Tamer or higher!"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4184:
    if_facing_115          L41A4, 0, 7, 0
    set_handler_55         L41A8
    run_handler_56
L41A4:
    exit_0
L41A8:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    actor_change_sprite_132 0, 0, 0x17B, 1, 0, 7, 2
    camera_look_at_74      0x14, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 0x14, 0x1A7, 0x573    ;= "This is Pandamon's Item shop! Need anything?"
    textbox_close_92
    wait_frames_11         0xF
    field_screen_153       3, 0
    shop_open_120          0xA
    music_play_41          0x12    ;= "bm110: Colosseum Lobby"
    field_screen_153       0, 0
    textbox_open_90        0, 0, 0
    say_93                 0x14, 0x1A7, 0x574    ;= "If you're ever in need of items, don't hesitate to come back!"
    textbox_close_92
    actor_set_frame_79     0, 0x28, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    control_on_57
    ret_7
L4410:
    if_flag_47             L443C, 0x451, 1    ;= "story part 4"
    if_flag_47             L443C, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L45E0
    run_handler_56
L443C:
    if_flag_47             L4478, 0x451, 1    ;= "story part 4"
    if_flag_47             L4478, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L4478, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L4640
    run_handler_56
L4478:
    if_flag_47             L44B4, 0x451, 1    ;= "story part 4"
    if_flag_47             L44B4, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L44B4, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L46A0
    run_handler_56
L44B4:
    if_flag_47             L44F0, 0x451, 1    ;= "story part 4"
    if_flag_47             L44F0, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L44F0, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L4700
    run_handler_56
L44F0:
    if_flag_47             L451C, 0x451, 1    ;= "story part 4"
    if_flag_47             L451C, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L4760
    run_handler_56
L451C:
    if_flag_47             L4538, 0x452, 1    ;= "story part 5"
    set_handler_55         L47C0
    run_handler_56
L4538:
    if_flag_47             L4574, 0x453, 1    ;= "story finished"
    if_flag_47             L4574, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L4574, 0xB5A, 0
    set_handler_55         L4820
    run_handler_56
L4574:
    if_flag_47             L45B0, 0x453, 1    ;= "story finished"
    if_flag_47             L45B0, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L45B0, 0xB5A, 1
    set_handler_55         L4888
    run_handler_56
L45B0:
    if_flag_47             L45DC, 0x453, 1    ;= "story finished"
    if_flag_47             L45DC, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L48E8
    run_handler_56
L45DC:
    exit_0
L45E0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xE30    ;= "How'd I manage to get here? Isn't it obvious? I hacked my way in! Defeating all four of those Local Champions... That's just impossible for me♪ I don't wanna bother, anyway. I only slipped in here because I wanted to see the battles."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L4640:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xE31    ;= "Whoa! How'd you win so easily? You may be strong, but don't let your guard down! If you take the Champion lightly, you'll be in big trouble."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L46A0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xE32    ;= "A Silver rank Tamer, huh... Must have been tough. What? It wasn't? What's with that snark. I don't feel like cheering you on, anymore now. T-there's no way you can win! After all, next is Gold, isn't it?! Well... Good luck, anyway."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L4700:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xE33    ;= "You're already a Gold Tamer? What's with that... I can only give you my usual reaction... I really can't believe it..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L4760:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xE34    ;= "Everyone's gone... Hey, ^P...? You'll go and save everyone, right?! You're a Platinum Tamer, aren't you?! You're the World Champion who won't lose to anyone, right!? Please, I beg you! Save them!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L47C0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xEC9    ;= "Hey, hey, hey, ^P! ^P! I'm asking you, could you please not bring that Tamer here?! If the Selectors return, then there won't be a single Tamer left! And that'd be terrible! Absolutely dreadful!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L4820:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xFBB    ;= "...Oh, ^P?! While those who were kidnapped ended up returning... It seems no one remembers what even happened to them. It seems they remember feeling suffocated, but that's all... It seems something erased their memories before they returned. What happened with the Selectors? Did someone do something...?"
    textbox_close_92
    flag_set_45            0xB5A
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L4888:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xFBC    ;= "...You and the Bandits defeated the Selectors together...? As for you, I'd expect as such, but the Bandits...? Somehow... I really can't accept such a thing as the truth..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L48E8:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x18F, 0xFBD    ;= "So you've finally become a Legend Tamer... Sorry, it's difficult for me to give a proper reaction. I don't really understand the difference with Gold Rank... So I can't really make a proper comment... ...But I guess I can at least congratulate you..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L4948:
    if_flag_47             L4974, 0x451, 1    ;= "story part 4"
    if_flag_47             L4974, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L4B64
    run_handler_56
L4974:
    if_flag_47             L49B0, 0x451, 1    ;= "story part 4"
    if_flag_47             L49B0, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L49B0, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L4BC4
    run_handler_56
L49B0:
    if_flag_47             L49EC, 0x451, 1    ;= "story part 4"
    if_flag_47             L49EC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L49EC, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L4C24
    run_handler_56
L49EC:
    if_flag_47             L4A28, 0x451, 1    ;= "story part 4"
    if_flag_47             L4A28, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L4A28, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L4C84
    run_handler_56
L4A28:
    if_flag_47             L4A64, 0x451, 1    ;= "story part 4"
    if_flag_47             L4A64, 0x464, 1    ;= "Tamer Rank 4"
    if_flag_47             L4A64, 0xAF8, 0
    set_handler_55         L4CE4
    run_handler_56
L4A64:
    if_flag_47             L4AA0, 0x451, 1    ;= "story part 4"
    if_flag_47             L4AA0, 0x464, 1    ;= "Tamer Rank 4"
    if_flag_47             L4AA0, 0xAF8, 1
    set_handler_55         L4D4C
    run_handler_56
L4AA0:
    if_flag_47             L4ABC, 0x452, 1    ;= "story part 5"
    set_handler_55         L4DAC
    run_handler_56
L4ABC:
    if_flag_47             L4AF8, 0x453, 1    ;= "story finished"
    if_flag_47             L4AF8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L4AF8, 0xB5B, 0
    set_handler_55         L4E0C
    run_handler_56
L4AF8:
    if_flag_47             L4B34, 0x453, 1    ;= "story finished"
    if_flag_47             L4B34, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L4B34, 0xB5B, 1
    set_handler_55         L4E74
    run_handler_56
L4B34:
    if_flag_47             L4B60, 0x453, 1    ;= "story finished"
    if_flag_47             L4B60, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L4ED4
    run_handler_56
L4B60:
    exit_0
L4B64:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xE35    ;= "Hey, ^P. You already entered? Everyone's been waiting for you, you know. That includes me, of course."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L4BC4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xE36    ;= "Bronze Tamer Rank is so laughable, don't you think? Your power isn't even on that level anymore."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L4C24:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xE37    ;= "You became a Silver Tamer with ease, didn't you? Just as I thought. You really are special, ^P."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L4C84:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xE38    ;= "Congratulations on becoming a Gold Tamer. It's almost time, ^P. ...What do I mean by that? ...You'll find out soon."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L4CE4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xE39    ;= "Congratulations, ^P! I always knew you'd become a Platinum Tamer. And I knew you'd be the one to save everyone in the Digital World."
    textbox_close_92
    flag_set_45            0xAF8
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L4D4C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xE3A    ;= "We need you. No matter what, we need you."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L4DAC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xECA    ;= "I thought we should go together, ^P. But it seems like that kid doesn't like that idea. Saying that at least one Tamer should stay at the Colosseum... But isn't that kid a Tamer, too?"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L4E0C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xFBE    ;= "You beat the Selectors? Congratulations, ^P! Great job out there. Sorry I couldn't be of any help. That Lumore kid begged me not to leave him. I just couldn't get away from him. Seems he's pretty embarassed now that everyone's back. So he's doing his best to help everyone out now."
    textbox_close_92
    flag_set_45            0xB5B
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L4E74:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xFBF    ;= "Right now, the crowd's going wild out there! Holding a rank up battle for Legend Tamer rank... Hey, it's you who's participating in this match, isn't it? It was obivous, there's no other Tamer on such a level. ^P, you're the only one who can become a legend!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L4ED4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x18, 0x17C, 0xFC0    ;= "Congratulations, ^P. You're the greatest Tamer in the Digital World. To me, you're the greatest Tamer in the entire world♪"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L4F34:
    if_flag_47             L4F60, 0x451, 1    ;= "story part 4"
    if_flag_47             L4F60, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L5150
    run_handler_56
L4F60:
    if_flag_47             L4F9C, 0x451, 1    ;= "story part 4"
    if_flag_47             L4F9C, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L4F9C, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L51B0
    run_handler_56
L4F9C:
    if_flag_47             L4FD8, 0x451, 1    ;= "story part 4"
    if_flag_47             L4FD8, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L4FD8, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L5210
    run_handler_56
L4FD8:
    if_flag_47             L5014, 0x451, 1    ;= "story part 4"
    if_flag_47             L5014, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L5014, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L5270
    run_handler_56
L5014:
    if_flag_47             L5050, 0x451, 1    ;= "story part 4"
    if_flag_47             L5050, 0x464, 1    ;= "Tamer Rank 4"
    if_flag_47             L5050, 0xAF9, 0
    set_handler_55         L52D0
    run_handler_56
L5050:
    if_flag_47             L508C, 0x451, 1    ;= "story part 4"
    if_flag_47             L508C, 0x464, 1    ;= "Tamer Rank 4"
    if_flag_47             L508C, 0xAF9, 1
    set_handler_55         L5338
    run_handler_56
L508C:
    if_flag_47             L50A8, 0x452, 1    ;= "story part 5"
    set_handler_55         L5398
    run_handler_56
L50A8:
    if_flag_47             L50E4, 0x453, 1    ;= "story finished"
    if_flag_47             L50E4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L50E4, 0xB5C, 0
    set_handler_55         L53F8
    run_handler_56
L50E4:
    if_flag_47             L5120, 0x453, 1    ;= "story finished"
    if_flag_47             L5120, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L5120, 0xB5C, 1
    set_handler_55         L5460
    run_handler_56
L5120:
    if_flag_47             L514C, 0x453, 1    ;= "story finished"
    if_flag_47             L514C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L54C0
    run_handler_56
L514C:
    exit_0
L5150:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xE3B    ;= "Oh, ^P. Have you already entered? Everyone's been waiting for you, you know! That includes me, of course!"
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L51B0:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xE3C    ;= "Bronze Tamer Rank is so silly, don't you think? I mean, your power isn't even at that level anymore!"
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L5210:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xE3D    ;= "You became a Silver Tamer with ease, huh? Just as I thought. You really are something, ^P!"
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L5270:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xE3E    ;= "Congratulations on becoming a Gold Tamer. It's almost time, ^P. ...What do I mean by that? ...You'll find out soon."
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L52D0:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xE3F    ;= "Congratulations, ^P! I always knew you'd become a Platinum Tamer! And I knew you'd be the one to save everyone in the Digital World."
    textbox_close_92
    flag_set_45            0xAF9
    actor_set_pose_114     0x19, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L5338:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xE40    ;= "We need you. No matter what, we need you."
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L5398:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xECB    ;= "I thought we should go together, ^P. But it seems like the young kid back there doesnt like that idea. They're saying that one Tamer should stay at the Colosseum... But isn't that one a Tamer, too?"
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L53F8:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xFC1    ;= "You beat the Selectors? Great job, ^P! You did well out there. Sorry I couldn't be of any help... That Lumore pleaded with me not to leave him. I just couldn't get away... Seems he's pretty embarassed now that everyone's back. So he's doing his best to help everyone out now."
    textbox_close_92
    flag_set_45            0xB5C
    actor_set_pose_114     0x19, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L5460:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xFC2    ;= "Right now, the crowd is roaring with excitement! They're holding a rank up battle for Legend Tamer rank... It's you who's participating in this match, isn't it? Of course it is, there's no other Tamer on such a level. ^P, you're the only one who can become a legend!"
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L54C0:
    control_off_58
    actor_face_actor_106   0x19, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x19, 0x17D, 0xFC3    ;= "Congratulations, ^P. You're the greatest Tamer in the Digital World. But to me, you're the greatest Tamer in the entire world♪"
    textbox_close_92
    actor_set_pose_114     0x19, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L5520:
    set_handler_55         L552C
    exit_0
L552C:
    call_6                 L5828
    map_unload_51          0
    warp_70                0xC7, 1, 0    ;= "Audience Gallery, map 2428"
L554C:
    set_handler_55         L5558
    exit_0
L5558:
    call_6                 L5828
    map_unload_51          0
    warp_70                0xC7, 0, 0    ;= "Audience Gallery, map 2428"
L5578:
    set_handler_55         L5584
    exit_0
L5584:
    call_6                 L7EC4
    call_6                 L5828
    map_unload_51          0
    warp_70                0xC4, 7, 0    ;= "Graphics Board Central, map 2424"
L55AC:
    set_handler_55         L55B8
    exit_0
L55B8:
    call_6                 L5828
    map_unload_51          0
    warp_70                0xC8, 1, 0    ;= "Battle Stage, map 2429"
L55D8:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L55F0:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L5690, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L5670, 0, 0
    digireport_175         1
    jump_5                 L5678
L5670:
    digireport_175         0
L5678:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L5690:
    wait_frames_11         0
    jump_1                 L55F0
L56A0:
    set_handler_55         L56AC
    exit_0
L56AC:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L56F0, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L5700
L56F0:
    control_on_57
    set_handler_55         0
    ret_7
L5700:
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
    spawn_slot_22          0, L86F4
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L5828
    if_flag_47             L5800, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L5800:
    if_flag_47             L5828, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L5828:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L5844:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L5878:
    set_handler_55         L5884
    exit_0
L5884:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L5E14, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L5D4C, 0x577, 1
    if_flag_47             L5D4C, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L5D4C:
    if_flag_47             L5DEC, 0x453, 0    ;= "story finished"
    if_flag_47             L5D84, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L5D84:
    if_flag_47             L5DAC, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L5DAC:
    if_flag_47             L5DD4, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L5DD4:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L5DEC:
    if_flag_47             L5E14, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L5E14:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L5E38:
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
    if_var_21              L5F24, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5F24:
    if_var_21              L5F60, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5F60:
    if_var_21              L6058, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L707C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L6B84
L6058:
    set_handler_55         0
    ret_7
L6064:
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
    if_var_21              L6150, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L6150:
    if_var_21              L6320, 0x5000, -1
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
    spawn_slot_22          0, L70BC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L62F0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L62C8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L62C8:
    if_flag_47             L62F0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L62F0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L6B84
L6320:
    set_handler_55         0
    ret_7
L632C:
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
    if_var_21              L6418, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L6418:
    if_var_21              L65E8, 0x5000, -1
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
    spawn_slot_22          0, L70FC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L65B8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L6590, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6590:
    if_flag_47             L65B8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L65B8:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L6B84
L65E8:
    set_handler_55         0
    ret_7
L65F4:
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
    if_var_21              L66E0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L66E0:
    if_var_21              L68B0, 0x5000, -1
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
    spawn_slot_22          0, L713C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L6880, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L6858, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6858:
    if_flag_47             L6880, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L6880:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L6B84
L68B0:
    set_handler_55         0
    ret_7
L68BC:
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
    if_var_21              L69A8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L69A8:
    if_var_21              L6B78, 0x5000, -1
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
    spawn_slot_22          0, L713C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L6B48, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L6B20, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6B20:
    if_flag_47             L6B48, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L6B48:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L6B84
L6B78:
    set_handler_55         0
    ret_7
L6B84:
    var_set_19             1, 0
    music_save_97
    if_var_21              L6BBC, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L6BBC:
    if_var_21              L6BE4, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L6BE4:
    field_screen_153       0, 0
    if_var_21              L6C30, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L6C30:
    if_var_21              L6C90, 1, 0
    if_flag_47             L6C68, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6C68:
    if_flag_47             L6C90, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L6C90:
    if_var_21              L6CB8, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L6CB8:
    if_var_21              L6CE0, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L6CE0:
    if_var_21              L6D08, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L6D08:
    if_var_21              L6D30, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L6D30:
    if_var_21              L6D58, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L6D58:
    if_var_21              L6D80, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L6D80:
    if_var_21              L6DA8, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L6DA8:
    if_var_21              L6DD0, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L6DD0:
    if_var_21              L6DF8, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L6DF8:
    if_var_21              L6E20, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L6E20:
    if_var_21              L6E48, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L6E48:
    if_var_21              L6E70, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L6E70:
    if_var_21              L6E98, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L6E98:
    if_var_21              L6EC0, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L6EC0:
    if_var_21              L6EE8, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L6EE8:
    if_var_21              L6F10, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L6F10:
    if_var_21              L6F38, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L6F38:
    if_var_21              L6F60, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L6F60:
    if_var_21              L6F88, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L6F88:
    if_var_21              L6FB0, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L6FB0:
    if_var_21              L6FD8, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L6FD8:
    if_var_21              L7000, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L7000:
    if_var_21              L7028, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L7028:
    if_var_21              L7050, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L7050:
    if_var_21              L7078, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L7078:
    ret_7
L707C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L70BC:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L70FC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L713C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L717C:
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
L7254:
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
L732C:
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
L7404:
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
L74DC:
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
L75B4:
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
L768C:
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
L7764:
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
L783C:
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
L7914:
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
L79EC:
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
L7AC4:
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
L7B9C:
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
L7D30:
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
L7EC4:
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
    spawn_slot_22          0, L7FC0
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L7FC0:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L7FFC:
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
    spawn_slot_22          0, L80F8
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L80F8:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L8134:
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
    spawn_slot_22          0, L839C
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L839C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L83D8:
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
    spawn_slot_22          0, L8640
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L8640:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L867C:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L86B8:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L86F4:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L8744:
    exit_0
.data
.points  ; id, x, y
    .point 900, 136, 368
    .point 124, 360, 256
    .point 123, 296, 288
    .point 122, 280, 296
    .point 121, 248, 312
    .point 120, 328, 304
    .point 119, 280, 232
    .point 118, 200, 112
    .point 117, 168, 128
    .point 116, 216, 152
    .point 115, 104, 96
    .point 114, 192, 140
    .point 113, 632, 328
    .point 112, 600, 344
    .point 111, 552, 320
    .point 110, 664, 376
    .point 109, 576, 332
    .point 108, 432, 172
    .point 107, 528, 220
    .point 106, 480, 196
    .point 105, 360, 208
    .point 104, 384, 196
    .point 103, 456, 256
    .point 102, 480, 244
    .point 101, 408, 232
    .point 100, 432, 220
    .point 3, 168, 352
    .point 2, 560, 324
    .point 1, 632, 248
    .point 0, 360, 112
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 9,  248, 328,  216, 312,  232, 304,  264, 320
    .area 8,  152, 152,  200, 128,  216, 136,  168, 160
    .area 7,  536, 344,  584, 320,  600, 328,  552, 352
    .area 6,  488, 256,  456, 240,  472, 232,  504, 248
    .area 5,  440, 232,  408, 216,  424, 208,  456, 224
    .area 4,  392, 208,  360, 192,  376, 184,  408, 200
    .area 3,  696, 376,  665, 392,  632, 376,  664, 360
    .area 2,  168, 368,  137, 384,  104, 368,  136, 352
    .area 1,  664, 248,  632, 232,  648, 224,  680, 240
    .area 0,  392, 112,  360, 96,  376, 88,  408, 104
