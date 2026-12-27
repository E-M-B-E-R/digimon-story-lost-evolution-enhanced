; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x7A18, 0x7A68, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xF, 0, 0
    if_flags_all_48        L006C, 2, 0x44F, 1, 0x4B7, 0    ;= "story part 2" | "?"
    music_play_41          0x2D    ;= "bm500"
    jump_5                 L0074
L006C:
    music_play_41          8    ;= "bm100: DigiBase rooms"
L0074:
    menu_script_69         L4970
    if_flag_47             L00B4, 0x44F, 1    ;= "story part 2"
    if_flag_47             L00B4, 0x4B5, 1
    if_flag_47             L00B4, 0x4B6, 0
    call_6                 L0754
L00B4:
    call_6                 L0728
    call_6                 L00E4
    player_place_54        4, 0, 0
    call_6                 L4B14
    goto_10                L48A8
L00E4:
    if_flag_47             L0134, 0x5DE, 1    ;= "quest 0 accepted: Tanemon's Important Lost Goods"
    if_flag_47             L0134, 0x5E1, 0    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    actor_spawn_53         0x190, L0B64, 0x18, 0x1B4, 5, 1, 7, 2, 0, 0, 0
L0134:
    if_flag_47             L0184, 0x5E8, 1    ;= "quest 2 accepted: A Digging Digimon and Agumon's Lunchbox."
    if_flag_47             L0184, 0x5EC, 0    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    actor_spawn_53         0x190, L0F44, 0x18, 0x196, 5, 1, 7, 2, 0, 0, 0
L0184:
    if_flag_47             L01D4, 0x5F2, 1    ;= "quest 1 accepted: Gomamon's Test of Strength."
    if_flag_47             L01D4, 0x5F6, 0    ;= "quest 1 finished: Gomamon's Test of Strength."
    actor_spawn_53         0x190, L1268, 0x18, 0x1A3, 5, 1, 7, 2, 0, 0, 0
L01D4:
    if_flag_47             L0224, 0x5FC, 1    ;= "quest 3 accepted: A mysterious shadow in Loop Swamp?!"
    if_flag_47             L0224, 0x600, 0    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    actor_spawn_53         0x190, L1624, 0x18, 0x1D6, 5, 1, 7, 2, 0, 0, 0
L0224:
    if_flag_47             L0274, 0x660, 1    ;= "quest 13 accepted: Defeat the one blocking Login Mountain!"
    if_flag_47             L0274, 0x663, 0    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    actor_spawn_53         0x190, L18C0, 0x18, 0x1C7, 5, 1, 7, 2, 0, 0, 0
L0274:
    if_flag_47             L02C4, 0x66A, 1    ;= "quest 14 accepted: Rival or friend?"
    if_flag_47             L02C4, 0x66D, 0    ;= "quest 14 finished: Rival or friend?"
    actor_spawn_53         0x190, L1B5C, 0x18, 0x1C9, 5, 1, 7, 2, 0, 0, 0
L02C4:
    if_flag_47             L0314, 0x674, 1    ;= "quest 15 accepted: Desert Apple Discovery Operation?"
    if_flag_47             L0314, 0x679, 0    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    actor_spawn_53         0x190, L1E04, 0x18, 0x1CB, 5, 1, 7, 2, 0, 0, 0
L0314:
    if_flag_47             L0364, 0x67E, 1    ;= "quest 16 accepted: Set your sights at the Certificate of Courage!"
    if_flag_47             L0364, 0x680, 0    ;= "quest 16 step 2 done: Set your sights at the Certificate of Courage!"
    actor_spawn_53         0x190, L20AC, 0x18, 0x1D7, 5, 1, 7, 2, 0, 0, 0
L0364:
    if_flag_47             L03D4, 0x681, 1    ;= "quest 16 step 3 done: Set your sights at the Certificate of Courage!"
    if_flag_47             L03D4, 0x682, 1    ;= "quest 16 step 4 done: Set your sights at the Certificate of Courage!"
    if_flag_47             L03D4, 0x683, 1    ;= "quest 16 step 5 done: Set your sights at the Certificate of Courage!"
    if_flag_47             L03D4, 0x684, 0    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    actor_spawn_53         0x190, L20AC, 0x18, 0x1D7, 5, 1, 7, 2, 0, 0, 0
L03D4:
    if_flag_47             L0424, 0x6E2, 1    ;= "quest 26 accepted: LadyDevimon's Maiden Heart?!"
    if_flag_47             L0424, 0x6E4, 0    ;= "quest 26 step 2 done: LadyDevimon's Maiden Heart?!"
    actor_spawn_53         0x190, L239C, 0x18, 0x1E6, 5, 1, 7, 2, 0, 0, 0
L0424:
    if_flag_47             L0474, 0x6E6, 1    ;= "quest 26 step 4 done: LadyDevimon's Maiden Heart?!"
    if_flag_47             L0474, 0x6E7, 0    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    actor_spawn_53         0x190, L239C, 0x18, 0x1E6, 5, 1, 7, 2, 0, 0, 0
L0474:
    if_flag_47             L04C4, 0x6EC, 1    ;= "quest 27 accepted: Secret Training! Take back the scroll!"
    if_flag_47             L04C4, 0x6F1, 0    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    actor_spawn_53         0x190, L2638, 0x18, 0x1E8, 5, 1, 7, 2, 0, 0, 0
L04C4:
    if_flag_47             L0514, 0x6F6, 1    ;= "quest 28 accepted: The adorable pairs big fight?!"
    if_flag_47             L0514, 0x6FB, 0    ;= "quest 28 finished: The adorable pairs big fight?!"
    actor_spawn_53         0x190, L28D4, 0x18, 0x1AB, 5, 1, 7, 2, 0, 0, 0
L0514:
    if_flag_47             L0564, 0x700, 1    ;= "quest 29 accepted: What's the important matter? The three's letter."
    if_flag_47             L0564, 0x707, 0    ;= "quest 29 finished: What's the important matter? The three's letter."
    actor_spawn_53         0x190, L2B70, 0x18, 0x1ED, 5, 1, 7, 2, 0, 0, 0
L0564:
    if_flag_47             L05B4, 0xB9B, 1    ;= "quest 48 accepted: Password Quest: UlforceVeedramon!"
    if_flag_47             L05B4, 0xB9F, 0    ;= "quest 48 finished: Password Quest: UlforceVeedramon!"
    actor_spawn_53         0x190, L2E80, 0x18, 0x24B, 5, 1, 7, 2, 0, 0, 0
L05B4:
    if_flag_47             L0604, 0xBA2, 1    ;= "quest 49 accepted: Password Quest: Craniamon!"
    if_flag_47             L0604, 0xBA6, 0    ;= "quest 49 finished: Password Quest: Craniamon!"
    actor_spawn_53         0x190, L31B4, 0x18, 0x24C, 5, 1, 7, 2, 0, 0, 0
L0604:
    if_flag_47             L0654, 0xBA9, 1    ;= "quest 50 accepted: Password Quest: Examon!"
    if_flag_47             L0654, 0xBAD, 0    ;= "quest 50 finished: Password Quest: Examon!"
    actor_spawn_53         0x190, L34E8, 0x18, 0x24D, 5, 1, 7, 2, 0, 0, 0
L0654:
    if_flag_47             L06A4, 0xBB0, 1    ;= "quest 51 accepted: Password Quest: Aegisdramon!"
    if_flag_47             L06A4, 0xBB4, 0    ;= "quest 51 finished: Password Quest: Aegisdramon!"
    actor_spawn_53         0x190, L381C, 0x18, 0x24E, 5, 1, 7, 2, 0, 0, 0
L06A4:
    if_flag_47             L06E4, 0x4B9, 1    ;= "opens an entry of the tamer menu"
    actor_spawn_53         0x6B, L412C, 0x12, 0x1A6, 1, 1, 7, 2, 0, 0, 0
L06E4:
    if_flag_47             L0724, 0x4B9, 1    ;= "opens an entry of the tamer menu"
    actor_spawn_53         0x6C, L3B50, 0x13, 0x197, 5, 1, 7, 2, 0, 0, 0
L0724:
    ret_7
L0728:
    area_trigger_52        0, L4850, 1, 0
    area_trigger_52        1, L487C, 1, 0
    ret_7
L0754:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x1A6, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 1, 0
    flag_set_45            0x4B6
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x197    ;= "T-t-this is terrible! How could something like this happen?!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x198    ;= "Ahh... The DigiPlates have all disappeared..."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x66, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x199    ;= "On top of that, the Evolution Tree has completely stopped working!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x19A    ;= "Even if I try to activate it through the console, nothing happens! I'll have to try and repair it through the DigiLab!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_remove_83        9, 0
    wait_frames_11         0x1E
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        0xA, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xB, 0x69, 0    ;= "Yggdrasil Room, map 1008"
    ret_7
L0B64:
    if_flag_47             L0BA0, 0x5DE, 1    ;= "quest 0 accepted: Tanemon's Important Lost Goods"
    if_flag_47             L0BA0, 0x5DF, 0    ;= "quest 0 started: Tanemon's Important Lost Goods"
    if_flag_47             L0BA0, 0x12E, 0    ;= "area 2 open: Chip Forest Port"
    set_handler_55         L0C54
    run_handler_56
L0BA0:
    if_flag_47             L0BCC, 0x5DF, 1    ;= "quest 0 started: Tanemon's Important Lost Goods"
    if_flag_47             L0BCC, 0x5E0, 0    ;= "quest 0 step 2 done: Tanemon's Important Lost Goods"
    set_handler_55         L0D40
    run_handler_56
L0BCC:
    if_flag_47             L0C08, 0x5DE, 1    ;= "quest 0 accepted: Tanemon's Important Lost Goods"
    if_flag_47             L0C08, 0x5DF, 0    ;= "quest 0 started: Tanemon's Important Lost Goods"
    if_flag_47             L0C08, 0x12E, 1    ;= "area 2 open: Chip Forest Port"
    set_handler_55         L0DA0
    run_handler_56
L0C08:
    if_flag_47             L0C34, 0x5E0, 1    ;= "quest 0 step 2 done: Tanemon's Important Lost Goods"
    if_flag_47             L0C34, 0x5E1, 0    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    set_handler_55         L0E08
    run_handler_56
L0C34:
    if_flag_47             L0C50, 0x5E1, 1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    set_handler_55         L0EE4
    run_handler_56
L0C50:
    exit_0
L0C54:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1B4, 0x905    ;= "Are you ^P? Well, you see, I lost some very valuable goods... Have you heard about 'Farm Goods'? They're important item used to train Digimon in the Farm. But I must have dropped them somewhere in Chip Forest. I'll make it worth your while if you can go find them for me. So could you go take a look? That's right! I'd better give you the address of the Chip Forest's DigiPort!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x3A2, 1    ;= "Chip Forest Address"
    say_93                 0, 0, 0x906    ;= "Obtained a Key Item! Chip Forest Address"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1B4, 0x907    ;= "With that, you can now fly there using the DigiShip."
    textbox_close_92
    flag_set_45            0x5DF    ;= "quest 0 started: Tanemon's Important Lost Goods"
    area_unlock_118        2
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D40:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1B4, 0x908    ;= "I lost the 'Farm Goods' somewhere in Chip Forest."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0DA0:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1B4, 0x909    ;= "Are you ^P? Well, you see, I lost some very valuable goods... Have you heard about 'Farm Goods'? They're important items used to train Digimon in the Farm. But I must have dropped them somewhere in Chip Forest. I'll make it worth your while if you can go find them for me. So could you go take a look?"
    textbox_close_92
    flag_set_45            0x5DF    ;= "quest 0 started: Tanemon's Important Lost Goods"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0E08:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1B4, 0x90A    ;= "Thank you! With these, I can train and become stronger! Here, take these 'Farm Goods' as a reward! ...Don't tell me you don't know how to set them up?? You gotta at least know that much if you wanna be a Tamer! Then I'd better teach you! First, while in the DigiFarm, select 'Manage Goods', From there, just choose which goods you'd like to set! By undergoing 'training' while using those goods... Your Digimon will gradually become much stronger! Got that? Then good luck!"
    textbox_close_92
    give_item_121          0x318, -1    ;= "Tanemon's Goods"
    flag_set_45            0x5E1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0EE4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1B4, 0x90C    ;= "Uhmm... Okay, to set your Farm Goods... First, while in the DigiFarm, select 'Manage Goods', From there, just choose which goods you'd like to set! By undergoing 'training' while using those goods... Your Digimon will gradually become much stronger! Got that? Then good luck!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0F44:
    if_flag_47             L0F70, 0x5E8, 1    ;= "quest 2 accepted: A Digging Digimon and Agumon's Lunchbox."
    if_flag_47             L0F70, 0x5E9, 0    ;= "quest 2 started: A Digging Digimon and Agumon's Lunchbox."
    set_handler_55         L0FE8
    run_handler_56
L0F70:
    if_flag_47             L0F9C, 0x5E9, 1    ;= "quest 2 started: A Digging Digimon and Agumon's Lunchbox."
    if_flag_47             L0F9C, 0x5EB, 0    ;= "quest 2 step 3 done: A Digging Digimon and Agumon's Lunchbox."
    set_handler_55         L10CC
    run_handler_56
L0F9C:
    if_flag_47             L0FC8, 0x5EB, 1    ;= "quest 2 step 3 done: A Digging Digimon and Agumon's Lunchbox."
    if_flag_47             L0FC8, 0x5EC, 0    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    set_handler_55         L112C
    run_handler_56
L0FC8:
    if_flag_47             L0FE4, 0x5EC, 1    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    set_handler_55         L1208
    run_handler_56
L0FE4:
    exit_0
L0FE8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x196, 0x90E    ;= "Yo, ^P! I've got a favor to ask of you! I'd like to deliver this lunchbox to my friend, Wormmon. They're always working so hard! So I made this lunchbox myself to help cheer them on! But in order to reach Magnet Mine, where Wormmon is, You gotta travel underground... And you see, I don't have the 'Dig' skill to do that... That's why I'm here asking you! Could you please go to Magnet Mine in my place? First, go to Login Mountain and ask Armadillomon for digging tips!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x319, 1    ;= "Agumon's Lunchbox"
    say_93                 0, 0, 0x90F    ;= "Obtained a key item! Agumon's Lunchbox"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x196, 0x910    ;= "Armadillomon knows more about how to use the 'Dig' skill, So try asking them over at Login Mountain!"
    textbox_close_92
    flag_set_45            0x5E9    ;= "quest 2 started: A Digging Digimon and Agumon's Lunchbox."
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L10CC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x196, 0x911    ;= "Armadillomon knows more about how to use the 'Dig' skill, So try asking them over at Login Mountain!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L112C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x196, 0x912    ;= "^P! Welcome back! ...Are those...? Wormmon's cookies? I'm super hungry right now, too! Looks like Wormmon's doing just fine, too... You even brought their present back! Great work, Tamer! Here's your reward! Thanks!"
    textbox_close_92
    give_item_121          0x31A, -1    ;= "Handmade Cookies"
    flag_set_45            0x5EC    ;= "quest 2 finished: A Digging Digimon and Agumon's Lunchbox."
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1208:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x196, 0x914    ;= "I'll ask for your help if I run into any trouble again. Thanks again, ^P!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1268:
    if_flag_47             L12A4, 0x5F2, 1    ;= "quest 1 accepted: Gomamon's Test of Strength."
    if_flag_47             L12A4, 0x5F3, 0    ;= "quest 1 started: Gomamon's Test of Strength."
    if_flag_47             L12A4, 0x12F, 0    ;= "area 3 open: Label Forest Port"
    set_handler_55         L1358
    run_handler_56
L12A4:
    if_flag_47             L12D0, 0x5F3, 1    ;= "quest 1 started: Gomamon's Test of Strength."
    if_flag_47             L12D0, 0x5F5, 0    ;= "quest 1 step 3 done: Gomamon's Test of Strength."
    set_handler_55         L1420
    run_handler_56
L12D0:
    if_flag_47             L130C, 0x5F2, 1    ;= "quest 1 accepted: Gomamon's Test of Strength."
    if_flag_47             L130C, 0x5F3, 0    ;= "quest 1 started: Gomamon's Test of Strength."
    if_flag_47             L130C, 0x12F, 1    ;= "area 3 open: Label Forest Port"
    set_handler_55         L1480
    run_handler_56
L130C:
    if_flag_47             L1338, 0x5F5, 1    ;= "quest 1 step 3 done: Gomamon's Test of Strength."
    if_flag_47             L1338, 0x5F6, 0    ;= "quest 1 finished: Gomamon's Test of Strength."
    set_handler_55         L14E8
    run_handler_56
L1338:
    if_flag_47             L1354, 0x5F6, 1    ;= "quest 1 finished: Gomamon's Test of Strength."
    set_handler_55         L15C4
    run_handler_56
L1354:
    exit_0
L1358:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1A3, 0x91B    ;= "Hmmm... So you're ^P? Hey... Are you really as strong as they say you are...? Everyone's been making a big fuss because a Tamer showed up. But I'd like to see the true extent of your abilities. If you can use a 'Skill' to cut down a tree That's blocking the way to Label Forest, then find a 'Leafy Branch' Then I'll acknowledge you as a true Tamer! Palmon's more familiar with how to use 'Skill's, So I suggest you ask Palmon in Label Forest about it, first. Oh, that's right, You'll need the address to Label Forest to get there, won't you? Then here, take it."
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x3A3, 1    ;= "Label Forest Address"
    say_93                 0, 0, 0x91C    ;= "Obtained a Key item! Label Forest Address"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x5F3    ;= "quest 1 started: Gomamon's Test of Strength."
    area_unlock_118        3
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1420:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1A3, 0x91D    ;= "Got it? Use a 'Skill' to cut down a tree in Label Forest. Palmon's more familiar with how to use 'Skill's, So I suggest you ask Palmon in Label Forest about it, first."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1480:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1A3, 0x91E    ;= "Hmmm... So you're ^P? Hey... Are you really as strong as they say you are...? Everyone's been making a big fuss because a Tamer showed up. But I'd like to see the true extent of your abilities. If you can use a 'Skill' to cut down a tree That's blocking the way to Label Forest, then find a 'Leafy Branch' Then I'll acknowledge you as a true Tamer! Palmon's more familiar with how to use 'Skill's, So I suggest you ask Palmon in Label Forest about it, first."
    textbox_close_92
    flag_set_45            0x5F3    ;= "quest 1 started: Gomamon's Test of Strength."
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L14E8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1A3, 0x91F    ;= "Wow, you really are something else. Keep this up and grow to become a powerful Tamer! Skills are just the starting point, so work hard and don't give up! Here's your reward. Go ahead and take it."
    textbox_close_92
    give_item_121          0x34E, -1    ;= "Leafy Branch"
    flag_set_45            0x5F6    ;= "quest 1 finished: Gomamon's Test of Strength."
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L15C4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1A3, 0x921    ;= "To tell the truth, I've always wanted to try using a Skill, myself. You've gotta teach me someday!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1624:
    if_flag_47             L1650, 0x5FC, 1    ;= "quest 3 accepted: A mysterious shadow in Loop Swamp?!"
    if_flag_47             L1650, 0x5FD, 0    ;= "quest 3 started: A mysterious shadow in Loop Swamp?!"
    set_handler_55         L16C8
    run_handler_56
L1650:
    if_flag_47             L167C, 0x5FD, 1    ;= "quest 3 started: A mysterious shadow in Loop Swamp?!"
    if_flag_47             L167C, 0x5FF, 0    ;= "quest 3 step 3 done: A mysterious shadow in Loop Swamp?!"
    set_handler_55         L1730
    run_handler_56
L167C:
    if_flag_47             L16A8, 0x5FF, 1    ;= "quest 3 step 3 done: A mysterious shadow in Loop Swamp?!"
    if_flag_47             L16A8, 0x600, 0    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    set_handler_55         L1790
    run_handler_56
L16A8:
    if_flag_47             L16C4, 0x600, 1    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    set_handler_55         L1860
    run_handler_56
L16C4:
    exit_0
L16C8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D6, 0x926    ;= "Seems there's been a mysterious shadow in Loop Swamp lately... I went to investigate, but turns out it was an Ebidramon. I heard rumors you were an outstanding Tamer, ^P. So could you help make Ebidramon get out of the swamp? You can only get to Loop Swamp by going underwater, So you'll need a Digimon with the 'Dive' skill. You should go see Kamemon at Packet Coast first, And hear about using the 'Dive' skill."
    textbox_close_92
    flag_set_45            0x5FD    ;= "quest 3 started: A mysterious shadow in Loop Swamp?!"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1730:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D6, 0x927    ;= "Please go to Loop Swamp using the 'Dive' skill. You should go see Kamemon at Packet Coast first, And hear about using the 'Dive' skill."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1790:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D6, 0x928    ;= "I see, so you helped Ebidramon understand the situation? Now everyone should feel safe again. Thank you, ^P. Great job! Here's your reward."
    textbox_close_92
    flag_set_45            0x600    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1860:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D6, 0x929    ;= "I hope you can help us out next time we need it, too."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L18C0:
    if_flag_47             L18EC, 0x660, 1    ;= "quest 13 accepted: Defeat the one blocking Login Mountain!"
    if_flag_47             L18EC, 0x661, 0    ;= "quest 13 started: Defeat the one blocking Login Mountain!"
    set_handler_55         L1964
    run_handler_56
L18EC:
    if_flag_47             L1918, 0x661, 1    ;= "quest 13 started: Defeat the one blocking Login Mountain!"
    if_flag_47             L1918, 0x662, 0    ;= "quest 13 step 2 done: Defeat the one blocking Login Mountain!"
    set_handler_55         L19CC
    run_handler_56
L1918:
    if_flag_47             L1944, 0x662, 1    ;= "quest 13 step 2 done: Defeat the one blocking Login Mountain!"
    if_flag_47             L1944, 0x663, 0    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    set_handler_55         L1A2C
    run_handler_56
L1944:
    if_flag_47             L1960, 0x663, 1    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    set_handler_55         L1AFC
    run_handler_56
L1960:
    exit_0
L1964:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C7, 0x980    ;= "Are you ^P? You're a Tamer, correct? Please help us! Please protect our home! There's an Ookuwamon rampaging about in Login Mountain. If this keeps going... Our home will be destroyed! So please, hurry and stop Ookuwamon!"
    textbox_close_92
    flag_set_45            0x661    ;= "quest 13 started: Defeat the one blocking Login Mountain!"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L19CC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C7, 0x981    ;= "There's an Ookuwamon rampaging about in Login Mountain. If this keeps going... Our home will be destroyed! We only just built it, too..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A2C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C7, 0x982    ;= "^P! You stopped Ookuwamon for us. That one has a tendancy to go on sudden rampages... And our home wasn't damaged at all! Thank you so much! Here, please take this as a reward!"
    textbox_close_92
    flag_set_45            0x663    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1AFC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C7, 0x983    ;= "Why don't you come visit our new home someday?"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B5C:
    if_flag_47             L1B88, 0x66A, 1    ;= "quest 14 accepted: Rival or friend?"
    if_flag_47             L1B88, 0x66B, 0    ;= "quest 14 started: Rival or friend?"
    set_handler_55         L1C00
    run_handler_56
L1B88:
    if_flag_47             L1BB4, 0x66B, 1    ;= "quest 14 started: Rival or friend?"
    if_flag_47             L1BB4, 0x66C, 0    ;= "quest 14 step 2 done: Rival or friend?"
    set_handler_55         L1C68
    run_handler_56
L1BB4:
    if_flag_47             L1BE0, 0x66C, 1    ;= "quest 14 step 2 done: Rival or friend?"
    if_flag_47             L1BE0, 0x66D, 0    ;= "quest 14 finished: Rival or friend?"
    set_handler_55         L1CC8
    run_handler_56
L1BE0:
    if_flag_47             L1BFC, 0x66D, 1    ;= "quest 14 finished: Rival or friend?"
    set_handler_55         L1DA4
    run_handler_56
L1BFC:
    exit_0
L1C00:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C9, 0x987    ;= "My name is Birdramon, and I have a rival. It's Aquilamon from Login Mountain. I'm in the middle of training, but still have a long way to go... I want to find out just how strong Aquilamon has become right now. In other words, I'd like you to challenge them to a fight for me."
    textbox_close_92
    flag_set_45            0x66B    ;= "quest 14 started: Rival or friend?"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1C68:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C9, 0x988    ;= "Login Mountain is a great place to train. I bet Aquilamon's gotten pretty strong by now... In other words, I'd like you to challenge them to a fight for me."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1CC8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C9, 0x989    ;= "I see... Aquilamon's gotten stronger... I will accept this proof of our promise. In other words, I won't lose... Here's your reward. I'm grateful for your assistance."
    textbox_close_92
    give_item_121          0x321, -1    ;= "Victory Medal"
    flag_set_45            0x66D    ;= "quest 14 finished: Rival or friend?"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1DA4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C9, 0x98B    ;= "I suggest you train yourself up, too. Until we meet again."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1E04:
    if_flag_47             L1E30, 0x674, 1    ;= "quest 15 accepted: Desert Apple Discovery Operation?"
    if_flag_47             L1E30, 0x675, 0    ;= "quest 15 started: Desert Apple Discovery Operation?"
    set_handler_55         L1EA8
    run_handler_56
L1E30:
    if_flag_47             L1E5C, 0x675, 1    ;= "quest 15 started: Desert Apple Discovery Operation?"
    if_flag_47             L1E5C, 0x678, 0    ;= "quest 15 step 4 done: Desert Apple Discovery Operation?"
    set_handler_55         L1F10
    run_handler_56
L1E5C:
    if_flag_47             L1E88, 0x678, 1    ;= "quest 15 step 4 done: Desert Apple Discovery Operation?"
    if_flag_47             L1E88, 0x679, 0    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    set_handler_55         L1F70
    run_handler_56
L1E88:
    if_flag_47             L1EA4, 0x679, 1    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    set_handler_55         L204C
    run_handler_56
L1EA4:
    exit_0
L1EA8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1CB, 0x991    ;= "Hey, ^P! Hear me out! I'm starving! I heard that eating a single Golden Apple, From Pixel Desert will totally fill you up! I really, REALLY wanna eat one! Go get one for me! You can ask Tentomon for the details!"
    textbox_close_92
    flag_set_45            0x675    ;= "quest 15 started: Desert Apple Discovery Operation?"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F10:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1CB, 0x992    ;= "I'm absolutely famished! Hurry and get that Golden Apple! Tentomon's in Pixel Desert! Go find and ask them about it!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1F70:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1CB, 0x993    ;= "Whoa! It's a Golden Apple! Thank you, ^P! This apple sure weighs a ton! I can't wait to dig in! Oh, but before that, Here's your reward!"
    textbox_close_92
    give_item_121          0x322, -1    ;= "Golden Apple"
    flag_set_45            0x679    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L204C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1CB, 0x995    ;= "Hmm?! What the-?! This thing's too hard! I can't eat it?! No, I can do it! I just need more willpower!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L20AC:
    if_flag_47             L20D8, 0x67E, 1    ;= "quest 16 accepted: Set your sights at the Certificate of Courage!"
    if_flag_47             L20D8, 0x67F, 0    ;= "quest 16 started: Set your sights at the Certificate of Courage!"
    set_handler_55         L2170
    run_handler_56
L20D8:
    if_flag_47             L2104, 0x67F, 1    ;= "quest 16 started: Set your sights at the Certificate of Courage!"
    if_flag_47             L2104, 0x680, 0    ;= "quest 16 step 2 done: Set your sights at the Certificate of Courage!"
    set_handler_55         L21D8
    run_handler_56
L2104:
    if_flag_47             L2150, 0x681, 1    ;= "quest 16 step 3 done: Set your sights at the Certificate of Courage!"
    if_flag_47             L2150, 0x682, 1    ;= "quest 16 step 4 done: Set your sights at the Certificate of Courage!"
    if_flag_47             L2150, 0x683, 1    ;= "quest 16 step 5 done: Set your sights at the Certificate of Courage!"
    if_flag_47             L2150, 0x684, 0    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    set_handler_55         L2238
    run_handler_56
L2150:
    if_flag_47             L216C, 0x684, 1    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    set_handler_55         L233C
    run_handler_56
L216C:
    exit_0
L2170:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D7, 0x99B    ;= "I have a request for you, ^P... I want... to be brave... Apparently you can obtain the Proof of Courage by winning a tournament being held in Shadow Hell. You can get the Proof of Courage by gathering the four fragments. So... could you please help me collect the Courage Pieces?! I'll go on ahead and wait for you at Shadow Hell."
    textbox_close_92
    flag_set_45            0x67F    ;= "quest 16 started: Set your sights at the Certificate of Courage!"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L21D8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D7, 0x99C    ;= "Please head to Shadow Hell. We'll meet up over there."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2238:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D7, 0x99D    ;= "Welcome back! Look! Look! I managed to get a piece, too! Now we'll just put it together with the pieces you collected, and..."
    say_93                 0x18, 0x1D7, 0x9A1    ;= "There! It's done! The Proof of Courage! Now everything should go well so long as I have this...! Hm? What will go well...? T-that's a secret... But if things do go well, it's all thanks to you, ^P. Thank you! Here's your reward!"
    textbox_close_92
    give_item_121          0x323, -1    ;= "Courage Piece B"
    give_item_121          0x324, -1    ;= "Courage Piece C"
    give_item_121          0x325, -1    ;= "Courage Piece D"
    flag_set_45            0x684    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L233C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D7, 0x9A2    ;= "You're really strong, ^P! It'd be good if you could take part in another tournament someday."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L239C:
    if_flag_47             L23C8, 0x6E2, 1    ;= "quest 26 accepted: LadyDevimon's Maiden Heart?!"
    if_flag_47             L23C8, 0x6E3, 0    ;= "quest 26 started: LadyDevimon's Maiden Heart?!"
    set_handler_55         L2440
    run_handler_56
L23C8:
    if_flag_47             L23F4, 0x6E3, 1    ;= "quest 26 started: LadyDevimon's Maiden Heart?!"
    if_flag_47             L23F4, 0x6E4, 0    ;= "quest 26 step 2 done: LadyDevimon's Maiden Heart?!"
    set_handler_55         L24A8
    run_handler_56
L23F4:
    if_flag_47             L2420, 0x6E6, 1    ;= "quest 26 step 4 done: LadyDevimon's Maiden Heart?!"
    if_flag_47             L2420, 0x6E7, 0    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    set_handler_55         L2508
    run_handler_56
L2420:
    if_flag_47             L243C, 0x6E7, 1    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    set_handler_55         L25D8
    run_handler_56
L243C:
    exit_0
L2440:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E6, 0xA13    ;= "Hey, ^P! Listen to this! I met someone! He's attractive and wonderful! I've fallen head over heels! I'm sure he's interested in me, too! After all, our eyes met! He lives at Wizard Temple! Isn't that wonderful? Please go and tell him about my feelings for him! I'll follow after you, later!"
    textbox_close_92
    flag_set_45            0x6E3    ;= "quest 26 started: LadyDevimon's Maiden Heart?!"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L24A8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E6, 0xA14    ;= "Go and meet him at Wizard Temple! Please! For the sake of my happiness!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2508:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E6, 0xA15    ;= "Aha, I'm really sorry. I'll be more careful next time. But I'm glad you were there for me ^P! This is a token of my gratitude."
    textbox_close_92
    flag_set_45            0x6E7    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L25D8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E6, 0xA16    ;= "Maybe now I... ^P... I... No, nevermind, it's nothing. I'll come visit you again someday!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2638:
    if_flag_47             L2664, 0x6EC, 1    ;= "quest 27 accepted: Secret Training! Take back the scroll!"
    if_flag_47             L2664, 0x6ED, 0    ;= "quest 27 started: Secret Training! Take back the scroll!"
    set_handler_55         L26DC
    run_handler_56
L2664:
    if_flag_47             L2690, 0x6ED, 1    ;= "quest 27 started: Secret Training! Take back the scroll!"
    if_flag_47             L2690, 0x6F0, 0    ;= "quest 27 step 4 done: Secret Training! Take back the scroll!"
    set_handler_55         L2744
    run_handler_56
L2690:
    if_flag_47             L26BC, 0x6F0, 1    ;= "quest 27 step 4 done: Secret Training! Take back the scroll!"
    if_flag_47             L26BC, 0x6F1, 0    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    set_handler_55         L27A4
    run_handler_56
L26BC:
    if_flag_47             L26D8, 0x6F1, 1    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    set_handler_55         L2874
    run_handler_56
L26D8:
    exit_0
L26DC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E8, 0xA1A    ;= "^P! I'm in trouble, zansu! I wrote down a secret onto a scroll, zansu... I planned to use that to train with Shurimon in order to make delici...- I mean, in order to become stronger, zansu. But Piedmon stole the scroll, zansu! Shurimon is in Angler Tunnel, so please go listen to them. Then take back that scroll for us, zansu!"
    textbox_close_92
    flag_set_45            0x6ED    ;= "quest 27 started: Secret Training! Take back the scroll!"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2744:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E8, 0xA1B    ;= "Listen to what Shurimon has to say about Piedmon at Angler Tunnel. I'm counting on you, zansu!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L27A4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E8, 0xA1C    ;= "You got the scroll back, zansu?! Really, zansu?! I'm so glad! With this, we can continue our cooking training, zansu! Thank you so very much, ^P, zansu! Here is your reward, as promised, zansu."
    textbox_close_92
    flag_set_45            0x6F1    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2874:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E8, 0xA1D    ;= "Come try our food when we're cooking next time, zansu. Together with Shurimon, we'll keep getting better, zansu!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L28D4:
    if_flag_47             L2900, 0x6F6, 1    ;= "quest 28 accepted: The adorable pairs big fight?!"
    if_flag_47             L2900, 0x6F7, 0    ;= "quest 28 started: The adorable pairs big fight?!"
    set_handler_55         L2978
    run_handler_56
L2900:
    if_flag_47             L292C, 0x6F7, 1    ;= "quest 28 started: The adorable pairs big fight?!"
    if_flag_47             L292C, 0x6FA, 0    ;= "quest 28 step 4 done: The adorable pairs big fight?!"
    set_handler_55         L29E0
    run_handler_56
L292C:
    if_flag_47             L2958, 0x6FA, 1    ;= "quest 28 step 4 done: The adorable pairs big fight?!"
    if_flag_47             L2958, 0x6FB, 0    ;= "quest 28 finished: The adorable pairs big fight?!"
    set_handler_55         L2A40
    run_handler_56
L2958:
    if_flag_47             L2974, 0x6FB, 1    ;= "quest 28 finished: The adorable pairs big fight?!"
    set_handler_55         L2B10
    run_handler_56
L2974:
    exit_0
L2978:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1AB, 0xA27    ;= "^P... Something terrible has happened...! Yesterday, Gigimon and Puttmon got into an argument... They disagreed on who was stronger... So they decided to go to Angler Tunnel to compete! Please stop their quarrel and convince them to come back! I'm counting on you!"
    textbox_close_92
    flag_set_45            0x6F7    ;= "quest 28 started: The adorable pairs big fight?!"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L29E0:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1AB, 0xA28    ;= "There are some nasty Digimon at Angler Tunnel... Please hurry and bring them back... I'm counting on you."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2A40:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1AB, 0xA29    ;= "Is that so... They've grown up so much... I guess I can't treat them like children forever, huh? Thanks, ^P. I'll continue to watch over them. Here is your reward for taking on this request."
    textbox_close_92
    flag_set_45            0x6FB    ;= "quest 28 finished: The adorable pairs big fight?!"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2B10:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1AB, 0xA2A    ;= "Still... To grow that strong simply through rivalry... Rivals truly are very important, aren't they?"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2B70:
    if_flag_47             L2B9C, 0x700, 1    ;= "quest 29 accepted: What's the important matter? The three's letter."
    if_flag_47             L2B9C, 0x701, 0    ;= "quest 29 started: What's the important matter? The three's letter."
    set_handler_55         L2C14
    run_handler_56
L2B9C:
    if_flag_47             L2BC8, 0x701, 1    ;= "quest 29 started: What's the important matter? The three's letter."
    if_flag_47             L2BC8, 0x706, 0    ;= "quest 29 step 6 done: What's the important matter? The three's letter."
    set_handler_55         L2CD4
    run_handler_56
L2BC8:
    if_flag_47             L2BF4, 0x706, 1    ;= "quest 29 step 6 done: What's the important matter? The three's letter."
    if_flag_47             L2BF4, 0x707, 0    ;= "quest 29 finished: What's the important matter? The three's letter."
    set_handler_55         L2D34
    run_handler_56
L2BF4:
    if_flag_47             L2C10, 0x707, 1    ;= "quest 29 finished: What's the important matter? The three's letter."
    set_handler_55         L2E20
    run_handler_56
L2C10:
    exit_0
L2C14:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1ED, 0xA2F    ;= "Good day, ^P. I recently received a letter from Monzaemon. However, I got careless and lost the letter while I was playing... I'm in trouble... I don't remember the contents... I wrote a letter requesting a new letter, So could you please deliver this to Monzaemon at Task Canyon?"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x333, 1    ;= "Entrusted Letter A"
    say_93                 0, 0, 0xA30    ;= "Obtained a Key Item! Request Letter A"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x701    ;= "quest 29 started: What's the important matter? The three's letter."
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2CD4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1ED, 0xA31    ;= "Monzaemon is pretty careless, too. If only I could remember the contents of the letter... Please pass this letter onto Monzaemon at Task Canyon."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2D34:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1ED, 0xA32    ;= "Welcome back, ^P. Oh! A reply from Monzaemon?? Thank you! I'll read it right away!"
    give_item_121          0x338, -1    ;= "Reply Letter"
    say_93                 0x18, 0x1ED, 0xA34    ;= "Hm, hmmm... I see... I see... Oh, right, I haven't given you my thanks yet, ^P. Please, take this."
    textbox_close_92
    flag_set_45            0x707    ;= "quest 29 finished: What's the important matter? The three's letter."
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2E20:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1ED, 0xA35    ;= "It'd be more reliable if we talked directly rather than using letters..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2E80:
    if_flag_47             L2EAC, 0xB9B, 1    ;= "quest 48 accepted: Password Quest: UlforceVeedramon!"
    if_flag_47             L2EAC, 0xB9C, 0    ;= "quest 48 started: Password Quest: UlforceVeedramon!"
    set_handler_55         L2F50
    run_handler_56
L2EAC:
    if_flag_47             L2ED8, 0xB9C, 1    ;= "quest 48 started: Password Quest: UlforceVeedramon!"
    if_flag_47             L2ED8, 0xB9D, 0    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    set_handler_55         L2FB8
    run_handler_56
L2ED8:
    if_flag_47             L2F04, 0xB9D, 1    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    if_flag_47             L2F04, 0xB9E, 0    ;= "quest 48 step 3 done: Password Quest: UlforceVeedramon!"
    set_handler_55         L3018
    run_handler_56
L2F04:
    if_flag_47             L2F30, 0xB9E, 1    ;= "quest 48 step 3 done: Password Quest: UlforceVeedramon!"
    if_flag_47             L2F30, 0xB9F, 0    ;= "quest 48 finished: Password Quest: UlforceVeedramon!"
    set_handler_55         L3078
    run_handler_56
L2F30:
    if_flag_47             L2F4C, 0xB9F, 1    ;= "quest 48 finished: Password Quest: UlforceVeedramon!"
    set_handler_55         L3154
    run_handler_56
L2F4C:
    exit_0
L2F50:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB18    ;= "So you're ^P? You entered a password, right? Due to that, I've been revived. I thank you for that. But I'm still not strong enough... I need to finish my training, Then I can be fully restored, and ready for this world! Go outside the DigiBase and accept training from the Tamers!"
    textbox_close_92
    flag_set_45            0xB9C    ;= "quest 48 started: Password Quest: UlforceVeedramon!"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2FB8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB19    ;= "Go outside the DigiBase and accept training from the Tamers!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3018:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB1A    ;= "In order to be fully restored, I need a Blue Patch! I'm counting on you, ^P!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3078:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB1B    ;= "You cleared the training, ^P! With this Blue Patch, I can be fully restored! Go to where the Patch was found and gather some scan data. When we meet again, we're gonna have some fun!"
    textbox_close_92
    give_item_121          0x34F, -1    ;= "Blue Patch"
    flag_set_45            0xB9F    ;= "quest 48 finished: Password Quest: UlforceVeedramon!"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3154:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB1C    ;= "The Blue Patch was found at Patch Prairie. Go and repair the Bug Plate that you received, Gather up some scan data in battle, and then convert it! See you later!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L31B4:
    if_flag_47             L31E0, 0xBA2, 1    ;= "quest 49 accepted: Password Quest: Craniamon!"
    if_flag_47             L31E0, 0xBA3, 0    ;= "quest 49 started: Password Quest: Craniamon!"
    set_handler_55         L3284
    run_handler_56
L31E0:
    if_flag_47             L320C, 0xBA3, 1    ;= "quest 49 started: Password Quest: Craniamon!"
    if_flag_47             L320C, 0xBA4, 0    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    set_handler_55         L32EC
    run_handler_56
L320C:
    if_flag_47             L3238, 0xBA4, 1    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    if_flag_47             L3238, 0xBA5, 0    ;= "quest 49 step 3 done: Password Quest: Craniamon!"
    set_handler_55         L334C
    run_handler_56
L3238:
    if_flag_47             L3264, 0xBA5, 1    ;= "quest 49 step 3 done: Password Quest: Craniamon!"
    if_flag_47             L3264, 0xBA6, 0    ;= "quest 49 finished: Password Quest: Craniamon!"
    set_handler_55         L33AC
    run_handler_56
L3264:
    if_flag_47             L3280, 0xBA6, 1    ;= "quest 49 finished: Password Quest: Craniamon!"
    set_handler_55         L3488
    run_handler_56
L3280:
    exit_0
L3284:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB24    ;= "^P! I am grateful for you restoring me! However... This isn't enough. In order to fully restore me to my former glory, There's one more task I need you to do for me! Please go and battle the Tamer outside the DigiBase!"
    textbox_close_92
    flag_set_45            0xBA3    ;= "quest 49 started: Password Quest: Craniamon!"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L32EC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB25    ;= "Please go outside the DigiBase and battle the Tamer waiting!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L334C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB26    ;= "In order to be fully restored, I need a Black Patch! Please go find one for me!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L33AC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB27    ;= "Well done, ^P! You sure are a great Tamer! With this Black Patch, I can finally be restored to my former glory! Now go to where the Patch was located and gather scan data! Then once you gather enough, we can become partners! Until we meet again, my friend!"
    textbox_close_92
    give_item_121          0x350, -1    ;= "Black Patch"
    flag_set_45            0xBA6    ;= "quest 49 finished: Password Quest: Craniamon!"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3488:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB28    ;= "From where you found the Patch at Login Mountain, there's a tunnel! Just go through that tunnel and you'll be able to gather scan data! Once you have enough, and you tidy up my Bug Plate, You can then convert it and we'll become partners! See you again, friend!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L34E8:
    if_flag_47             L3514, 0xBA9, 1    ;= "quest 50 accepted: Password Quest: Examon!"
    if_flag_47             L3514, 0xBAA, 0    ;= "quest 50 started: Password Quest: Examon!"
    set_handler_55         L35B8
    run_handler_56
L3514:
    if_flag_47             L3540, 0xBAA, 1    ;= "quest 50 started: Password Quest: Examon!"
    if_flag_47             L3540, 0xBAB, 0    ;= "quest 50 step 2 done: Password Quest: Examon!"
    set_handler_55         L3620
    run_handler_56
L3540:
    if_flag_47             L356C, 0xBAB, 1    ;= "quest 50 step 2 done: Password Quest: Examon!"
    if_flag_47             L356C, 0xBAC, 0    ;= "quest 50 step 3 done: Password Quest: Examon!"
    set_handler_55         L3680
    run_handler_56
L356C:
    if_flag_47             L3598, 0xBAC, 1    ;= "quest 50 step 3 done: Password Quest: Examon!"
    if_flag_47             L3598, 0xBAD, 0    ;= "quest 50 finished: Password Quest: Examon!"
    set_handler_55         L36E0
    run_handler_56
L3598:
    if_flag_47             L35B4, 0xBAD, 1    ;= "quest 50 finished: Password Quest: Examon!"
    set_handler_55         L37BC
    run_handler_56
L35B4:
    exit_0
L35B8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB30    ;= "While I am indeed thankful to you for restoring me... I'm still not back to my full potential yet... Please do this task for me, then I will finally be restored! First, go battle the Tamer outside the DigiBase!"
    textbox_close_92
    flag_set_45            0xBAA    ;= "quest 50 started: Password Quest: Examon!"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3620:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB31    ;= "Go outside the DigiBase and you'll find the one you must challenge."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3680:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB32    ;= "I need the Red Patch in order to finally be fully restored. Please hurry and get one!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L36E0:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB33    ;= "I knew you could do it, ^P. You are indeed worthy of becoming my Tamer. With that Red Patch, I can finally be fully restored. Return to the location you found the Patch and gather scan data! Once you do that, I can finally fight by your side!"
    textbox_close_92
    give_item_121          0x351, -1    ;= "Red Patch"
    flag_set_45            0xBAD    ;= "quest 50 finished: Password Quest: Examon!"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L37BC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB34    ;= "You need to go to where you found the Red Patch at Login Mountain. Gather scan data, repair my Bug Plate and then convert... Got that? Don't go forgetting."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L381C:
    if_flag_47             L3848, 0xBB0, 1    ;= "quest 51 accepted: Password Quest: Aegisdramon!"
    if_flag_47             L3848, 0xBB1, 0    ;= "quest 51 started: Password Quest: Aegisdramon!"
    set_handler_55         L38EC
    run_handler_56
L3848:
    if_flag_47             L3874, 0xBB1, 1    ;= "quest 51 started: Password Quest: Aegisdramon!"
    if_flag_47             L3874, 0xBB2, 0    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    set_handler_55         L3954
    run_handler_56
L3874:
    if_flag_47             L38A0, 0xBB2, 1    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    if_flag_47             L38A0, 0xBB3, 0    ;= "quest 51 step 3 done: Password Quest: Aegisdramon!"
    set_handler_55         L39B4
    run_handler_56
L38A0:
    if_flag_47             L38CC, 0xBB3, 1    ;= "quest 51 step 3 done: Password Quest: Aegisdramon!"
    if_flag_47             L38CC, 0xBB4, 0    ;= "quest 51 finished: Password Quest: Aegisdramon!"
    set_handler_55         L3A14
    run_handler_56
L38CC:
    if_flag_47             L38E8, 0xBB4, 1    ;= "quest 51 finished: Password Quest: Aegisdramon!"
    set_handler_55         L3AF0
    run_handler_56
L38E8:
    exit_0
L38EC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB3C    ;= "Thank you so much for restoring me, ^P! But you see... There's one issue! I'm not quite back to my full strength yet... So if you could accept this grueling task I have to offer you... Please go outside the DigiBase and challenge the Tamer there!"
    textbox_close_92
    flag_set_45            0xBB1    ;= "quest 51 started: Password Quest: Aegisdramon!"
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3954:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB3D    ;= "Go challenge the Tamer waiting outside the DigiBase!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L39B4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB3E    ;= "I require the Yellow Patch! So hurry and bring it back!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3A14:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB3F    ;= "Amazing, ^P! You've even better than I expected! With this Yellow Patch, we can finally become partners! You now need to gather scan data from where you found the Patch! Though, that's only if you can defeat us...! I'm so excited! Hurry over there and face us!"
    textbox_close_92
    give_item_121          0x352, -1    ;= "Yellow Patch"
    flag_set_45            0xBB4    ;= "quest 51 finished: Password Quest: Aegisdramon!"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F    ;= "se359: got an item"
    quest_say_reward_172   0
    quest_say_reward_172   1
    quest_say_reward_172   2
    quest_say_reward_172   3
    quest_say_reward_172   4
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    quest_finish_173
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3AF0:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB40    ;= "Did you forget, already? The place where you found the Patch was underwater. You just dive into the fountain over at Packet Coast! Then repair our Bug Plate, gather scan data, and convert! Don't forget this time, okay!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3B50:
    if_flag_47             L3B6C, 0x4C0, 0
    set_handler_55         L3D2C
    run_handler_56
L3B6C:
    if_flag_47             L3B98, 0x4C0, 1
    if_flag_47             L3B98, 0x4C8, 0    ;= "quest counter visited"
    set_handler_55         L3D8C
    run_handler_56
L3B98:
    if_flag_47             L3BD4, 0x4C0, 1
    if_flag_47             L3BD4, 0x4C8, 1    ;= "quest counter visited"
    if_flag_47             L3BD4, 0xABF, 0
    set_handler_55         L3DEC
    run_handler_56
L3BD4:
    if_flag_47             L3C10, 0x4C0, 1
    if_flag_47             L3C10, 0x4C8, 1    ;= "quest counter visited"
    if_flag_47             L3C10, 0xABF, 1
    set_handler_55         L3E54
    run_handler_56
L3C10:
    if_flag_47             L3C4C, 0x4C9, 1
    if_flag_47             L3C4C, 0x4DA, 0
    if_flag_47             L3C4C, 0xAC0, 0
    set_handler_55         L3EBC
    run_handler_56
L3C4C:
    if_flag_47             L3C88, 0x4C9, 1
    if_flag_47             L3C88, 0x4DA, 0
    if_flag_47             L3C88, 0xAC0, 1
    set_handler_55         L3F24
    run_handler_56
L3C88:
    if_flag_47             L3CE0, 0x4DA, 1
    if_flag_47             L3CE0, 0x50D, 0
    if_flag_47             L3CC4, 0xACF, 0
    set_handler_55         L3F8C
    run_handler_56
L3CC4:
    if_flag_47             L3CE0, 0xACF, 1
    set_handler_55         L3FF4
    run_handler_56
L3CE0:
    if_flag_47             L3D28, 0x50D, 1
    if_flag_47             L3D0C, 0xAFA, 0
    set_handler_55         L405C
    run_handler_56
L3D0C:
    if_flag_47             L3D28, 0xAFA, 1
    set_handler_55         L40C4
    run_handler_56
L3D28:
    exit_0
L3D2C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE1    ;= "I'm Biyomon, I came here together with Pandamon. You're a Tamer, right, ^P? You know all the Digimon are already talking about you? They seem to think you're quite the Tamer, ^P.♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3D8C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE2    ;= "It's been a very long time since the Tamers disappeared... The Digimon are very troubled over this... You're a Tamer, right? Maybe you can help us... We aren't that strong, and maybe you don't trust us... But we should be fine with you... Right?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3DEC:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE3    ;= "Did you check the Quest PC in the Private Room? It's just beside Lopmon. When you accept a quest, the requester will come to the Base. You should try to hear out everyone's requests. That's what everyone's hoping for... okay?"
    textbox_close_92
    flag_set_45            0xABF
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3E54:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE4    ;= "When you talk with a Digimon who's made a request... A Quest Marker will appear indicating the area you need to go. Getting off at a nearby Port to the area is a good shortcut, but... If the DigiPort isn't open, then you won't be able to travel there. So sometimes you'll just have to walk."
    textbox_close_92
    flag_clear_46          0xABF
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3EBC:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE5    ;= "Do you know about the fountain and hole at North Bridge? The hole connects to an underground path called North Cave And the fountain connects to an underwater path called North Marine. North Cave leads to Magnet Mine. And North Marine leads to Loop Swamp.♪"
    textbox_close_92
    flag_set_45            0xAC0
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3F24:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE6    ;= "Incidentally, about the hole you need to enter to get to North Cave... It's located deep inside Login Mountain. And as for the fountain you need to enter North Marine... It's on the beach at Packet Coast. Why don't you go check them out?"
    textbox_close_92
    flag_clear_46          0xAC0
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3F8C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE7    ;= "Oh, you can travel to South Bridge now? In that case, I'll give you an important piece of advice. Near the DigiPort at Register Jungle... There's a large hole that leads down to South Cave."
    textbox_close_92
    flag_set_45            0xACF
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L3FF4:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE8    ;= "If you head into South Cave... You can reach Pixel Desert, as well as Shadow Hell. Once in the passage, go right to enter Shadow Hell, And if you head straight, you should arrive at Pixel Desert.♪"
    textbox_close_92
    flag_clear_46          0xACF
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L405C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBE9    ;= "You can reach Graphics Board now? Then get this... Near the Switch Gate in Task Canyon... There's a large hole that leads to Graphics Board Cave. You can reach Wizard Temple by going through that cave. There are some other large holes, but... I'm sorry, I can't remember any details about them..."
    textbox_close_92
    flag_set_45            0xAFA
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L40C4:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xBEA    ;= "On the other side of Access Glacier, at Access Port North, There's a fountain that leads to a path called Graphics Board Marina That path will then take you to Angler Tunnel. I know there are a lot of fountains in that area... But if you spot one, why not just try jumping in?"
    textbox_close_92
    flag_clear_46          0xAFA
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L412C:
    set_handler_55         L413C
    run_handler_56
    exit_0
L413C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x82C    ;= "In order to Digivolve Digimon, first you must know the Digimon, Calu! I'll teach you all about Digimon's parameters, Calu!"
    textbox_close_92
    var_set_19             0, 3
    var_set_19             1, 2
    var_set_19             2, 3
    var_set_19             3, 2
L41A8:
    choice_110             v0, 0, 8, 0x82D, 0x82E, 0x852, 0x82F    ;= "Tell me about basic parameters" | "Tell me about special parameters" | "Tell me about Status Conditions" | "I have no questions"
    if_var_21              L43F0, 0, 0
L41D8:
    choice_110             v1, 1, 4, 0x830, 0x831, 0x832, 0x830    ;= "Tell me about HP, MP, Level, Attack & Defense" | "Tell me about Speed, Generaton, Species & Family" | "Back" | "Tell me about HP, MP, Level, Attack & Defense"
    if_var_21              L42E4, 1, 0
L4208:
    choice_110             v2, 2, 8, 0x836, 0x837, 0x838, 0x839    ;= "Tell me about HP & MP" | "Tell me about Level & Max Level" | "Tell me about Attack & Defence" | "Back"
    if_var_21              L425C, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x846    ;= "HP refers to a Digimon's stamina in battle, While MP is the energy required to use attacks during battle, Calu. Without MP, your Digimon won't be able to use techniques. Once your Digimon's HP reaches zero, it'll faint, And consequently be taken out of battle. To prevent that, always keep an eye on your Digimon's HP & MP. Monitoring your Digimon is a major responsibility, Calu! You can raise your Digimon's HP & MP through battle training, As well as by using the farm, so work hard, Calu!"
    textbox_close_92
L425C:
    if_var_21              L4290, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x847    ;= "A Digimon's level can increase from level 1 until Max Level, Calu! Their Max Level can be increased through Digivolution & Degeneration. To raise a Digimon's level, you need to work hard, Gathering EXP from battle, and through Farm Island expeditions! Once the EXP exceeds a fixed number, The Digimon will level up, Calu!♪ When a Digimon's level increases... It's HP, MP, Strength and Speed will also increase, Calu♪"
    textbox_close_92
L4290:
    if_var_21              L42C4, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x848    ;= "A Digimon's Strength comes into play when it uses an attack, As it will determine the amount of damage the opponent will take, Calu. Therefore, the higher a Digimon's Strength... The more damage the opponent will take, Calu! As for a Digimon's Defence... It will determine the amount of damage your Digimon will take. So the higher your Digimon's Defence is, The less damage it will receive from an opponent, Calu! On top of training to increase these parameters, You can also equip Weapons and Armor, Calu!♪"
    textbox_close_92
L42C4:
    if_var_21              L42DC, 2, 3
    jump_2                 L42E4
L42DC:
    jump_1                 L4208
L42E4:
    if_var_21              L43D0, 1, 1
L42F4:
    choice_110             v2, 2, 8, 0x83A, 0x83B, 0x83C, 0x83D    ;= "Tell me about Speed" | "Tell me about Generation" | "Tell me about Species & Family" | "Back"
    if_var_21              L4348, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x849    ;= "Your Digimon's Speed determines the order of attack during battle! This particular parameter is actually very important, Calu! If you can get in some major damage first during battle, Then you can finish the battle off without any damage taken, Calu! It may seem simple, but be sure to value that parameter, Calu."
    textbox_close_92
L4348:
    if_var_21              L437C, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84A    ;= "When a Tamer is skilled at raising Digimon... They can become stronger by going through stages, From Fresh, In-Training, Rookie, to Champion, Ultimate and Mega!♪ For In-Training and Rookie, up to three techniques can be learned... While Champion, Ultimate and Mega can learn up to four, Calu!♪ There's no one way for a Digimon to reach Mega stage, So there are infinite possibilities, Calu!"
    textbox_close_92
L437C:
    if_var_21              L43B0, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84B    ;= "Digimon branch out to 9 Species and 33 Families, And each Digimon belongs to one of these categories. Each Species and Family have strengths and weaknesses That exist according to their attributes, Calu! That's why, if you know your opponent's Species and Family, You can finish them off much easier in battle, Calu! However... You won't be told the opponents' Species and Family... That is, until you attack, Calu♪"
    textbox_close_92
L43B0:
    if_var_21              L43C8, 2, 3
    jump_2                 L43D0
L43C8:
    jump_1                 L42F4
L43D0:
    if_var_21              L43E8, 1, 2
    jump_2                 L43F0
L43E8:
    jump_1                 L41D8
L43F0:
    if_var_21              L4618, 0, 1
L4400:
    choice_110             v1, 1, 4, 0x833, 0x834, 0x835, 0x833    ;= "Tell me about Ability, Friendship & Traits" | "Tell me about Elemental types & Skills" | "Back" | "Tell me about Ability, Friendship & Traits"
    if_var_21              L450C, 1, 0
L4430:
    choice_110             v2, 2, 8, 0x83E, 0x83F, 0x840, 0x841    ;= "Tell me about Ability" | "Tell me about Friendship" | "Tell me about Traits" | "Back"
    if_var_21              L4484, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84C    ;= "When it comes to a Digimon's Ability... It's a parameter that increases by repeated Digivolution, Calu. The more Ability a Digimon has, the more damage can be delivered. And the less damage your Digimon will take from the opponent, Calu."
    textbox_close_92
L4484:
    if_var_21              L44B8, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84D    ;= "As for your Digimon's Friendship... It represents the bond between the Digimon and Tamer, Calu♪ The closer to 100%, the more attached a Digimon is. However, when a Digimon's Friendship is low... It won't listen to you during battle, so be careful, Calu. If you want to increase a Digimon's Friendship, You can do things like keep it in your party, Let it take part in battle, and let it socialize in the DigiFarm♪"
    textbox_close_92
L44B8:
    if_var_21              L44EC, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84E    ;= "Traits are specific abilities possessed by Digimon, Calu. Every Digimon has between one and four Traits, Calu. Each Trait has a particular effect on a Digimon, From increasing their Strength or Defence, To raising Critical or Evasion rates, there's a variety!♪"
    textbox_close_92
L44EC:
    if_var_21              L4504, 2, 3
    jump_2                 L450C
L4504:
    jump_1                 L4430
L450C:
    if_var_21              L45F8, 1, 1
L451C:
    choice_110             v2, 2, 8, 0x842, 0x843, 0x844, 0x845    ;= "Tell me about Elemental Types" | "Tell me about Types" | "Tell me about Skills" | "Back"
    if_var_21              L4570, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84F    ;= "Each attack has an Element, and there are 6 possible Elements, Fire, Water, Electric, Light, Dark and Fighting, Calu. When it comes to Elements, if a Digimon is attacked by a technique with an Element it has a weakness to, It will end up taking a lot of damage, Calu. On the other hand, if a Digimon is attacked by a technique it has a resistance to, it won't take much damage."
    textbox_close_92
L4570:
    if_var_21              L45A4, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x850    ;= "A Digimon's Type is able to help you understand Which parameters are increased easiest when it levels up. Balance Type causes an average increase in stats, Calu. Attack Type causes a Digimon's Attack to increase easier. Defence Type causes a Digimon's Defence to increase easier. Speed Type causes a Digimon's Speed to increase easier. HP Type causes a Digimon's HP to increase easier. And MP Type causes a Digimon's MP to increase easier, Calu."
    textbox_close_92
L45A4:
    if_var_21              L45D8, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x851    ;= "A Digimon's Skill refers to the unique ability a Digimon possesses. There are Skills such as destroying huge rocks in the field, Being able to dig holes, or being able to dive into springs, Calu. Bulldoze destroys large rocks, Tree Cut cuts down large trees, While Melt can help to melt large blocks of ice, Calu! Dig means your Digimon can dig a hole into the earth, And Dive allows you and your Digmon to dive into springs, Calu!"
    textbox_close_92
L45D8:
    if_var_21              L45F0, 2, 3
    jump_2                 L45F8
L45F0:
    jump_1                 L451C
L45F8:
    if_var_21              L4610, 1, 2
    jump_2                 L4618
L4610:
    jump_1                 L4400
L4618:
    if_var_21              L480C, 0, 2
L4628:
    choice_110             v1, 1, 4, 0x853, 0x854, 0x855, 0x853    ;= "Tell me about Status Changes" | "Tell me about Stat Changes" | "Back" | "Tell me about Status Changes"
    if_var_21              L4734, 1, 0
L4658:
    choice_110             v2, 2, 8, 0x856, 0x857, 0x858, 0x859    ;= "Tell me about Poison & Death" | "Tell me about Paralysis, Confusion & Sleep" | "Tell me about how to cure Statuses" | "Back"
    if_var_21              L46AC, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x85D    ;= "When a Digimon is Poisoned, with each turn that passes, 10% of its Max HP will be drained, Calu! Plus, due to the side effects of the terrible Virus, The Digimon can't move either. It's terrible, Calu! As for Death, once a Digimon is affected, it'll be knocked out! No matter how much HP it has left, it'll be taken down in a single hit! That's why you've gotta be careful... When battling a Digimon with a Death effect technique, Calu!"
    textbox_close_92
L46AC:
    if_var_21              L46E0, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x85E    ;= "When a Digimon gets Paralyzed, they won't be able to move, Calu! This results in a Digimon taking one turn to rest, Calu! As for when a Digimon is afflicted with Confusion... When its their turn, they'll randomly attack on their own, Calu! Moreover, they'll use their weakest techniques, Calu. It's such a waste of effort, Calu. If a Digimon is afflicted with Sleep, they'll fall into a slumber! They won't be able to do anything at all, Calu. But as expected, when they're attacked, they'll wake up."
    textbox_close_92
L46E0:
    if_var_21              L4714, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x85F    ;= "When it comes to Status Effects, you can prevent those... By equipping a Digimon with items that resist that effect, Or bring a Digimon with Traits that prevent those effects, Calu! And that's why what makes a skilled Tamer... Is having the knowledge of these Abilities, Equipment and Traits. Status Effects do recover after some time, But in the meantime, you'll be in a bit of a pinch, Calu! So when you want to heal quickly, You can use Confusion Heal or Paralysis Heal items, Or use Status Effect recovery Techniques, Calu! Also, this is a little secret, but if Digimon have high Friendship... They'll have less chance of getting a Status Effect, Calu! It's the power of friendship, Calu!"
    textbox_close_92
L4714:
    if_var_21              L472C, 2, 3
    jump_2                 L4734
L472C:
    jump_1                 L4658
L4734:
    if_var_21              L47EC, 1, 1
L4744:
    choice_110             v3, 3, 4, 0x85A, 0x85B, 0x85C, 0x85A    ;= "Tell me about Stat-lowering effects" | "Tell me about Stat-raising effects" | "Back" | "Tell me about Stat-lowering effects"
    if_var_21              L4798, 3, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x860    ;= "One of the hidden abilities within each of your Digimon's Techniques, Is the ability to reduce parameters, Calu! If you're lucky, when you attack an opponent... It's effect will activate, and the enemy's Parameters will decrease! There are three different Parameters that can be affected. They are Attack, Defence, and Speed, Calu! One of these Parameters will decrease for a short time, And if you continuously inflict that effect, The effect will continue to stack each time, but... Once it's worn off, the enemy's Parameters will return to normal. Make use of this and swing the battle in your favor, Calu♪"
    textbox_close_92
L4798:
    if_var_21              L47CC, 3, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x861    ;= "Some of the skills you can use on your allies have a parameter boosting effect, Calu! There are three different Parameters that can be affected: Attack, Defense and Speed, Calu! One of these Parameters will increase for a short time. The effect will continue to stack each time, but... Once it's worn off, your Parameters will return to normal. Make use of this and swing the battle in your favor, Calu♪"
    textbox_close_92
L47CC:
    if_var_21              L47E4, 3, 2
    jump_2                 L47EC
L47E4:
    jump_1                 L4744
L47EC:
    if_var_21              L4804, 1, 2
    jump_2                 L480C
L4804:
    jump_1                 L4628
L480C:
    if_var_21              L4824, 0, 3
    jump_2                 L482C
L4824:
    jump_1                 L41A8
L482C:
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L4850:
    set_handler_55         L485C
    exit_0
L485C:
    call_6                 L4AF8
    map_unload_51          0
    warp_70                0x17, 0, 0    ;= "Digibase Front, map 1103"
L487C:
    set_handler_55         L4888
    exit_0
L4888:
    call_6                 L4AF8
    map_unload_51          0
    warp_70                9, 3, 0    ;= "Entrance Room, map 1006"
L48A8:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L48C0:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L4960, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L4940, 0, 0
    digireport_175         1
    jump_5                 L4948
L4940:
    digireport_175         0
L4948:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L4960:
    wait_frames_11         0
    jump_1                 L48C0
L4970:
    set_handler_55         L497C
    exit_0
L497C:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L49C0, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L49D0
L49C0:
    control_on_57
    set_handler_55         0
    ret_7
L49D0:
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
    spawn_slot_22          0, L79C4
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L4AF8
    if_flag_47             L4AD0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L4AD0:
    if_flag_47             L4AF8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L4AF8:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L4B14:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L4B48:
    set_handler_55         L4B54
    exit_0
L4B54:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L50E4, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L501C, 0x577, 1
    if_flag_47             L501C, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L501C:
    if_flag_47             L50BC, 0x453, 0    ;= "story finished"
    if_flag_47             L5054, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L5054:
    if_flag_47             L507C, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L507C:
    if_flag_47             L50A4, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L50A4:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L50BC:
    if_flag_47             L50E4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L50E4:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L5108:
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
    if_var_21              L51F4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L51F4:
    if_var_21              L5230, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5230:
    if_var_21              L5328, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L634C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L5E54
L5328:
    set_handler_55         0
    ret_7
L5334:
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
    if_var_21              L5420, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5420:
    if_var_21              L55F0, 0x5000, -1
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
    spawn_slot_22          0, L638C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L55C0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5598, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5598:
    if_flag_47             L55C0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L55C0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L5E54
L55F0:
    set_handler_55         0
    ret_7
L55FC:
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
    if_var_21              L56E8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L56E8:
    if_var_21              L58B8, 0x5000, -1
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
    spawn_slot_22          0, L63CC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5888, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5860, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5860:
    if_flag_47             L5888, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5888:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L5E54
L58B8:
    set_handler_55         0
    ret_7
L58C4:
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
    if_var_21              L59B0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L59B0:
    if_var_21              L5B80, 0x5000, -1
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
    spawn_slot_22          0, L640C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5B50, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5B28, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5B28:
    if_flag_47             L5B50, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5B50:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L5E54
L5B80:
    set_handler_55         0
    ret_7
L5B8C:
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
    if_var_21              L5C78, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L5C78:
    if_var_21              L5E48, 0x5000, -1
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
    spawn_slot_22          0, L640C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L5E18, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L5DF0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5DF0:
    if_flag_47             L5E18, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5E18:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L5E54
L5E48:
    set_handler_55         0
    ret_7
L5E54:
    var_set_19             1, 0
    music_save_97
    if_var_21              L5E8C, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L5E8C:
    if_var_21              L5EB4, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L5EB4:
    field_screen_153       0, 0
    if_var_21              L5F00, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L5F00:
    if_var_21              L5F60, 1, 0
    if_flag_47             L5F38, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L5F38:
    if_flag_47             L5F60, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L5F60:
    if_var_21              L5F88, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L5F88:
    if_var_21              L5FB0, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L5FB0:
    if_var_21              L5FD8, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L5FD8:
    if_var_21              L6000, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L6000:
    if_var_21              L6028, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L6028:
    if_var_21              L6050, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L6050:
    if_var_21              L6078, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L6078:
    if_var_21              L60A0, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L60A0:
    if_var_21              L60C8, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L60C8:
    if_var_21              L60F0, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L60F0:
    if_var_21              L6118, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L6118:
    if_var_21              L6140, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L6140:
    if_var_21              L6168, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L6168:
    if_var_21              L6190, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L6190:
    if_var_21              L61B8, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L61B8:
    if_var_21              L61E0, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L61E0:
    if_var_21              L6208, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L6208:
    if_var_21              L6230, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L6230:
    if_var_21              L6258, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L6258:
    if_var_21              L6280, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L6280:
    if_var_21              L62A8, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L62A8:
    if_var_21              L62D0, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L62D0:
    if_var_21              L62F8, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L62F8:
    if_var_21              L6320, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L6320:
    if_var_21              L6348, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L6348:
    ret_7
L634C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L638C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L63CC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L640C:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L644C:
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
L6524:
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
L65FC:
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
L66D4:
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
L67AC:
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
L6884:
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
L695C:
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
L6A34:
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
L6B0C:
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
L6BE4:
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
L6CBC:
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
L6D94:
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
L6E6C:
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
L7000:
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
L7194:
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
    spawn_slot_22          0, L7290
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L7290:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L72CC:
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
    spawn_slot_22          0, L73C8
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L73C8:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L7404:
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
    spawn_slot_22          0, L766C
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L766C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L76A8:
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
    spawn_slot_22          0, L7910
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L7910:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L794C:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L7988:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L79C4:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L7A14:
    exit_0
.data
.points  ; id, x, y
    .point 400, 256, 112
    .point 108, 320, 160
    .point 107, 312, 132
    .point 106, 160, 111
    .point 105, 256, 160
    .point 104, 176, 103
    .point 103, 272, 152
    .point 102, 336, 128
    .point 100, 320, 120
    .point 101, 328, 124
    .point 0, 336, 200
    .point 1, 192, 128
    .point 3, 312, 132
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 2,  352, 128,  336, 136,  304, 120,  320, 112
    .area 0,  383, 192,  416, 208,  352, 240,  320, 224
    .area 1,  175, 88,  208, 104,  144, 136,  112, 120
