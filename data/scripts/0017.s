; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5860, 0x58F8, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x15, 0, 0
    music_volume_95        0x3C
    music_play_41          9    ;= "bm101: maps 1040 to 1043"
    menu_script_69         L27B8
    if_flag_47             L0080, 0x44E, 1    ;= "story part 1"
    if_flag_47             L0080, 0x48B, 0
    call_6                 L00C0
L0080:
    if_flag_47             L00B8, 0x452, 1    ;= "story part 5"
    if_flag_47             L00B8, 0x539, 1
    if_flag_47             L00B8, 0x53A, 0
    call_6                 L0714
L00B8:
    goto_10                L26F0
L00C0:
    layers_show_88         3, 0x1F
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 9, 0x184, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6D, 0, 0xA, 0x183, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 0xB, 0x182, 5, 0, 7, 2, 0, 0, 0
    flag_set_45            0x48B
    control_off_58
    camera_set_72          0, 0, 0, 0
    image_show_68          1, 0, 6, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_frame_79     9, 0x29, -1, 0
    actor_wait_anim_80     9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x184, 0x12    ;= "Heeey!"
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    actor_set_frame_79     0xB, 0x28, -1, 0
    actor_wait_anim_80     0xB, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x182, 0x13    ;= "Hiroyukiii!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_frame_79     0xA, 0x2A, -1, 0
    actor_wait_anim_80     0xA, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, 5, 0
    say_93                 0xA, 0x183, 0x14    ;= "Big bro?! Where are youuu?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 5, 0
    actor_place_77         8, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_place_77         9, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     0xB, 1, 1, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x184, 0x15    ;= "Doesn't look like Hiroyuki's around here, does it? I guess he really did go over to that hill."
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_place_77         0xA, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        0xA, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    actor_wait_anim_80     9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x184, 0x16    ;= "Hey, Yui, wait for me!"
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_place_77         9, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_remove_83        9, 0
    actor_place_77         0xB, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 7, 0
    wait_frames_11         0x1E
    actor_emote_81         0xB, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x182, 0x17    ;= "W-wow... I-It's pitch black out there... That Hiroyuki really is just a troublemaker..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    actor_place_77         0xB, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_remove_83        0xB, 0
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_frames_11         0x2D
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    image_show_68          1, 0, -1, 0
    music_play_41          -1    ;= "stop"
    wait_frames_11         5
    music_volume_95        -1
    map_unload_51          0
    warp_70                0x12, 0x64, 0    ;= "map 1044"
    ret_7
L0714:
    layers_show_88         3, 0x1F
    control_off_58
    image_show_68          1, 0, 0x10, 0
    var_set_19             0, 0
    actor_spawn_53         0x85, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x85, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x85, 0, 0xA, 0x182, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x85, 0, 0xB, 0x183, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x85, 0, 0xC, 0x184, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x85, 0, 0xD, 0x1A4, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    actor_show_177         0, 8, 0
    actor_show_177         0, 9, 0
    actor_show_177         0, 0xA, 0
    actor_show_177         0, 0xB, 0
    actor_show_177         0, 0xC, 0
    actor_show_177         0, 0xD, 0
    actor_shadow_134       0, 8, 0
    actor_shadow_134       0, 9, 0
    actor_shadow_134       0, 0xA, 0
    actor_shadow_134       0, 0xB, 0
    actor_shadow_134       0, 0xC, 0
    actor_shadow_134       0, 0xD, 0
    flag_set_45            0x53A
    flag_clear_46          0x452    ;= "story part 5"
    flag_set_45            0x453    ;= "story finished"
    camera_set_72          0, 0, 0, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    sound_play_43          0x78    ;= "se352"
    sound_wait_44          0x78    ;= "se352"
    spawn_slot_22          0, L2538
    wait_frames_11         0x78
    spawn_slot_22          1, L25F0
    actor_show_177         0, 0xC, 1
    actor_shadow_134       0, 0xC, 1
    slot_wait_27           1
    actor_place_77         0xC, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x7E, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 1, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L25F0
    actor_show_177         0, 0xB, 1
    actor_shadow_134       0, 0xB, 1
    slot_wait_27           1
    actor_place_77         0xB, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x7C, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x67D    ;= "Are you alright, Yui? You're not feeling unwell, are you?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_set_frame_79     0xB, 0x29, -1, 0
    actor_wait_anim_80     0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x67E    ;= "I was a little scared while travelling on the Digiship, but... I'm okay now. Thanks, Takuto."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     0xC, 0x2C, -1, 0
    wait_frames_11         0x78
    actor_set_pose_114     0xC, 1, 7, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0xC, 0x28, -1, 0
    actor_wait_anim_80     0xC, 0
    actor_set_pose_114     0xC, 1, 7, 0
    spawn_slot_22          1, L25F0
    actor_show_177         0, 0xA, 1
    actor_shadow_134       0, 0xA, 1
    slot_wait_27           1
    wait_frames_11         0xF
    actor_set_frame_79     0xA, 0x2C, -1, 0
    actor_wait_anim_80     0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xC, 1, 1, 0
    actor_set_pose_114     0xB, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x67F    ;= "Feels like it's been forever since we were last here, doesn't it?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xA, 1, 5, 0
    wait_frames_11         0x1E
    actor_place_77         0xA, -1, 0x79, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x7A, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L25F0
    actor_show_177         0, 9, 1
    actor_shadow_134       0, 9, 1
    slot_wait_27           1
    actor_set_frame_79     9, 0x28, -1, 0
    actor_wait_anim_80     9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x680    ;= "Hah ha! Doesn't it feel like we went on this huge awesome adventure?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xA, 2, 0
    actor_emote_81         0xB, 2, 0
    actor_emote_81         0xC, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x681    ;= "No, it doesn't 'feel' like it... We were definitely thrown into a BIG adventure."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x682    ;= "You were the one that dragged everyone into this, brother. You can't just talk so casually about it!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    wait_frames_11         0x78
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0x1E
    actor_place_77         9, -1, 0x79, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 1, 0
    spawn_slot_22          1, L25F0
    actor_show_177         0, 8, 1
    actor_shadow_134       0, 8, 1
    slot_wait_27           1
    actor_place_77         8, -1, 0x79, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L25F0
    actor_show_177         0, 0xD, 1
    actor_shadow_134       0, 0xD, 1
    slot_wait_27           1
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1A4, 0x683    ;= "Thanks for everything, everyone♪ Is everyone here? You're not feeling unwell or anything?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x684    ;= "We're all fine! Thanks for bringing us here!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1A4, 0x685    ;= "Don't mention it! It's us who should be thanking you. You're the ones who came and saved everyone. We want to thank you all, from the bottom of our hearts."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x686    ;= "Awww, it was nothing! Seriously, you're embarrassing me... Nyehehehe...♪"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x687    ;= "You're not the one they're thanking, idiot! ...Well I guess, in a way, they are. After all, if it weren't for you, none of this would have happened. We would have never crossed over to the Digital World. So I guess you did play... a SMALL role in helping the Digimon."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x688    ;= "(gulp)... Somehow, you praising me is scarier than you being angry..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xB, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    actor_set_pose_114     0xB, 1, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xB, 0x2A, -1, 0
    actor_wait_anim_80     0xB, 0
    actor_set_pose_114     0xB, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x689    ;= "......................... Hey, Patamon...? Weren't we in the Digital World for a long time...? Then how come the festival from the night we left is still going on...?"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     8, 0x2E, -1, 0
    actor_set_frame_79     0xA, 0x2C, -1, 0
    actor_set_frame_79     0xB, 0x2A, -1, 0
    actor_set_frame_79     0xC, 0x29, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x28, -1, 0
    actor_wait_anim_80     9, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x68A    ;= "How foolish of you, Yui... They're all waiting for my return, of course! ...Just kidding! Yahoo! I can't wait to eat grilled squid!♪"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xD, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1A4, 0x68B    ;= "Oops, I guess I forgot to tell you... Time passes a lot faster in the Digital World than the Real World. That's why all that time you spent working hard in our world... only translates to a short time passing in your world."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xC, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x68C    ;= "So it's like a digital version of the 'Dragon Palace' fairytale, but in reverse? Time passes in the Digital World but not here?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x68D    ;= "Wait, doesn’t the hero in that story get a magic box or something? It keeps him young, but I don't need that. Maybe Asuka can have it!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x68E    ;= "I think you need it more, big bro. If opening it turns you old like the hero in the story, maybe you'll mature a little!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x68F    ;= "... Honestly, it wouldn't make a difference. Old or young, Hiroyuki will always stay the same."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1A4, 0x690    ;= "Well, I had better start heading back to the Digital World, ok? If the people here see a Digimon, it'll cause a commotion. I have to return this Digiship to the Bandits, too..."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x691    ;= "........................... Hey... Patamon? If anything happens again... ........................... No, it's nothing, forget I said anything. The Digital World is at peace, now, anyhow..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x692    ;= "Could you thank everyone back at the DigiBase for us? Tell them we had a lot of fun in the Digital World, too!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x693    ;= "Me too! Tell them that I hope they're all doing well..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x694    ;= "Gatomon, Renamon, Terriermon... It's too bad we didn't get to say a proper goodbye... Could you thank them for us?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1A4, 0x695    ;= "Wha...? Oh, um... sure! Well, see ya!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    spawn_slot_22          1, L25F0
    actor_remove_83        0xD, 0
    slot_wait_27           1
    sound_play_43          0x77    ;= "se351"
    wait_frames_11         0x1E
    var_set_19             0, 2
    wait_frames_11         0x78
    slot_stop_26           0
    slot_stop_26           1
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0, 0x1A4, 0x696    ;= "Hey, uh... ^P...? Everyone's saying goodbye as if we'll never meet again, but... If you just send an email to the DigiBase, we can come get you. So be sure to come back to the Digital World and play with us again! We'll be looking forward to seeing you all, ok..?♪"
    textbox_close_92
    wait_frames_11         0xF
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x364, 1    ;= "ＤigiBase Address"
    say_93                 0, 0, 0x697    ;= "Obtained a key item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        0x3C
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x698    ;= "Huh...? Wait, seriously?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x699    ;= "That's a relief... I thought we'd be parting ways with the Digimon for good..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x69A    ;= "Me too. But if we're able to go back any time... Then I'd like to go back again soon!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x69B    ;= "But next time, maybe we should leave Hiroyuki behind..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0x3C
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x69C    ;= "Now that that's sorted, I'm starving! It's a festival isn't it? We haven't eaten a thing yet!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x69D    ;= "Time to eat up! Festival food! Festival food!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_place_77         9, -1, 0x81, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_remove_83        9, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         0xA, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x78, 0x2000, 0
    actor_place_77         0xA, -1, 0x79, 0x2000, 0
    actor_place_77         0xB, -1, 0x7F, 0x2000, 0
    actor_place_77         0xC, -1, 0x80, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x69E    ;= "Hey, big bro, wait for me! Don't go off on your own again!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         0xB, -1, 0x81, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_remove_83        0xB, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x69F    ;= "Ah! Wait for me! Yuiiiiiiiii...!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_place_77         0xC, -1, 0x82, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x84, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_remove_83        0xC, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_emote_81         8, 1, 0
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xA, 0x29, -1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     8, 0x30, -1, 0
    wait_frames_11         0xB4
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0x2D
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6A0    ;= "Hey, ^P? Let's keep this between us, but..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6A1    ;= "When I heard that a shooting star had landed behind the mountain, I didn't really believe it. But... I couldn't help myself from quietly making a wish. And... I wished for something exciting to happen to us."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_place_77         0xA, -1, 0x81, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6A2    ;= "I guess sometimes wishes do come true, don't they...?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_place_77         0xA, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        0xA, 0
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x82, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x84, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_remove_83        8, 0
    screen_fade_86         1, 3, 0xB4
    spawn_slot_22          2, L262C
    sound_play_43          0x5C    ;= "se324"
    wait_frames_11         0x5A
    sound_play_43          0x276C    ;= "stop se324"
    sound_play_43          0x5D    ;= "se325"
    wait_frames_11         0x28
    sound_play_43          0x66    ;= "se334"
    wait_frames_11         0x1E
    wait_fade_87           3
    slot_stop_26           2
    image_show_68          0, 0, 0x82, 0xD
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    wait_frames_11         0x78
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    image_show_68          0, 0, -1, 0
    image_show_68          0, 1, 0x12, 0xF
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    choice_110             0, 1, 1, 0x6A4, 0x6A5, 0x6A4, 0x6A3    ;= "Yes" | "No" | "Yes" | "Save clear data?"
    if_var_21              L2478, 1, 0
    flag_set_45            0x99    ;= "the save was made in a scene of the story"
    flag_set_45            0x9A    ;= "loading the save starts script 0012"
    save_game_189          0
L2478:
    if_var_21              L24D0, 1, 1
    choice_110             0, 2, 1, 0x6A7, 0x6A8, 0x6A7, 0x6A6    ;= "Actually, I'll save." | "No, I don't want to save." | "Actually, I'll save." | "You will return to the title screen. Are you sure about not saving?"
    if_var_21              L24D0, 2, 0
    flag_set_45            0x99    ;= "the save was made in a scene of the story"
    flag_set_45            0x9A    ;= "loading the save starts script 0012"
    save_game_189          0
L24D0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    wait_frames_11         5
    music_volume_95        -1
    layers_show_88         3, 0
    image_show_68          1, 0, -1, 0
    image_show_68          0, 1, -1, 0
    map_unload_51          0
    exit_0
L2538:
    obj_create_59          0, 0x9D9, 1, 0xB0, 0x68, 0xD, 0, 0x3C, 3, 0
L2564:
    parent_var_get_29      0, 0
    if_var_21              L25A0, 0, 0
    wait_frames_11         0x3C
    obj_set_anim_60        0, 0
    parent_var_set_28      0, 1
L25A0:
    if_var_21              L25B0, 0, 1
L25B0:
    if_var_21              L25DC, 0, 2
    obj_set_anim_60        2, 1
    obj_wait_anim_61
    obj_remove_100
    jump_2                 L25EC
L25DC:
    wait_frames_11         0
    jump_1                 L2564
L25EC:
    exit_0
L25F0:
    obj_create_at_point_128 0, 0x9D5, 0, 0x85, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L262C:
    music_volume_95        0x37
    wait_frames_11         0xC
    music_volume_95        0x32
    wait_frames_11         0xC
    music_volume_95        0x2D
    wait_frames_11         0xC
    music_volume_95        0x28
    wait_frames_11         0xC
    music_volume_95        0x23
    wait_frames_11         0xC
    music_volume_95        0x1E
    wait_frames_11         0xC
    music_volume_95        0x19
    wait_frames_11         0xC
    music_volume_95        0x14
    wait_frames_11         0xC
    music_volume_95        0xF
    wait_frames_11         0xC
    music_volume_95        0xA
    wait_frames_11         0xC
    music_volume_95        5
    wait_frames_11         0xC
    music_volume_95        0
    music_play_41          -1    ;= "stop"
    exit_0
L26F0:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L2708:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L27A8, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L2788, 0, 0
    digireport_175         1
    jump_5                 L2790
L2788:
    digireport_175         0
L2790:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L27A8:
    wait_frames_11         0
    jump_1                 L2708
L27B8:
    set_handler_55         L27C4
    exit_0
L27C4:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L2808, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L2818
L2808:
    control_on_57
    set_handler_55         0
    ret_7
L2818:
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
    spawn_slot_22          0, L580C
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L2940
    if_flag_47             L2918, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L2918:
    if_flag_47             L2940, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L2940:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L295C:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2990:
    set_handler_55         L299C
    exit_0
L299C:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L2F2C, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L2E64, 0x577, 1
    if_flag_47             L2E64, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L2E64:
    if_flag_47             L2F04, 0x453, 0    ;= "story finished"
    if_flag_47             L2E9C, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L2E9C:
    if_flag_47             L2EC4, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2EC4:
    if_flag_47             L2EEC, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L2EEC:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L2F04:
    if_flag_47             L2F2C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L2F2C:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L2F50:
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
    if_var_21              L303C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L303C:
    if_var_21              L3078, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3078:
    if_var_21              L3170, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L4194
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L3C9C
L3170:
    set_handler_55         0
    ret_7
L317C:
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
    if_var_21              L3268, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3268:
    if_var_21              L3438, 0x5000, -1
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
    spawn_slot_22          0, L41D4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3408, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L33E0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L33E0:
    if_flag_47             L3408, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3408:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3C9C
L3438:
    set_handler_55         0
    ret_7
L3444:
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
    if_var_21              L3530, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3530:
    if_var_21              L3700, 0x5000, -1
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
    spawn_slot_22          0, L4214
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L36D0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L36A8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L36A8:
    if_flag_47             L36D0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L36D0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3C9C
L3700:
    set_handler_55         0
    ret_7
L370C:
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
    if_var_21              L37F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L37F8:
    if_var_21              L39C8, 0x5000, -1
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
    spawn_slot_22          0, L4254
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3998, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3970, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3970:
    if_flag_47             L3998, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3998:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3C9C
L39C8:
    set_handler_55         0
    ret_7
L39D4:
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
    if_var_21              L3AC0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L3AC0:
    if_var_21              L3C90, 0x5000, -1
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
    spawn_slot_22          0, L4254
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L3C60, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L3C38, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3C38:
    if_flag_47             L3C60, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3C60:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L3C9C
L3C90:
    set_handler_55         0
    ret_7
L3C9C:
    var_set_19             1, 0
    music_save_97
    if_var_21              L3CD4, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L3CD4:
    if_var_21              L3CFC, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L3CFC:
    field_screen_153       0, 0
    if_var_21              L3D48, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L3D48:
    if_var_21              L3DA8, 1, 0
    if_flag_47             L3D80, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L3D80:
    if_flag_47             L3DA8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L3DA8:
    if_var_21              L3DD0, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L3DD0:
    if_var_21              L3DF8, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L3DF8:
    if_var_21              L3E20, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L3E20:
    if_var_21              L3E48, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L3E48:
    if_var_21              L3E70, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L3E70:
    if_var_21              L3E98, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L3E98:
    if_var_21              L3EC0, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L3EC0:
    if_var_21              L3EE8, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L3EE8:
    if_var_21              L3F10, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L3F10:
    if_var_21              L3F38, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L3F38:
    if_var_21              L3F60, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L3F60:
    if_var_21              L3F88, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L3F88:
    if_var_21              L3FB0, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L3FB0:
    if_var_21              L3FD8, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L3FD8:
    if_var_21              L4000, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L4000:
    if_var_21              L4028, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L4028:
    if_var_21              L4050, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L4050:
    if_var_21              L4078, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L4078:
    if_var_21              L40A0, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L40A0:
    if_var_21              L40C8, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L40C8:
    if_var_21              L40F0, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L40F0:
    if_var_21              L4118, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L4118:
    if_var_21              L4140, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L4140:
    if_var_21              L4168, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L4168:
    if_var_21              L4190, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L4190:
    ret_7
L4194:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L41D4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4214:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4254:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L4294:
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
L436C:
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
L4444:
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
L451C:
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
L45F4:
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
L46CC:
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
L47A4:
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
L487C:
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
L4954:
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
L4A2C:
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
L4B04:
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
L4BDC:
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
L4CB4:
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
L4E48:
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
L4FDC:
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
    spawn_slot_22          0, L50D8
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L50D8:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L5114:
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
    spawn_slot_22          0, L5210
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L5210:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L524C:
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
    spawn_slot_22          0, L54B4
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L54B4:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L54F0:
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
    spawn_slot_22          0, L5758
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L5758:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L5794:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L57D0:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L580C:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L585C:
    exit_0
.data
.points  ; id, x, y
    .point 133, 176, 104
    .point 132, 240, 160
    .point 131, 240, 184
    .point 130, 224, 144
    .point 129, 208, 152
    .point 128, 176, 120
    .point 127, 144, 136
    .point 126, 136, 132
    .point 125, 128, 128
    .point 124, 120, 124
    .point 123, 160, 128
    .point 122, 128, 112
    .point 121, 144, 120
    .point 120, 160, 112
    .point 110, 136, 100
    .point 107, 16, 120
    .point 106, 56, 140
    .point 105, 80, 152
    .point 109, 96, 120
    .point 104, 120, 132
    .point 108, 168, 84
    .point 103, 160, 112
    .point 102, 176, 120
    .point 101, 224, 144
    .point 100, 240, 160
.areas  ; id, then the x, y of 4 corners, clockwise
