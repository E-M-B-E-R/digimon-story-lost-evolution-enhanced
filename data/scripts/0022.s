; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x59D4, 0x5A00, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x1A, 0, 0
    if_flag_47             L0058, 0x48F, 1    ;= "got: Digivice"
    music_play_41          0x14    ;= "bm200: prairie and coast"
L0058:
    menu_script_69         L292C
    if_flag_47             L0088, 0x48F, 0    ;= "got: Digivice"
    if_flag_47             L0088, 0x44E, 1    ;= "story part 1"
    call_6                 L01C8
L0088:
    if_flag_47             L00A0, 0x68, 1    ;= "back after a lost battle"
    call_6                 L1900
L00A0:
    stage_trigger_99       -1, L2B04
    call_6                 L01B0
    call_6                 L00DC
    player_place_54        4, 0x67, 0
    call_6                 L2AD0
    goto_10                L2864
L00DC:
    if_flag_47             L011C, 0x600, 1    ;= "quest 3 finished: A mysterious shadow in Loop Swamp?!"
    actor_spawn_53         0x190, L1F4C, 0x13, 0x1B8, 5, 1, 7, 2, 0, 0, 0
L011C:
    if_flag_47             L015C, 0x6C7, 1    ;= "quest 23 finished: Extreme! Bang! Lava Drink!"
    actor_spawn_53         0x191, L2204, 0x14, 0x1DD, 3, 1, 7, 2, 0, 0, 0
L015C:
    if_flag_47             L01AC, 0x7AB, 1    ;= "quest 46 started: Create a map by exploring the world!"
    if_flag_47             L01AC, 0x7B2, 0    ;= "quest 46 finished: Create a map by exploring the world!"
    actor_spawn_53         0x64, L24BC, 0x12, 0x1A9, 3, 1, 7, 2, 0, 0, 0
L01AC:
    ret_7
L01B0:
    area_trigger_52        0, L2838, 1, 0
    ret_7
L01C8:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 0xA, 0x182, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xB, 0x196, 3, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xB, 0x14, -1, 0
    flag_set_45            0x48F    ;= "got: Digivice"
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    var_set_19             0, 0
    spawn_slot_22          0, L1C3C
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0x78
    textbox_open_90        0, 2, 0
    say_93                 0, 0x182, 0x71    ;= "...Huh? Where... am I...?"
    textbox_close_92
    wait_frames_11         0x3C
    textbox_open_90        0, 2, 0
    say_93                 0, 0x182, 0x72    ;= "Uhmm... If I remember correctly... Yui and the others were taken onto that strange ship... And then... ... What happened after that...?"
    textbox_close_92
    wait_frames_11         0x3C
    textbox_open_90        0, 2, 0
    say_93                 0, 0x182, 0x73    ;= "This place is giving me the creeps... It's pitch black, humid, and it stinks, too... EEK-!?! S-s-s-something slimy just touched me! What is this... small, cold jiggly stuff... ...There's more than one...?! H-hey... Yui?! Takuto?! Hiroyuki...?! Is anyone there?! ^P!?"
    textbox_close_92
    wait_frames_11         0xF
    sound_play_43          0x6C    ;= "se340"
    sound_wait_44          0x6C    ;= "se340"
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x182, 0x74    ;= "What was that noise just now...?"
    textbox_close_92
    wait_frames_11         0xF
    sound_play_43          0x6D    ;= "se341"
    sound_wait_44          0x6D    ;= "se341"
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x182, 0x75    ;= "Wha-... Just what is going on?! Hey, come on! Anyone, say something!"
    textbox_close_92
    wait_frames_11         0xF
    sound_play_43          0x59    ;= "se321: alarm (inferred)"
    wait_frames_11         0xD2
    sound_play_43          0x2769    ;= "stop se321: alarm (inferred)"
    wait_frames_11         0xF
    textbox_open_90        0, 0xA, 1, 0, 0x12
    say_93                 0, 0, 0x76    ;= "EMERGENCY! EMERGENCY! BRACE FOR IMPACT! CARGO EJECTION COUNTDOWN IS ABOUT TO COMMENCE! EMERGENCY, EMERGENCY BRACE FOR IMPACT!"
    textbox_close_92
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    textbox_shake_124      4, 0x20000000
    say_93                 0, 0x182, 0x77    ;= "WHAAAAT...?!"
    textbox_close_92
    wait_frames_11         0xF
    sound_play_43          0x67    ;= "se335"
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
    wait_frames_11         0x3C
    textbox_open_90        0, 0, 0
    say_93                 0, 0x196, 0x78    ;= "...^P? Hey, ^P...?"
    textbox_close_92
    textbox_open_90        0, 9, 0
    say_93                 0, 0x181, 0x79    ;= "... It's no use. I don't hear any trace of a heartbeat."
    textbox_close_92
    textbox_open_90        0, 7, 0
    say_93                 0, 0x182, 0x7A    ;= "That's not where the heart is! Don't go saying something like that!"
    textbox_close_92
    textbox_open_90        0, 0, 0
    say_93                 0, 0x196, 0x7B    ;= "...Oh, you're awake?!"
    textbox_close_92
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x33, -1, 0
    wait_frames_11         5
    var_set_19             0, 1
    music_play_41          0x14    ;= "bm200: prairie and coast"
    actor_wait_anim_80     8, 0
    slot_stop_26           0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0x1E
    actor_set_frame_79     8, 0x2E, -1, 0
    actor_wait_anim_80     8, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x7C    ;= "...^P, are you alright? This is the world us Digimon live in. It's called the Digital World. This island is called North Bridge, on Motherboard Continent. Let's see... Do you remember being on the Bandits' DigiShip?"
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x7D    ;= "I heard something about an 'Emergency', but... Was the ship under attack by someone...?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x7E    ;= "Hmm... I don't think it was attacked... I think that someone may have pressed the emergency exit button."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_emote_81         9, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_emote_81         8, 1, 0
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x7F    ;= "Someone...?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x80    ;= "Geh! Well... I mean... The button was... it was... ...Just so tempting... it was asking to be pressed...! R-really... it was impossible to just ignore it...! Seeing a button, anyone would be tempted to press it, right? Wouldn't you? You would! You totally would!... ...Right?"
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         0xA, 3, 0
    actor_emote_81         0xB, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x81    ;= "Of course you'd be the guilty one! What's going on in that brain of yours?! Going and doing something crazy like that, think before you act!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x82    ;= "Well... it's just... I guess I was just following my heart...?"
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x83    ;= ".................. ...I see, so that's how it is."
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x84    ;= "Then I'll just follow mine too. I'll just act... true to my own feelings..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x85    ;= "H-hey... Wait a minute, Asuka! Why the sudden change in tone? I'm sorry, I understand now, so please cut it out! When you say you'll follow your heart... Y-you're totally thinking about punching me, aren't you?!"
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x86    ;= "Hey, guys..?"
    actor_set_pose_114     8, 1, 7, 0
    say_93                 0xB, 0x196, 0x87    ;= "There's something I still need to tell you."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x88    ;= "What is it?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x89    ;= "...I see! I get it! Agumon is also the type who sees a button and needs to press it!"
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_emote_81         0xA, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0x8A    ;= "Be. Quiet."
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x8B    ;= "...Yes ma'am, sorry ma'am."
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x8C    ;= "First, as you know, we don't have our own DigiShip."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_emote_81         8, 6, 0
    actor_emote_81         9, 6, 0
    actor_emote_81         0xA, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x8D    ;= "Which means it'll be a while before you're able to return to your world."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x8E    ;= "Huh? Then how did you come to our world, Agumon?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x8F    ;= "I hitched a ride on the Bandits' DigiShip... But don't worry, we'll be ok! If we just go to where my friends are, Then we can find a DigiShip of our own!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x90    ;= "I see... Then let's hurry and go meet with your friends!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x91    ;= "Yeah, but before that, just listen to me for a second, okay?"
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_emote_81         8, 4, 0
    actor_emote_81         9, 4, 0
    actor_emote_81         0xA, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x92    ;= "There is a place ahead of here known as the DigiBase, That is where my friends live, and that's where we need to go. But before that, there are many wild Digimon in this area... If you get too close to them, they won't hesitate to attack you."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x93    ;= "R-really?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x94    ;= "But it'll be okay! I'll do my best to protect you guys. On top of that, ^P is a great Tamer!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_frame_79     8, 0x31, 3, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_emote_81         0xB, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x95    ;= "That reminds me... ^P, I forgot to give this to you earlier. It's a symbol of you becoming a Tamer. It's called a 'Digivice'."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     8, 1, 4, 0
    spawn_slot_22          1, L1F14
    sound_play_43          0x109    ;= "se658"
    sound_wait_44          0x109    ;= "se658"
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x35F, 1    ;= "Digivice"
    say_93                 0, 0, 0x96    ;= "Obtained a Key Item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x97    ;= "When you want to use it, just press either the Start or X Button. Once the Digivice starts up, you'll see the Menu screen."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_emote_81         0xB, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x98    ;= "There's one more thing I'd like to ask of you, ^P."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x99    ;= "When a Tamer acknowledges a Digimon as their Partner, The Tamer can then give that Digimon a nickname. So... I'd like it if you could give me a nickname, too!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_frame_79     8, 0x2B, 1, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0xF
    digimon_rename_144     0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x9A    ;= "My name is... ^0!? .................. I like it! Thank you, ^P!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_frame_79     8, 0x2B, 1, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0x3C
    actor_emote_81         0xA, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x9C    ;= "Wait a minute... I feel like we've forgotten something important..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    actor_emote_81         9, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x9D    ;= "Oh... about that... I didn't mention it earlier, but... Those little ones you were with earlier..."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0x9E    ;= "That's it! Where are Yui and Takuto...?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0x9F    ;= "We must have gotten separated during the ejection."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0xA0    ;= "WHAAAT?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x196, 0xA1    ;= "I-I-It'll be alright! We can ask around at the DigiBase! My friends can help come up with a way to find them! But this place is dangerous, we need to hurry to the DigiBase right away. ...Okay?"
    textbox_close_92
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_set_frame_79     9, 0x29, -1, 0
    actor_set_frame_79     0xA, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_wait_anim_80     9, 0
    actor_wait_anim_80     0xA, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x64, 0x1000, 0
    actor_place_77         0xA, -1, 0x64, 0x1000, 0
    actor_place_77         0xB, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    actor_place_at_75      9, 0, -32, -32, 0, 0
    actor_place_at_75      0xA, 0, -32, -32, 0, 0
    actor_place_at_75      0xB, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 4, -1, 0
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
    ret_7
L1900:
    layers_show_88         3, 0x1F
    music_play_41          -1    ;= "stop"
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 9, 0x196, 3, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     9, 0x14, -1, 0
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    var_set_19             0, 0
    spawn_slot_22          0, L1C3C
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 0, 0
    say_93                 9, 0x196, 0x703    ;= "^P...？ ^P......！？"
    say_93                 9, 0x196, 0x704    ;= "Thank goodness... You're finally awake."
    textbox_close_92
    wait_frames_11         0xF
    music_play_41          0x14    ;= "bm200: prairie and coast"
    var_set_19             0, 1
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    actor_set_frame_79     8, 0x2E, -1, 0
    actor_wait_anim_80     8, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x196, 0x705    ;= "Don't worry about it, everyone faints at least once or twice. What's important isn't winning or losing... But never giving up, no matter what!"
    textbox_close_92
    actor_set_frame_79     9, 0x14, -1, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    party_heal_138
    actor_place_77         9, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_at_75      9, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0x3C
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    flag_clear_46          0x68    ;= "back after a lost battle"
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
    ret_7
L1C3C:
    image_show_68          0, 1, 0x12, 0
L1C50:
    parent_var_get_29      0, 0
    if_var_21              L1C6C, 0, 0
L1C6C:
    if_var_21              L1F00, 0, 1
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
L1F00:
    wait_frames_11         0
    jump_1                 L1C50
L1F10:
    exit_0
L1F14:
    obj_create_59          0, 0x9DF, 0, 0xB0, 0x7C, 0xF, 0, 0xF, 1, 0
    wait_frames_11         0x3C
    exit_0
L1F4C:
    if_flag_47             L1F68, 0xB79, 0
    set_handler_55         L201C
    run_handler_56
L1F68:
    if_flag_47             L1F94, 0x450, 1    ;= "story part 3"
    if_flag_47             L1F94, 0xB79, 1
    set_handler_55         L2084
    run_handler_56
L1F94:
    if_flag_47             L1FC0, 0x451, 1    ;= "story part 4"
    if_flag_47             L1FC0, 0xB79, 1
    set_handler_55         L20E4
    run_handler_56
L1FC0:
    if_flag_47             L1FEC, 0x452, 1    ;= "story part 5"
    if_flag_47             L1FEC, 0xB79, 1
    set_handler_55         L2144
    run_handler_56
L1FEC:
    if_flag_47             L2018, 0x453, 1    ;= "story finished"
    if_flag_47             L2018, 0xB79, 1
    set_handler_55         L21A4
    run_handler_56
L2018:
    exit_0
L201C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1B8, 0xC07    ;= "H-hi there, ^P... I-I finally mustered up the courage to come out of the water... I-I will work hard to be just like you, ^P... That's why... I want to thank you!"
    textbox_close_92
    flag_set_45            0xB79
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2084:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1B8, 0xC08    ;= "My next goal... Is to clear a quest, I guess..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L20E4:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1B8, 0xC7F    ;= "My next goal... Maybe to get even stronger...?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2144:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1B8, 0xE7D    ;= "My next goal is... To open up all the DigiPorts..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L21A4:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x1B8, 0xEF7    ;= "Oh, ^P, Have you been collecting Bug Plates? I heard you can find Susanoomon's Warp Plate on an expedition...! You'll need a level 70 Rookie stage Digimon to find it though..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L2204:
    if_flag_47             L2220, 0xB7D, 0
    set_handler_55         L22D4
    run_handler_56
L2220:
    if_flag_47             L224C, 0x450, 1    ;= "story part 3"
    if_flag_47             L224C, 0xB7D, 1
    set_handler_55         L233C
    run_handler_56
L224C:
    if_flag_47             L2278, 0x451, 1    ;= "story part 4"
    if_flag_47             L2278, 0xB7D, 1
    set_handler_55         L239C
    run_handler_56
L2278:
    if_flag_47             L22A4, 0x452, 1    ;= "story part 5"
    if_flag_47             L22A4, 0xB7D, 1
    set_handler_55         L23FC
    run_handler_56
L22A4:
    if_flag_47             L22D0, 0x453, 1    ;= "story finished"
    if_flag_47             L22D0, 0xB7D, 1
    set_handler_55         L245C
    run_handler_56
L22D0:
    exit_0
L22D4:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1DD, 0xC09    ;= "Hey! You! I'm the incredible Kenkimon! Did you enjoy the taste of that Lava Juice!? I think I'm gonna wander around the cape, now! Hahaaah! See you around!"
    textbox_close_92
    flag_set_45            0xB7D
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L233C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1DD, 0xC0A    ;= "Hahaaah! Are you making use of DigiPorts?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L239C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1DD, 0xC80    ;= "The middle of Graphics Board! Isn't it cool?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L23FC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1DD, 0xE7E    ;= "You've been fufilling Quests, right? Hahah!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L245C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1DD, 0xEF8    ;= "Haha! ^P! Here's some good information for you! I heard you can find Chaosmon's Plate on an expedition...! You'll need a level 70 Champion stage Digimon to find it though..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L24BC:
    if_flag_47             L24E8, 0x7AB, 1    ;= "quest 46 started: Create a map by exploring the world!"
    if_flag_47             L24E8, 0x7AC, 0    ;= "quest 46 step 2 done: Create a map by exploring the world!"
    set_handler_55         L25BC
    run_handler_56
L24E8:
    if_flag_47             L2530, 0x7AC, 1    ;= "quest 46 step 2 done: Create a map by exploring the world!"
    if_flags_any_49        L2530, 4, 0x7AD, 0, 0x7AE, 0, 0x7AF, 0, 0x7B0, 0    ;= "quest 46 step 3 done: Create a map by exploring the world!" | "quest 46 step 4 done: Create a map by exploring the world!" | "quest 46 step 5 done: Create a map by exploring the world!" | "quest 46 step 6 done: Create a map by exploring the world!"
    set_handler_55         L267C
    run_handler_56
L2530:
    if_flag_47             L258C, 0x7AD, 1    ;= "quest 46 step 3 done: Create a map by exploring the world!"
    if_flag_47             L258C, 0x7AE, 1    ;= "quest 46 step 4 done: Create a map by exploring the world!"
    if_flag_47             L258C, 0x7AF, 1    ;= "quest 46 step 5 done: Create a map by exploring the world!"
    if_flag_47             L258C, 0x7B0, 1    ;= "quest 46 step 6 done: Create a map by exploring the world!"
    if_flag_47             L258C, 0x7B1, 0    ;= "quest 46 step 7 done: Create a map by exploring the world!"
    set_handler_55         L26DC
    run_handler_56
L258C:
    if_flag_47             L25B8, 0x7B1, 1    ;= "quest 46 step 7 done: Create a map by exploring the world!"
    if_flag_47             L25B8, 0x7B2, 0    ;= "quest 46 finished: Create a map by exploring the world!"
    set_handler_55         L27D8
    run_handler_56
L25B8:
    exit_0
L25BC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A9, 0xAFF    ;= "Welcome to the Digital World Stamp Rally! Now let's work towards making a completed map frame! Once you gather all the Map Pieces in this world and combine them... You'll recieve a complete map, just for you! There are 4 Map Pieces hidden in chests in the following places... Palette Amazon Palace Laboratory Angler Tunnel Proxy Island Get them all, and I'll give you a special prize!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x348, 1    ;= "Map Frame"
    say_93                 0, 0, 0xB00    ;= "Obtained a Key Item! Map Frame"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x7AC    ;= "quest 46 step 2 done: Create a map by exploring the world!"
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L267C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A9, 0xB01    ;= "There are 4 Map Pieces hidden in chests in the following places... Palette Amazon Palace Laboratory Angler Tunnel Proxy Island Get them all, and I'll give you a special prize!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L26DC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A9, 0xB02    ;= "Welcome to the Digital World Stamp Rally! Congratulations! You have found all the Map Pieces! As promised, here is your reward!"
    textbox_close_92
    give_item_121          0x348, -1    ;= "Map Frame"
    give_item_121          0x349, -1    ;= "Map Piece A"
    give_item_121          0x34A, -1    ;= "Map Piece B"
    give_item_121          0x34B, -1    ;= "Map Piece C"
    give_item_121          0x34C, -1    ;= "Map Piece D"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x34D, 1    ;= "D World Map"
    say_93                 0, 0, 0xB08    ;= "Obtained a Key Item! Digital World Map"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x7B1    ;= "quest 46 step 7 done: Create a map by exploring the world!"
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L27D8:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A9, 0xB09    ;= "What a magnificent map! Be sure to take good care of it!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2838:
    set_handler_55         L2844
    exit_0
L2844:
    call_6                 L2AB4
    map_unload_51          0
    warp_70                0x15, 0, 0    ;= "Heritage Cape, map 1101"
L2864:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L287C:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L291C, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L28FC, 0, 0
    digireport_175         1
    jump_5                 L2904
L28FC:
    digireport_175         0
L2904:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L291C:
    wait_frames_11         0
    jump_1                 L287C
L292C:
    set_handler_55         L2938
    exit_0
L2938:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L297C, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L298C
L297C:
    control_on_57
    set_handler_55         0
    ret_7
L298C:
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
    spawn_slot_22          0, L5980
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L2AB4
    if_flag_47             L2A8C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L2A8C:
    if_flag_47             L2AB4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L2AB4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L2AD0:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2B04:
    set_handler_55         L2B10
    exit_0
L2B10:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L30A0, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L2FD8, 0x577, 1
    if_flag_47             L2FD8, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L2FD8:
    if_flag_47             L3078, 0x453, 0    ;= "story finished"
    if_flag_47             L3010, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L3010:
    if_flag_47             L3038, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3038:
    if_flag_47             L3060, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L3060:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L3078:
    if_flag_47             L30A0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L30A0:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L30C4:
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
    if_var_21              L31B0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L31B0:
    if_var_21              L31EC, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L31EC:
    if_var_21              L32E4, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4308
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L3E10
L32E4:
    set_handler_55         0
    ret_7
L32F0:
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
    if_var_21              L33DC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L33DC:
    if_var_21              L35AC, 0x5000, -1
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
    spawn_slot_22          0, L4348
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L357C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3554, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3554:
    if_flag_47             L357C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L357C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3E10
L35AC:
    set_handler_55         0
    ret_7
L35B8:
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
    if_var_21              L36A4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L36A4:
    if_var_21              L3874, 0x5000, -1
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
    spawn_slot_22          0, L4388
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3844, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L381C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L381C:
    if_flag_47             L3844, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3844:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3E10
L3874:
    set_handler_55         0
    ret_7
L3880:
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
    if_var_21              L396C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L396C:
    if_var_21              L3B3C, 0x5000, -1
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
    spawn_slot_22          0, L43C8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3B0C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3AE4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3AE4:
    if_flag_47             L3B0C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3B0C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3E10
L3B3C:
    set_handler_55         0
    ret_7
L3B48:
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
    if_var_21              L3C34, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3C34:
    if_var_21              L3E04, 0x5000, -1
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
    spawn_slot_22          0, L43C8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3DD4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3DAC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3DAC:
    if_flag_47             L3DD4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3DD4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3E10
L3E04:
    set_handler_55         0
    ret_7
L3E10:
    var_set_19             1, 0
    music_save_97
    if_var_21              L3E48, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L3E48:
    if_var_21              L3E70, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L3E70:
    field_screen_153       0, 0
    if_var_21              L3EBC, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L3EBC:
    if_var_21              L3F1C, 1, 0
    if_flag_47             L3EF4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3EF4:
    if_flag_47             L3F1C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3F1C:
    if_var_21              L3F44, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L3F44:
    if_var_21              L3F6C, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L3F6C:
    if_var_21              L3F94, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L3F94:
    if_var_21              L3FBC, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L3FBC:
    if_var_21              L3FE4, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L3FE4:
    if_var_21              L400C, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L400C:
    if_var_21              L4034, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L4034:
    if_var_21              L405C, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L405C:
    if_var_21              L4084, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L4084:
    if_var_21              L40AC, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L40AC:
    if_var_21              L40D4, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L40D4:
    if_var_21              L40FC, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L40FC:
    if_var_21              L4124, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L4124:
    if_var_21              L414C, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L414C:
    if_var_21              L4174, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L4174:
    if_var_21              L419C, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L419C:
    if_var_21              L41C4, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L41C4:
    if_var_21              L41EC, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L41EC:
    if_var_21              L4214, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L4214:
    if_var_21              L423C, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L423C:
    if_var_21              L4264, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L4264:
    if_var_21              L428C, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L428C:
    if_var_21              L42B4, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L42B4:
    if_var_21              L42DC, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L42DC:
    if_var_21              L4304, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L4304:
    ret_7
L4308:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4348:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4388:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L43C8:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4408:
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
L44E0:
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
L45B8:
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
L4690:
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
L4768:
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
L4840:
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
L4918:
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
L49F0:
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
L4AC8:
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
L4BA0:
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
L4C78:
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
L4D50:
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
L4E28:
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
L4FBC:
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
L5150:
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
    spawn_slot_22          0, L524C
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L524C:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5288:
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
    spawn_slot_22          0, L5384
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5384:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L53C0:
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
    spawn_slot_22          0, L5628
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5628:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L5664:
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
    spawn_slot_22          0, L58CC
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L58CC:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L5908:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L5944:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L5980:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L59D0:
    exit_0
.data
.points  ; id, x, y
    .point 401, 112, 280
    .point 400, 432, 344
    .point 102, 192, 128
    .point 101, 160, 144
    .point 103, 160, 128
    .point 100, 176, 136
    .point 0, 128, 416
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  112, 440,  81, 456,  48, 440,  80, 424
