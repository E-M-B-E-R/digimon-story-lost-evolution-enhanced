; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6534, 0x6584, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xC, 0, 0
    music_play_41          8    ;= "bm100: DigiBase rooms"
    menu_script_69         L348C
    call_6                 L05D4
    call_6                 L0080
    player_place_54        4, 0, 0
    call_6                 L3630
    goto_10                L33C4
L0080:
    if_flag_47             L00D0, 0x5FC, 1    ;= "quest 3 accepted: A mysterious shadow in Loop Swamp?!"
    if_flag_47             L00D0, 0x600, 0    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    actor_spawn_53         0x190, L0600, 0x18, 0x1D6, 5, 1, 7, 2, 0, 0, 0
L00D0:
    if_flag_47             L0120, 0x660, 1    ;= "quest 13 accepted: Defeat the one blocking Login Mountain!"
    if_flag_47             L0120, 0x663, 0    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    actor_spawn_53         0x190, L089C, 0x18, 0x1C7, 5, 1, 7, 2, 0, 0, 0
L0120:
    if_flag_47             L0170, 0x66A, 1    ;= "quest 14 accepted: Rival or friend?"
    if_flag_47             L0170, 0x66D, 0    ;= "quest 14 finished: Rival or friend?"
    actor_spawn_53         0x190, L0B38, 0x18, 0x1C9, 5, 1, 7, 2, 0, 0, 0
L0170:
    if_flag_47             L01C0, 0x674, 1    ;= "quest 15 accepted: Desert Apple Discovery Operation?"
    if_flag_47             L01C0, 0x679, 0    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    actor_spawn_53         0x190, L0DE0, 0x18, 0x1CB, 5, 1, 7, 2, 0, 0, 0
L01C0:
    if_flag_47             L0210, 0x67E, 1    ;= "quest 16 accepted: Set your sights at the Certificate of Courage!"
    if_flag_47             L0210, 0x680, 0    ;= "quest 16 step 2 done: Set your sights at the Certificate of Courage!"
    actor_spawn_53         0x190, L1088, 0x18, 0x1D7, 5, 1, 7, 2, 0, 0, 0
L0210:
    if_flag_47             L0280, 0x681, 1    ;= "quest 16 step 3 done: Set your sights at the Certificate of Courage!"
    if_flag_47             L0280, 0x682, 1    ;= "quest 16 step 4 done: Set your sights at the Certificate of Courage!"
    if_flag_47             L0280, 0x683, 1    ;= "quest 16 step 5 done: Set your sights at the Certificate of Courage!"
    if_flag_47             L0280, 0x684, 0    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    actor_spawn_53         0x190, L1088, 0x18, 0x1D7, 5, 1, 7, 2, 0, 0, 0
L0280:
    if_flag_47             L02D0, 0x6E2, 1    ;= "quest 26 accepted: LadyDevimon's Maiden Heart?!"
    if_flag_47             L02D0, 0x6E4, 0    ;= "quest 26 step 2 done: LadyDevimon's Maiden Heart?!"
    actor_spawn_53         0x190, L1378, 0x18, 0x1E6, 5, 1, 7, 2, 0, 0, 0
L02D0:
    if_flag_47             L0320, 0x6E6, 1    ;= "quest 26 step 4 done: LadyDevimon's Maiden Heart?!"
    if_flag_47             L0320, 0x6E7, 0    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    actor_spawn_53         0x190, L1378, 0x18, 0x1E6, 5, 1, 7, 2, 0, 0, 0
L0320:
    if_flag_47             L0370, 0x6EC, 1    ;= "quest 27 accepted: Secret Training! Take back the scroll!"
    if_flag_47             L0370, 0x6F1, 0    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    actor_spawn_53         0x190, L1614, 0x18, 0x1E8, 5, 1, 7, 2, 0, 0, 0
L0370:
    if_flag_47             L03C0, 0x6F6, 1    ;= "quest 28 accepted: The adorable pairs big fight?!"
    if_flag_47             L03C0, 0x6FB, 0    ;= "quest 28 finished: The adorable pairs big fight?!"
    actor_spawn_53         0x190, L18B0, 0x18, 0x1AB, 5, 1, 7, 2, 0, 0, 0
L03C0:
    if_flag_47             L0410, 0x700, 1    ;= "quest 29 accepted: What's the important matter? The three's letter."
    if_flag_47             L0410, 0x707, 0    ;= "quest 29 finished: What's the important matter? The three's letter."
    actor_spawn_53         0x190, L1B4C, 0x18, 0x1ED, 5, 1, 7, 2, 0, 0, 0
L0410:
    if_flag_47             L0460, 0xB9B, 1    ;= "quest 48 accepted: Password Quest: UlforceVeedramon!"
    if_flag_47             L0460, 0xB9F, 0    ;= "quest 48 finished: Password Quest: UlforceVeedramon!"
    actor_spawn_53         0x190, L1E5C, 0x18, 0x24B, 5, 1, 7, 2, 0, 0, 0
L0460:
    if_flag_47             L04B0, 0xBA2, 1    ;= "quest 49 accepted: Password Quest: Craniamon!"
    if_flag_47             L04B0, 0xBA6, 0    ;= "quest 49 finished: Password Quest: Craniamon!"
    actor_spawn_53         0x190, L2190, 0x18, 0x24C, 5, 1, 7, 2, 0, 0, 0
L04B0:
    if_flag_47             L0500, 0xBA9, 1    ;= "quest 50 accepted: Password Quest: Examon!"
    if_flag_47             L0500, 0xBAD, 0    ;= "quest 50 finished: Password Quest: Examon!"
    actor_spawn_53         0x190, L24C4, 0x18, 0x24D, 5, 1, 7, 2, 0, 0, 0
L0500:
    if_flag_47             L0550, 0xBB0, 1    ;= "quest 51 accepted: Password Quest: Aegisdramon!"
    if_flag_47             L0550, 0xBB4, 0    ;= "quest 51 finished: Password Quest: Aegisdramon!"
    actor_spawn_53         0x190, L27F8, 0x18, 0x24E, 5, 1, 7, 2, 0, 0, 0
L0550:
    if_flag_47             L0590, 0x4B9, 1    ;= "opens an entry of the tamer menu"
    actor_spawn_53         0x6C, L2B2C, 0x13, 0x197, 5, 1, 7, 2, 0, 0, 0
L0590:
    if_flag_47             L05D0, 0x44E, 0    ;= "story part 1"
    actor_spawn_53         0x6B, L2C48, 0x12, 0x1A6, 1, 1, 7, 2, 0, 0, 0
L05D0:
    ret_7
L05D4:
    area_trigger_52        0, L336C, 1, 0
    area_trigger_52        1, L3398, 1, 0
    ret_7
L0600:
    if_flag_47             L062C, 0x5FC, 1    ;= "quest 3 accepted: A mysterious shadow in Loop Swamp?!"
    if_flag_47             L062C, 0x5FD, 0    ;= "quest 3 started: A mysterious shadow in Loop Swamp?!"
    set_handler_55         L06A4
    run_handler_56
L062C:
    if_flag_47             L0658, 0x5FD, 1    ;= "quest 3 started: A mysterious shadow in Loop Swamp?!"
    if_flag_47             L0658, 0x5FF, 0    ;= "quest 3 step 3 done: A mysterious shadow in Loop Swamp?!"
    set_handler_55         L070C
    run_handler_56
L0658:
    if_flag_47             L0684, 0x5FF, 1    ;= "quest 3 step 3 done: A mysterious shadow in Loop Swamp?!"
    if_flag_47             L0684, 0x600, 0    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    set_handler_55         L076C
    run_handler_56
L0684:
    if_flag_47             L06A0, 0x600, 1    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    set_handler_55         L083C
    run_handler_56
L06A0:
    exit_0
L06A4:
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
L070C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D6, 0x927    ;= "Please go to Loop Swamp using the 'Dive' skill. You should go see Kamemon at Packet Coast first, And hear about using the 'Dive' skill."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L076C:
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
L083C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D6, 0x929    ;= "I hope you can help us out next time we need it, too."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L089C:
    if_flag_47             L08C8, 0x660, 1    ;= "quest 13 accepted: Defeat the one blocking Login Mountain!"
    if_flag_47             L08C8, 0x661, 0    ;= "quest 13 started: Defeat the one blocking Login Mountain!"
    set_handler_55         L0940
    run_handler_56
L08C8:
    if_flag_47             L08F4, 0x661, 1    ;= "quest 13 started: Defeat the one blocking Login Mountain!"
    if_flag_47             L08F4, 0x662, 0    ;= "quest 13 step 2 done: Defeat the one blocking Login Mountain!"
    set_handler_55         L09A8
    run_handler_56
L08F4:
    if_flag_47             L0920, 0x662, 1    ;= "quest 13 step 2 done: Defeat the one blocking Login Mountain!"
    if_flag_47             L0920, 0x663, 0    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    set_handler_55         L0A08
    run_handler_56
L0920:
    if_flag_47             L093C, 0x663, 1    ;= "quest 13 finished: Defeat the one blocking Login Mountain!"
    set_handler_55         L0AD8
    run_handler_56
L093C:
    exit_0
L0940:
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
L09A8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C7, 0x981    ;= "There's an Ookuwamon rampaging about in Login Mountain. If this keeps going... Our home will be destroyed! We only just built it, too..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0A08:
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
L0AD8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C7, 0x983    ;= "Why don't you come visit our new home someday?"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0B38:
    if_flag_47             L0B64, 0x66A, 1    ;= "quest 14 accepted: Rival or friend?"
    if_flag_47             L0B64, 0x66B, 0    ;= "quest 14 started: Rival or friend?"
    set_handler_55         L0BDC
    run_handler_56
L0B64:
    if_flag_47             L0B90, 0x66B, 1    ;= "quest 14 started: Rival or friend?"
    if_flag_47             L0B90, 0x66C, 0    ;= "quest 14 step 2 done: Rival or friend?"
    set_handler_55         L0C44
    run_handler_56
L0B90:
    if_flag_47             L0BBC, 0x66C, 1    ;= "quest 14 step 2 done: Rival or friend?"
    if_flag_47             L0BBC, 0x66D, 0    ;= "quest 14 finished: Rival or friend?"
    set_handler_55         L0CA4
    run_handler_56
L0BBC:
    if_flag_47             L0BD8, 0x66D, 1    ;= "quest 14 finished: Rival or friend?"
    set_handler_55         L0D80
    run_handler_56
L0BD8:
    exit_0
L0BDC:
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
L0C44:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C9, 0x988    ;= "Login Mountain is a great place to train. I bet Aquilamon's gotten pretty strong by now... In other words, I'd like you to challenge them to a fight for me."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0CA4:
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
L0D80:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1C9, 0x98B    ;= "I suggest you train yourself up, too. Until we meet again."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0DE0:
    if_flag_47             L0E0C, 0x674, 1    ;= "quest 15 accepted: Desert Apple Discovery Operation?"
    if_flag_47             L0E0C, 0x675, 0    ;= "quest 15 started: Desert Apple Discovery Operation?"
    set_handler_55         L0E84
    run_handler_56
L0E0C:
    if_flag_47             L0E38, 0x675, 1    ;= "quest 15 started: Desert Apple Discovery Operation?"
    if_flag_47             L0E38, 0x678, 0    ;= "quest 15 step 4 done: Desert Apple Discovery Operation?"
    set_handler_55         L0EEC
    run_handler_56
L0E38:
    if_flag_47             L0E64, 0x678, 1    ;= "quest 15 step 4 done: Desert Apple Discovery Operation?"
    if_flag_47             L0E64, 0x679, 0    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    set_handler_55         L0F4C
    run_handler_56
L0E64:
    if_flag_47             L0E80, 0x679, 1    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    set_handler_55         L1028
    run_handler_56
L0E80:
    exit_0
L0E84:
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
L0EEC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1CB, 0x992    ;= "I'm absolutely famished! Hurry and get that Golden Apple! Tentomon's in Pixel Desert! Go find and ask them about it!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L0F4C:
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
L1028:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1CB, 0x995    ;= "Hmm?! What the-?! This thing's too hard! I can't eat it?! No, I can do it! I just need more willpower!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1088:
    if_flag_47             L10B4, 0x67E, 1    ;= "quest 16 accepted: Set your sights at the Certificate of Courage!"
    if_flag_47             L10B4, 0x67F, 0    ;= "quest 16 started: Set your sights at the Certificate of Courage!"
    set_handler_55         L114C
    run_handler_56
L10B4:
    if_flag_47             L10E0, 0x67F, 1    ;= "quest 16 started: Set your sights at the Certificate of Courage!"
    if_flag_47             L10E0, 0x680, 0    ;= "quest 16 step 2 done: Set your sights at the Certificate of Courage!"
    set_handler_55         L11B4
    run_handler_56
L10E0:
    if_flag_47             L112C, 0x681, 1    ;= "quest 16 step 3 done: Set your sights at the Certificate of Courage!"
    if_flag_47             L112C, 0x682, 1    ;= "quest 16 step 4 done: Set your sights at the Certificate of Courage!"
    if_flag_47             L112C, 0x683, 1    ;= "quest 16 step 5 done: Set your sights at the Certificate of Courage!"
    if_flag_47             L112C, 0x684, 0    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    set_handler_55         L1214
    run_handler_56
L112C:
    if_flag_47             L1148, 0x684, 1    ;= "quest 16 finished: Set your sights at the Certificate of Courage!"
    set_handler_55         L1318
    run_handler_56
L1148:
    exit_0
L114C:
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
L11B4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D7, 0x99C    ;= "Please head to Shadow Hell. We'll meet up over there."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1214:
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
L1318:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1D7, 0x9A2    ;= "You're really strong, ^P! It'd be good if you could take part in another tournament someday."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1378:
    if_flag_47             L13A4, 0x6E2, 1    ;= "quest 26 accepted: LadyDevimon's Maiden Heart?!"
    if_flag_47             L13A4, 0x6E3, 0    ;= "quest 26 started: LadyDevimon's Maiden Heart?!"
    set_handler_55         L141C
    run_handler_56
L13A4:
    if_flag_47             L13D0, 0x6E3, 1    ;= "quest 26 started: LadyDevimon's Maiden Heart?!"
    if_flag_47             L13D0, 0x6E4, 0    ;= "quest 26 step 2 done: LadyDevimon's Maiden Heart?!"
    set_handler_55         L1484
    run_handler_56
L13D0:
    if_flag_47             L13FC, 0x6E6, 1    ;= "quest 26 step 4 done: LadyDevimon's Maiden Heart?!"
    if_flag_47             L13FC, 0x6E7, 0    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    set_handler_55         L14E4
    run_handler_56
L13FC:
    if_flag_47             L1418, 0x6E7, 1    ;= "quest 26 finished: LadyDevimon's Maiden Heart?!"
    set_handler_55         L15B4
    run_handler_56
L1418:
    exit_0
L141C:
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
L1484:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E6, 0xA14    ;= "Go and meet him at Wizard Temple! Please! For the sake of my happiness!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L14E4:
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
L15B4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E6, 0xA16    ;= "Maybe now I... ^P... I... No, nevermind, it's nothing. I'll come visit you again someday!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1614:
    if_flag_47             L1640, 0x6EC, 1    ;= "quest 27 accepted: Secret Training! Take back the scroll!"
    if_flag_47             L1640, 0x6ED, 0    ;= "quest 27 started: Secret Training! Take back the scroll!"
    set_handler_55         L16B8
    run_handler_56
L1640:
    if_flag_47             L166C, 0x6ED, 1    ;= "quest 27 started: Secret Training! Take back the scroll!"
    if_flag_47             L166C, 0x6F0, 0    ;= "quest 27 step 4 done: Secret Training! Take back the scroll!"
    set_handler_55         L1720
    run_handler_56
L166C:
    if_flag_47             L1698, 0x6F0, 1    ;= "quest 27 step 4 done: Secret Training! Take back the scroll!"
    if_flag_47             L1698, 0x6F1, 0    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    set_handler_55         L1780
    run_handler_56
L1698:
    if_flag_47             L16B4, 0x6F1, 1    ;= "quest 27 finished: Secret Training! Take back the scroll!"
    set_handler_55         L1850
    run_handler_56
L16B4:
    exit_0
L16B8:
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
L1720:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E8, 0xA1B    ;= "Listen to what Shurimon has to say about Piedmon at Angler Tunnel. I'm counting on you, zansu!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1780:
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
L1850:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1E8, 0xA1D    ;= "Come try our food when we're cooking next time, zansu. Together with Shurimon, we'll keep getting better, zansu!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L18B0:
    if_flag_47             L18DC, 0x6F6, 1    ;= "quest 28 accepted: The adorable pairs big fight?!"
    if_flag_47             L18DC, 0x6F7, 0    ;= "quest 28 started: The adorable pairs big fight?!"
    set_handler_55         L1954
    run_handler_56
L18DC:
    if_flag_47             L1908, 0x6F7, 1    ;= "quest 28 started: The adorable pairs big fight?!"
    if_flag_47             L1908, 0x6FA, 0    ;= "quest 28 step 4 done: The adorable pairs big fight?!"
    set_handler_55         L19BC
    run_handler_56
L1908:
    if_flag_47             L1934, 0x6FA, 1    ;= "quest 28 step 4 done: The adorable pairs big fight?!"
    if_flag_47             L1934, 0x6FB, 0    ;= "quest 28 finished: The adorable pairs big fight?!"
    set_handler_55         L1A1C
    run_handler_56
L1934:
    if_flag_47             L1950, 0x6FB, 1    ;= "quest 28 finished: The adorable pairs big fight?!"
    set_handler_55         L1AEC
    run_handler_56
L1950:
    exit_0
L1954:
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
L19BC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1AB, 0xA28    ;= "There are some nasty Digimon at Angler Tunnel... Please hurry and bring them back... I'm counting on you."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A1C:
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
L1AEC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1AB, 0xA2A    ;= "Still... To grow that strong simply through rivalry... Rivals truly are very important, aren't they?"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B4C:
    if_flag_47             L1B78, 0x700, 1    ;= "quest 29 accepted: What's the important matter? The three's letter."
    if_flag_47             L1B78, 0x701, 0    ;= "quest 29 started: What's the important matter? The three's letter."
    set_handler_55         L1BF0
    run_handler_56
L1B78:
    if_flag_47             L1BA4, 0x701, 1    ;= "quest 29 started: What's the important matter? The three's letter."
    if_flag_47             L1BA4, 0x706, 0    ;= "quest 29 step 6 done: What's the important matter? The three's letter."
    set_handler_55         L1CB0
    run_handler_56
L1BA4:
    if_flag_47             L1BD0, 0x706, 1    ;= "quest 29 step 6 done: What's the important matter? The three's letter."
    if_flag_47             L1BD0, 0x707, 0    ;= "quest 29 finished: What's the important matter? The three's letter."
    set_handler_55         L1D10
    run_handler_56
L1BD0:
    if_flag_47             L1BEC, 0x707, 1    ;= "quest 29 finished: What's the important matter? The three's letter."
    set_handler_55         L1DFC
    run_handler_56
L1BEC:
    exit_0
L1BF0:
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
L1CB0:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1ED, 0xA31    ;= "Monzaemon is pretty careless, too. If only I could remember the contents of the letter... Please pass this letter onto Monzaemon at Task Canyon."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D10:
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
L1DFC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x1ED, 0xA35    ;= "It'd be more reliable if we talked directly rather than using letters..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1E5C:
    if_flag_47             L1E88, 0xB9B, 1    ;= "quest 48 accepted: Password Quest: UlforceVeedramon!"
    if_flag_47             L1E88, 0xB9C, 0    ;= "quest 48 started: Password Quest: UlforceVeedramon!"
    set_handler_55         L1F2C
    run_handler_56
L1E88:
    if_flag_47             L1EB4, 0xB9C, 1    ;= "quest 48 started: Password Quest: UlforceVeedramon!"
    if_flag_47             L1EB4, 0xB9D, 0    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    set_handler_55         L1F94
    run_handler_56
L1EB4:
    if_flag_47             L1EE0, 0xB9D, 1    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    if_flag_47             L1EE0, 0xB9E, 0    ;= "quest 48 step 3 done: Password Quest: UlforceVeedramon!"
    set_handler_55         L1FF4
    run_handler_56
L1EE0:
    if_flag_47             L1F0C, 0xB9E, 1    ;= "quest 48 step 3 done: Password Quest: UlforceVeedramon!"
    if_flag_47             L1F0C, 0xB9F, 0    ;= "quest 48 finished: Password Quest: UlforceVeedramon!"
    set_handler_55         L2054
    run_handler_56
L1F0C:
    if_flag_47             L1F28, 0xB9F, 1    ;= "quest 48 finished: Password Quest: UlforceVeedramon!"
    set_handler_55         L2130
    run_handler_56
L1F28:
    exit_0
L1F2C:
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
L1F94:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB19    ;= "Go outside the DigiBase and accept training from the Tamers!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1FF4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB1A    ;= "In order to be fully restored, I need a Blue Patch! I'm counting on you, ^P!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2054:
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
L2130:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24B, 0xB1C    ;= "The Blue Patch was found at Patch Prairie. Go and repair the Bug Plate that you received, Gather up some scan data in battle, and then convert it! See you later!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2190:
    if_flag_47             L21BC, 0xBA2, 1    ;= "quest 49 accepted: Password Quest: Craniamon!"
    if_flag_47             L21BC, 0xBA3, 0    ;= "quest 49 started: Password Quest: Craniamon!"
    set_handler_55         L2260
    run_handler_56
L21BC:
    if_flag_47             L21E8, 0xBA3, 1    ;= "quest 49 started: Password Quest: Craniamon!"
    if_flag_47             L21E8, 0xBA4, 0    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    set_handler_55         L22C8
    run_handler_56
L21E8:
    if_flag_47             L2214, 0xBA4, 1    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    if_flag_47             L2214, 0xBA5, 0    ;= "quest 49 step 3 done: Password Quest: Craniamon!"
    set_handler_55         L2328
    run_handler_56
L2214:
    if_flag_47             L2240, 0xBA5, 1    ;= "quest 49 step 3 done: Password Quest: Craniamon!"
    if_flag_47             L2240, 0xBA6, 0    ;= "quest 49 finished: Password Quest: Craniamon!"
    set_handler_55         L2388
    run_handler_56
L2240:
    if_flag_47             L225C, 0xBA6, 1    ;= "quest 49 finished: Password Quest: Craniamon!"
    set_handler_55         L2464
    run_handler_56
L225C:
    exit_0
L2260:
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
L22C8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB25    ;= "Please go outside the DigiBase and battle the Tamer waiting!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2328:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB26    ;= "In order to be fully restored, I need a Black Patch! Please go find one for me!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2388:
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
L2464:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24C, 0xB28    ;= "From where you found the Patch at Login Mountain, there's a tunnel! Just go through that tunnel and you'll be able to gather scan data! Once you have enough, and you tidy up my Bug Plate, You can then convert it and we'll become partners! See you again, friend!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L24C4:
    if_flag_47             L24F0, 0xBA9, 1    ;= "quest 50 accepted: Password Quest: Examon!"
    if_flag_47             L24F0, 0xBAA, 0    ;= "quest 50 started: Password Quest: Examon!"
    set_handler_55         L2594
    run_handler_56
L24F0:
    if_flag_47             L251C, 0xBAA, 1    ;= "quest 50 started: Password Quest: Examon!"
    if_flag_47             L251C, 0xBAB, 0    ;= "quest 50 step 2 done: Password Quest: Examon!"
    set_handler_55         L25FC
    run_handler_56
L251C:
    if_flag_47             L2548, 0xBAB, 1    ;= "quest 50 step 2 done: Password Quest: Examon!"
    if_flag_47             L2548, 0xBAC, 0    ;= "quest 50 step 3 done: Password Quest: Examon!"
    set_handler_55         L265C
    run_handler_56
L2548:
    if_flag_47             L2574, 0xBAC, 1    ;= "quest 50 step 3 done: Password Quest: Examon!"
    if_flag_47             L2574, 0xBAD, 0    ;= "quest 50 finished: Password Quest: Examon!"
    set_handler_55         L26BC
    run_handler_56
L2574:
    if_flag_47             L2590, 0xBAD, 1    ;= "quest 50 finished: Password Quest: Examon!"
    set_handler_55         L2798
    run_handler_56
L2590:
    exit_0
L2594:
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
L25FC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB31    ;= "Go outside the DigiBase and you'll find the one you must challenge."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L265C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB32    ;= "I need the Red Patch in order to finally be fully restored. Please hurry and get one!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L26BC:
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
L2798:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24D, 0xB34    ;= "You need to go to where you found the Red Patch at Login Mountain. Gather scan data, repair my Bug Plate and then convert... Got that? Don't go forgetting."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L27F8:
    if_flag_47             L2824, 0xBB0, 1    ;= "quest 51 accepted: Password Quest: Aegisdramon!"
    if_flag_47             L2824, 0xBB1, 0    ;= "quest 51 started: Password Quest: Aegisdramon!"
    set_handler_55         L28C8
    run_handler_56
L2824:
    if_flag_47             L2850, 0xBB1, 1    ;= "quest 51 started: Password Quest: Aegisdramon!"
    if_flag_47             L2850, 0xBB2, 0    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    set_handler_55         L2930
    run_handler_56
L2850:
    if_flag_47             L287C, 0xBB2, 1    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    if_flag_47             L287C, 0xBB3, 0    ;= "quest 51 step 3 done: Password Quest: Aegisdramon!"
    set_handler_55         L2990
    run_handler_56
L287C:
    if_flag_47             L28A8, 0xBB3, 1    ;= "quest 51 step 3 done: Password Quest: Aegisdramon!"
    if_flag_47             L28A8, 0xBB4, 0    ;= "quest 51 finished: Password Quest: Aegisdramon!"
    set_handler_55         L29F0
    run_handler_56
L28A8:
    if_flag_47             L28C4, 0xBB4, 1    ;= "quest 51 finished: Password Quest: Aegisdramon!"
    set_handler_55         L2ACC
    run_handler_56
L28C4:
    exit_0
L28C8:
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
L2930:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB3D    ;= "Go challenge the Tamer waiting outside the DigiBase!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2990:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB3E    ;= "I require the Yellow Patch! So hurry and bring it back!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L29F0:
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
L2ACC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x24E, 0xB40    ;= "Did you forget, already? The place where you found the Patch was underwater. You just dive into the fountain over at Packet Coast! Then repair our Bug Plate, gather scan data, and convert! Don't forget this time, okay!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2B2C:
    if_flag_47             L2B74, 0x453, 1    ;= "story finished"
    if_flag_47             L2B58, 0xB67, 0
    set_handler_55         L2B78
    run_handler_56
L2B58:
    if_flag_47             L2B74, 0xB67, 1
    set_handler_55         L2BE0
    run_handler_56
L2B74:
    exit_0
L2B78:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xEE1    ;= "Have you already visited Archive Island? Did you find the large hole over at Risk Factory? You can get to an underground cavern called Risk Cave that way♪"
    textbox_close_92
    flag_set_45            0xB67
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2BE0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x197, 0xEE2    ;= "If you go left in Risk Cave, you'll reach Class Desert, And if you go right, you'll run into Chrome Mine♪"
    textbox_close_92
    flag_clear_46          0xB67
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2C48:
    set_handler_55         L2C58
    run_handler_56
    exit_0
L2C58:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x82C    ;= "In order to Digivolve Digimon, first you must know the Digimon, Calu! I'll teach you all about Digimon's parameters, Calu!"
    textbox_close_92
    var_set_19             0, 3
    var_set_19             1, 2
    var_set_19             2, 3
    var_set_19             3, 2
L2CC4:
    choice_110             v0, 0, 8, 0x82D, 0x82E, 0x852, 0x82F    ;= "Tell me about basic parameters" | "Tell me about special parameters" | "Tell me about Status Conditions" | "I have no questions"
    if_var_21              L2F0C, 0, 0
L2CF4:
    choice_110             v1, 1, 4, 0x830, 0x831, 0x832, 0x830    ;= "Tell me about HP, MP, Level, Attack & Defense" | "Tell me about Speed, Generaton, Species & Family" | "Back" | "Tell me about HP, MP, Level, Attack & Defense"
    if_var_21              L2E00, 1, 0
L2D24:
    choice_110             v2, 2, 8, 0x836, 0x837, 0x838, 0x839    ;= "Tell me about HP & MP" | "Tell me about Level & Max Level" | "Tell me about Attack & Defence" | "Back"
    if_var_21              L2D78, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x846    ;= "HP refers to a Digimon's stamina in battle, While MP is the energy required to use attacks during battle, Calu. Without MP, your Digimon won't be able to use techniques. Once your Digimon's HP reaches zero, it'll faint, And consequently be taken out of battle. To prevent that, always keep an eye on your Digimon's HP & MP. Monitoring your Digimon is a major responsibility, Calu! You can raise your Digimon's HP & MP through battle training, As well as by using the farm, so work hard, Calu!"
    textbox_close_92
L2D78:
    if_var_21              L2DAC, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x847    ;= "A Digimon's level can increase from level 1 until Max Level, Calu! Their Max Level can be increased through Digivolution & Degeneration. To raise a Digimon's level, you need to work hard, Gathering EXP from battle, and through Farm Island expeditions! Once the EXP exceeds a fixed number, The Digimon will level up, Calu!♪ When a Digimon's level increases... It's HP, MP, Strength and Speed will also increase, Calu♪"
    textbox_close_92
L2DAC:
    if_var_21              L2DE0, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x848    ;= "A Digimon's Strength comes into play when it uses an attack, As it will determine the amount of damage the opponent will take, Calu. Therefore, the higher a Digimon's Strength... The more damage the opponent will take, Calu! As for a Digimon's Defence... It will determine the amount of damage your Digimon will take. So the higher your Digimon's Defence is, The less damage it will receive from an opponent, Calu! On top of training to increase these parameters, You can also equip Weapons and Armor, Calu!♪"
    textbox_close_92
L2DE0:
    if_var_21              L2DF8, 2, 3
    jump_2                 L2E00
L2DF8:
    jump_1                 L2D24
L2E00:
    if_var_21              L2EEC, 1, 1
L2E10:
    choice_110             v2, 2, 8, 0x83A, 0x83B, 0x83C, 0x83D    ;= "Tell me about Speed" | "Tell me about Generation" | "Tell me about Species & Family" | "Back"
    if_var_21              L2E64, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x849    ;= "Your Digimon's Speed determines the order of attack during battle! This particular parameter is actually very important, Calu! If you can get in some major damage first during battle, Then you can finish the battle off without any damage taken, Calu! It may seem simple, but be sure to value that parameter, Calu."
    textbox_close_92
L2E64:
    if_var_21              L2E98, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84A    ;= "When a Tamer is skilled at raising Digimon... They can become stronger by going through stages, From Fresh, In-Training, Rookie, to Champion, Ultimate and Mega!♪ For In-Training and Rookie, up to three techniques can be learned... While Champion, Ultimate and Mega can learn up to four, Calu!♪ There's no one way for a Digimon to reach Mega stage, So there are infinite possibilities, Calu!"
    textbox_close_92
L2E98:
    if_var_21              L2ECC, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84B    ;= "Digimon branch out to 9 Species and 33 Families, And each Digimon belongs to one of these categories. Each Species and Family have strengths and weaknesses That exist according to their attributes, Calu! That's why, if you know your opponent's Species and Family, You can finish them off much easier in battle, Calu! However... You won't be told the opponents' Species and Family... That is, until you attack, Calu♪"
    textbox_close_92
L2ECC:
    if_var_21              L2EE4, 2, 3
    jump_2                 L2EEC
L2EE4:
    jump_1                 L2E10
L2EEC:
    if_var_21              L2F04, 1, 2
    jump_2                 L2F0C
L2F04:
    jump_1                 L2CF4
L2F0C:
    if_var_21              L3134, 0, 1
L2F1C:
    choice_110             v1, 1, 4, 0x833, 0x834, 0x835, 0x833    ;= "Tell me about Ability, Friendship & Traits" | "Tell me about Elemental types & Skills" | "Back" | "Tell me about Ability, Friendship & Traits"
    if_var_21              L3028, 1, 0
L2F4C:
    choice_110             v2, 2, 8, 0x83E, 0x83F, 0x840, 0x841    ;= "Tell me about Ability" | "Tell me about Friendship" | "Tell me about Traits" | "Back"
    if_var_21              L2FA0, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84C    ;= "When it comes to a Digimon's Ability... It's a parameter that increases by repeated Digivolution, Calu. The more Ability a Digimon has, the more damage can be delivered. And the less damage your Digimon will take from the opponent, Calu."
    textbox_close_92
L2FA0:
    if_var_21              L2FD4, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84D    ;= "As for your Digimon's Friendship... It represents the bond between the Digimon and Tamer, Calu♪ The closer to 100%, the more attached a Digimon is. However, when a Digimon's Friendship is low... It won't listen to you during battle, so be careful, Calu. If you want to increase a Digimon's Friendship, You can do things like keep it in your party, Let it take part in battle, and let it socialize in the DigiFarm♪"
    textbox_close_92
L2FD4:
    if_var_21              L3008, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84E    ;= "Traits are specific abilities possessed by Digimon, Calu. Every Digimon has between one and four Traits, Calu. Each Trait has a particular effect on a Digimon, From increasing their Strength or Defence, To raising Critical or Evasion rates, there's a variety!♪"
    textbox_close_92
L3008:
    if_var_21              L3020, 2, 3
    jump_2                 L3028
L3020:
    jump_1                 L2F4C
L3028:
    if_var_21              L3114, 1, 1
L3038:
    choice_110             v2, 2, 8, 0x842, 0x843, 0x844, 0x845    ;= "Tell me about Elemental Types" | "Tell me about Types" | "Tell me about Skills" | "Back"
    if_var_21              L308C, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x84F    ;= "Each attack has an Element, and there are 6 possible Elements, Fire, Water, Electric, Light, Dark and Fighting, Calu. When it comes to Elements, if a Digimon is attacked by a technique with an Element it has a weakness to, It will end up taking a lot of damage, Calu. On the other hand, if a Digimon is attacked by a technique it has a resistance to, it won't take much damage."
    textbox_close_92
L308C:
    if_var_21              L30C0, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x850    ;= "A Digimon's Type is able to help you understand Which parameters are increased easiest when it levels up. Balance Type causes an average increase in stats, Calu. Attack Type causes a Digimon's Attack to increase easier. Defence Type causes a Digimon's Defence to increase easier. Speed Type causes a Digimon's Speed to increase easier. HP Type causes a Digimon's HP to increase easier. And MP Type causes a Digimon's MP to increase easier, Calu."
    textbox_close_92
L30C0:
    if_var_21              L30F4, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x851    ;= "A Digimon's Skill refers to the unique ability a Digimon possesses. There are Skills such as destroying huge rocks in the field, Being able to dig holes, or being able to dive into springs, Calu. Bulldoze destroys large rocks, Tree Cut cuts down large trees, While Melt can help to melt large blocks of ice, Calu! Dig means your Digimon can dig a hole into the earth, And Dive allows you and your Digmon to dive into springs, Calu!"
    textbox_close_92
L30F4:
    if_var_21              L310C, 2, 3
    jump_2                 L3114
L310C:
    jump_1                 L3038
L3114:
    if_var_21              L312C, 1, 2
    jump_2                 L3134
L312C:
    jump_1                 L2F1C
L3134:
    if_var_21              L3328, 0, 2
L3144:
    choice_110             v1, 1, 4, 0x853, 0x854, 0x855, 0x853    ;= "Tell me about Status Changes" | "Tell me about Stat Changes" | "Back" | "Tell me about Status Changes"
    if_var_21              L3250, 1, 0
L3174:
    choice_110             v2, 2, 8, 0x856, 0x857, 0x858, 0x859    ;= "Tell me about Poison & Death" | "Tell me about Paralysis, Confusion & Sleep" | "Tell me about how to cure Statuses" | "Back"
    if_var_21              L31C8, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x85D    ;= "When a Digimon is Poisoned, with each turn that passes, 10% of its Max HP will be drained, Calu! Plus, due to the side effects of the terrible Virus, The Digimon can't move either. It's terrible, Calu! As for Death, once a Digimon is affected, it'll be knocked out! No matter how much HP it has left, it'll be taken down in a single hit! That's why you've gotta be careful... When battling a Digimon with a Death effect technique, Calu!"
    textbox_close_92
L31C8:
    if_var_21              L31FC, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x85E    ;= "When a Digimon gets Paralyzed, they won't be able to move, Calu! This results in a Digimon taking one turn to rest, Calu! As for when a Digimon is afflicted with Confusion... When its their turn, they'll randomly attack on their own, Calu! Moreover, they'll use their weakest techniques, Calu. It's such a waste of effort, Calu. If a Digimon is afflicted with Sleep, they'll fall into a slumber! They won't be able to do anything at all, Calu. But as expected, when they're attacked, they'll wake up."
    textbox_close_92
L31FC:
    if_var_21              L3230, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x85F    ;= "When it comes to Status Effects, you can prevent those... By equipping a Digimon with items that resist that effect, Or bring a Digimon with Traits that prevent those effects, Calu! And that's why what makes a skilled Tamer... Is having the knowledge of these Abilities, Equipment and Traits. Status Effects do recover after some time, But in the meantime, you'll be in a bit of a pinch, Calu! So when you want to heal quickly, You can use Confusion Heal or Paralysis Heal items, Or use Status Effect recovery Techniques, Calu! Also, this is a little secret, but if Digimon have high Friendship... They'll have less chance of getting a Status Effect, Calu! It's the power of friendship, Calu!"
    textbox_close_92
L3230:
    if_var_21              L3248, 2, 3
    jump_2                 L3250
L3248:
    jump_1                 L3174
L3250:
    if_var_21              L3308, 1, 1
L3260:
    choice_110             v3, 3, 4, 0x85A, 0x85B, 0x85C, 0x85A    ;= "Tell me about Stat-lowering effects" | "Tell me about Stat-raising effects" | "Back" | "Tell me about Stat-lowering effects"
    if_var_21              L32B4, 3, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x860    ;= "One of the hidden abilities within each of your Digimon's Techniques, Is the ability to reduce parameters, Calu! If you're lucky, when you attack an opponent... It's effect will activate, and the enemy's Parameters will decrease! There are three different Parameters that can be affected. They are Attack, Defence, and Speed, Calu! One of these Parameters will decrease for a short time, And if you continuously inflict that effect, The effect will continue to stack each time, but... Once it's worn off, the enemy's Parameters will return to normal. Make use of this and swing the battle in your favor, Calu♪"
    textbox_close_92
L32B4:
    if_var_21              L32E8, 3, 1
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x1A6, 0x861    ;= "Some of the skills you can use on your allies have a parameter boosting effect, Calu! There are three different Parameters that can be affected: Attack, Defense and Speed, Calu! One of these Parameters will increase for a short time. The effect will continue to stack each time, but... Once it's worn off, your Parameters will return to normal. Make use of this and swing the battle in your favor, Calu♪"
    textbox_close_92
L32E8:
    if_var_21              L3300, 3, 2
    jump_2                 L3308
L3300:
    jump_1                 L3260
L3308:
    if_var_21              L3320, 1, 2
    jump_2                 L3328
L3320:
    jump_1                 L3144
L3328:
    if_var_21              L3340, 0, 3
    jump_2                 L3348
L3340:
    jump_1                 L2CC4
L3348:
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L336C:
    set_handler_55         L3378
    exit_0
L3378:
    call_6                 L3614
    map_unload_51          0
    warp_70                0x14, 0, 0    ;= "Digibase Front, map 1100"
L3398:
    set_handler_55         L33A4
    exit_0
L33A4:
    call_6                 L3614
    map_unload_51          0
    warp_70                6, 3, 0    ;= "Entrance Room, map 1000"
L33C4:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L33DC:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L347C, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L345C, 0, 0
    digireport_175         1
    jump_5                 L3464
L345C:
    digireport_175         0
L3464:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L347C:
    wait_frames_11         0
    jump_1                 L33DC
L348C:
    set_handler_55         L3498
    exit_0
L3498:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L34DC, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L34EC
L34DC:
    control_on_57
    set_handler_55         0
    ret_7
L34EC:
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
    spawn_slot_22          0, L64E0
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L3614
    if_flag_47             L35EC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L35EC:
    if_flag_47             L3614, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L3614:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L3630:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3664:
    set_handler_55         L3670
    exit_0
L3670:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L3C00, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L3B38, 0x577, 1
    if_flag_47             L3B38, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L3B38:
    if_flag_47             L3BD8, 0x453, 0    ;= "story finished"
    if_flag_47             L3B70, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L3B70:
    if_flag_47             L3B98, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3B98:
    if_flag_47             L3BC0, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L3BC0:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L3BD8:
    if_flag_47             L3C00, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3C00:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L3C24:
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
    if_var_21              L3D10, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3D10:
    if_var_21              L3D4C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3D4C:
    if_var_21              L3E44, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4E68
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L4970
L3E44:
    set_handler_55         0
    ret_7
L3E50:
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
    if_var_21              L3F3C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3F3C:
    if_var_21              L410C, 0x5000, -1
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
    spawn_slot_22          0, L4EA8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L40DC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L40B4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L40B4:
    if_flag_47             L40DC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L40DC:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4970
L410C:
    set_handler_55         0
    ret_7
L4118:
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
    if_var_21              L4204, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4204:
    if_var_21              L43D4, 0x5000, -1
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
    spawn_slot_22          0, L4EE8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L43A4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L437C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L437C:
    if_flag_47             L43A4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L43A4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4970
L43D4:
    set_handler_55         0
    ret_7
L43E0:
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
    if_var_21              L44CC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L44CC:
    if_var_21              L469C, 0x5000, -1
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
    spawn_slot_22          0, L4F28
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L466C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4644, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4644:
    if_flag_47             L466C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L466C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4970
L469C:
    set_handler_55         0
    ret_7
L46A8:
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
    if_var_21              L4794, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4794:
    if_var_21              L4964, 0x5000, -1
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
    spawn_slot_22          0, L4F28
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4934, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L490C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L490C:
    if_flag_47             L4934, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4934:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4970
L4964:
    set_handler_55         0
    ret_7
L4970:
    var_set_19             1, 0
    music_save_97
    if_var_21              L49A8, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L49A8:
    if_var_21              L49D0, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L49D0:
    field_screen_153       0, 0
    if_var_21              L4A1C, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L4A1C:
    if_var_21              L4A7C, 1, 0
    if_flag_47             L4A54, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4A54:
    if_flag_47             L4A7C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4A7C:
    if_var_21              L4AA4, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L4AA4:
    if_var_21              L4ACC, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L4ACC:
    if_var_21              L4AF4, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L4AF4:
    if_var_21              L4B1C, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L4B1C:
    if_var_21              L4B44, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L4B44:
    if_var_21              L4B6C, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L4B6C:
    if_var_21              L4B94, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L4B94:
    if_var_21              L4BBC, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L4BBC:
    if_var_21              L4BE4, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L4BE4:
    if_var_21              L4C0C, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L4C0C:
    if_var_21              L4C34, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L4C34:
    if_var_21              L4C5C, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L4C5C:
    if_var_21              L4C84, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L4C84:
    if_var_21              L4CAC, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L4CAC:
    if_var_21              L4CD4, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L4CD4:
    if_var_21              L4CFC, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L4CFC:
    if_var_21              L4D24, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L4D24:
    if_var_21              L4D4C, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L4D4C:
    if_var_21              L4D74, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L4D74:
    if_var_21              L4D9C, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L4D9C:
    if_var_21              L4DC4, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L4DC4:
    if_var_21              L4DEC, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L4DEC:
    if_var_21              L4E14, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L4E14:
    if_var_21              L4E3C, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L4E3C:
    if_var_21              L4E64, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L4E64:
    ret_7
L4E68:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4EA8:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4EE8:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4F28:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4F68:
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
L5040:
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
L5118:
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
L51F0:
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
L52C8:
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
L53A0:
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
L5478:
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
L5550:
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
L5628:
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
L5700:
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
L57D8:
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
L58B0:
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
L5988:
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
L5B1C:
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
L5CB0:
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
    spawn_slot_22          0, L5DAC
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5DAC:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5DE8:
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
    spawn_slot_22          0, L5EE4
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5EE4:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5F20:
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
    spawn_slot_22          0, L6188
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L6188:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L61C4:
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
    spawn_slot_22          0, L642C
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L642C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L6468:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L64A4:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L64E0:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6530:
    exit_0
.data
.points  ; id, x, y
    .point 400, 256, 112
    .point 108, 320, 160
    .point 107, 312, 132
    .point 106, 160, 112
    .point 105, 256, 160
    .point 104, 176, 104
    .point 103, 272, 152
    .point 102, 344, 132
    .point 100, 312, 116
    .point 101, 328, 124
    .point 0, 336, 200
    .point 1, 192, 128
    .point 2, 312, 132
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 2,  320, 112,  352, 128,  336, 136,  304, 120
    .area 1,  175, 88,  208, 104,  144, 136,  112, 120
    .area 0,  383, 192,  416, 208,  352, 240,  320, 224
