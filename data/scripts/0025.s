; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x6408, 0x644C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x1D, 0, 0
    music_play_41          0xA    ;= "bm102: Tamer Town"
    menu_script_69         L3360
    call_6                 L02B4
    call_6                 L0080
    player_place_54        4, 0, 0
    call_6                 L3504
    goto_10                L3298
L0080:
    if_flag_47             L0128, 0x450, 1    ;= "story part 3"
    if_flag_47             L0128, 0x4D8, 1
    if_flag_47             L0128, 0x4D9, 0
    if_flag_47             L00F8, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x66, 0, 9, 0x17D, 1, 0, 7, 2, 0, 0, 0
    jump_5                 L0128
L00F8:
    actor_spawn_53         0x66, 0, 9, 0x17C, 1, 0, 7, 2, 0, 0, 0
L0128:
    if_flag_47             L01C0, 0x450, 1    ;= "story part 3"
    if_flag_47             L01C0, 0x4D9, 1
    if_flag_47             L0190, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x66, L0DA4, 0x13, 0x17D, 1, 1, 7, 2, 0, 0, 0
    jump_5                 L01C0
L0190:
    actor_spawn_53         0x66, L0BD4, 0x12, 0x17C, 1, 1, 7, 2, 0, 0, 0
L01C0:
    actor_spawn_53         0x6A, L0F74, 0x14, 0x1E2, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, L1714, 0x15, 0x18D, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, L1EB4, 0x16, 0x1A9, 5, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x69, L21FC, 0x17, 0x1AC, 3, 1, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, L2CD4, 0x18, 0x246, 3, 1, 7, 2, 0, 0, 0
    ret_7
L02B4:
    area_trigger_52        0, L3240, 1, 0
    area_trigger_52        1, L326C, 1, 0
    area_trigger_52        3, L02F4, 1, 0
    ret_7
L02F4:
    if_flag_47             L0330, 0x450, 1    ;= "story part 3"
    if_flag_47             L0330, 0x4D8, 1
    if_flag_47             L0330, 0x4D9, 0
    set_handler_55         L0334
    run_handler_56
L0330:
    exit_0
L0334:
    flag_set_45            0x4D9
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
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_place_77         0, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x65, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_set_72          0x62, 0x1EE, 0x1000, 0
    wait_camera_73         0
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 3, 0
    if_flag_47             L0828, 0x97, 1    ;= "the player is the girl"
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x322    ;= "This is where we live. It's called Tamer Town."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x324    ;= "It's called 'Tamer Town', but I'm the only Tamer here now. There used to be a bunch of us a long time ago, but not anymore."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x326    ;= "This place was wrought with waves of Selectors attacking. They stole everyone's Digivices, and captured Tamers never returned. Over time, one by one, everyone just disappeared..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x328    ;= "Oh... I'm sorry. I ended up going off on a a depressing tangent... Hiroyuki's here somewhere, why don't you go find him?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x32A    ;= "This place has lots of stores, too. Be sure to check them out."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17D, 0x32C    ;= "If you get lost, don't hesitate to ask someone, alright?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    jump_5                 L0B4C
L0828:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x323    ;= "This is Tamer Town, it's where we live."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x325    ;= "Though it's called Tamer Town, there aren't any other Tamers left. There used to be a lot of them a long time ago, though."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x327    ;= "We suffered waves of constant attacks by the Selectors... They took Digivices, and anyone who left never returned. Eventually, over time, everyone was gone..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x329    ;= "Ah, sorry, I didn't mean to bring up something so depressing... Hiroyuki's around here somewhere, how about you go take a look?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x32B    ;= "There are a bunch of different stores here to check out, too."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x17C, 0x32D    ;= "If there's anything you don't know, just ask."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L0B4C:
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x19, 0x65, 0    ;= "Tamer Town, map 1201"
    ret_7
L0BD4:
    if_flag_47             L0C10, 0x450, 1    ;= "story part 3"
    if_flag_47             L0C10, 0x4DA, 0
    if_flag_47             L0C10, 0xAC7, 0
    set_handler_55         L0C7C
    run_handler_56
L0C10:
    if_flag_47             L0C4C, 0x450, 1    ;= "story part 3"
    if_flag_47             L0C4C, 0x4DA, 0
    if_flag_47             L0C4C, 0xAC7, 1
    set_handler_55         L0CE4
    run_handler_56
L0C4C:
    if_flag_47             L0C78, 0x450, 1    ;= "story part 3"
    if_flag_47             L0C78, 0x4DA, 1
    set_handler_55         L0D44
    run_handler_56
L0C78:
    exit_0
L0C7C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x17C, 0xC0E    ;= "I was so surprised when I heard you'd found Hiroyuki. While he brought along a Digivice and a DigiShip, He had no clue how to use the Digivice he brought. He also had no Digimon, and didn't know how to pilot the DigiShip. He was completely clueless."
    textbox_close_92
    flag_set_45            0xAC7
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0CE4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x17C, 0xC0F    ;= "When Hiroyuki stepped off the DigiShip, He must have pressed some button at random. The ship went flying off on its own to who knows where. ...What? The ship returned to the DigiBase? But all the data was wiped...? No addresses or logs, nothing?? ……… Just what on earth did Hiroyuki meddle with...?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0D44:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x17C, 0xC10    ;= "Limit Valley...? You can get there via the exit on the DigiPort side. In that direction is a place called Register Jungle. It's a dangerous place, but I'm sure you'll be fine, ^P. But all the same, keep an eye on Hiroyuki, got it?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0DA4:
    if_flag_47             L0DE0, 0x450, 1    ;= "story part 3"
    if_flag_47             L0DE0, 0x4DA, 0
    if_flag_47             L0DE0, 0xAC8, 0
    set_handler_55         L0E4C
    run_handler_56
L0DE0:
    if_flag_47             L0E1C, 0x450, 1    ;= "story part 3"
    if_flag_47             L0E1C, 0x4DA, 0
    if_flag_47             L0E1C, 0xAC8, 1
    set_handler_55         L0EB4
    run_handler_56
L0E1C:
    if_flag_47             L0E48, 0x450, 1    ;= "story part 3"
    if_flag_47             L0E48, 0x4DA, 1
    set_handler_55         L0F14
    run_handler_56
L0E48:
    exit_0
L0E4C:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x17D, 0xC11    ;= "I was so surprised when I heard you'd found Hiroyuki! While he brought along a Digivice and a DigiShip, He had no clue how to use the Digivice he brought with him... He also had no Digimon, and didn't know how to pilot the DigiShip. He was completely clueless..."
    textbox_close_92
    flag_set_45            0xAC8
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0EB4:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x17D, 0xC12    ;= "When Hiroyuki stepped off the DigiShip, He must have pressed some button without thinking... The ship went flying off on its own somewhere... ...What's that? The ship returned to the DigiBase?? But all the data was wiped...? No addresses or logs, nothing?? ……… Just what on earth did Hiroyuki mess with...?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0F14:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x17D, 0xC13    ;= "Limit Valley...? You can get there via the exit on the DigiPort side. In that direction is a place called Register Jungle... It's a dangerous place, but I'm sure you'll be fine, ^P. But all the same, keep an eye on Hiroyuki, okay?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L0F74:
    if_flag_47             L0FB0, 0x450, 1    ;= "story part 3"
    if_flag_47             L0FB0, 0x4DA, 0
    if_flag_47             L0FB0, 0xAC9, 0
    set_handler_55         L1224
    run_handler_56
L0FB0:
    if_flag_47             L0FEC, 0x450, 1    ;= "story part 3"
    if_flag_47             L0FEC, 0x4DA, 0
    if_flag_47             L0FEC, 0xAC9, 1
    set_handler_55         L128C
    run_handler_56
L0FEC:
    if_flag_47             L1018, 0x450, 1    ;= "story part 3"
    if_flag_47             L1018, 0x4DA, 1
    set_handler_55         L12EC
    run_handler_56
L1018:
    if_flag_47             L1044, 0x451, 1    ;= "story part 4"
    if_flag_47             L1044, 0x522, 0
    set_handler_55         L134C
    run_handler_56
L1044:
    if_flag_47             L1080, 0x451, 1    ;= "story part 4"
    if_flag_47             L1080, 0x522, 1
    if_flag_47             L1080, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L13AC
    run_handler_56
L1080:
    if_flag_47             L10BC, 0x451, 1    ;= "story part 4"
    if_flag_47             L10BC, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L10BC, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L140C
    run_handler_56
L10BC:
    if_flag_47             L10F8, 0x451, 1    ;= "story part 4"
    if_flag_47             L10F8, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L10F8, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L146C
    run_handler_56
L10F8:
    if_flag_47             L1134, 0x451, 1    ;= "story part 4"
    if_flag_47             L1134, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L1134, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L14CC
    run_handler_56
L1134:
    if_flag_47             L1160, 0x451, 1    ;= "story part 4"
    if_flag_47             L1160, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L152C
    run_handler_56
L1160:
    if_flag_47             L117C, 0x452, 1    ;= "story part 5"
    set_handler_55         L158C
    run_handler_56
L117C:
    if_flag_47             L11B8, 0x453, 1    ;= "story finished"
    if_flag_47             L11B8, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L11B8, 0xB1E, 0
    set_handler_55         L15EC
    run_handler_56
L11B8:
    if_flag_47             L11F4, 0x453, 1    ;= "story finished"
    if_flag_47             L11F4, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L11F4, 0xB1E, 1
    set_handler_55         L1654
    run_handler_56
L11F4:
    if_flag_47             L1220, 0x453, 1    ;= "story finished"
    if_flag_47             L1220, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L16B4
    run_handler_56
L1220:
    exit_0
L1224:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC14    ;= "Hey, are you a friend of Hiroyuki's? He sure is an interesting fellow, though a bit loud..."
    textbox_close_92
    flag_set_45            0xAC9
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L128C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC15    ;= "He's in the private room just up ahead. He's got a lotta free time on his hands, so hurry over to him."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L12EC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC16    ;= "I'm so relieved you brought Hiroyuki back unharmed! It's probably a good idea for him to give up on becoming a Tamer. He was lucky this time... But he might not be so lucky in the future..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L134C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC87    ;= "Huh? Aren't you the Tamer who came to pick up Hiroyuki? How's that kid doing, anyway? He's nothing but trouble, so he's staying back at the DigiBase? Well, I guess that was expected."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L13AC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC88    ;= "Graphics Board Continent...? Ummm... I think I've heard that name before... Is that where Ace is? Oh, our rookie, too? I see. Well, you seem to be doing well, so I don't need to worry."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L140C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC89    ;= "You became a Bronze Tamer...? How'd you do that?? At the DigiColosseum? You mean the Union one? That's still around?! Huh... I don't really get it, but that's incredible! I'll totally give you my respect for gaining a Tamer rank!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L146C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC8A    ;= "You're a Silver Tamer now...? That's pretty amazing... The level of the humans here is much lower. Even just having a Digivice is cause for amazement..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L14CC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC8B    ;= "G...Gold Tamer?! That's incredible... But even if you talk with such magnitude... We who can't become Tamers are just useless in the grand scheme..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L152C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xC8C    ;= "The Selectors attacked the DigiColosseum...? And they kidnapped all the Tamers and Digimon?! No way... Without them, we can't stand up against the Selectors! Even if you're a Gold Tamer, I doubt you can even beat them..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L158C:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xE83    ;= "You're going to fight the Selectors? All by yourself?? That's impossible! Don't be a fool... But then again, I certainly don't have any way to defeat them..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L15EC:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xEF9    ;= "You saved the Digital World all by yourself? You beat the Selectors, their boss, and even the Bandits... I guess there's no more bad guys left in the world, huh?"
    textbox_close_92
    flag_set_45            0xB1E
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1654:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xEFA    ;= "If you're having trouble finding any people to battle with, Why don't you go and challenge that old pervert Entendel?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L16B4:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1E2, 0xEFB    ;= "Legend Tamer? Is that even a Tamer Rank? Heh... I'm sure the older Tamers have heard of it... But this is the first time I've heard about it. Congratulations♪"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L1714:
    if_flag_47             L1750, 0x450, 1    ;= "story part 3"
    if_flag_47             L1750, 0x4DA, 0
    if_flag_47             L1750, 0xACA, 0
    set_handler_55         L19C4
    run_handler_56
L1750:
    if_flag_47             L178C, 0x450, 1    ;= "story part 3"
    if_flag_47             L178C, 0x4DA, 0
    if_flag_47             L178C, 0xACA, 1
    set_handler_55         L1A2C
    run_handler_56
L178C:
    if_flag_47             L17B8, 0x450, 1    ;= "story part 3"
    if_flag_47             L17B8, 0x4DA, 1
    set_handler_55         L1A8C
    run_handler_56
L17B8:
    if_flag_47             L17E4, 0x451, 1    ;= "story part 4"
    if_flag_47             L17E4, 0x522, 0
    set_handler_55         L1AEC
    run_handler_56
L17E4:
    if_flag_47             L1820, 0x451, 1    ;= "story part 4"
    if_flag_47             L1820, 0x522, 1
    if_flag_47             L1820, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L1B4C
    run_handler_56
L1820:
    if_flag_47             L185C, 0x451, 1    ;= "story part 4"
    if_flag_47             L185C, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L185C, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L1BAC
    run_handler_56
L185C:
    if_flag_47             L1898, 0x451, 1    ;= "story part 4"
    if_flag_47             L1898, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L1898, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L1C0C
    run_handler_56
L1898:
    if_flag_47             L18D4, 0x451, 1    ;= "story part 4"
    if_flag_47             L18D4, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L18D4, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L1C6C
    run_handler_56
L18D4:
    if_flag_47             L1900, 0x451, 1    ;= "story part 4"
    if_flag_47             L1900, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L1CCC
    run_handler_56
L1900:
    if_flag_47             L191C, 0x452, 1    ;= "story part 5"
    set_handler_55         L1D2C
    run_handler_56
L191C:
    if_flag_47             L1958, 0x453, 1    ;= "story finished"
    if_flag_47             L1958, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1958, 0xB1F, 0
    set_handler_55         L1D8C
    run_handler_56
L1958:
    if_flag_47             L1994, 0x453, 1    ;= "story finished"
    if_flag_47             L1994, 0x465, 0    ;= "Tamer Rank 5"
    if_flag_47             L1994, 0xB1F, 1
    set_handler_55         L1DF4
    run_handler_56
L1994:
    if_flag_47             L19C0, 0x453, 1    ;= "story finished"
    if_flag_47             L19C0, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L1E54
    run_handler_56
L19C0:
    exit_0
L19C4:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC17    ;= "Oh, you're a Tamer? A rare sight, these days... Everyone here in Tamer Town used to be Tamers. That is, until the Selectors came and stole all our Digivices."
    textbox_close_92
    flag_set_45            0xACA
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A2C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC18    ;= "There used to be a fair number of Tamers here. However there's only a single Rookie Tamer left now. You're curious as to what happened to the other Tamers? I'm pretty sure they left to join the remaining Tamer Union. It seems they left to help fight off the Selectors. Last I heard, they were headed to Palace Laboratory."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1A8C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC19    ;= "...Hm? If you're going to Limit Valley, it's not that way, you know? There's another exit close to the DigiPort. That exit connects to Register Jungle. And if you continue forward, you'll end up in Limit Valley. However, it'll be impossible to pass unless you're a Tamer."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1AEC:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC8D    ;= "If you're looking for that Rookie Tamer, they are not here anymore. Ever since you left, they were just in a constant state of unrest, And so we ended up firing them. What's up with the guards here? We better do something about this. You can't protect the world from its struggles just yet! You're just too young!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1B4C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC8E    ;= "You found our rookie, as well as Ace? I don't care for Ace, but our rookie sure got strong, huh? And it's thanks to you. Our rookie was really thrilled to meet someone of your caliber. He's got good sense as a Tamer, But he still has a lot to learn if he's gonna make it."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1BAC:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC8F    ;= "Oh? You finally earned a Tamer rank! So you had some battles over in the DigiColosseum, eh? Just as expected! Gaining ranks will be a breeze for you! I'm sure you'll continue rising in rank from here onwards!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1C0C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC90    ;= "What the? Since when did you reach Silver rank... ...What?! Ace and the rookie were there? At the DigiColosseum?? I can understand Ace being there, but.... I see, nevermind. Those two are off doing good things, and that's what matters."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1C6C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC91    ;= "So you've reached Gold Rank... That's no easy feat! What?! Your opponent was our rookie?! ...I see, and obviously you're the one who won. But they were strong, huh? I knew they've been improving..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1CCC:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xC92    ;= "I know that the Selectors attacked the DigiColosseum... I also heard that the Digimon and Tamers were kidnapped. Were our two there, as well?! I see, our rookie is safe... That's a relief... But I'm concerned about Ace... I can see him getting into a lot of trouble..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D2C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xE84    ;= "You're going to fight the Selectors? That's a big deal! But don't push yourself too hard, okay, ^P? Even the Gold rank Tamers were easily kidnapped, weren't they? Just do your best, and be sure to run when things get too much!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1D8C:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xEFC    ;= "Oh! If it isn't the savior of the Digital World!"
    textbox_close_92
    flag_set_45            0xB1F
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1DF4:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xEFD    ;= "You're entering the Legend Tamer battle? Look, I know you're a good Tamer, ^P, but... I can't really say YOU come to mind when I hear Legend Tamer. Very few Tamers in history have ever reached such a rank... It's a rank for Tamers who are basically living legends, you know?"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1E54:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x18D, 0xEFE    ;= "Whoa... You're a legit Legend Tamer...?! I really don't know how to even react to that. Whether to laugh or not, to be happy, surprised, or both. It's a weird feeling, having someone I know become a legend... ......... Anyway, congratulations! I really don't have anything else I can say."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L1EB4:
    set_handler_55         L1EC4
    run_handler_56
    exit_0
L1EC4:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 0, 0
    say_93                 0x16, 0x1A9, 0x714    ;= "It'll cost 300 bits to recover, is that okay?"
    textbox_close_92
    choice_110             1, 0, 2, 0x715, 0x716, 0x715, 0x715    ;= "Recover" | "Don't recover" | "Recover" | "Recover"
    if_var_21              L2168, 0, 0
    var_get_info_133       4, 1, -1
    if_var_21              L2134, 0x4001, 0x12C
    wait_frames_11         0xA
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_change_sprite_132 0, 0, 0x17E, 4, 0, 7, 2
    actor_place_77         0, -1, 0x6C, 0x1000, 0
    actor_set_pose_114     0x16, 1, 5, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1A9, 0x719    ;= "Okay! Here goes!"
    textbox_close_92
    spawn_slot_22          0, L21C0
    wait_frames_11         0x5A
    slot_stop_26           0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    party_heal_138
    say_93                 0, 0, 0x71A    ;= "Your Digimon's HP and MP were fully restored!"
    textbox_close_92
    give_bits_122          -300
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1A9, 0x725    ;= "Thank you for your patronage! Please come again!"
    textbox_close_92
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         5
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    jump_5                 L2168
L2134:
    textbox_open_90        0, 0, 0
    say_93                 0x16, 0x1A9, 0x717    ;= "You don't have enough bits!"
    say_93                 0x16, 0x1A9, 0x718    ;= "That's too bad. Come back again when you have enough."
    textbox_close_92
L2168:
    if_var_21              L219C, 0, 1
    textbox_open_90        0, 0, 0
    say_93                 0x16, 0x1A9, 0x718    ;= "That's too bad. Come back again when you have enough."
    textbox_close_92
L219C:
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L21C0:
    obj_create_at_point_128 0, 0x9E7, 0, 0x6C, 0xE, 0, 0xA, 2, 0
    sound_play_43          0x80    ;= "se360"
    wait_frames_11         0x5A
    exit_0
L21FC:
    set_handler_55         L220C
    run_handler_56
    exit_0
L220C:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    if_flag_47             L2C74, 0xA8D, 1
    if_flag_47             L2268, 0xA97, 1
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x78E    ;= "Yer really somethin' else! I don't have anythin' left to give you!"
    textbox_close_92
L2268:
    if_flag_47             L2C74, 0xA97, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x76D    ;= "You've brought me some Spare Plates?? I've been waiting excitedly! I'll gladly take 'em off yer hands!"
    textbox_close_92
    sound_play_43          7    ;= "se008"
    sound_wait_44          7    ;= "se008"
    plates_hand_in_139
    if_plates_below_137    L22E8, 0x3E8, 0, 1
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x76E    ;= "So far, you've given me a total of... ^0 Plates!"
    textbox_close_92
L22E8:
    if_plates_below_137    L2328, 5, 0, 1
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x771    ;= "Yer goal is 5 Plates, you're still short by ^1, y'know? I look forward to receivin' more, so work hard out there!"
    textbox_close_92
    jump_5                 L23BC
L2328:
    if_flag_47             L23BC, 0xA8E, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x76F    ;= "You've cleared yer target of givin' me 5 Plates! Take this here thing as a reward! Take good care of it!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          4, 1    ;= "Medicine Ω"
    say_93                 0, 0, 0x770    ;= "Obtained an item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0xA8E
L23BC:
    if_plates_below_137    L241C, 0x14, 0, 1
    if_flag_47             L2414, 0xA8E, 1
    if_flag_47             L2414, 0xA8F, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x774    ;= "Yer goal is 20 Plates, you're still short by ^1, y'know? I look forward to receivin' more, so work hard out there!"
    textbox_close_92
L2414:
    jump_5                 L24B0
L241C:
    if_flag_47             L24B0, 0xA8F, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x772    ;= "You've cleared yer target of givin' me 20 Plates! Take this here thing as a reward! Take good care of it!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0xDA, 1    ;= "Rice Cake Ring"
    say_93                 0, 0, 0x773    ;= "Obtained an Equipable item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0xA8F
L24B0:
    if_plates_below_137    L2510, 0x28, 0, 1
    if_flag_47             L2508, 0xA8F, 1
    if_flag_47             L2508, 0xA90, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x777    ;= "Yer goal is 40 Plates, you're still short by ^1, y'know? I look forward to receivin' more, so work hard out there!"
    textbox_close_92
L2508:
    jump_5                 L25A4
L2510:
    if_flag_47             L25A4, 0xA90, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x775    ;= "You've cleared yer target of givin' me 40 Plates! Take this here thing as a reward! Take good care of it!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x1D, 1    ;= "Assassin Knife"
    say_93                 0, 0, 0x776    ;= "Obtained an Equipable item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0xA90
L25A4:
    if_plates_below_137    L2604, 0x3C, 0, 1
    if_flag_47             L25FC, 0xA90, 1
    if_flag_47             L25FC, 0xA91, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x77A    ;= "Yer goal is 60 Plates, you're still short by ^1, y'know? I look forward to receivin' more, so work hard out there!"
    textbox_close_92
L25FC:
    jump_5                 L2698
L2604:
    if_flag_47             L2698, 0xA91, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x778    ;= "You've cleared yer target of givin' me 60 Plates! Take this here thing as a reward! Take good care of it!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0xDB, 1    ;= "Pure Ring"
    say_93                 0, 0, 0x779    ;= "Obtained an Equipable item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0xA91
L2698:
    if_plates_below_137    L26F8, 0x50, 0, 1
    if_flag_47             L26F0, 0xA91, 1
    if_flag_47             L26F0, 0xA92, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x77D    ;= "Yer goal is 80 Plates, you're still short by ^1, y'know? I look forward to receivin' more, so work hard out there!"
    textbox_close_92
L26F0:
    jump_5                 L278C
L26F8:
    if_flag_47             L278C, 0xA92, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x77B    ;= "You've cleared yer target of givin' me 80 Plates! Take this here thing as a reward! Take good care of it!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0xDC, 1    ;= "Master Ring"
    say_93                 0, 0, 0x77C    ;= "Obtained an Equipable item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0xA92
L278C:
    if_plates_below_137    L27EC, 0x64, 0, 1
    if_flag_47             L27E4, 0xA92, 1
    if_flag_47             L27E4, 0xA93, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x780    ;= "Yer goal is 100 Plates, you're still short by ^1, y'know? I look forward to receivin' more, so work hard out there!"
    textbox_close_92
L27E4:
    jump_5                 L2880
L27EC:
    if_flag_47             L2880, 0xA93, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x77E    ;= "You've cleared yer target of givin' me 100 Plates! Take this here thing as a reward! Take good care of it!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0xDD, 1    ;= "Lucky Ring"
    say_93                 0, 0, 0x77F    ;= "Obtained an Equipable item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0xA93
L2880:
    if_plates_below_137    L28E0, 0xFA, 0, 1
    if_flag_47             L28D8, 0xA93, 1
    if_flag_47             L28D8, 0xA94, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x783    ;= "Yer goal is 250 Plates, you're still short by ^1, y'know? I look forward to receivin' more, so work hard out there!"
    textbox_close_92
L28D8:
    jump_5                 L2974
L28E0:
    if_flag_47             L2974, 0xA94, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x781    ;= "You've cleared yer target of givin' me 250 Plates! Take this here thing as a reward! Take good care of it!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x1E, 1    ;= "Ninja Sword"
    say_93                 0, 0, 0x782    ;= "Obtained an Equipable item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0xA94
L2974:
    if_plates_below_137    L29D4, 0x190, 0, 1
    if_flag_47             L29CC, 0xA94, 1
    if_flag_47             L29CC, 0xA95, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x786    ;= "Yer goal is 400 Plates, you're still short by ^1, ya know? I look forward to receivin' more, so work hard out there!"
    textbox_close_92
L29CC:
    jump_5                 L2A68
L29D4:
    if_flag_47             L2A68, 0xA95, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x784    ;= "You've cleared yer target of givin' me 400 Plates! Take this here thing as a reward! Take good care of it!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x1F, 1    ;= "Millionaire Dagger"
    say_93                 0, 0, 0x785    ;= "Obtained an Equipable item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0xA95
L2A68:
    if_plates_below_137    L2AC8, 0x226, 0, 1
    if_flag_47             L2AC0, 0xA95, 1
    if_flag_47             L2AC0, 0xA96, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x789    ;= "Yer goal is 550 Plates, you're still short by ^1, ya know? I look forward to receivin' more, so work hard out there!"
    textbox_close_92
L2AC0:
    jump_5                 L2B5C
L2AC8:
    if_flag_47             L2B5C, 0xA96, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x787    ;= "You've cleared yer target of givin' me 550 Plates! Take this here thing as a reward! Take good care of it!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0xA1, 1    ;= "Tentacle Guard"
    say_93                 0, 0, 0x788    ;= "Obtained an Equipable item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0xA96
L2B5C:
    if_plates_below_137    L2BBC, 0x2BC, 0, 1
    if_flag_47             L2BB4, 0xA96, 1
    if_flag_47             L2BB4, 0xA97, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x78D    ;= "Yer goal is 700 Plates, you're still short by ^1, ya know? I look forward to receivin' more, so work hard out there!"
    textbox_close_92
L2BB4:
    jump_5                 L2C74
L2BBC:
    if_flag_47             L2C74, 0xA97, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x78A    ;= "You've cleared yer target of givin' me 700 Plates! Take this here thing as a reward! Take good care of it!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x20, 1    ;= "Octomon Shooter"
    say_93                 0, 0, 0x78B    ;= "Obtained an Equipable item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x78C    ;= "Whoaaa! I concede! You've collected a whole ton've plates! I've given ya everything I can, I've got no more rewards!"
    textbox_close_92
    flag_set_45            0xA97
L2C74:
    if_flag_47             L2CB0, 0xA8D, 0
    textbox_open_90        0, 2, 0
    say_93                 0x17, 0x1AC, 0x76C    ;= "Yo! Thanks for comin'! The name's Octomon! Got any 'Spare Plates'? I'll take 'em right off yer hands! What's that? Ya don't know what 'Spare Plates' are...? Well, y'know, when you repair plates back at the DigiLab, If ya already got that plate, ya don't need it anymore, right? Since ya can't put it into the Evolution Tree, after all. So it gets put into your Digivice's 'Consumables' section. But isn't it a waste to leave them plates there collectin' dust?! So what I do is I take those unneeded plates off ya hands! Not for free, of course, I'll be sure to offer compensation! Sounds like a good deal, eh? That way we'll both be happy♪ So then let's get started... Have ya got 5 Spare Plates?"
    textbox_close_92
    flag_set_45            0xA8D
L2CB0:
    actor_set_pose_114     0x17, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L2CD4:
    set_handler_55         L2CE4
    run_handler_56
    exit_0
L2CE4:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    if_flags_all_48        L2D4C, 4, 0x474, 1, 0x475, 1, 0x476, 1, 0x477, 1
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x793    ;= "I think you've given me all the passwords that you can. You really did your research, ^P. Great job!"
    textbox_close_92
L2D4C:
    if_flags_any_49        L321C, 4, 0x474, 0, 0x475, 0, 0x476, 0, 0x477, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x794    ;= "Do you know any secret passwords? If you tell me some, I might give you something good!"
    textbox_close_92
    choice_110             1, 0, 1, 0x796, 0x797, 0x796, 0x795    ;= "Yes" | "No" | "Yes" | "Give a password?"
    if_var_21              L321C, 0, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x798    ;= "Okay, then tell me the password you know."
    textbox_close_92
    password_screen_181    1
    if_var_21              L2E2C, 1, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A1    ;= "......Huh? I guess that counts as a password, too, but... That one's best kept as your own little secret, don't you think?"
    textbox_close_92
L2E2C:
    if_var_21              L2F28, 1, 1
    if_flag_47             L2E70, 0x474, 1
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A3    ;= "While that password's correct, you've already given it to me. Why don't you try getting another password and see if that works?"
    textbox_close_92
L2E70:
    if_flag_47             L2F28, 0x474, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x799    ;= "Whaaa-?! You're pretty good...! Where'd you come across this password?? Then in exchange for that password, take this!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x3AE, 1    ;= "Blue USB"
    say_93                 0, 0, 0x79A    ;= "Obtained a key item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x474
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A2    ;= "Take that USB and go to the DigiBase, Be sure to check out the Quest PC in the Private Room! You should receive a new, special request♪"
    textbox_close_92
L2F28:
    if_var_21              L3024, 1, 2
    if_flag_47             L2F6C, 0x475, 1
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A3    ;= "While that password's correct, you've already given it to me. Why don't you try getting another password and see if that works?"
    textbox_close_92
L2F6C:
    if_flag_47             L3024, 0x475, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x79B    ;= "Whaaa-?! How'd you know that?! That password is super rare, you know?! Then in exchange for that password, take this!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x3AF, 1    ;= "Black USB"
    say_93                 0, 0, 0x79C    ;= "Obtained a key item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x475
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A2    ;= "Take that USB and go to the DigiBase, Be sure to check out the Quest PC in the Private Room! You should receive a new, special request♪"
    textbox_close_92
L3024:
    if_var_21              L3120, 1, 3
    if_flag_47             L3068, 0x476, 1
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A3    ;= "While that password's correct, you've already given it to me. Why don't you try getting another password and see if that works?"
    textbox_close_92
L3068:
    if_flag_47             L3120, 0x476, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x79D    ;= "Whaaa-?! How'd you find that out?! That password should have been very difficult to find... Then in exchange for that password, take this!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x3B0, 1    ;= "Red USB"
    say_93                 0, 0, 0x79E    ;= "Obtained a key item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x476
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A2    ;= "Take that USB and go to the DigiBase, Be sure to check out the Quest PC in the Private Room! You should receive a new, special request♪"
    textbox_close_92
L3120:
    if_var_21              L321C, 1, 4
    if_flag_47             L3164, 0x477, 1
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A3    ;= "While that password's correct, you've already given it to me. Why don't you try getting another password and see if that works?"
    textbox_close_92
L3164:
    if_flag_47             L321C, 0x477, 0
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x79F    ;= "Whaaa-!? You really did it♪ You've gotta be pretty skilled to find THAT password! Then in exchange for that password, take this!"
    textbox_close_92
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x3B1, 1    ;= "Yellow USB"
    say_93                 0, 0, 0x7A0    ;= "Obtained a key item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    flag_set_45            0x477
    textbox_open_90        0, 2, 0
    say_93                 0x18, 0x246, 0x7A2    ;= "Take that USB and go to the DigiBase, Be sure to check out the Quest PC in the Private Room! You should receive a new, special request♪"
    textbox_close_92
L321C:
    actor_set_pose_114     0x18, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L3240:
    set_handler_55         L324C
    exit_0
L324C:
    call_6                 L34E8
    map_unload_51          0
    warp_70                0x1A, 2, 0    ;= "Tamer Town, map 1202"
L326C:
    set_handler_55         L3278
    exit_0
L3278:
    call_6                 L34E8
    map_unload_51          0
    warp_70                0x4E, 2, 0    ;= "Pallet Amazon, map 2187"
L3298:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L32B0:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L3350, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L3330, 0, 0
    digireport_175         1
    jump_5                 L3338
L3330:
    digireport_175         0
L3338:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L3350:
    wait_frames_11         0
    jump_1                 L32B0
L3360:
    set_handler_55         L336C
    exit_0
L336C:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L33B0, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L33C0
L33B0:
    control_on_57
    set_handler_55         0
    ret_7
L33C0:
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
    spawn_slot_22          0, L63B4
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L34E8
    if_flag_47             L34C0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L34C0:
    if_flag_47             L34E8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L34E8:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L3504:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L3538:
    set_handler_55         L3544
    exit_0
L3544:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L3AD4, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L3A0C, 0x577, 1
    if_flag_47             L3A0C, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L3A0C:
    if_flag_47             L3AAC, 0x453, 0    ;= "story finished"
    if_flag_47             L3A44, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L3A44:
    if_flag_47             L3A6C, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3A6C:
    if_flag_47             L3A94, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L3A94:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L3AAC:
    if_flag_47             L3AD4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L3AD4:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L3AF8:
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
    if_var_21              L3BE4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3BE4:
    if_var_21              L3C20, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3C20:
    if_var_21              L3D18, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4D3C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L4844
L3D18:
    set_handler_55         0
    ret_7
L3D24:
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
    if_var_21              L3E10, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3E10:
    if_var_21              L3FE0, 0x5000, -1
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
    spawn_slot_22          0, L4D7C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3FB0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3F88, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3F88:
    if_flag_47             L3FB0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3FB0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4844
L3FE0:
    set_handler_55         0
    ret_7
L3FEC:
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
    if_var_21              L40D8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L40D8:
    if_var_21              L42A8, 0x5000, -1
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
    spawn_slot_22          0, L4DBC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4278, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4250, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4250:
    if_flag_47             L4278, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4278:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4844
L42A8:
    set_handler_55         0
    ret_7
L42B4:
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
    if_var_21              L43A0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L43A0:
    if_var_21              L4570, 0x5000, -1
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
    spawn_slot_22          0, L4DFC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4540, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L4518, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4518:
    if_flag_47             L4540, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4540:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4844
L4570:
    set_handler_55         0
    ret_7
L457C:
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
    if_var_21              L4668, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L4668:
    if_var_21              L4838, 0x5000, -1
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
    spawn_slot_22          0, L4DFC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L4808, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L47E0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L47E0:
    if_flag_47             L4808, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4808:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L4844
L4838:
    set_handler_55         0
    ret_7
L4844:
    var_set_19             1, 0
    music_save_97
    if_var_21              L487C, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L487C:
    if_var_21              L48A4, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L48A4:
    field_screen_153       0, 0
    if_var_21              L48F0, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L48F0:
    if_var_21              L4950, 1, 0
    if_flag_47             L4928, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L4928:
    if_flag_47             L4950, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L4950:
    if_var_21              L4978, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L4978:
    if_var_21              L49A0, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L49A0:
    if_var_21              L49C8, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L49C8:
    if_var_21              L49F0, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L49F0:
    if_var_21              L4A18, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L4A18:
    if_var_21              L4A40, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L4A40:
    if_var_21              L4A68, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L4A68:
    if_var_21              L4A90, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L4A90:
    if_var_21              L4AB8, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L4AB8:
    if_var_21              L4AE0, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L4AE0:
    if_var_21              L4B08, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L4B08:
    if_var_21              L4B30, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L4B30:
    if_var_21              L4B58, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L4B58:
    if_var_21              L4B80, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L4B80:
    if_var_21              L4BA8, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L4BA8:
    if_var_21              L4BD0, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L4BD0:
    if_var_21              L4BF8, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L4BF8:
    if_var_21              L4C20, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L4C20:
    if_var_21              L4C48, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L4C48:
    if_var_21              L4C70, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L4C70:
    if_var_21              L4C98, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L4C98:
    if_var_21              L4CC0, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L4CC0:
    if_var_21              L4CE8, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L4CE8:
    if_var_21              L4D10, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L4D10:
    if_var_21              L4D38, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L4D38:
    ret_7
L4D3C:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4D7C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4DBC:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4DFC:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4E3C:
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
L4F14:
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
L4FEC:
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
L50C4:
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
L519C:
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
L5274:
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
L534C:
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
L5424:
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
L54FC:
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
L55D4:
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
L56AC:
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
L5784:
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
L585C:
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
L59F0:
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
L5B84:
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
    spawn_slot_22          0, L5C80
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5C80:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5CBC:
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
    spawn_slot_22          0, L5DB8
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5DB8:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5DF4:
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
    spawn_slot_22          0, L605C
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L605C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L6098:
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
    spawn_slot_22          0, L6300
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L6300:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L633C:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L6378:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L63B4:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L6404:
    exit_0
.data
.points  ; id, x, y
    .point 108, 352, 400
    .point 107, 256, 192
    .point 106, 416, 192
    .point 105, 128, 256
    .point 104, 384, 384
    .point 103, 256, 544
    .point 102, 208, 600
    .point 101, 240, 616
    .point 100, 208, 632
    .point 0, 416, 144
    .point 1, 96, 704
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  496, 120,  465, 136,  432, 120,  464, 104
    .area 1,  80, 728,  49, 744,  16, 728,  48, 712
    .area 2,  320, 240,  304, 248,  272, 232,  288, 224
    .area 3,  224, 640,  208, 648,  176, 632,  192, 624
