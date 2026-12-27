; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x8818, 0x88AA, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xEE, 0, 0
    music_play_41          0x10    ;= "bm108: Risk Factory, map 2528"
    menu_script_69         L5770
    if_flag_47             L0088, 0x452, 1    ;= "story part 5"
    if_flag_47             L0088, 0x535, 1
    if_flag_47             L0088, 0x536, 0
    call_6                 L01BC
L0088:
    if_flag_47             L0178, 0x453, 1    ;= "story finished"
    if_flag_47             L00C0, 0x544, 1
    if_flag_47             L00C0, 0x545, 0
    call_6                 L2F5C
L00C0:
    if_flag_47             L00E8, 0x545, 1
    if_flag_47             L00E8, 0x546, 0
    call_6                 L3FF4
L00E8:
    if_flag_47             L0110, 0x546, 1
    if_flag_47             L0110, 0x472, 0
    call_6                 L48E4
L0110:
    if_flag_47             L0178, 0x472, 1
    if_flag_47             L0138, 0x7B4, 0    ;= "quest 47 accepted: Battles, battles and more battles!"
    call_6                 L4E04
L0138:
    if_flag_47             L0150, 0x7BA, 1    ;= "quest 47 finished: Battles, battles and more battles!"
    call_6                 L4E04
L0150:
    if_flag_47             L0178, 0x7B4, 1    ;= "quest 47 accepted: Battles, battles and more battles!"
    if_flag_47             L0178, 0x7BA, 0    ;= "quest 47 finished: Battles, battles and more battles!"
    call_6                 L52E0
L0178:
    stage_trigger_99       -1, L5948
    call_6                 L01B8
    call_6                 L01B4
    player_place_54        4, 0, 0
    call_6                 L5914
    goto_10                L56A8
L01B4:
    ret_7
L01B8:
    ret_7
L01BC:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xE, 0x18B, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, 0, 0xF, 0x249, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xF, 3, -1, 0
    var_set_19             0, 0
    var_set_19             1, 0
    var_set_19             2, 0
    var_set_19             3, 0
    spawn_slot_22          0, L2924
    flag_set_45            0x536
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2F, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_set_72          0, 0x20, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x18B, 0x633    ;= "Erasure is... freedom... Erasure is... liberation... Everything is for... the sake of... the great Selectors..."
    textbox_close_92
    actor_set_pose_114     0xE, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x249, 0x634    ;= "Erasure is... happiness... Erasure is... eternal... Everything is for... the sake of... our mother, the Ancient Tree..."
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    actor_place_77         0xE, -1, 0x6D, 0x1000, 0
    actor_place_77         0xF, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    actor_remove_83        0xE, 0
    wait_actor_idle_78     0xF, 0
    actor_remove_83        0xF, 0
    spawn_slot_22          1, L29C4
    sound_play_43          0x82    ;= "se362"
    wait_frames_11         0x1E
    spawn_slot_22          2, L29FC
    wait_frames_11         0x1E
    spawn_slot_22          3, L2A34
    wait_frames_11         0x1E
    spawn_slot_22          4, L2A6C
    wait_frames_11         0x1E
    spawn_slot_22          5, L2AA4
    wait_frames_11         0xC8
    actor_set_pose_114     8, 1, 1, 0
    sound_wait_44          0x82    ;= "se362"
    var_set_19             0, 1
    wait_frames_11         0x5A
    slot_stop_26           0
    slot_stop_26           1
    slot_stop_26           2
    slot_stop_26           3
    slot_stop_26           4
    slot_stop_26           5
    actor_spawn_53         0x6F, 0, 0xD, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         0xD, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x189, 0x635    ;= "Erasure complete...!!!"
    textbox_close_92
    actor_set_pose_114     0xD, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_place_77         0xD, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 1, 5, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L2ADC
    actor_remove_83        0xD, 0
    slot_wait_27           0
    wait_frames_11         0xF
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0, 0x188, 0x636    ;= "Hey there, ^P... Welcome to the Ancient Tree, where evolution is governed. All those who we captured from the Colosseum... They're all part of the Selectors, now. Their first task was to erase... themselves. Only by abandoning everything unnecessary, throwing it away, Can they become chosen beings like us Selectors."
    textbox_close_92
    wait_frames_11         0xF
    spawn_slot_22          0, L2B18
    actor_spawn_53         0x73, 0, 9, 0x188, 5, 0, 7, 2, 0, 0, 0
    slot_wait_27           0
    wait_frames_11         0xF
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         8, -1, 0x66, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x637    ;= "I've only ever told you the truth. If the Tamer Union exists to protect this world, Then it is we Selectors that are the new Tamer Union. All Tamers and Digimon will be turned into their ideal forms... That's right, into Erasers... Isn't it just wonderful...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x38, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x638    ;= "Well, I'm sure you'll understand soon enough. ...once you become one with us, that is."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    say_93                 0, 0x185, 0x639    ;= "Sorry, but that's not happening! Looks like we've finally found you. We're going to trash every last one of your disgusting Selectors, And we're going to be the Tamers who saved the Digital World!"
    textbox_close_92
    camera_set_72          0, 0x40, 0x1800, 0
    wait_camera_73         0
    spawn_slot_22          0, L2ADC
    actor_spawn_53         0x64, 0, 0xA, 0x185, 7, 0, 7, 2, 0, 0, 0
    slot_wait_27           0
    actor_set_pose_114     8, 1, 5, 0
    actor_place_77         0xA, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 1, 0
    spawn_slot_22          0, L2ADC
    actor_spawn_53         0x64, 0, 0xB, 0x186, 7, 0, 7, 2, 0, 0, 0
    slot_wait_27           0
    actor_place_77         0xB, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 1, 0
    spawn_slot_22          0, L2ADC
    actor_spawn_53         0x64, 0, 0xC, 0x187, 7, 0, 7, 2, 0, 0, 0
    slot_wait_27           0
    actor_place_77         0xC, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 1, 0
    camera_set_72          0, 0x20, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x63A    ;= "We really should have been more suspicious of you, Kernel... I can't believe YOU were the boss of the Selectors all along. You're a copy of an engineer that helped create the Digital World. Born here, closest to the Ancient Tree out of anyone, It's that closeness that's allowed you to carry out your plans. But to think you'd aim to destroy the very world you helped build?! Damn it...! How did we fall for something like this...?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x63B    ;= "You Numbers don't understand... You really don't get it at all... The ones destroying this world are Tamers and their Digimon. All I've done is try to stop them. Right now, the biggest threat to the Digital World... Is the needlessly increasing amount of garbage data. If this keeps on, this world will collapse completely. To avoid that, excess data must go, while useful data is given streamlined form. It is a necessary measure to protect the Digital World. See for yourself... their new forms."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    sound_play_43          0x89    ;= "se369"
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    image_show_68          1, 3, 0xB, 0
    image_show_68          1, 2, 0xC, 0
    image_show_68          1, 1, 0xD, 0
    palette_anim_193       0, 1, 4, 0x6A, 3, 1, 0x10000, 0
    palette_anim_193       1, 1, 4, 0x55, 5, 1, 0x18000, 0
    palette_anim_193       2, 1, 4, 0x6D, 3, 1, 0x10000, 0
    spawn_slot_22          0, L2B54
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    sound_wait_44          0x89    ;= "se369"
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x63C    ;= "Every Eraser is simultaneously both Tamer and Digimon. Though their data size is roughly the same as a single Digimon, They are more powerful than Gold Tamers with 6 Mega level Digimon. They have no need to undergo Digivolution, nor Degeneration, thus, less stress on the server. Everything about them is ideal."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x63D    ;= "Everything about them is ideal? To who, exactly?"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x63E    ;= "I don't know much about specs or data size... But those things... they're neither Tamers nor Digimon... ...They're an abomination."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x63F    ;= "Whether Erasers are good or evil, I couldn't care less... But wiping out weak Digimon? That, I can never forgive you for! How are you protecting the Digital World while wiping out Digimon? This world, it exists FOR the Digimon! All of them! Digimon don't exist for the sake of the Digital World!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         9, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x640    ;= "Wasn't it you, Tamers of the Old Union, who made the Defrag Plan? You came up with it to try to save the Digital World. Then, when the Ancient Tree went berserk, you were dragged in... and it made you 'Digimon Replicas' ...effectively Eraser prototypes. If you consider Erasers to be monsters, then you're no different. If you say that nobody wishes to become such beings, then... I'll send you back to the Ancient Tree's Data Source right now! Just like I did to your comrades and their Digimon!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x641    ;= "We know full well that we're abominations! That's exactly why we're telling you how messed up this is!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x642    ;= "As long as ^P exists, you won't get away with this. Even if you erase the three of us, it changes nothing!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x643    ;= "Uhhh.... I have a bad feeling about this... Why do we sound like characters giving their final lines before dying?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x644    ;= "ERASE!!!!!!!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    var_set_19             1, 1
    wait_frames_11         0x78
    spawn_slot_22          1, L2E8C
    spawn_slot_22          2, L2EC0
    spawn_slot_22          3, L2EF4
    sound_play_43          0x84    ;= "se364"
    wait_frames_11         0x5A
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    slot_wait_27           1
    slot_wait_27           2
    slot_wait_27           3
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x645    ;= "^P... You probably didn't know this, but Those three tried to warn everyone originally, to tell them the truth. About how the Digital World won't last at the rate it's going. However, not a single Tamer paid any attention to them... Instead, they came to me, and began disappearing, one by one... Such a pleasant story, isn't it...? People believe those who they chose to believe. Not those they can believe in, nor those they should believe. No, they cling to whatever sounds good to them, their beliefs... And in the end, they lose it all... as expected."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_emote_81         8, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x3A, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x646    ;= "Those pitiful losers have been absorbed into the tree now. The only problem left... ...is you. You have too much power, and too many people believe in you. That's why I've been broadcasting everything for the world to see... So that I can completely crush you in front of all of your friends. Then no one will dare oppose me again. But try not to fret, okay?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    var_set_19             1, 2
    sound_play_43          0x85    ;= "se365"
    wait_frames_11         0xB4
    spawn_slot_22          1, L2C4C
    var_set_19             2, 1
    wait_frames_11         0xF0
    sound_play_43          0x2795    ;= "stop se365"
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x647    ;= "Once you bear witness to my true form... All of those foolish dreams you've been hanging on to will vanish."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    var_set_19             2, 2
    sound_play_43          0x83    ;= "se363"
    sound_wait_44          0x83    ;= "se363"
    wait_frames_11         0x2D
    spawn_slot_22          2, L2F28
    sound_play_43          0x84    ;= "se364"
    actor_remove_83        9, 0
    sound_wait_44          0x84    ;= "se364"
    slot_wait_27           2
    wait_frames_11         0xF
    var_set_19             2, 3
    sound_play_43          0x85    ;= "se365"
    wait_frames_11         0xB4
    sound_play_43          0x2795    ;= "stop se365"
    wait_frames_11         0x3C
    var_set_19             2, 5
    sound_play_43          0x86    ;= "se366"
    actor_spawn_53         0x73, 0, 9, 0x1CF, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    sound_wait_44          0x86    ;= "se366"
    slot_wait_27           1
    slot_wait_27           2
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1CF, 0x648    ;= "The true power of the Ancient Tree is right here, in my hands. The data of all those consumed as trash? It lies here, within me. Don't you see? I am now the Digital World, itself! It's time to get a taste of your own foolishness... for trying to turn against the world!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    palette_anim_stop_194  0
    palette_anim_stop_194  1
    palette_anim_stop_194  2
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x175, -1, -1, -1    ;= "-" | "Giga Devast" | "-" | "-" | "-"
    battle_music_103       0x28    ;= "bm305: battles with Giga Devast and Tera Devast"
    battle_background_104  0x17
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L1474, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x536
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L1474:
    image_show_68          1, 3, 0xB, 0
    image_show_68          1, 2, 0xC, 0
    image_show_68          1, 1, 0xD, 0
    palette_anim_193       0, 1, 4, 0x6A, 3, 1, 0x10000, 0
    palette_anim_193       1, 1, 4, 0x55, 5, 1, 0x18000, 0
    palette_anim_193       2, 1, 4, 0x6D, 3, 1, 0x10000, 0
    actor_set_pose_114     8, 1, 1, 0
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x537
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1CF, 0x649    ;= "...Gah! What are you protecting with these foolish actions of yours? Those useless pieces of trash? The ones messing everything up? They're foolish, selfish, dirty, disorganized, annoying and ugly! Digimon are nothing but viruses, devouring the Digital World! All I did was destroy them and gather up their data... All for the sake of a beautiful, well-organized Digital World! ...The only unique creation this world needs is me!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    spawn_slot_22          0, L2DA8
    sound_play_43          0x87    ;= "se367"
    wait_frames_11         0x3C
    actor_remove_83        9, 0
    wait_frames_11         0x78
    var_set_19             3, 1
    wait_frames_11         0x3C
    var_set_19             3, 2
    sound_play_43          0x86    ;= "se366"
    actor_spawn_53         0x73, 0, 9, 0x1D0, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    sound_wait_44          0x86    ;= "se366"
    wait_frames_11         0xF
    slot_wait_27           0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1D0, 0x64A    ;= "All will become one! All will be the same! That is how it should be! The new Digital World! Nothing useless, no distortion, no doubts nor any waste! Just a wonderful, beautiful world! And you too, will... Become... one... with... u...s... ugh... Gaaaahhhh?!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x64B    ;= "Yo, Kernel...! Did you really think you could absorb us unscathed?! We've started wrecking your body from the inside out!"
    textbox_close_92
    textbox_open_90        0, 2, 0
    say_93                 0, 0x186, 0x64C    ;= "What are you waiting for, ^P?! Now's your chance! Kernel is data-linked to the Ancient Tree! There's nowhere he can run to!"
    textbox_close_92
    textbox_open_90        0, 2, 0
    say_93                 0, 0x187, 0x64D    ;= "You were meant to be the bait, ^P, but oh well. Beat the stuffing out of him! Grind him to dust and send him flying♪"
    textbox_close_92
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1D0, 0x64E    ;= "Y-you prattling dogs! Your resistance is pointless...! This won't save you from being wiped out with the rest! Soon... your voices... even... your memories... will vanish! You fools will... be annihilated... Gone, forever...!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x64F    ;= "...like we care! We'll show you how persistent we dogs can be... Once we've gotten ahold of our prey...!"
    textbox_close_92
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x3A, -1, 0
    wait_frames_11         0xF
    palette_anim_stop_194  0
    palette_anim_stop_194  1
    palette_anim_stop_194  2
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0x176, -1, -1, -1    ;= "-" | "Tera Devast" | "-" | "-" | "-"
    battle_music_103       0x28    ;= "bm305: battles with Giga Devast and Tera Devast"
    battle_background_104  0x17
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L18D0, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x536
    flag_clear_46          0x537
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L18D0:
    image_show_68          1, 0, 0x10, 0
    var_set_19             3, 0
    actor_set_pose_114     8, 1, 1, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x538
    flag_set_45            0x91F
    flag_set_45            0x920
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1D0, 0x650    ;= "...W-why... why am I.. H-how is... this... T-this... this is... ...s-stop... l-let go..! I'm... fading... I don't... Don't... w-want to... ...dis... appear... ...M-memories... my... c-consciousnes... they're all... all... d-disappea... ri... .............................."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    spawn_slot_22          0, L2DA8
    sound_play_43          0x87    ;= "se367"
    wait_frames_11         0x3C
    actor_remove_83        9, 0
    wait_frames_11         0x78
    var_set_19             3, 1
    wait_frames_11         0x3C
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x651    ;= "That guy sure was a pain, right up 'til the end. But we just force-ended Kernel's task. Looks like we can give ourselves a pat on the back... That is, if we can figure out how the heck to get out of here."
    textbox_close_92
    actor_emote_81         8, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x652    ;= "Hey, relax, we'll figure it out. Dos is already accessing the Ancient Tree. More importantly, ^P, you did great! You're even almost good enough to become one of the Bandits! We knew you were good, but we didn't think you were THAT good!"
    textbox_close_92
    actor_set_frame_79     8, 0x31, 3, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    sound_play_43          0x54    ;= "se316"
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x20, 0x8000, 0
    wait_camera_73         0
    sound_play_43          0x2764    ;= "stop se316"
    textbox_open_90        0, 2, 0
    say_93                 0, 0x186, 0x653    ;= "........................... It looks like we may have a problem. Before he shut down, Kernel... ran the Catastrophe Code. Put simply... we have 30 seconds before this place self-destructs."
    textbox_close_92
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x187, 0x654    ;= "Well... Looks like it's the Bandits' time to shine. We'll contain the damage so it doesn't spread outside. ^P, would you mind heading out ahead of us?"
    textbox_close_92
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_set_frame_79     8, 0x38, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    textbox_shake_124      4, 0x20000000
    say_93                 0, 0x185, 0x655    ;= "Enough whining! Just get the hell out of this place, now!"
    textbox_close_92
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x656    ;= "^P, don't get the wrong idea. We're right behind you. There's no way we're going down together with that idiot."
    textbox_close_92
    textbox_open_90        0, 2, 0
    say_93                 0, 0x186, 0x657    ;= "Don't worry, we're pretty good at this kinda stuff. We'll wrap this up and bail out in no time."
    textbox_close_92
    textbox_open_90        0, 2, 0
    say_93                 0, 0x187, 0x658    ;= "That's right, everyone has something they're good at. And when it comes to escapes, we're the best in the Digital World!"
    textbox_close_92
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    sound_play_43          0x54    ;= "se316"
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x20, 0x8000, 0
    wait_camera_73         0
    sound_play_43          0x2764    ;= "stop se316"
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x659    ;= "That's why I'm saying, you'll just be in our way if you stick around. We're doing you a favor here, so you better pay us back later! Don't forget that!"
    textbox_close_92
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    camera_set_72          0, 0x40, 0x1800, 0
    wait_camera_73         0
    actor_place_77         8, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2ADC
    actor_remove_83        8, 0
    slot_wait_27           1
    camera_set_72          0, 0x20, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x185, 0x65A    ;= "Now then... let's quit with the struggling, shall we? Either way, we've done what we can. Nothing else matters."
    textbox_close_92
    textbox_open_90        0, 7, 0
    say_93                 0, 0x186, 0x65B    ;= "We sure chose a difficult way to live our lives, didn't we? What the Selectors left with the one who defeated them... Was a favor that can't be returned and a debt that can't be repaid..."
    textbox_close_92
    textbox_open_90        0, 2, 0
    say_93                 0, 0x187, 0x65C    ;= "If we didn't try and act so cool, we might have had it a little better. But, well... it is what it is... ...and it wasn't so bad."
    textbox_close_92
    var_set_19             3, 3
    sound_play_43          0x88    ;= "se368"
    screen_fade_86         3, 0, 0x14
    wait_fade_87           0
    screen_fade_86         2, 0, 0x14
    wait_fade_87           0
    screen_fade_86         3, 0, 0x14
    wait_fade_87           0
    screen_fade_86         2, 0, 0x14
    wait_fade_87           0
    screen_fade_86         3, 0, 0x14
    wait_fade_87           0
    screen_fade_86         2, 0, 0x14
    wait_fade_87           0
    sound_wait_44          0x88    ;= "se368"
    slot_wait_27           0
    sound_play_43          0x54    ;= "se316"
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x28, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x18, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0, 0x20, 0x8000, 0
    wait_camera_73         0
    sound_play_43          0x2764    ;= "stop se316"
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xB4
    image_show_68          1, 0, -1, 0
    music_play_41          -1    ;= "stop"
    map_unload_51          0
    warp_70                6, 0x64, 0    ;= "Entrance Room, map 1000"
    ret_7
L2924:
    obj_create_at_point_128 0, 0x9F0, 0, 0x6E, 0xF, 0, 0, 0, 0
L294C:
    parent_var_get_29      0, 0
    if_var_21              L2968, 0, 0
L2968:
    if_var_21              L29B0, 0, 1
    obj_set_anim_60        2, 1
    sound_play_43          0x61    ;= "se329"
    obj_wait_anim_61
    sound_wait_44          0x61    ;= "se329"
    obj_set_anim_60        1, 1
    parent_var_set_28      0, 0
L29B0:
    wait_frames_11         0
    jump_1                 L294C
L29C0:
    exit_0
L29C4:
    obj_create_59          0, 0x9EF, 0, 0x38, 0x50, 0xE, 0, 0, 0, 0
    wait_frames_11         0x12C
    exit_0
L29FC:
    obj_create_59          0, 0x9EF, 0, 0x60, 0x44, 0xE, 0, 0, 0, 0
    wait_frames_11         0x12C
    exit_0
L2A34:
    obj_create_59          0, 0x9EF, 0, 0x90, 0x48, 0xE, 0, 0, 0, 0
    wait_frames_11         0x12C
    exit_0
L2A6C:
    obj_create_59          0, 0x9EF, 0, 0xB0, 0x5C, 0xE, 0, 0, 0, 0
    wait_frames_11         0x12C
    exit_0
L2AA4:
    obj_create_59          0, 0x9EF, 0, 0xD0, 0x60, 0xE, 0, 0, 0, 0
    wait_frames_11         0x12C
    exit_0
L2ADC:
    obj_create_at_point_128 0, 0x9D5, 0, 0x64, 0xD, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L2B18:
    obj_create_at_point_128 0, 0x9D5, 0, 0x73, 0xD, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L2B54:
    obj_create_59          1, 0x9EC, 0, 0x80, 0x73, 0xC, 0, 0, 0, 1
L2B80:
    parent_var_get_29      1, 1
    if_var_21              L2B9C, 1, 0
L2B9C:
    if_var_21              L2BE4, 1, 1
    obj_set_anim_60        1, 1
    sound_play_43          0x83    ;= "se363"
    obj_wait_anim_61
    sound_wait_44          0x83    ;= "se363"
    obj_set_anim_60        0, -1
    parent_var_set_28      1, 0
L2BE4:
    if_var_21              L2C0C, 1, 2
    obj_set_anim_60        2, -1
    parent_var_set_28      1, 3
L2C0C:
    if_var_21              L2C38, 1, 3
    obj_move_63            0x80, 0x100, 0x800
    obj_wait_move_65
    jump_2                 L2C48
L2C38:
    wait_frames_11         0
    jump_1                 L2B80
L2C48:
    exit_0
L2C4C:
    obj_create_59          0, 0x9EC, 2, 0x80, -32, 0xC, 0, 0x14, 2, 0
L2C78:
    parent_var_get_29      2, 2
    if_var_21              L2C94, 2, 0
L2C94:
    if_var_21              L2CD0, 2, 1
    obj_move_63            0x80, 0x44, 0x800
    obj_wait_move_65
    obj_set_anim_60        0, -1
    parent_var_set_28      2, 0
L2CD0:
    if_var_21              L2D08, 2, 2
    obj_set_anim_60        1, 1
    obj_wait_anim_61
    obj_set_anim_60        0, -1
    parent_var_set_28      2, 0
L2D08:
    if_var_21              L2D30, 2, 3
    obj_set_anim_60        2, -1
    parent_var_set_28      2, 4
L2D30:
    if_var_21              L2D6C, 2, 4
    obj_move_63            0x80, 0x7C, 0x800
    obj_wait_move_65
    obj_set_anim_60        0, -1
    parent_var_set_28      2, 0
L2D6C:
    if_var_21              L2D94, 2, 5
    obj_set_anim_60        3, 1
    obj_wait_anim_61
    jump_2                 L2DA4
L2D94:
    wait_frames_11         0
    jump_1                 L2C78
L2DA4:
    exit_0
L2DA8:
    obj_create_59          0, 0x9ED, 1, 0x80, 0x7C, 0xC, 0, 0x14, 2, 0
    obj_wait_anim_61
    obj_set_anim_60        0, 0
L2DE4:
    parent_var_get_29      3, 3
    if_var_21              L2E00, 3, 0
L2E00:
    if_var_21              L2E28, 3, 1
    obj_set_anim_60        0, 0
    parent_var_set_28      3, 0
L2E28:
    if_var_21              L2E50, 3, 2
    obj_set_anim_60        2, 1
    obj_wait_anim_61
    jump_2                 L2E88
L2E50:
    if_var_21              L2E78, 3, 3
    obj_set_anim_60        3, 1
    obj_wait_anim_61
    jump_2                 L2E88
L2E78:
    wait_frames_11         0
    jump_1                 L2DE4
L2E88:
    exit_0
L2E8C:
    obj_create_at_point_128 0, 0x9EE, 0, 0x67, 0xB, 0, 0x50, 1, 0
    wait_frames_11         0xD2
    exit_0
L2EC0:
    obj_create_at_point_128 0, 0x9EE, 0, 0x68, 0xB, 0, 0x28, 1, 0
    wait_frames_11         0xD2
    exit_0
L2EF4:
    obj_create_at_point_128 0, 0x9EE, 0, 0x69, 0xB, 0, 0x3C, 1, 0
    wait_frames_11         0xD2
    exit_0
L2F28:
    obj_create_at_point_128 0, 0x9EE, 0, 0x73, 0xB, 0, 0, 0, 0
    wait_frames_11         0xD2
    exit_0
L2F5C:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 9, 0x188, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xA, 0x185, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 0xB, 0x186, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 0xC, 0x187, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xD, 0x199, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    actor_spawn_53         0x79, 0, 0xE, 0x23F, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, -1, 0
    var_set_19             0, 0
    spawn_slot_22          0, L2924
    flag_set_45            0x545
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_set_72          0, 0x20, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x6DD    ;= "Ahhh, Dos, Dos! You're getting it all wrong...! The setting over here should only go from 2488 to 2702. You should be connecting the leftover part to 402 instead. Then you need to replace values 3231 through 2502 at 501 next... ...Over?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xB, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6DE    ;= "Arghhh! I've had enough of this! Just be quiet already! I can't concentrate with all that blabbering coming from beside me!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6DF    ;= "Isn't it your fault we ended up like this in the first place...?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x6E0    ;= "Right? Isn't that why I told you, 'Cut Kernel off from the Evolution System completely.' But no, you just HAD to go get a backup..."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_emote_81         0xB, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6E1    ;= "I was preparing for a worst-case scenario! If we'd deleted the backup, we might have been done for!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     9, 1, 4, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_frame_79     9, 0x28, -1, 0
    say_93                 9, 0x188, 0x6E2    ;= "What are you getting so worked up about? You must calm down. Firstly, what in the world did you three DO that could have damaged the Ancient Tree this badly? And you erased those Digimon and Tamers without permission, too. If you don't return them to normal, even I won't be able to cover for you. ...Over?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xA, 2, 0
    actor_emote_81         0xB, 2, 0
    actor_emote_81         0xC, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    actor_set_frame_79     0xA, 0x28, -1, 0
    wait_frames_11         0x2D
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x185, 0x6E3    ;= "That idiot... does he seriously not remember?? Who does he think caused this whole mess in the first place?! Hey Dos, just erase him already! Nothing's worth this!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6E4    ;= "I'm definitely in favor of erasing him."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0xF
    actor_emote_81         0xA, 3, 0
    actor_emote_81         0xB, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x6E5    ;= "While I'm all for erasing him, too... Isn't he connected to the Ancient Tree's Evolution System? If we erase him, he'll just restart all over again..."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_emote_81         0xA, 1, 0
    actor_emote_81         0xB, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6E6    ;= "Ugh, then there's nothing for it. Let's just get this over with. C'mon Dos, you're currently the greatest engineer in this world. You stopped that idiot's self-destruction, cancelled the defragmentation, and returned all of those Erasers to normal. There's no way you can't fix the Ancient Tree as well!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6E7    ;= "I don't know whether I can fix this, but, well... Since it's come to this, all I can do is give it a try."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     0xB, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x6E8    ;= "Ahhh, Dos, Dos! Enough with the idle chatter, just get back to work! We don't have much time, so you need to hurry it up. ...Over?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6E9    ;= "You're the one who needs to quit the idle chatter, moron! If you don't, I'm gonna tie you to the Digiship and swing you from it!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         0xA, 3, 0
    actor_emote_81         0xB, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x23F, 0x6EA    ;= "But can we really resurrect our friends who've been erased...? I have a bad feeling about it, somehow..."
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_place_77         0xD, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x199, 0x6EB    ;= "What's that, nume? Looks like a huge tunnel..."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_emote_81         0xB, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    sound_play_43          0x82    ;= "se362"
    actor_emote_81         0xC, 4, 0
    actor_emote_81         0xD, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    actor_remove_83        0xD, 0
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x6C, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 1, 0
    actor_emote_81         0xB, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    spawn_slot_22          1, L29C4
    sound_play_43          0x82    ;= "se362"
    wait_frames_11         0x1E
    spawn_slot_22          2, L29FC
    wait_frames_11         0x1E
    spawn_slot_22          3, L2A34
    wait_frames_11         0x1E
    spawn_slot_22          4, L2A6C
    wait_frames_11         0x1E
    spawn_slot_22          5, L2AA4
    wait_frames_11         0xC8
    actor_spawn_53         0x6F, 0, 0xD, 0x199, 0x28, 2, 7, 2, 0, 0, 0
    var_set_19             0, 1
    wait_frames_11         0x5A
    slot_stop_26           0
    slot_stop_26           1
    slot_stop_26           2
    slot_stop_26           3
    slot_stop_26           4
    slot_stop_26           5
    actor_spawn_53         0x6F, 0, 0xD, 0x199, 0x28, 2, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_place_77         0xC, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    wait_frames_11         0xF
    actor_emote_81         0xE, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xE, 0
    wait_frames_11         0xF
    actor_place_77         0xE, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xE, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x23F, 0x6EC    ;= "Whoa! You actually did it! You resurrected our friend! I knew you could do it, Dos! You're a genius!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_emote_81         0xE, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xE, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x23F, 0x6ED    ;= ".....wait, it's just Numemon! Come on, can you quit fooling around?!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_emote_81         9, 2, 0
    actor_emote_81         0xA, 2, 0
    actor_emote_81         0xB, 2, 0
    actor_emote_81         0xC, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x6EE    ;= "Ahhh, Dos! Dos! Just ignore that racket. You're a prodigy, after all! Give it your all! But kindly hurry up, and be thorough while you're at it! ...Over?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    wait_frames_11         0xF
    actor_emote_81         0xA, 2, 0
    actor_emote_81         0xB, 2, 0
    actor_emote_81         0xC, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x6EF    ;= "...Is there seriously nothing we can do about this guy...?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2ADC
    actor_remove_83        8, 0
    slot_wait_27           1
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    music_play_41          -1    ;= "stop"
    map_unload_51          0
    warp_70                0xE6, 3, 0    ;= "Risk Factory, map 2524"
    ret_7
L3FF4:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 9, 0x188, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xA, 0x185, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 0xB, 0x186, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6A, 0, 0xC, 0x187, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xD, 0x199, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    actor_spawn_53         0x79, 0, 0xE, 0x23F, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, -1, 0
    var_set_19             0, 0
    spawn_slot_22          0, L2924
    flag_set_45            0x546
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_set_72          0, 0x20, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x6F0    ;= "Ahhh, Dos! Dos! Hurry, Hurry! Make sure you do it speedily, thoroughly, precisely and reliably! ...Over?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xB, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6F1    ;= "Gah! Just shut up already! If you want him to make any progress then go get lost!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         0xC, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0x3C
    actor_emote_81         0xC, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    actor_place_77         0xC, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x6F2    ;= "Heheh...♪ I just had a brilliant idea. A very simple way to shut Kernel up for a while..."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_set_pose_114     0xA, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6F3    ;= "And that'd be what, exactly? You gonna feed him to a Digimon?? That'd destroy the poor Digimon's stomach..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x187, 0x6F4    ;= "We'll open a Legend Tamer match at the Colosseum! Look, isn't the data for it in the Tamer Union Library there?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_emote_81         0xA, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6F5    ;= "Hah, now I get it! Great work, Tres!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6F6    ;= "Dos! Access the Colosseum data right now! Open up the Legend Tamer Rank-Up Battle!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xB, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6F7    ;= "I'm a little busy over here! Do you seriously need to add more work?! What on earth is so important?! And right now?!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6F8    ;= "Don't you get it? It'll keep this idiot quiet for a while!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         0xB, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6F9    ;= "Oh! Now that you mention it, you're absolutely right! Okay, I'll overwrite the Colosseum data right away then♪"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     0xB, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6FA    ;= "Great! We'll leave it to you, Dos!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2ADC
    actor_remove_83        8, 0
    slot_wait_27           1
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    slot_stop_26           0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    music_play_41          -1    ;= "stop"
    map_unload_51          0
    warp_70                0xE6, 3, 0    ;= "Risk Factory, map 2524"
    ret_7
L48E4:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 9, 0x188, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xA, 0x185, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 0xB, 0x186, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xC, 0x187, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xD, 0x199, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    actor_spawn_53         0x79, 0, 0xE, 0x23F, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, -1, 0
    var_set_19             0, 0
    spawn_slot_22          0, L2924
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_set_72          0, 0x20, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x188, 0x6FB    ;= "Looking good! You're the best, Dos! That's the spirit! Don't give up! You're almost there! You can do it! You can achieve anything if you just try! ...Over?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xB, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x185, 0x6FC    ;= "Whoa, Dos, easy there! Just keep it together a little more! If you don't hurry and open the Legend Tamer battle... Who's to say how long this idiot will keep blabbering on!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xB, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x186, 0x6FD    ;= "I would have been done a long time ago, If it weren't for this fluttering idiot hanging around! ............................... Alright, it should be good to go! The Legend Tamer battle is now open for entries!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 1, 1, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2ADC
    actor_remove_83        8, 0
    slot_wait_27           1
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    slot_stop_26           0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    music_play_41          -1    ;= "stop"
    map_unload_51          0
    warp_70                0xE6, 3, 0    ;= "Risk Factory, map 2524"
    ret_7
L4E04:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 9, 0x185, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 0xA, 0x186, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xB, 0x187, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 0xC, 0x199, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, -1, 0
    actor_spawn_53         0x79, 0, 0xD, 0x23F, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    var_set_19             0, 0
    spawn_slot_22          0, L2924
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_set_72          0, 0x20, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     0xA, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x186, 0x6FE    ;= "Without him around, we can finally make some progress♪ The evil Kernel was definitely cruel, but... Somehow the good Kernel is so much worse!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x185, 0x6FF    ;= "Enough about him, Let's hurry and finish this off so we can escape somewhere! Maybe somewhere like... The Real World!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x187, 0x700    ;= "....um, no thanks."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2ADC
    actor_remove_83        8, 0
    slot_wait_27           1
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    slot_stop_26           0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    music_play_41          -1    ;= "stop"
    map_unload_51          0
    warp_70                0xE6, 3, 0    ;= "Risk Factory, map 2524"
    ret_7
L52E0:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 4, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 9, 0x199, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_spawn_53         0x79, 0, 0xA, 0x23F, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xA, 3, -1, 0
    var_set_19             0, 0
    spawn_slot_22          0, L2924
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    camera_set_72          0, 0x20, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x199, 0x701    ;= "If you're looking for the Bandits, they've already left, nume. They left to chase down an unfulfilled dream or something. I have no idea where they went or what they're planning, nume, but... they left a message for you, ^P. Let's see here... 'We acknowledge you as a member of the Bandits from now on. You can't cancel that membership, by the way♪ See you, Champion. Thanks, and goodbye.'"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x23F, 0x702    ;= "They were pretty hopeless right up until the very end, weren't they?"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L2ADC
    actor_remove_83        8, 0
    slot_wait_27           1
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    slot_stop_26           0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    music_play_41          -1    ;= "stop"
    map_unload_51          0
    warp_70                0xE6, 3, 0    ;= "Risk Factory, map 2524"
    ret_7
L56A8:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L56C0:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L5760, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L5740, 0, 0
    digireport_175         1
    jump_5                 L5748
L5740:
    digireport_175         0
L5748:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L5760:
    wait_frames_11         0
    jump_1                 L56C0
L5770:
    set_handler_55         L577C
    exit_0
L577C:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L57C0, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L57D0
L57C0:
    control_on_57
    set_handler_55         0
    ret_7
L57D0:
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
    spawn_slot_22          0, L87C4
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L58F8
    if_flag_47             L58D0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L58D0:
    if_flag_47             L58F8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L58F8:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L5914:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L5948:
    set_handler_55         L5954
    exit_0
L5954:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L5EE4, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L5E1C, 0x577, 1
    if_flag_47             L5E1C, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L5E1C:
    if_flag_47             L5EBC, 0x453, 0    ;= "story finished"
    if_flag_47             L5E54, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L5E54:
    if_flag_47             L5E7C, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L5E7C:
    if_flag_47             L5EA4, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L5EA4:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L5EBC:
    if_flag_47             L5EE4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L5EE4:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L5F08:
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
    if_var_21              L5FF4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5FF4:
    if_var_21              L6030, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L6030:
    if_var_21              L6128, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L714C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L6C54
L6128:
    set_handler_55         0
    ret_7
L6134:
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
    if_var_21              L6220, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L6220:
    if_var_21              L63F0, 0x5000, -1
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
    spawn_slot_22          0, L718C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L63C0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L6398, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6398:
    if_flag_47             L63C0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L63C0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L6C54
L63F0:
    set_handler_55         0
    ret_7
L63FC:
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
    if_var_21              L64E8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L64E8:
    if_var_21              L66B8, 0x5000, -1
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
    spawn_slot_22          0, L71CC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L6688, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L6660, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6660:
    if_flag_47             L6688, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L6688:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L6C54
L66B8:
    set_handler_55         0
    ret_7
L66C4:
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
    if_var_21              L67B0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L67B0:
    if_var_21              L6980, 0x5000, -1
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
    spawn_slot_22          0, L720C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L6950, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L6928, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6928:
    if_flag_47             L6950, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L6950:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L6C54
L6980:
    set_handler_55         0
    ret_7
L698C:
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
    if_var_21              L6A78, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L6A78:
    if_var_21              L6C48, 0x5000, -1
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
    spawn_slot_22          0, L720C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L6C18, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L6BF0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6BF0:
    if_flag_47             L6C18, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L6C18:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L6C54
L6C48:
    set_handler_55         0
    ret_7
L6C54:
    var_set_19             1, 0
    music_save_97
    if_var_21              L6C8C, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L6C8C:
    if_var_21              L6CB4, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L6CB4:
    field_screen_153       0, 0
    if_var_21              L6D00, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L6D00:
    if_var_21              L6D60, 1, 0
    if_flag_47             L6D38, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6D38:
    if_flag_47             L6D60, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L6D60:
    if_var_21              L6D88, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L6D88:
    if_var_21              L6DB0, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L6DB0:
    if_var_21              L6DD8, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L6DD8:
    if_var_21              L6E00, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L6E00:
    if_var_21              L6E28, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L6E28:
    if_var_21              L6E50, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L6E50:
    if_var_21              L6E78, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L6E78:
    if_var_21              L6EA0, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L6EA0:
    if_var_21              L6EC8, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L6EC8:
    if_var_21              L6EF0, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L6EF0:
    if_var_21              L6F18, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L6F18:
    if_var_21              L6F40, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L6F40:
    if_var_21              L6F68, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L6F68:
    if_var_21              L6F90, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L6F90:
    if_var_21              L6FB8, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L6FB8:
    if_var_21              L6FE0, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L6FE0:
    if_var_21              L7008, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L7008:
    if_var_21              L7030, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L7030:
    if_var_21              L7058, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L7058:
    if_var_21              L7080, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L7080:
    if_var_21              L70A8, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L70A8:
    if_var_21              L70D0, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L70D0:
    if_var_21              L70F8, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L70F8:
    if_var_21              L7120, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L7120:
    if_var_21              L7148, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L7148:
    ret_7
L714C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L718C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L71CC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L720C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L724C:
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
L7324:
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
L73FC:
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
L74D4:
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
L75AC:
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
L7684:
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
L775C:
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
L7834:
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
L790C:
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
L79E4:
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
L7ABC:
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
L7B94:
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
L7C6C:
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
L7E00:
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
L7F94:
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
    spawn_slot_22          0, L8090
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L8090:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L80CC:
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
    spawn_slot_22          0, L81C8
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L81C8:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L8204:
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
    spawn_slot_22          0, L846C
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L846C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L84A8:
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
    spawn_slot_22          0, L8710
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L8710:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L874C:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L8788:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L87C4:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L8814:
    exit_0
.data
.points  ; id, x, y
    .point 122, 96, 208
    .point 121, 176, 184
    .point 120, 48, 184
    .point 119, 112, 144
    .point 118, 144, 144
    .point 117, 128, 72
    .point 116, 128, 176
    .point 115, 128, 144
    .point 114, 128, 0
    .point 113, 112, 216
    .point 112, 192, 176
    .point 111, 216, 164
    .point 110, 216, 152
    .point 109, 40, 148
    .point 108, 24, 156
    .point 107, 8, 164
    .point 106, 32, 176
    .point 105, 56, 188
    .point 104, 72, 196
    .point 103, 80, 184
    .point 102, 96, 176
    .point 101, 64, 192
    .point 100, 120, 220
    .point 0, 120, 220
.areas  ; id, then the x, y of 4 corners, clockwise
