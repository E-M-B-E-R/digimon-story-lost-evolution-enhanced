; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0xBC4C, 0xBCCC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xCC, 0, 0
    music_play_41          0x13    ;= "bm111: Battle Stage"
    menu_script_69         L8BA4
    if_flag_47             L0068, 0x461, 0    ;= "Tamer Rank 1"
    call_6                 L0188
L0068:
    if_flag_47             L0090, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L0090, 0x462, 0    ;= "Tamer Rank 2"
    call_6                 L0E3C
L0090:
    if_flag_47             L00B8, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L00B8, 0x463, 0    ;= "Tamer Rank 3"
    call_6                 L1AF0
L00B8:
    if_flag_47             L00E0, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L00E0, 0x464, 0    ;= "Tamer Rank 4"
    call_6                 L3200
L00E0:
    if_flag_47             L0118, 0x464, 1    ;= "Tamer Rank 4"
    if_flag_47             L0118, 0x525, 1
    if_flag_47             L0118, 0x465, 0    ;= "Tamer Rank 5"
    call_6                 L5348
L0118:
    if_flag_47             L0150, 0x451, 1    ;= "story part 4"
    if_flag_47             L0150, 0x524, 1
    if_flag_47             L0150, 0x525, 0
    call_6                 L743C
L0150:
    call_6                 L0184
    call_6                 L0180
    player_place_54        4, 0, 0
    call_6                 L8D48
    goto_10                L8ADC
L0180:
    ret_7
L0184:
    ret_7
L0188:
    layers_show_88         3, 0x1F
    control_off_58
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x232, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xA, 0x191, 3, 0, 7, 2, 0, 0, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x575    ;= "Here it is! Round 1 of the World Championships! The winning Tamer will rank up and become a Bronze Rank Tamer! Tamers, please step onto the Battle Stage!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x576    ;= "First we have the Fiery Rookie, the up-and-coming ^P! And their opponent will be the veteran Tamer, Crear! He's making a special appearance as the only Senior Class Tamer!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x44    ;= "se300"
    sound_wait_44          0x44    ;= "se300"
    wait_frames_11         0xF
    if_flag_47             L0404, 0x47B, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x191, 0x577    ;= "You better not have forgotten about me, brat! I may have allowed you the grace of winning back in East City... However, I, the King Tamer, will not be holding back this time. Entering this Championship was a cakewalk! If you dare to underestimate me, you're in for a world of hurt!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L0404:
    if_flag_47             L0460, 0x47B, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x191, 0x578    ;= "Hmph, my my... You just don't know when to give up. You remind me of myself when I was younger. Remember this: that stubborn drive to not give in... ...will be your ultimate power, the key to your survival as a Tamer!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L0460:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x579    ;= "I expect both of you to give it your all in a fair and exciting battle!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x57A    ;= "Ready... ...Fight!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43    ;= "se227"
    actor_wait_anim_80     9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43    ;= "se227"
    sound_play_43          0x44    ;= "se300"
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754    ;= "stop se300"
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x15D, 0x15C, -1, 0x15E    ;= "-" | "Dorugoramon" | "Barbamon" | "-" | "ATroiamon"
    battle_music_103       0x29    ;= "bm306: Colosseum battle (inferred)"
    battle_background_104  0xE
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    music_restore_98
    image_show_68          1, 0, 0x10, 0
    if_flag_47             L0A90, 0x64, 1    ;= "battle won"
    flag_set_45            0x461    ;= "Tamer Rank 1"
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x57B    ;= "Blasting through Round 1, the winner is ^P! This victory is grants them a Rank Up... to Bronze Tamer!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    image_show_68          0, 0, 0x57, 0xD
    palette_anim_193       0, 0, 4, 0xD6, 4, -1, 0x8000, 0
    palette_anim_193       1, 0, 4, 0xEB, 5, 1, 0x8000, 0
    sound_play_43          0x46    ;= "se302"
    actor_set_frame_79     8, 0, -1, 0
    sound_wait_44          0x46    ;= "se302"
    sound_play_43          0x45    ;= "se301"
    wait_frames_11         0x5A
    sound_play_43          0x2755    ;= "stop se301"
    palette_anim_stop_194  0
    palette_anim_stop_194  1
    image_show_68          0, 0, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0x1E
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x191, 0x57C    ;= "Hmph... Very well. You gave it your all and came out victorious. I guess this time I'll admit defeat to you, ^P. Besides, I'm getting a little to old to be fighting Selectors, now... ...so the rest is up to you now, got it?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x57D    ;= "^P will now be moving on to Round 2! Tamer, while registering for the next round at the front desk, make sure to collect your Rank Up Reward from the counter!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
L0A90:
    if_flag_47             L0DD0, 0x65, 1    ;= "battle lost"
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x57E    ;= "The winner is Crear! Showing that age is no issue in being a Tamer!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L0BFC, 0x47B, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x191, 0x57F    ;= "Heh, a King wouldn't be defeated by such a young upstart! Though you did manage to trip me up once before... However, I'll give you one piece of advice, ^P... It's not a loss until you admit to yourself that it's a loss!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L0BFC:
    if_flag_47             L0C58, 0x47B, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x191, 0x580    ;= "Once you admit your defeat, you become a loser. However, the way I think about it, ^P, Is that it's not a loss, but a victory you have yet to attain!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L0C58:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x581    ;= "It's hard to say whether that was good advice or something else, But Crear's unremitting attitude comes as no surprise! ^P can definitely learn from that unrelenting spirit!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    flag_set_45            0x47B
L0DD0:
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xC6, 2, 0    ;= "Colosseum Lobby, map 2427"
    ret_7
L0E3C:
    layers_show_88         3, 0x1F
    control_off_58
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x232, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xA, 0x190, 3, 0, 7, 2, 0, 0, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x582    ;= "Thank you all for waiting! It's now time to begin Round 2 of the World Championship. This time, it's Silver Tamer Rank that's up for grabs! Tamers, please step up to the Battle Stage!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x583    ;= "Showing overwhelming strength, we have Super Rookie ^P! And their opponent is... The Digital World's number one High-Tension Tamer, Facile...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x44    ;= "se300"
    sound_wait_44          0x44    ;= "se300"
    wait_frames_11         0xF
    if_flag_47             L10B8, 0x47C, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x190, 0x584    ;= "With me as your opponent, your journey ends here! I'll make things easy and pin you to the ground in one hit! You better brace yourself! Yeaaaaah!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L10B8:
    if_flag_47             L1114, 0x47C, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x190, 0x585    ;= "No matter how many times you try, you're no match for me! I'm gonna give you a life lesson, about how there are some things you'll never overcome... like me! Yeaaaaah!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L1114:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x586    ;= "Looks like Facile is already raring to go! Can ^P show us their true power in this match, too?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x587    ;= "Ready... ...Fight!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43    ;= "se227"
    actor_wait_anim_80     9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43    ;= "se227"
    sound_play_43          0x44    ;= "se300"
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754    ;= "stop se300"
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x15F, -1, 0x161, -1, 0x160    ;= "AIrismon" | "-" | "ABeatmon" | "-" | "AMermaidmon"
    battle_music_103       0x29    ;= "bm306: Colosseum battle (inferred)"
    battle_background_104  0xE
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    music_restore_98
    image_show_68          1, 0, 0x10, 0
    if_flag_47             L1744, 0x64, 1    ;= "battle won"
    flag_set_45            0x462    ;= "Tamer Rank 2"
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x588    ;= "Blazing through Round 2, the winner is... ^P! This means they've now Ranked Up yet again, this time to Silver Tamer!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    image_show_68          0, 0, 0x58, 0xD
    palette_anim_193       0, 0, 4, 0xD6, 4, -1, 0x8000, 0
    palette_anim_193       1, 0, 4, 0xEB, 5, 1, 0x8000, 0
    sound_play_43          0x46    ;= "se302"
    actor_set_frame_79     8, 0, -1, 0
    sound_wait_44          0x46    ;= "se302"
    sound_play_43          0x45    ;= "se301"
    wait_frames_11         0x5A
    sound_play_43          0x2755    ;= "stop se301"
    palette_anim_stop_194  0
    palette_anim_stop_194  1
    image_show_68          0, 0, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0x1E
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x190, 0x589    ;= "Grrr...! Unbelievable! Fine, I admit you're strong, but you lack character! You'll never become a charismatic Tamer like that, you know?! Keep that in mind!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x58A    ;= "Unfortunately Facile's High-Tension Style couldn't quite make the cut! Was all that tough talk and parting threats for naught?! Alright now, ^P! While registering for the next round at the front desk, make sure to collect your Rank Up Reward from the counter!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
L1744:
    if_flag_47             L1A84, 0x65, 1    ;= "battle lost"
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x58B    ;= "And the winner is... Facile! Unbelieveable! She's managed to surpass this rookie with energy and vigour alone!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L18B0, 0x47C, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x190, 0x58C    ;= "Hey now, why do you have to be so rude about it?! Hey, ^P! Has this given you a taste of my true power?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L18B0:
    if_flag_47             L190C, 0x47C, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x190, 0x58D    ;= "Energy and high tension can become your strength in battle! Now that you've lost to them, I hope this taught you something!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L190C:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x58E    ;= "^P put in an amazing effort in today's match! Good effort! You can register and re-enter as many times as you need, So try again once you've gotten stronger!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    flag_set_45            0x47C
L1A84:
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xC6, 2, 0    ;= "Colosseum Lobby, map 2427"
    ret_7
L1AF0:
    layers_show_88         3, 0x1F
    control_off_58
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x232, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xA, 0x194, 3, 0, 7, 2, 0, 0, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x58F    ;= "To decide the strongest Tamer, this is the World Championship! With the Gold Tamer Rank Up riding on the outcome, We're starting the first of today's two Semifinal matches! Tamers, please step up to the Battle Stage!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x590    ;= "Today, Super Rookie ^P will be going up against... The Tamer partnered with a Legendary Digimon! Skill! Strength! Brains! Style! The pinnacle of perfection, the definition of High Quality, It's the Super Dark Hero! Beelzemon Blast Mode!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x44    ;= "se300"
    sound_wait_44          0x44    ;= "se300"
    wait_frames_11         0xF
    if_flag_47             L1D6C, 0x47D, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x194, 0x591    ;= "...hey! I have a name, you know! You didn't introduce anyone except my Digimon! What about me?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L1D6C:
    if_flag_47             L1DC8, 0x47D, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x194, 0x592    ;= "Aw c'mon, just 'the Tamer'?! I have a name too, you know! You're supposed to introduce the Tamer properly, THEN the Digimon!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L1DC8:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x593    ;= "Sounds like the Colosseum is getting all fired up for this match! This will be a battle that you absolutely cannot miss!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x594    ;= "Ready... ...Fight!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43    ;= "se227"
    actor_wait_anim_80     9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43    ;= "se227"
    sound_play_43          0x44    ;= "se300"
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754    ;= "stop se300"
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x162, -1, -1, 0x164, 0x163    ;= "Beelzemon BM" | "-" | "-" | "ZdMilleniummon" | "SGreymon RM"
    battle_music_103       0x29    ;= "bm306: Colosseum battle (inferred)"
    battle_background_104  0xE
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    music_restore_98
    image_show_68          1, 0, 0x10, 0
    if_flag_47             L2DE0, 0x64, 1    ;= "battle won"
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x595    ;= "They've done it! ^P, the rising star, takes the win! They've won against Beelzemon, and in Blast Mode, at that! Truly a spectacular performance!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L2160, 0x47E, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x194, 0x596    ;= "...seriously, what the heck? You're trying a little too hard to ignore my existence... Is this meant to be some kind of joke?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L2160:
    if_flag_47             L21BC, 0x47E, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x194, 0x597    ;= "If you lose to me again, you'll never be able to rank up! Go back, re-enter, then fight me again! Sounds tedious, right...? Well then, you'd better snap to it!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L21BC:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6A, 0, 0
    wait_actor_idle_78     0xA, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x598    ;= "The SemiFinals will be settled with this next match! Just one more win to get that coveted Gold Tamer Rank! Does ^P have the strength to stand up to the Selectors?! And just who will their next opponent be?! This legendary Tamer takes strength to the next level! The unbridled Number One, the super spectacular Digimon... Omnimon...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          8, 0, 0x3000, 0
    wait_camera_73         0
    spawn_slot_22          0, L877C
    wait_frames_11         0xF
    actor_spawn_53         0x66, 0, 0xB, 0x18B, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0x5A
    camera_look_at_74      0xB, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0xB, 0
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    camera_set_72          0xE8, 0x64, 0x1000, 0
    wait_camera_73         0
    if_flag_47             L23E0, 0x47E, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18B, 0x599    ;= "Yo, ^P. I look forward to an interesting match."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L23E0:
    if_flag_47             L243C, 0x47E, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18B, 0x59A    ;= "Let's have another good match, ^P."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L243C:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x59B    ;= "Both Tamers have agreed to a fair and exciting battle! Quietly yet unfailingly, these two burn bright!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x59C    ;= "Ready... ...Fight!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43    ;= "se227"
    actor_wait_anim_80     9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43    ;= "se227"
    sound_play_43          0x44    ;= "se300"
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754    ;= "stop se300"
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x167, -1, 0x165, -1, 0x244    ;= "Susanoomon" | "-" | "Omnimon" | "-" | "IPDramon FM"
    battle_music_103       0x29    ;= "bm306: Colosseum battle (inferred)"
    battle_background_104  0xE
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    music_restore_98
    image_show_68          1, 0, 0x10, 0
    if_flag_47             L2A64, 0x64, 1    ;= "battle won"
    flag_set_45            0x463    ;= "Tamer Rank 3"
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A1    ;= "Busting through the SemiFinals, the winner is ^P! Incredible! You've managed to make it this far! You've now earned yourself the rank of Gold Tamer!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    image_show_68          0, 0, 0x59, 0xD
    palette_anim_193       0, 0, 4, 0xD6, 4, -1, 0x8000, 0
    palette_anim_193       1, 0, 4, 0xEB, 5, 1, 0x8000, 0
    sound_play_43          0x46    ;= "se302"
    actor_set_frame_79     8, 0, -1, 0
    sound_wait_44          0x46    ;= "se302"
    sound_play_43          0x45    ;= "se301"
    wait_frames_11         0x5A
    sound_play_43          0x2755    ;= "stop se301"
    palette_anim_stop_194  0
    palette_anim_stop_194  1
    image_show_68          0, 0, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18B, 0x5A2    ;= "It was a fantastic battle, thank you, ^P. What the Digital World needs right now... Isn't some old legend dug out from the Archives. What it needs is a Tamer like you, who'll shape the future! Well, I guess your next goal will be the title of Digital World Champion. And with it, the Platinum Rank. ...And I know you can do it."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xB, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A3    ;= "We're getting close to the summit of the Digital World! Will ^P be able to reach it?! Please collect your reward for ranking up at the Entrance, And be sure to enter the Final Match!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
L2A64:
    if_flag_47             L2DE0, 0x65, 1    ;= "battle lost"
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A4    ;= "Oh my, and the winner is... Jegal! This is an unexpected loss for ^P!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L2B98, 0x47E, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18B, 0x5A5    ;= "'Unexpected'... That goes for me, too. Not just my win, but moreso your loss... Having said that, you're not the type to just roll over, right? No matter how many attempts it takes you, I'll be right here waiting."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L2B98:
    if_flag_47             L2BF4, 0x47E, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x18B, 0x5A6    ;= "Did I expect too much from you? I'm not really sure... But this wasn't really your true strength just now, was it? I'll be waiting for you here, when you're ready to try again."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L2BF4:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A7    ;= "So close! ^P was so close to earning Gold Tamer Rank, but it slipped through their fingers. Even still, it's just like Jegal said: We'll all be eagerly awaiting your rematch, ^P!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    flag_set_45            0x47E
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xC6, 2, 0    ;= "Colosseum Lobby, map 2427"
L2DE0:
    if_flag_47             L3188, 0x65, 1    ;= "battle lost"
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x59D    ;= "And the winner is... Beelz- I mean, Arville! ^P has lost!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L2F4C, 0x47D, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x194, 0x59E    ;= "Hey, you definitely just said 'Beelz-' then, didn't you...?! You were clearly about to proclaim Beelzemon as the winner! Is this how you treat your Tamers?! Jeez!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L2F4C:
    if_flag_47             L2FA8, 0x47D, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x194, 0x59F    ;= "There you go with 'Beelz-' again! You're doing it on purpose! How on earth could you mix up 'Arville' and 'Beelzemon'?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L2FA8:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A0    ;= "U-Umm... I apologize for that... A-anyway... It's too bad for ^P, taking the loss! We look forward to seeing you take on the challenge again sometime!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    flag_set_45            0x47D
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xC6, 2, 0    ;= "Colosseum Lobby, map 2427"
L3188:
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xC6, 2, 0    ;= "Colosseum Lobby, map 2427"
    ret_7
L3200:
    layers_show_88         3, 0x1F
    control_off_58
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x232, 5, 0, 7, 2, 0, 0, 0
    if_flag_47             L32D8, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x67, 0, 0xA, 0x17D, 3, 0, 7, 2, 0, 0, 0
    jump_5                 L3308
L32D8:
    actor_spawn_53         0x67, 0, 0xA, 0x17C, 3, 0, 7, 2, 0, 0, 0
L3308:
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A8    ;= "We've arrived at the Finals Match of the World Championship! The rise in rank to Platinum Tamer is riding on the results of... These upcoming intense back-to-back battles! Tamers, please step up to the stage!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5A9    ;= "Rising through the ranks, we have the fearsome rookie ^P! Will they end up in the spotlight as Champion of the Digital World?! And can they become the only Platinum Tamer in existence?! Their opponent is the skillful Super Rookie who managed to take down the once-undefeatable combo of BanchoLeomon and Ace!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x44    ;= "se300"
    sound_wait_44          0x44    ;= "se300"
    wait_frames_11         0xF
    if_flag_47             L3528, 0x47F, 0
    if_flag_47             L34DC, 0x97, 1    ;= "the player is the girl"
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17D, 0x5AB    ;= "Aha... This is definitely not how I'd pictured things happening... It's a bit hard to believe, isn't it? And to be facing you, ^P, in a place like this... It feels a little weird saying this, but... don't underestimate me! Let your guard down for even a second and I'll make you regret it!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    jump_5                 L3528
L34DC:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17C, 0x5AA    ;= "Ah... I have to admit, this isn't what I was expecting. I'm struggling to believe it myself. On top of that, to be facing you, ^P, in a place like this... Well, it feels weird saying this, but... don't underestimate me. Drop your guard, even for a moment... and you'll regret it, ok?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L3528:
    if_flag_47             L35E8, 0x47F, 1
    if_flag_47             L359C, 0x97, 1    ;= "the player is the girl"
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17D, 0x5AD    ;= "Don't disappoint me, 'kay?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    jump_5                 L35E8
L359C:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17C, 0x5AC    ;= "Don't let me down, alright?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L35E8:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5AE    ;= "Folks, they're speaking calmly, but their eyes tell a different story! Their fighting spirits are so strong, sparks fly between them! They're ready to go head-to-head, so let the battle begin!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x594    ;= "Ready... ...Fight!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43    ;= "se227"
    actor_wait_anim_80     9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43    ;= "se227"
    sound_play_43          0x44    ;= "se300"
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754    ;= "stop se300"
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x16A, 0x169, -1, 0x168    ;= "-" | "Varodurumon" | "AMTheriumon" | "-" | "Rosemon BM"
    battle_music_103       0x29    ;= "bm306: Colosseum battle (inferred)"
    battle_background_104  0xE
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    music_restore_98
    image_show_68          1, 0, 0x10, 0
    if_flag_47             L4E14, 0x64, 1    ;= "battle won"
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5B0    ;= "And the winner is ^P! What a spectacular performance! What's this? Their opponent also seems happy with this outcome...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L39E4, 0x480, 0
    if_flag_47             L3998, 0x97, 1    ;= "the player is the girl"
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17D, 0x5B2    ;= "Of course! That battle was so much fun! For the first time in my life, I felt the desire to just keep fighting! I think I finally understand how Ace... How BanchoLeomon felt. Thank you, ^P, I'm so happy to have met you."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    jump_5                 L39E4
L3998:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17C, 0x5B1    ;= "You bet! That battle was a ton of fun! For the first time in my life, I felt the desire to keep on fighting! I think I finally understand how Ace... How BanchoLeomon felt. Thank you, ^P, I'm glad to have met you."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L39E4:
    if_flag_47             L3AA4, 0x480, 1
    if_flag_47             L3A58, 0x97, 1    ;= "the player is the girl"
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17D, 0x5B4    ;= "While I'd love to battle with you even just once more... You beat me, so you need to continue forward! Starting over from scratch wouldn't suit you, anyway!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    jump_5                 L3AA4
L3A58:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17C, 0x5B3    ;= "While I'd love to battle with you even one more time... You beat me, so you should press onwards! Starting all over again wouldn't suit you, after all, now would it?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L3AA4:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        0xA, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5B5    ;= "The road to World Champion, and the Platinum Tamer Rank, is down to just one more match! Super Rookie ^P! Your final match is against a literal 'living legend'! A mysterious group of Tamers, undefeated until their retirement, hailing from the the time of the original Tamer Union! Gold Tamers with nigh-invincible Mega-level Digimon at their side! Defeating them ensures your acceptance as Platinum rank! Now! Here! They! Are!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          8, 0, 0x3000, 0
    wait_camera_73         0
    spawn_slot_22          0, L877C
    wait_frames_11         0xF
    actor_spawn_53         0x66, 0, 0xB, 0x185, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0x5A
    camera_look_at_74      0xB, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0xB, 0
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    camera_set_72          0xE8, 0x64, 0x1000, 0
    wait_camera_73         0
    if_flag_47             L3CB0, 0x480, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x185, 0x5B6    ;= "...We've kept you fools waiting, haven't we? It's us, the Bandits!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L3CB0:
    if_flag_47             L3D0C, 0x480, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x185, 0x5B7    ;= "Enough already! We've beaten you once already! Haven't you had enough, yet?! We won't allow you to win!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L3D0C:
    actor_spawn_53         0x6E, 0, 0xC, 0x186, 3, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_spawn_53         0x6E, 0, 0xD, 0x187, 3, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0xF
    actor_place_77         0xD, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 1, 3, 0
    if_flag_47             L3EB0, 0x480, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x186, 0x5B8    ;= "Judging from the atmosphere... I get the feeling no one was really expecting us, huh...?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
L3EB0:
    if_flag_47             L3F0C, 0x480, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x186, 0x5B9    ;= "Well, as Tamers, we have lost pretty frequently, haven't we?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
L3F0C:
    wait_frames_11         0xF
    if_flag_47             L3F70, 0x480, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x187, 0x5BA    ;= "Whoa... everyone's gone silent... This is so awkward...!"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
L3F70:
    if_flag_47             L3FCC, 0x480, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x187, 0x5BB    ;= "It can't be helped, especially as we're not technically Tamers now."
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
L3FCC:
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5BC    ;= "Both parties are expected to engage in a fair fight... okay...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xB, 1, 1, 0
    if_flag_47             L4090, 0x480, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x185, 0x5BD    ;= "Enough of your blabbering! When it comes to battle, It's either you win and survive, or you end up kicking the bucket! Though in reality, it's not the Tamers who suffer... Only their Digimon...!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L4090:
    if_flag_47             L40EC, 0x480, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x185, 0x5BE    ;= "Just look at how far fighting 'fair' gets you! No matter how hard you try, nothing will change! Just give up already!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L40EC:
    actor_set_pose_114     0xB, 1, 3, 0
    wait_frames_11         0x5A
    spawn_slot_22          0, L87B8
    spawn_slot_22          1, L8820
    spawn_slot_22          2, L87EC
    sound_play_43          0x75    ;= "se349"
    wait_frames_11         0x1E
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_spawn_53         0x67, 0, 0xB, 0x1D1, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_spawn_53         0x71, 0, 0xC, 0x1D2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 3, 0
    actor_spawn_53         0x70, 0, 0xD, 0x1D3, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 3, 0
    sound_wait_44          0x75    ;= "se349"
    slot_wait_27           0
    slot_wait_27           1
    slot_wait_27           2
    music_play_41          -1    ;= "stop"
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5BF    ;= "Oh my, it appears... The Bandits have shapeshifted into their Monster Mode...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    if_flag_47             L4350, 0x480, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1D1, 0x5C0    ;= "Of the first wave of Tamers who vanished from this world, We Numbers are the only survivors left... By the time we finally awoke, everyone we knew was gone. Except for the Numbers left in this monstrous form... the 'fair' ones... not one of them survived!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L4350:
    if_flag_47             L43AC, 0x480, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1D1, 0x5C1    ;= "As Tamers, we were nothing but failures, anyway. We get by better by doing the fighting ourselves! We no longer have partners, so we'll show you our true power!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L43AC:
    spawn_slot_22          0, L87B8
    spawn_slot_22          1, L8820
    spawn_slot_22          2, L87EC
    sound_play_43          0x75    ;= "se349"
    wait_frames_11         0x1E
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    sound_wait_44          0x75    ;= "se349"
    slot_wait_27           0
    slot_wait_27           1
    slot_wait_27           2
    music_play_41          0x2D    ;= "bm500"
    spawn_slot_22          3, L8854
    wait_frames_11         0x3C
    actor_spawn_53         0x6F, 0, 0xE, 0x1D4, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 3, 0
    slot_wait_27           3
    if_flag_47             L44E8, 0x480, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1D4, 0x5C2    ;= "We'll tell you this one more time, ^P, If you don't want to lose anyone, hurry and return to the Real World!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
L44E8:
    if_flag_47             L4544, 0x480, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1D4, 0x5C3    ;= "^P, if you continue to disappoint us, We'll strike you down, right here and now!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
L4544:
    actor_place_77         0xE, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xE, 3, 3, 0
    sound_play_43          0x43    ;= "se227"
    sound_wait_44          0x43    ;= "se227"
    sound_play_43          0x44    ;= "se300"
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754    ;= "stop se300"
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x16B, -1, -1, -1    ;= "-" | "EXEraser Ω" | "-" | "-" | "-"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0xE
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    music_play_41          0x13    ;= "bm111: Battle Stage"
    image_show_68          1, 0, 0x10, 0
    if_flag_47             L4A94, 0x64, 1    ;= "battle won"
    flag_set_45            0x524
    flag_set_45            0x464    ;= "Tamer Rank 4"
    flag_clear_46          0x45F
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5CB    ;= "And the winner is... ^P! They've done it! They've managed to achieve the title of World Champion, And received the Platinum Tamer rank!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    image_show_68          0, 0, 0x5A, 0xD
    palette_anim_193       0, 0, 4, 0xD6, 4, -1, 0x8000, 0
    palette_anim_193       1, 0, 4, 0xEB, 5, 1, 0x8000, 0
    sound_play_43          0x46    ;= "se302"
    actor_set_frame_79     8, 0, -1, 0
    sound_wait_44          0x46    ;= "se302"
    sound_play_43          0x45    ;= "se301"
    wait_frames_11         0x5A
    sound_play_43          0x2755    ;= "stop se301"
    palette_anim_stop_194  0
    palette_anim_stop_194  1
    image_show_68          0, 0, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1D4, 0x5CC    ;= "Hmph, its as I thought... You possess great power. A Tamer that can stand toe to toe against the Selectors... I guess that leaves just you alone able to do the job. The question is whether you understand that yourself or not..."
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xE, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xE, 3, 3, 0
    camera_look_at_74      0xE, 0, 0, 0x3000, 0
    wait_camera_73         0
    camera_follow_71       0xE, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1D4, 0x5CD    ;= "We have some business to settle with the boss of the Selectors. For that, we required some fresh bait. No one knows who the leader of the Selectors truly is... We've been searching this entire time, but we've met with nothing. That's why we need you to be our bait. We're counting on you, ^P. Give it your all!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    wait_frames_11         0xF
    actor_place_77         0xE, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    camera_look_at_74      0xE, 0, 0, 0x1800, 0
    wait_camera_73         0
    actor_set_pose_114     0xE, 3, 3, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L877C
    actor_remove_83        0xE, 0
    slot_wait_27           0
    camera_set_72          0xE8, 0x64, 0x3000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5CE    ;= "What a pair of fantastic rivals, they put on a brilliant show! Everyone! Please give them all a huge round of applause! ....................... I've just been informed that the leader of the Tamer Union, Kernel, himself, has an important announcement to make. Please listen politely, everyone!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
L4A94:
    if_flag_47             L4E14, 0x65, 1    ;= "battle lost"
    flag_clear_46          0x45F
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5CF    ;= "And the winner is... The Bandits..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L4BD8, 0x480, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1D4, 0x5D0    ;= "While talking about fairness makes you look good, There's no meaning to it when you lose! When a Tamer loses, it means their Digimon also loses. And the ones in actual pain are the Digimon themselves! If you don't understand that, then you should quit being a Tamer!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
L4BD8:
    if_flag_47             L4C34, 0x480, 1
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1D4, 0x5D1    ;= "So that's all you've got, huh... Then we have no use for you. Go join all those other worthless small fry over there."
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
L4C34:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5D2    ;= "Well then, ^P, We'll wait for you to try again. Since, well... it doesn't seem right to leave things as they are..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    flag_set_45            0x480
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        9, 0
    actor_remove_83        0xE, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xC6, 2, 0    ;= "Colosseum Lobby, map 2427"
L4E14:
    if_flag_47             L52E8, 0x65, 1    ;= "battle lost"
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    if_flag_47             L4F20, 0x97, 1    ;= "the player is the girl"
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5C5    ;= "And the winner is... Kizuna! ^P has been defeated!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    jump_5                 L4F6C
L4F20:
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5C4    ;= "And the winner is... Shuu! ^P has been defeated!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L4F6C:
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L5048, 0x47F, 0
    if_flag_47             L4FFC, 0x97, 1    ;= "the player is the girl"
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17D, 0x5C7    ;= "................... I'm disappointed, ^P. To think the battle I dreamed of having turned out like this..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    jump_5                 L5048
L4FFC:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17C, 0x5C6    ;= "................... I'm disappointed, ^P. To think the battle I dreamed of having turned out like this..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L5048:
    if_flag_47             L5108, 0x47F, 1
    if_flag_47             L50BC, 0x97, 1    ;= "the player is the girl"
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17D, 0x5C9    ;= "You can't let things end like this, can you...? But if this really is all you can do... Then don't worry about coming back."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    jump_5                 L5108
L50BC:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x17C, 0x5C8    ;= "You can't let things end like this, can you...? But if this really is all you can muster... Then don't bother coming back."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L5108:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5CA    ;= "Isn't that quite the harsh comment?! Though truthfully, these harsh but passionate words... Might help ^P outgrow their naivety and try again! How will ^P respond to this?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    flag_set_45            0x47F
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xC6, 2, 0    ;= "Colosseum Lobby, map 2427"
L52E8:
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                0xC8, 0x65, 0    ;= "Battle Stage, map 2429"
    ret_7
L5348:
    layers_show_88         3, 0x1F
    control_off_58
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x232, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xA, 0x247, 3, 0, 7, 2, 0, 0, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5D3    ;= "Today we're stepping into never before seen territory! It's the rank up match for the Legend Tamer rank! The pinnacle of Tamer achievement, a legendary rank only reachable by a select few, even among Platinum Tamers! Can both participants please step onto the stage!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5D4    ;= "While ^P has been winning battles left and right, Their next opponent won't go down so easily! Back when there were still many Tamers in the Digital World... She acted as leader of a large group within the Tamer Union! It's Chief Julia...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x44    ;= "se300"
    sound_wait_44          0x44    ;= "se300"
    wait_frames_11         0xF
    if_flag_47             L55C4, 0x481, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x247, 0x5D5    ;= "The feeling of being called a living legend... Want to know what that feels like? I'll gladly show you."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L55C4:
    if_flag_47             L5620, 0x481, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x247, 0x5D6    ;= "I see you've returned to show me your power once again... However, if you can't win against me, who's simply archived data... Then I don't believe there's a future for you in this world."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L5620:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5D7    ;= "Not that I have to tell either of you to fight fairly, but... May the two of you engage in a fair and exciting match!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x594    ;= "Ready... ...Fight!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43    ;= "se227"
    actor_wait_anim_80     9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43    ;= "se227"
    sound_play_43          0x44    ;= "se300"
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754    ;= "stop se300"
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x177, -1, 0x179, 0x178    ;= "-" | "CGallantmon" | "-" | "MGaogamon BM" | "Demon"
    battle_music_103       0x29    ;= "bm306: Colosseum battle (inferred)"
    battle_background_104  0xE
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    music_restore_98
    image_show_68          1, 0, 0x10, 0
    if_flag_47             L7028, 0x64, 1    ;= "battle won"
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5D9    ;= "And the winner is... ^P! They've taken the first step towards the title of Legend Tamer!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L59B8, 0x482, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x247, 0x5DA    ;= "Work hard and earn the title of Legend Tamer, got it? I never wanted to be called a legend by anyone... Because I was still so young... Having lost my true self, I feel that even more so, now."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L59B8:
    if_flag_47             L5A14, 0x482, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x247, 0x5DB    ;= "With this, you've managed to overcome one of the legends! While its obvious you possess great power... What you'll be tested on next is... Your feelings."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L5A14:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        0xA, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5DC    ;= "^P is just a few steps away from the title of Legend! As for their next opponent, He's another legendary leader. Having led the old Tamer Union together with Chief Julia... It's Chief Glare...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          8, 0, 0x3000, 0
    wait_camera_73         0
    spawn_slot_22          0, L877C
    wait_frames_11         0xF
    actor_spawn_53         0x66, 0, 0xB, 0x248, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0x5A
    camera_look_at_74      0xB, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0xB, 0
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    camera_set_72          0xE8, 0x64, 0x1000, 0
    wait_camera_73         0
    if_flag_47             L5C20, 0x482, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x248, 0x5DD    ;= "I never expected to set foot in this Colosseum again. I don't know whether to laugh or cry... it's a strange feeling. Right now, all I am is plain old archived data, But I'll be sure to give you a good fight, at the very least."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L5C20:
    if_flag_47             L5C7C, 0x482, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x248, 0x5DE    ;= "Come now, ^P! Show me one more time... Whether you can overcome another old legend... Show me whether you have that potential!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L5C7C:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5DF    ;= "Not that I have to say this, but may you two engage in a fair fight!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x594    ;= "Ready... ...Fight!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43    ;= "se227"
    actor_wait_anim_80     9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43    ;= "se227"
    sound_play_43          0x44    ;= "se300"
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754    ;= "stop se300"
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x17B, 0x17A, 0x17C, -1    ;= "-" | "Gallantmon CM" | "Ophanimon" | "SGreymon BM" | "-"
    battle_music_103       0x29    ;= "bm306: Colosseum battle (inferred)"
    battle_background_104  0xE
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    music_restore_98
    image_show_68          1, 0, 0x10, 0
    if_flag_47             L6C80, 0x64, 1    ;= "battle won"
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5E5    ;= "And the winner is ^P! They've done it! They're just a single step away from the title of Legend Tamer!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L6000, 0x483, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x248, 0x5E6    ;= "It's so strange, ^P... For some reason, I feel such frustration about losing to you. But I'm just some archived data that's been stored in the library... Does a heart still exist somewhere within me...?"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L6000:
    if_flag_47             L605C, 0x483, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x248, 0x5E7    ;= "You've managed to successfully overcome us. You're so close... don't let your focus slip at the finish line. Your final opponent is the real deal."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L605C:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xB, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_remove_83        0xB, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5E8    ;= "The final challenger has arrived! A figure that I'm sure none of us can ever forget... It's Kernel...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          8, 0, 0x3000, 0
    wait_camera_73         0
    spawn_slot_22          0, L877C
    wait_frames_11         0xF
    actor_spawn_53         0x66, 0, 0xC, 0x188, 3, 0, 7, 2, 0, 0, 0
    wait_frames_11         0x5A
    camera_look_at_74      0xC, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0xC, 0
    actor_place_77         0xC, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    if_flag_47             L624C, 0x483, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x188, 0x5E9    ;= "Hey, ^P... I really owe you. I am here now, not as the boss of the Selectors... But as a regular Tamer who wishes to challenge you."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
L624C:
    if_flag_47             L62A8, 0x483, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x188, 0x5EA    ;= "No matter when, no matter how often, I'll accept your challenge. Now, shall we get started?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
L62A8:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5EB    ;= "A data copy of one of the original engineers of the Digital World, Left behind on Archive Island so long ago... Kernel... He may have lost the power to change this world, but... As ^P's final opponent... There can be no opponent more challenging than him!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_place_77         9, -1, 0x69, 0x1800, 0
    actor_set_frame_79     9, 0xE, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5EC    ;= "Will this be ^P's final battle?! Ready... ...Fight!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    sound_play_43          0x43    ;= "se227"
    actor_wait_anim_80     9, 0
    camera_set_72          0xE8, 0x64, 0x4000, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_wait_44          0x43    ;= "se227"
    sound_play_43          0x44    ;= "se300"
    wait_camera_73         0
    wait_frames_11         0x5A
    sound_play_43          0x2754    ;= "stop se300"
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     0x17F, -1, 0x17D, -1, 0x17E    ;= "Apocalymon" | "-" | "Minomon" | "-" | "Examon"
    battle_music_103       0x29    ;= "bm306: Colosseum battle (inferred)"
    battle_background_104  0xE
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    music_restore_98
    image_show_68          1, 0, 0x10, 0
    if_flag_47             L68D8, 0x64, 1    ;= "battle won"
    flag_set_45            0x465    ;= "Tamer Rank 5"
    flag_clear_46          0x45F
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x1800, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5F1    ;= "And the winner is... ^P! They've finally done it! They've defeated everyone who's stood in their way! They've finally attained the legendary rank of Legend Tamer!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    image_show_68          0, 0, 0x5B, 0xC
    palette_anim_193       0, 0, 4, 0xC6, 4, -1, 0x8000, 0
    palette_anim_193       1, 0, 4, 0xDB, 5, 1, 0x8000, 0
    sound_play_43          0x46    ;= "se302"
    actor_set_frame_79     8, 0, -1, 0
    sound_wait_44          0x46    ;= "se302"
    sound_play_43          0x45    ;= "se301"
    wait_frames_11         0x5A
    sound_play_43          0x2755    ;= "stop se301"
    palette_anim_stop_194  0
    palette_anim_stop_194  1
    image_show_68          0, 0, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0xE8, 0x64, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x188, 0x5F2    ;= "I had no doubt that you were an extraordinary Tamer, but.... Now you're one of the greatest Tamers to exist in this World. Congratulations, ^P, and thank you."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_remove_83        0xC, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5F3    ;= "Now then, ^P... Or should I say, Legend Tamer ^P, well done! Be sure to collect your prize from the desk at the entrance."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
L68D8:
    if_flag_47             L6C80, 0x65, 1    ;= "battle lost"
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5F4    ;= "And the winner is Kernel! Too bad, ^P. Turns out this battle was not the final step for you!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L6A44, 0x483, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x188, 0x5F5    ;= "Thank you, ^P. Right now, I'm... so incredibly happy. With this, I get to battle with you once again."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
L6A44:
    if_flag_47             L6AA0, 0x483, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x188, 0x5F6    ;= "It's a weird feeling, beating you once again... While it's a little disappointing, I also feel slightly relieved, as well. Please try again, and be sure to defeat me next time."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
L6AA0:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5F7    ;= "As Kernel has just said... We're all eagerly awaiting your rematch with him!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    flag_set_45            0x483
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        9, 0
    actor_remove_83        0xC, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xC6, 2, 0    ;= "Colosseum Lobby, map 2427"
L6C80:
    if_flag_47             L7028, 0x65, 1    ;= "battle lost"
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5ED    ;= "And the winner is... Chief Glare! ^P has taken the loss! It was a close match, but ^P couldn't quite cut it!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L6DEC, 0x482, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x248, 0x5EE    ;= "You would have won without a doubt with a little more effort. But... I'll let you in on a little secret. It's much more fun to have something to chase after. Once you're the one being chased, you can never stop or slow down. You'll understand some day..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L6DEC:
    if_flag_47             L6E48, 0x482, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x248, 0x5EF    ;= "You're beginning to get a feel for your own power, aren't you? Keep your composure when you fight and victory will be yours. If you can't win however... Maybe that means you're not ready to take on the responsibility of becoming a Legendary Tamer."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
L6E48:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5F0    ;= "It's too bad, ^P... Please do take up the challenge again!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    flag_set_45            0x482
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        9, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xC6, 2, 0    ;= "Colosseum Lobby, map 2427"
L7028:
    if_flag_47             L73D0, 0x65, 1    ;= "battle lost"
    flag_clear_46          0x45F
    actor_set_pose_114     9, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0xA000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5E1    ;= "And the winner is... Chief Julia! An expected outcome, of course! She's truly shown the clear difference between them!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0xE8, 0x64, 0x1800, 0
    wait_camera_73         0
    if_flag_47             L7194, 0x481, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x247, 0x5E2    ;= "........................ I do not believe that you have lost to me. No, you have lost to the power and weight of the legend itself. No matter your skill, it can only take you so far."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L7194:
    if_flag_47             L71F0, 0x481, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x247, 0x5E3    ;= "Defeating us is akin to overcoming a legend... Surely you didn't believe it would be so simple? But don't worry... I know you can become a legend someday."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
L71F0:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x5E4    ;= "Some words of encouragement to ^P from Chief Julia! Her expectations of this young Tamer are quite clear! Don't stop here, please do take on the challenge again!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    flag_set_45            0x481
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xC6, 2, 0    ;= "Colosseum Lobby, map 2427"
L73D0:
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xC6, 2, 0    ;= "Colosseum Lobby, map 2427"
    ret_7
L743C:
    layers_show_88         3, 0x1F
    control_off_58
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x65, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6D, 0, 9, 0x188, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 1, 4, 0
    flag_set_45            0x525
    camera_look_at_74      9, 0, 0, 0, 0
    wait_camera_73         0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 2, 0
    actor_set_frame_79     9, 0x28, -1, 0
    say_93                 9, 0x188, 0x5F8    ;= "First, I'd like to praise every participant for their effort! We now have a Champion to carry the responsibilities of a new era! As well as the only Platinum Tamer in existence! I, Kernel, would like to announce this here and now! From now on, we, the new Tamer Union... Will lead the Tamer teams we have been training until now, And we shall be launching a counterattack on the Selectors!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x44    ;= "se300"
    wait_frames_11         0x78
    sound_play_43          0x2754    ;= "stop se300"
    textbox_open_90        0, 2, 0
    actor_set_frame_79     9, 0x28, -1, 0
    say_93                 9, 0x188, 0x5F9    ;= "I sincerely apologize for keeping you all waiting! The future of the Digital World will now... ...Huh...?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    music_play_41          -1    ;= "stop"
    actor_spawn_53         0x66, 0, 0xA, 0x189, 3, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    music_play_41          0x33    ;= "bm506"
    camera_look_at_74      0xA, 0, 0, 0x3000, 0
    wait_camera_73         0
    camera_follow_71       0xA, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x189, 0x5FA    ;= "Checking Erase list... ...................... Kernel, leader of the rebel group: sighted."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_place_77         0xA, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_spawn_53         0x6E, 0, 0xB, 0x189, 3, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    actor_place_77         0xB, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x71, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_spawn_53         0x6E, 0, 0xC, 0x189, 3, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    actor_place_77         0xC, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_spawn_53         0x75, 0, 0xD, 0x189, 7, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    actor_place_77         0xD, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x73, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 1, 7, 0
    actor_spawn_53         0x75, 0, 0xE, 0x189, 7, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    actor_place_77         0xE, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0x74, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xE, 1, 7, 0
    actor_spawn_53         0x75, 0, 0xF, 0x189, 7, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    actor_place_77         0xF, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xF, 0
    actor_set_pose_114     0xF, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x5FB    ;= "Checking Erase list. Checking Erase list. Restrain all Tamers belonging to the rebel group."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x189, 0x5FC    ;= "Checking Erase list. Checking Erase list. Capture all Digimon belonging to the rebel group."
    textbox_close_92
    actor_set_pose_114     0xF, 1, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x5FD    ;= "Stay back! Don't you dare hurt my comrades!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x5FE    ;= "Checking Erase list. Checking Erase list. Apprehend the leader of the rebel group."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     0xA, 0x2C, -1, 0
    actor_set_frame_79     0xB, 0x2C, -1, 0
    actor_set_frame_79     0xC, 0x2C, -1, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0xC, 0x2E, -1, 0
    sound_play_43          0x74    ;= "se348"
    wait_frames_11         0x3C
    spawn_slot_22          0, L8898
    sound_play_43          0x75    ;= "se349"
    wait_frames_11         0xF
    slot_wait_27           0
    spawn_slot_22          1, L88CC
    wait_frames_11         0x14
    actor_remove_83        9, 0
    slot_wait_27           1
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x5FF    ;= "48% of the rebel group's Digimon have been captured. 32% of the rebel group's Tamers have been restrained."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_place_77         0xF, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0xF, 0
    actor_set_pose_114     0xF, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x189, 0x600    ;= "Checking Erase list. A P-rank candidate Tamer...? No... this one's different... Actual Platinum Tamer sighted!"
    textbox_close_92
    actor_set_pose_114     0xF, 1, -1, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    spawn_slot_22          2, L8908
    spawn_slot_22          3, L893C
    spawn_slot_22          4, L8970
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    actor_remove_83        0xF, 0
    sound_play_43          0x75    ;= "se349"
    wait_frames_11         0x1E
    actor_spawn_53         0x73, 0, 0xD, 0x18A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_spawn_53         0x74, 0, 0xE, 0x18A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 7, 0
    actor_spawn_53         0x65, 0, 0xF, 0x18A, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xF, 3, 7, 0
    sound_wait_44          0x75    ;= "se349"
    wait_frames_11         0xF
    slot_wait_27           2
    slot_wait_27           3
    slot_wait_27           4
    sound_wait_44          0x75    ;= "se349"
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x16D, 0x16C, 0x16E, -1    ;= "-" | "Shift Eraser" | "Shift Eraser" | "Shift Eraser" | "-"
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0xE
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    image_show_68          1, 0, 0x10, 0
    if_flag_47             L86AC, 0x64, 1    ;= "battle won"
    flag_set_45            0x526
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_emote_81         0xF, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xF, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x189, 0x601    ;= "Reporting to all Selectors, there is interference from a Platinum Tamer. ......................."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x602    ;= "Message received from Selectors, processing order to retreat... Retreat. Retreat."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x18A, 0x603    ;= "86% of the rebel group's Digimon have been captured. 92% of the rebel group's Tamers have been restrained. Retreat. Retreat."
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L89A4
    spawn_slot_22          1, L89D8
    spawn_slot_22          2, L8A0C
    spawn_slot_22          3, L8A40
    spawn_slot_22          4, L8A74
    spawn_slot_22          5, L8AA8
    sound_play_43          0x65    ;= "se333"
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    actor_remove_83        0xF, 0
    sound_wait_44          0x65    ;= "se333"
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0x5A
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_spawn_53         0x6B, 0, 9, 0x232, 5, 0, 7, 2, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    actor_emote_81         8, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    music_play_41          0x2D    ;= "bm500"
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         9, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6D, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x604    ;= "T-this is a disaster! Every single person in the Colosseum... They've been kidnapped and taken to the Erasers' DigiShip!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x605    ;= "Please, ^P! As a Platinum Tamer, you're the only one we can count on! Please find out where the Erasers are headed and save everyone! No, please save the entire Digital World!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x232, 0x606    ;= "I wish you luck! Stay safe!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         8, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    spawn_slot_22          0, L8740
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                9, 0x6E, 0    ;= "Entrance Room, map 1006"
L86AC:
    if_flag_47             L873C, 0x65, 1    ;= "battle lost"
    actor_remove_83        8, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    actor_remove_83        0xF, 0
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                0xA, 0x6C, 0    ;= "Private Room, map 1007"
L873C:
    ret_7
L8740:
    obj_create_at_point_128 0, 0x9D5, 0, 0x64, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L877C:
    obj_create_at_point_128 0, 0x9D5, 0, 0x66, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L87B8:
    obj_create_at_point_128 0, 0x9E4, 0, 0x67, 0xE, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L87EC:
    obj_create_at_point_128 0, 0x9E4, 0, 0x71, 0xE, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8820:
    obj_create_at_point_128 0, 0x9E4, 0, 0x70, 0xE, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8854:
    obj_create_at_point_128 0, 0x9EB, 0, 0x6F, 0xD, 0, 0, 0, 0
    sound_play_43          0x79    ;= "se353"
    sound_wait_44          0x79    ;= "se353"
    wait_frames_11         0xB4
    exit_0
L8898:
    obj_create_at_point_128 0, 0x9E0, 0, 0x67, 0xC, 0, 0, 0, 0
    wait_frames_11         0x46
    exit_0
L88CC:
    obj_create_at_point_128 0, 0x9D5, 0, 0x67, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L8908:
    obj_create_at_point_128 0, 0x9E4, 0, 0x65, 0xE, 0, 0x3C, 2, 0
    wait_frames_11         0x5A
    exit_0
L893C:
    obj_create_at_point_128 0, 0x9E4, 0, 0x73, 0xE, 0, 0x32, 2, 0
    wait_frames_11         0x5A
    exit_0
L8970:
    obj_create_at_point_128 0, 0x9E4, 0, 0x74, 0xE, 0, 0x28, 2, 0
    wait_frames_11         0x5A
    exit_0
L89A4:
    obj_create_at_point_128 0, 0x9E1, 0, 0x6F, 0xC, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L89D8:
    obj_create_at_point_128 0, 0x9E1, 0, 0x70, 0xC, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8A0C:
    obj_create_at_point_128 0, 0x9E1, 0, 0x71, 0xC, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8A40:
    obj_create_at_point_128 0, 0x9E1, 0, 0x65, 0xC, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8A74:
    obj_create_at_point_128 0, 0x9E1, 0, 0x73, 0xC, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8AA8:
    obj_create_at_point_128 0, 0x9E1, 0, 0x74, 0xC, 0, 0, 0, 0
    wait_frames_11         0x5A
    exit_0
L8ADC:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L8AF4:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L8B94, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L8B74, 0, 0
    digireport_175         1
    jump_5                 L8B7C
L8B74:
    digireport_175         0
L8B7C:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L8B94:
    wait_frames_11         0
    jump_1                 L8AF4
L8BA4:
    set_handler_55         L8BB0
    exit_0
L8BB0:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L8BF4, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L8C04
L8BF4:
    control_on_57
    set_handler_55         0
    ret_7
L8C04:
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
    spawn_slot_22          0, LBBF8
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L8D2C
    if_flag_47             L8D04, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L8D04:
    if_flag_47             L8D2C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L8D2C:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L8D48:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L8D7C:
    set_handler_55         L8D88
    exit_0
L8D88:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L9318, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L9250, 0x577, 1
    if_flag_47             L9250, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L9250:
    if_flag_47             L92F0, 0x453, 0    ;= "story finished"
    if_flag_47             L9288, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L9288:
    if_flag_47             L92B0, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L92B0:
    if_flag_47             L92D8, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L92D8:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L92F0:
    if_flag_47             L9318, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L9318:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L933C:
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
    if_var_21              L9428, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L9428:
    if_var_21              L9464, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L9464:
    if_var_21              L955C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, LA580
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 LA088
L955C:
    set_handler_55         0
    ret_7
L9568:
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
    if_var_21              L9654, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L9654:
    if_var_21              L9824, 0x5000, -1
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
    spawn_slot_22          0, LA5C0
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L97F4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L97CC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L97CC:
    if_flag_47             L97F4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L97F4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LA088
L9824:
    set_handler_55         0
    ret_7
L9830:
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
    if_var_21              L991C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L991C:
    if_var_21              L9AEC, 0x5000, -1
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
    spawn_slot_22          0, LA600
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L9ABC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L9A94, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L9A94:
    if_flag_47             L9ABC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L9ABC:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LA088
L9AEC:
    set_handler_55         0
    ret_7
L9AF8:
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
    if_var_21              L9BE4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L9BE4:
    if_var_21              L9DB4, 0x5000, -1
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
    spawn_slot_22          0, LA640
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L9D84, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L9D5C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L9D5C:
    if_flag_47             L9D84, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L9D84:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LA088
L9DB4:
    set_handler_55         0
    ret_7
L9DC0:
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
    if_var_21              L9EAC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L9EAC:
    if_var_21              LA07C, 0x5000, -1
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
    spawn_slot_22          0, LA640
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LA04C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LA024, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LA024:
    if_flag_47             LA04C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LA04C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LA088
LA07C:
    set_handler_55         0
    ret_7
LA088:
    var_set_19             1, 0
    music_save_97
    if_var_21              LA0C0, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
LA0C0:
    if_var_21              LA0E8, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
LA0E8:
    field_screen_153       0, 0
    if_var_21              LA134, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
LA134:
    if_var_21              LA194, 1, 0
    if_flag_47             LA16C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LA16C:
    if_flag_47             LA194, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LA194:
    if_var_21              LA1BC, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
LA1BC:
    if_var_21              LA1E4, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
LA1E4:
    if_var_21              LA20C, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
LA20C:
    if_var_21              LA234, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
LA234:
    if_var_21              LA25C, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
LA25C:
    if_var_21              LA284, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
LA284:
    if_var_21              LA2AC, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
LA2AC:
    if_var_21              LA2D4, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
LA2D4:
    if_var_21              LA2FC, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
LA2FC:
    if_var_21              LA324, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
LA324:
    if_var_21              LA34C, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
LA34C:
    if_var_21              LA374, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
LA374:
    if_var_21              LA39C, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
LA39C:
    if_var_21              LA3C4, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
LA3C4:
    if_var_21              LA3EC, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
LA3EC:
    if_var_21              LA414, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
LA414:
    if_var_21              LA43C, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
LA43C:
    if_var_21              LA464, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
LA464:
    if_var_21              LA48C, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
LA48C:
    if_var_21              LA4B4, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
LA4B4:
    if_var_21              LA4DC, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
LA4DC:
    if_var_21              LA504, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
LA504:
    if_var_21              LA52C, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
LA52C:
    if_var_21              LA554, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
LA554:
    if_var_21              LA57C, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
LA57C:
    ret_7
LA580:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LA5C0:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LA600:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LA640:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LA680:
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
LA758:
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
LA830:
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
LA908:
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
LA9E0:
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
LAAB8:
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
LAB90:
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
LAC68:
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
LAD40:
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
LAE18:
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
LAEF0:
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
LAFC8:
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
LB0A0:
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
LB234:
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
LB3C8:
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
    spawn_slot_22          0, LB4C4
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
LB4C4:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LB500:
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
    spawn_slot_22          0, LB5FC
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
LB5FC:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LB638:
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
    spawn_slot_22          0, LB8A0
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
LB8A0:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
LB8DC:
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
    spawn_slot_22          0, LBB44
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
LBB44:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
LBB80:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
LBBBC:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
LBBF8:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LBC48:
    exit_0
.data
.points  ; id, x, y
    .point 117, 520, 288
    .point 116, 424, 216
    .point 115, 376, 240
    .point 114, 400, 228
    .point 113, 344, 176
    .point 112, 296, 201
    .point 111, 320, 188
    .point 110, 184, 120
    .point 109, 360, 208
    .point 108, 488, 144
    .point 107, 520, 111
    .point 106, 600, 72
    .point 105, 424, 176
    .point 104, 392, 192
    .point 103, 344, 200
    .point 102, 136, 96
    .point 101, 376, 216
    .point 100, 585, 321
    .point 0, 168, 112
    .point 1, 552, 304
    .point 2, 552, 96
.areas  ; id, then the x, y of 4 corners, clockwise
