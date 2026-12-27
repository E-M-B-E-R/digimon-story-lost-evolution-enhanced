; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0xC714, 0xC908, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xA, 0, 0
    music_play_41          8    ;= "bm100: DigiBase rooms"
    menu_script_69         L966C
    if_flag_47             L0078, 0x494, 0
    if_flag_47             L0078, 0x44E, 1    ;= "story part 1"
    call_6                 L0318
L0078:
    if_flag_47             L00B0, 0x452, 1    ;= "story part 5"
    if_flag_47             L00B0, 0x538, 1
    if_flag_47             L00B0, 0x539, 0
    call_6                 L59B8
L00B0:
    if_flag_47             L00E8, 0x453, 1    ;= "story finished"
    if_flag_47             L00E8, 0x542, 1
    if_flag_47             L00E8, 0x543, 0    ;= "got: Peacemaker"
    call_6                 L3CDC
L00E8:
    call_6                 L029C
    call_6                 L0118
    player_place_54        4, 0, 0
    call_6                 L9810
    goto_10                L95A4
L0118:
    if_flag_47             L0158, 0x494, 1
    actor_spawn_53         0x7B, L7F10, 0x12, 0x195, 5, 1, 7, 2, 0, 0, 0
L0158:
    if_flag_47             L0198, 0x494, 1
    actor_spawn_53         0x69, L8200, 0x13, 0x1A5, 1, 1, 7, 2, 0, 0, 0
L0198:
    if_flag_47             L01D8, 0x494, 1
    actor_spawn_53         0x74, L8970, 0x14, 0x1AA, 5, 1, 7, 2, 0, 0, 0
L01D8:
    if_flag_47             L0218, 0x4B9, 1    ;= "opens an entry of the tamer menu"
    actor_spawn_53         0x7E, L9124, 0x16, 0x1A7, 5, 1, 7, 2, 0, 0, 0
L0218:
    if_flag_47             L0258, 0x4FA, 1
    actor_spawn_53         0x7C, L91BC, 0x17, 0x181, 5, 1, 7, 2, 0, 0, 0
L0258:
    if_flag_47             L0298, 0x4FA, 1
    actor_spawn_53         0x80, L9384, 0x18, 0x182, 1, 1, 7, 2, 0, 0, 0
L0298:
    ret_7
L029C:
    area_trigger_52        0, L954C, 1, 0
    area_trigger_52        1, L75D8, 1, 0
    area_trigger_52        2, L7D94, 1, 0
    area_trigger_52        3, L9578, 1, 0
    area_trigger_52        4, L141C, 1, 0
    area_trigger_52        5, L2888, 1, 0
    ret_7
L0318:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x6E, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x181, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x66, 0, 0xA, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x67, 0, 0xB, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_spawn_53         0x68, 0, 0xD, 0x1AA, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_spawn_53         0x69, 0, 0xE, 0x1A5, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 1, 0
    flag_set_45            0x494
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    camera_set_72          0xA0, 0xDC, 0x2000, 0
    wait_camera_73         0
    actor_emote_81         9, 4, 0
    actor_emote_81         0xA, 4, 0
    actor_emote_81         0xB, 4, 0
    actor_emote_81         0xD, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xD, 0
    actor_place_77         9, -1, 0x6C, 0x1000, 0
    actor_place_77         0xA, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0xCA    ;= "You're late, ^P! We were getting bored of waiting."
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xD, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0xCB    ;= "Good morning, ^P! Did you hear the good news? We've found a DigiShip that seems usable!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x195, 0xCC    ;= "It's not far from here, at a place called Patch Prairie. Even though it's fairly close, it's not a place we often visit, Due to a lot of scary Digimon lurking around the place."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 7, 0
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x1AA, 0xCD    ;= "I'm sure they'll be fine. After all, Agumon had said earlier that ^P is a skilled Tamer, having defeated those Bandits."
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x1AA, 0xCE    ;= "Not to mention, the Digimon in that area are reasonably peaceful. With the experience they've racked up, I think they'll be fine♪"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    camera_look_at_74      0xE, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xE, 0
    actor_set_pose_114     0xE, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x1A5, 0xCF    ;= "About the DigiShip at Patch Prairie... It seems the ship was found and brought there by Sukamon. They decided to use it for a test flight and ended up crashing it. Left in pieces, its been all but forgotten since then."
    textbox_close_92
    actor_set_pose_114     0xE, 3, 3, 0
    camera_set_72          0xA0, 0xDC, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 1, 0
    say_93                 9, 0x181, 0xD0    ;= "The ship crashed...? Then what happened to the passengers?"
    textbox_close_92
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 5, 0
    say_93                 0xD, 0x1AA, 0xD1    ;= "They're still as lively as ever. They hang out just outside the DigiBase. Why don't you try talking to them some time?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0xD2    ;= "Hey, Terriermon... Did you find out anything about the Bandits?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x195, 0xD3    ;= "That's... well you see, because they have allies there, It seems they're on an island next to a place called South Bridge. Unfortunately our land of North Bridge isn't connected to it. The only way to reach South Bridge is by using a ship."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 1, 0
    say_93                 0xA, 0x182, 0xD4    ;= "I see... So a DigiShip really is necessary. This is just another problem we'll have to tackle, I guess."
    textbox_close_92
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0xD5    ;= "That's the spirit, Asuka! With an attitude like that, I'm sure everything will work out in the end!"
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x182, 0xD6    ;= "Don't act like its my problem alone! When we somehow manage to find that DigiShip... I'll hang you up on it like one of those mermaid figureheads!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    camera_set_72          0xD2, 0x96, 0x2000, 0
    wait_camera_73         0
    actor_spawn_53         0x71, 0, 0xF, 0x1A1, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xF, 3, 5, 0
    actor_place_77         0xF, -1, 0x72, 0x1000, 0
    camera_set_72          0xA0, 0xDC, 0x2000, 0
    wait_actor_idle_78     0xF, 0
    actor_set_pose_114     0xF, 3, 5, 0
    wait_camera_73         0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xF, 4, 5, 0
    say_93                 0xF, 0x1A1, 0xD7    ;= "Hmmm... It looks like the DigiLab isn't quite ready yet... Calumon's gonna take a final look at it, So it'll be a little longer before you're able to use it."
    textbox_close_92
    actor_set_pose_114     0xF, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x195, 0xD8    ;= "And I thought it'd already be good to go... that's too bad..."
    textbox_close_92
    actor_set_pose_114     0xB, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x1AA, 0xD9    ;= "And we've finally gotten an actual Tamer to come here, too... I really wanted to ask you to do some things only a Tamer could..."
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    camera_set_72          0x100, 0x11A, 0x2000, 0
    wait_camera_73         0
    actor_spawn_53         0x6D, 0, 0xC, 0x196, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 7, 0
    camera_set_72          0xA0, 0xDC, 0x2000, 0
    actor_place_77         0xC, -1, 0x6A, 0x1000, 0
    wait_camera_73         0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 3, 7, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_pose_114     0xE, 3, 3, 0
    actor_set_pose_114     0xF, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x196, 0xDA    ;= "Did I hear you guys saying you found a DigiShip?? It's in Patch Prairie? Isn't that not far from here? Then let's hurry and go find it!"
    textbox_close_92
    actor_set_pose_114     0xC, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0xDB    ;= "Yeah, we should go take a look- But wait, I have a question. Even if we do find it, how are we supposed to bring it back?"
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x1AA, 0xDC    ;= "That's no issue, if you just take a look at ^P's Digivice... All you need to do is input the address of the DigiShip into it. Then we will be able to bring the data back here to the DigiBase."
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 3, 5, 0
    actor_place_77         9, -1, 0x73, 0x1000, 0
    actor_place_77         0xA, -1, 0x73, 0x1000, 0
    actor_place_77         0xC, -1, 0x73, 0x1000, 0
    actor_place_77         0xF, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xF, 0
    actor_place_at_75      9, 0, -32, -32, 0, 0
    actor_place_at_75      0xA, 0, -32, -32, 0, 0
    actor_place_at_75      0xC, 0, -32, -32, 0, 0
    actor_place_at_75      0xF, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xF, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x195, 0xDD    ;= "Good luck, ^P!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         0xD, -1, 0x7C, 0x1000, 0
    actor_place_77         0xB, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x74, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 5, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 5, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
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
    warp_70                6, 0x73, 0    ;= "Entrance Room, map 1000"
    ret_7
L141C:
    if_flag_47             L1458, 0x44E, 1    ;= "story part 1"
    if_flag_47             L1458, 0x494, 1
    if_flag_47             L1458, 0x4CB, 0
    set_handler_55         L145C
    run_handler_56
L1458:
    exit_0
L145C:
    flag_set_45            0x4CB
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, -1, 0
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
    actor_set_pose_114     0x14, 3, 5, 0
    wait_frames_11         0xF
    camera_set_72          0xE2, 0xEA, 0x2000, 0
    wait_camera_73         0
    actor_emote_81         0x14, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x14, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xDE    ;= "Hey, ^P Wait a minute!"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_place_77         0, -1, 0x88, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_spawn_53         0x88, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         0x14, -1, 0x75, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 3, 0
    actor_place_77         8, -1, 0x77, 0x1000, 0
    wait_actor_idle_78     8, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xDF    ;= "I just had a brilliant idea! Why don't I make you your very own Farm Island♪"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 1, 0
    say_93                 0x14, 0x1AA, 0xE0    ;= "Within them you can raise Digimon in places called 'DigiFarms'. You can adjust the settings in order to raise better Digimon."
    textbox_close_92
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0x14, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xE1    ;= "Your Farm Island is very important so take care of it! If you use your Farm Island efficiently... Your Partner Digimon's stats will increase substantially!♪"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xE2    ;= "Alright now, ^P, Which Farm Island would you like?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
L1930:
    choice_110             2, 0, 4, 0xE3, 0xE4, 0xE5, 0xE3    ;= "'Volcano', best suited for raising Mythical Beast Digimon like Agumon." | "'Desert', best suited for raising Beast Digimon like Gabumon." | "'Tropics', best suited for raising Insect Digimon like Tentomon." | "'Volcano', best suited for raising Mythical Beast Digimon like Agumon."
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xE6    ;= "Your very first Farm Island is extremely important. Why don't you take a moment to carefully consider this?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    choice_110             1, 1, 1, 0xE8, 0xE9, 0xE8, 0xE7    ;= "This one's good!" | "Let me choose again!" | "This one's good!" | "Is this Farm Island OK?"
    if_var_21              L1A68, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xEB    ;= "Is that so? Alright then. Why don't you give your Farm Island a name?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    if_var_21              L1A30, 0, 0
    farm_create_154        0
L1A30:
    if_var_21              L1A48, 0, 1
    farm_create_154        1
L1A48:
    if_var_21              L1A60, 0, 2
    farm_create_154        8
L1A60:
    jump_2                 L1ACC
L1A68:
    if_var_21              L1AC4, 1, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xEA    ;= "Alright then, which Farm Island would you like?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
L1AC4:
    jump_1                 L1930
L1ACC:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    farm_rename_155        0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xEC    ;= "^0, huh? That's a great name♪ Alright, I'll go set it up for you, give me just a moment."
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         0x14, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x79, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_at_75      0x14, 1, -32, -32, 0, 0
    wait_actor_idle_78     0x14, 0
    wait_frames_11         0x3C
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0x3C
    actor_set_frame_79     8, 0x34, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0x3C
    actor_place_at_75      0x14, 5, 0x1C0, 0x130, 0, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 5, 0
    actor_place_77         0x14, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0x14, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xED    ;= "Thanks for waiting, ^P. Everything's ready to go now! Be sure to take a look at your DigiFarm soon, alright?♪"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_place_77         8, -1, 0x78, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_emote_81         0x14, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x14, 0
    actor_place_77         0x14, -1, 0x77, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 1, 0
    say_93                 0x14, 0x1AA, 0xEE    ;= "That reminds me, I have a special favor to give you. I'll call for three of my friends to join your Farm Island. Get along and raise them well, alright?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1AA, 0xEF    ;= "Alright, first up... It'd be great if you could give your new friends each a nickname."
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    camera_set_72          0x102, 0xC0, 0x1800, 0
    wait_camera_73         0
    if_var_21              L200C, 0, 0
    actor_spawn_53         0xAB, 0, 9, 0x5A, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
L200C:
    if_var_21              L2060, 0, 1
    actor_spawn_53         0xAB, 0, 9, 0x6D, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
L2060:
    if_var_21              L20B4, 0, 2
    actor_spawn_53         0xAB, 0, 9, 0x55, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
L20B4:
    actor_place_77         9, -1, 0xAC, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    if_var_21              L2174, 0, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A8, 0xF0    ;= "The name's ToyAgumon. I'm a Machine type Digimon. Nice to meet 'cha!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, 1    ;= "ToyAgumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
L2174:
    if_var_21              L21FC, 0, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x251, 0xF1    ;= "I'm an Angel type Digimon, the name's Kudamon! Glad to be workin' with ya!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xCA    ;= "next Digimon gets growth type 2"
    scan_rate_set_142      0x6D, 0x64    ;= "Kudamon"
    give_digimon_143       0x6D, 1    ;= "Kudamon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
L21FC:
    if_var_21              L2284, 0, 2
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x19A, 0xF2    ;= "Hello, my name is Palmon, and I'm a Plant type Digimon. It's very nice to meet you."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xCD    ;= "next Digimon gets growth type 5"
    scan_rate_set_142      0x55, 0x64    ;= "Palmon"
    give_digimon_143       0x55, 1    ;= "Palmon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
L2284:
    digimon_rename_144     0
    if_var_21              L22E8, 0, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A8, 0xF3    ;= "My nickname's ^0...? That's a good name! Alright then, I'll go hang out on your Farm Island!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L22E8:
    if_var_21              L2344, 0, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x251, 0xF4    ;= "My nickname's ^0, huh! What a great nickname! Alright, I'll be hanging around in your Farm Island if ya' need me!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L2344:
    if_var_21              L23A0, 0, 2
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x19A, 0xF5    ;= "^0...? That's a lovely name, thank you. Then, if you need me, I'll be staying at your Farm Island."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L23A0:
    actor_place_77         9, -1, 0xAB, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_remove_83        9, 0
    wait_frames_11         0xF
    actor_spawn_53         0xAB, 0, 9, 0x50, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAC, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1C0, 0xF6    ;= "My name... it's Dorumon.. I-I'm a Mythical Beast Digimon... N-nice to meet you..."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xC9    ;= "next Digimon gets growth type 1"
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 1    ;= "Dorumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    digimon_rename_144     0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1C0, 0xF7    ;= "^0...? T-That's a nice name... T-Then I'll be waiting for you at your Farm Island, OK...?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAB, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_remove_83        9, 0
    wait_frames_11         0xF
    actor_spawn_53         0xAB, 0, 9, 0x65, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAC, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x252, 0xF8    ;= "I'm Falcomon, a Bird type Digimon! I look forward to working with you!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xCC    ;= "next Digimon gets growth type 4"
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, 1    ;= "Falcomon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    digimon_rename_144     0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x252, 0xF9    ;= "My nickname's ^0?? That's not bad at all! OK, I'm off to your Farm Island! See you there!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAB, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_remove_83        9, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 1, 0
    say_93                 0x14, 0x1AA, 0xFA    ;= "If you just open up the 'Digimon List' in the DigiFarm... You can move each Digimon around to your heart's content. Or you can add them to your party, and then use them in battle. If you select the Expedition option, the Digimon can go gather items. The Farm Island is the best for raising a Digimon's Stats. Be sure to ask Gatomon about the details sometime, alright? Alright then, I'll leave these three in your hands, ^P!"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         8, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    field_screen_153       3, 0
    farm_open_152          0
    actor_remove_83        8, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                6, 2, 0    ;= "Entrance Room, map 1000"
    ret_7
L2888:
    if_flag_47             L28C4, 0x44E, 1    ;= "story part 1"
    if_flag_47             L28C4, 0x494, 1
    if_flag_47             L28C4, 0x4CB, 0
    set_handler_55         L28C8
    run_handler_56
L28C4:
    exit_0
L28C8:
    flag_set_45            0x4CB
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, -1, 0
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
    actor_set_pose_114     0x14, 3, 5, 0
    wait_frames_11         0xF
    camera_set_72          0xE2, 0xEA, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_emote_81         0x14, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x14, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xFD    ;= "Hey, ^P Wait a minute!"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_place_77         0, -1, 0x87, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    actor_spawn_53         0x87, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         0x14, -1, 0x75, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 3, 0
    actor_place_77         8, -1, 0x77, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0xFE    ;= "I just had a brilliant idea! Why don't I make you your very own Farm Island♪"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 1, 0
    say_93                 0x14, 0x1AA, 0xFF    ;= "Within them you can raise Digimon in places called 'DigiFarms'. You can adjust the settings in order to raise better Digimon."
    textbox_close_92
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0x14, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x100    ;= "Your Farm Island is very important so take care of it! If you use your Farm Island efficiently... Your Partner Digimon's stats will increase substantially!♪"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x101    ;= "Alright now, ^P, Which Farm Island would you like?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
L2DC4:
    choice_110             2, 0, 4, 0xE3, 0xE4, 0xE5, 0xE3    ;= "'Volcano', best suited for raising Mythical Beast Digimon like Agumon." | "'Desert', best suited for raising Beast Digimon like Gabumon." | "'Tropics', best suited for raising Insect Digimon like Tentomon." | "'Volcano', best suited for raising Mythical Beast Digimon like Agumon."
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x105    ;= "Your very first Farm Island is extremely important. Why don't you take a moment to carefully consider this?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    choice_110             1, 1, 1, 0xE8, 0xE9, 0xE8, 0xE7    ;= "This one's good!" | "Let me choose again!" | "This one's good!" | "Is this Farm Island OK?"
    if_var_21              L2EFC, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x10A    ;= "Is that so? Alright then. Why don't you give your Farm Island a name?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    if_var_21              L2EC4, 0, 0
    farm_create_154        0
L2EC4:
    if_var_21              L2EDC, 0, 1
    farm_create_154        1
L2EDC:
    if_var_21              L2EF4, 0, 2
    farm_create_154        8
L2EF4:
    jump_2                 L2F60
L2EFC:
    if_var_21              L2F58, 1, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x109    ;= "Alright then, which Farm Island would you like?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
L2F58:
    jump_1                 L2DC4
L2F60:
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    farm_rename_155        0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x10B    ;= "^0, huh? That's a great name♪ Alright, I'll go set it up for you, give me just a moment."
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         0x14, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x79, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_at_75      0x14, 1, -32, -32, 0, 0
    wait_actor_idle_78     0x14, 0
    wait_frames_11         0x3C
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0x3C
    actor_set_frame_79     8, 0x34, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0x3C
    actor_place_at_75      0x14, 5, 0x1C0, 0x130, 0, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 5, 0
    actor_place_77         0x14, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x14, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0x14, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 3, 0
    say_93                 0x14, 0x1AA, 0x10C    ;= "Thanks for waiting, ^P, everything's ready to go, now! Be sure to take a look at your DigiFarm soon, alright?♪"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_place_77         8, -1, 0x78, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_emote_81         0x14, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x14, 0
    actor_place_77         0x14, -1, 0x77, 0x2000, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 1, 0
    say_93                 0x14, 0x1AA, 0x10D    ;= "That reminds me, I have a special favor to give you. I'll call for three of my friends to join your Farm Island. Get along and raise them well, alright?"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x1AA, 0x10E    ;= "Alright, first up... It'd be great if you could give your new friends each a nickname."
    textbox_close_92
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    camera_set_72          0x102, 0xC0, 0x1800, 0
    wait_camera_73         0
    if_var_21              L346C, 0, 0
    actor_spawn_53         0xAB, 0, 9, 0x5A, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
L346C:
    if_var_21              L34C0, 0, 1
    actor_spawn_53         0xAB, 0, 9, 0x6D, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
L34C0:
    if_var_21              L3514, 0, 2
    actor_spawn_53         0xAB, 0, 9, 0x55, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
L3514:
    actor_place_77         9, -1, 0xAC, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    if_var_21              L35D4, 0, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A8, 0x10F    ;= "The name's ToyAgumon, I'm a Machine type Digimon. Nice to meet 'cha!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xC8    ;= "next Digimon gets growth type 0"
    scan_rate_set_142      0x5A, 0x64    ;= "ToyAgumon"
    give_digimon_143       0x5A, 1    ;= "ToyAgumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
L35D4:
    if_var_21              L365C, 0, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x251, 0x110    ;= "I'm an Angel type Digimon, the name's Kudamon! Glad to be workin' with ya!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xCA    ;= "next Digimon gets growth type 2"
    scan_rate_set_142      0x6D, 0x64    ;= "Kudamon"
    give_digimon_143       0x6D, 1    ;= "Kudamon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
L365C:
    if_var_21              L36E4, 0, 2
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x19A, 0x111    ;= "Hello, my name is Palmon, and I'm a Plant type Digimon. It's very nice to meet you."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xCD    ;= "next Digimon gets growth type 5"
    scan_rate_set_142      0x55, 0x64    ;= "Palmon"
    give_digimon_143       0x55, 1    ;= "Palmon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
L36E4:
    digimon_rename_144     0
    if_var_21              L3748, 0, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A8, 0x112    ;= "My nickname's ^0...? That's a good name! Alright then, I'll go hang out on your Farm Island!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L3748:
    if_var_21              L37A4, 0, 1
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x251, 0x113    ;= "My nickname's ^0, huh! What a great nickname! Alright, I'll be hanging around in your Farm Island if ya' need me!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L37A4:
    if_var_21              L3800, 0, 2
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x19A, 0x114    ;= "^0...? That's a lovely name, thank you. Then, if you need me, I'll be staying at your Farm Island."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
L3800:
    actor_place_77         9, -1, 0xAB, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_remove_83        9, 0
    wait_frames_11         0xF
    actor_spawn_53         0xAB, 0, 9, 0x50, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAC, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1C0, 0x115    ;= "My name... it's Dorumon... I-I'm a Mythical Beast Digimon... N-nice to meet you..."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xC9    ;= "next Digimon gets growth type 1"
    scan_rate_set_142      0x50, 0x64    ;= "Dorumon"
    give_digimon_143       0x50, 1    ;= "Dorumon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    digimon_rename_144     0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1C0, 0x116    ;= "^0...? T-That's a nice name... T-Then I'll be waiting for you at your Farm Island, OK...?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAB, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_remove_83        9, 0
    wait_frames_11         0xF
    actor_spawn_53         0xAB, 0, 9, 0x65, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAC, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x252, 0x117    ;= "I'm Falcomon, a Bird type Digimon! I look forward to working with you!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    flag_set_45            0xCC    ;= "next Digimon gets growth type 4"
    scan_rate_set_142      0x65, 0x64    ;= "Falcomon"
    give_digimon_143       0x65, 1    ;= "Falcomon"
    farm_add_digimon_156
    digimon_set_level_157  0x64
    digimon_rename_144     0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x252, 0x118    ;= "My nickname's ^0?? That's not bad at all! OK, I'm off to your Farm Island! So you there!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0xAB, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    actor_remove_83        9, 0
    wait_frames_11         0xF
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, 1, 0
    say_93                 0x14, 0x1AA, 0x119    ;= "If you just open up the 'Digimon List' in the DigiFarm... You can move each Digimon around to your hearts content. Or you can add them to your party, and then use them in battle. If you select the Expedition option, the Digimon can go gather items. The Farm Island is the best for raising a Digimon's Stats. Be sure to ask Gatomon about the details sometime, alright? Alright then, I'll leave these three in your hands, ^P!"
    textbox_close_92
    actor_set_pose_114     0x14, 3, 1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    actor_place_77         8, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    field_screen_153       3, 0
    farm_open_152          0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                6, 2, 0    ;= "Entrance Room, map 1000"
    ret_7
L3CDC:
    layers_show_88         3, 0x1F
    control_off_58
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x8C, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x90, 0, 9, 0x181, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x91, 0, 0xA, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x92, 0, 0xB, 0x183, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x93, 0, 0xC, 0x184, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x94, 0, 0xD, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    actor_spawn_53         0x95, 0, 0xE, 0x1A5, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, -1, 0
    actor_spawn_53         0x96, 0, 0xF, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xF, 3, -1, 0
    flag_set_45            0x543    ;= "got: Peacemaker"
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    camera_set_72          0xA0, 0xE8, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6AF    ;= "Whoaaaah! We've been waiting for you, ^P!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     0xB, 0x28, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xB, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x6B0    ;= "^P, ^P, come quickly!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         8, -1, 0x8E, 0xA000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_place_77         8, -1, 0x8F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6B1    ;= "Once again, welcome back, ^P, aaand... Congratulations on defeating the Selectors! Yaaay! Yahoo!♪ You really are something else, you know that, ^P? I mean, you saved the whole Digital World!♪"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x6B2    ;= "Of course, you're a Platinum Tamer so we knew you're strong, but... Seeing just HOW strong you are was incredible!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6B3    ;= "Seriously, you've grown unbelievably strong!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1A5, 0x6B4    ;= "Of course, you had it together from the very beginning, but... Coming out on top like that? It was just too cool♪"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1AA, 0x6B5    ;= "After pulling off such a huge feat, its obvious they'd be cool. SUPER cool, even!♪"
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6B6    ;= "Then what ^P needs now, after all that... Is a climax scene that'll keep the audience on their toes! So now, I shall..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6B7    ;= "If YOU do something, the audience won't be on their toes at all! I don't know what you're planning with this 'audience' and 'next' talk, But if you even TRY something weird I'll pummel you, got that?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6B8    ;= "Aww c'moooon.... I thought it'd be more touching to have a scene where ^P Dives into an explosion to rescue their friends or something!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     0xB, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xB, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x6B9    ;= "Big bro, that's enough! You can't say things like that! You, me and everyone else here... Haven't we been through enough danger?!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6BA    ;= "Wha-?! A-ahhh... Yeah, I guess you're right about that... sorry..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x6BB    ;= "Wow Yui, you've gotten tougher since we came here. You've never have gotten mad at Hiroyuki like that before..."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x6BC    ;= "That's because coming here taught me that if my brother's around, We always end up in trouble, like jumping into explosions!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_emote_81         0xB, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_set_frame_79     9, 0x2C, -1, 0
    actor_set_frame_79     8, 0x30, -1, 0
    actor_set_frame_79     0xA, 0x29, -1, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    actor_set_frame_79     0xD, 0x33, -1, 0
    actor_set_frame_79     0xE, 0x29, -1, 0
    actor_set_frame_79     0xF, 0x29, -1, 0
    wait_frames_11         0x78
    actor_spawn_53         0x97, 0, 0x10, 0x1A6, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0x10, 3, -1, 0
    camera_look_at_74      0x10, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0x10, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_pose_114     0xE, 3, 3, 0
    actor_set_pose_114     0xF, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x10, 4, -1, 0
    say_93                 0x10, 0x1A6, 0x6BD    ;= "Oh, ^P!? Welcome back, Calu! Thanks to you, the Tree's Evolution System... has stabilized wonderfully! Thank you, Calu!"
    textbox_close_92
    actor_set_pose_114     0x10, 3, -1, 0
    actor_place_77         0x10, -1, 0x98, 0x1000, 0
    wait_actor_idle_78     0x10, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x10, 4, -1, 0
    say_93                 0x10, 0x1A6, 0x6BE    ;= "I don't know how, but it's definitely because of you! When you were escaping from Archive Island... There was an earth-shaking bang and overwhelmingly bright light! It temporarily shut down all of the DigiBase's systems, Calu!"
    textbox_close_92
    actor_set_pose_114     0x10, 3, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xF, 3, 5, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    actor_set_pose_114     0xE, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6BF    ;= "Yeah, it sure gave me a fright! The whole place suddenly went dark... it freaked me out..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x6C0    ;= "But when the lights came back on, the DigiBase was all fixed up! Even though just moments before it was all still broken..!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    actor_emote_81         0xD, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     0xE, 3, 7, 0
    actor_set_pose_114     0xF, 3, 7, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6C1    ;= "The Selectors are gone, the DigiBase is fixed, The Digimon have returned, The Evolution Tree is back online. I mean, these are all good things, but it makes me wonder... Something must have happened on Archive Island when you left..."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6C2    ;= "'Something'? Like what?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6C3    ;= "I have no idea. I've never been there, remember?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x10, 4, -1, 0
    say_93                 0x10, 0x1A6, 0x6C4    ;= "But look how nicely the DigiBase was all cleaned up and fixed! Whatever happened, it must have been something good, Calu!"
    textbox_close_92
    actor_set_pose_114     0x10, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x6C5    ;= "I guess so... at least, I hope so..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_emote_81         0xD, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6C6    ;= "Since ^P defeated the Selectors, maybe... The Digital World might have begun returning to its former state?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xE, 3, 1, 0
    actor_set_pose_114     0xF, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6C7    ;= "Hey Terriermon, we can talk about that later... Aren't you forgetting something important?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x6C8    ;= "That's right, didn't you have something to give ^P?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_emote_81         0xD, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6C9    ;= "Oh, that's right! I completely forgot!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xE, 3, 7, 0
    actor_set_pose_114     0xF, 3, 7, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6CA    ;= "Alright then everyone, are you ready?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_place_77         8, -1, 0x9D, 0x1000, 0
    actor_place_77         9, -1, 0x99, 0x1000, 0
    actor_place_77         0xB, -1, 0x9B, 0x1000, 0
    actor_place_77         0xD, -1, 0x8F, 0x1000, 0
    actor_place_77         0x10, -1, 0x94, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     0xD, 0
    wait_actor_idle_78     0x10, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     0x10, 3, 7, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         9, -1, 0x9A, 0x1000, 0
    actor_place_77         0xB, -1, 0x9C, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6CB    ;= "As something worthy of the great Tamer who saved the Digital World, In behalf of all of the Digimon and Tamers in this world... please accept this gift, as thanks♪"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x1C, 1    ;= "Peacemaker"
    say_93                 0, 0, 0x6CC    ;= "Obtained a Legendary Weapon! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x6CD    ;= "Once again, we thank you from the bottom of our hearts. Without you, the Digital World would have been completely lost."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6CE    ;= "Or at the very least, we wouldn't be here anymore... So thank you, ^P♪"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x6CF    ;= "I want to thank you too. Both for saving Yui... ...And for stopping me when I wasn't thinking straight."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6D0    ;= "I guess I should also thank you. You really saved me, in a lot of ways..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x6D1    ;= "Even though my brother and I caused you so much trouble, You came to save us over and over again. Thank you, so much."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1A5, 0x6D2    ;= "You stepped in for us so many times too, ^P. We really, truly appreciate it. You've really grown to become an amazing Tamer, ^P."
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1AA, 0x6D3    ;= "I have to be honest. When I first met you, I wasn't expecting much. I thought to myself, 'This kid'll need help. I guess I'll do it.' But in the end, it was you who kept helping US!"
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x10, 4, -1, 0
    say_93                 0x10, 0x1A6, 0x6D4    ;= "If you hadn't come back then, ^P... We'd probably all be Erasers by now, Calu! It sends shivers down my spine just thinking about it... I have plenty to thank you for, ^P, Calu♪"
    textbox_close_92
    actor_set_pose_114     0x10, 3, -1, 0
    sound_play_43          0x44    ;= "se300"
    sound_wait_44          0x44    ;= "se300"
    actor_set_frame_79     8, 0x31, 3, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6D5    ;= "That reminds me... after hearing of your achievements, ^P, More and more Digimon are coming here and asking for your help! It seems like a load of new requests have hit the Quest PC!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6D6    ;= "I saw them! The number of requests is incredible! You're super popular now, ^P! But I totally get it... No matter how tough the request, you can definitely handle it♪"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x34, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x6D7    ;= "Hey, ummm... Big bro? Asuka? Wasn't our stay this time meant to be just for celebration?"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x6D8    ;= "That's right, Hiroyuki dragged us right back here after he said we'd return straight away, but... ^P literally just finished fighting the Selectors, remember?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_emote_81         9, 4, 0
    actor_emote_81         0xA, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6D9    ;= "Oh yeah... sorry about that, ^P. I guess we got a little overexcited, huh?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2C, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6DA    ;= "Well, why don't we let ^P take a break for a while. And since we've come all this way... The rest of us can help out around the DigiBase instead!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0x3C
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x6DB    ;= "Hey, while I'm totally fine with helping out and all, Doesn't that kinda kill off the festive mood we've got going? So I've got an even better idea! We should hold a 'Congratulations Hiroyuki' party and..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6DC    ;= "Sure, sure, we already know how much you want to be congratulated! But nobody intends to hold a congratulatory party for you! So quit your whining and get to work!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         0xA, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_set_frame_79     9, 0x2C, -1, 0
    actor_set_frame_79     8, 0x30, -1, 0
    actor_set_frame_79     0xB, 0x2B, -1, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    actor_set_frame_79     0xD, 0x33, -1, 0
    actor_set_frame_79     0xE, 0x29, -1, 0
    actor_set_frame_79     0xF, 0x29, -1, 0
    actor_set_frame_79     0x10, 0x28, -1, 0
    wait_frames_11         0x78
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
    actor_remove_83        0x10, 0
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                7, 0, 0    ;= "Private Room, map 1001"
    ret_7
L59B8:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0xB6, 0, 0xA, 0x182, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0xC0, 0, 0xD, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xD, 0x28, -1, 0
    actor_spawn_53         0xC1, 0, 0xE, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xE, 0x30, -1, 0
    actor_spawn_53         0xC2, 0, 0xF, 0x1A5, 7, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xF, 0x28, -1, 0
    flag_set_45            0x539
    camera_look_at_74      0xA, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       0xA, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    actor_set_frame_79     0xA, 0x2C, -1, 0
    actor_wait_anim_80     0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x65D    ;= "Hey, Hiroyuki?! Pandamon?! What have you been doing this whole time?! ........................... Jeez, this isn't the time to be playing around..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xA, 1, 7, 0
    camera_look_at_74      0xE, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xE, 0
    textbox_open_90        0, 7, 0
    say_93                 0xA, 0x182, 0x65E    ;= "Anyway, what was with that huge tremor, and the lightning... It made Terriermon and the others pass out, and they won't wake up."
    textbox_close_92
    actor_set_pose_114     0xA, 1, 3, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xA, 0
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x65F    ;= "Even weirder than that... How did the DigiBase return to normal in a split second..?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         0xA, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    camera_set_72          0x104, 0x134, 0x2000, 0
    wait_camera_73         0
    actor_spawn_53         0xB4, 0, 9, 0x181, 7, 0, 7, 2, 0, 0, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x660    ;= "Oh, sorry for the wait!♪"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xA, 0
    actor_emote_81         0xA, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_place_77         9, -1, 0xB5, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x661    ;= "Sorry about that, we ran into a snag with the preparations. But I've left the rest to Calumon and Pandamon, now."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x662    ;= "We're gonna be late in welcoming ^P back! I swear, you half-pint airhead, one of these days I'm gonna... .............................. ......................... Huh? Hold on Hiroyuki, what do you mean by 'preparations'?! Don't tell me you've been out causing trouble again?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x663    ;= "Of course not! I'd never do that! It's just... uhhh... .........Gah! I-i-i-it's nothing, alright?! I-I was just saying goodbye to everyone!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xA, 3, 0
    actor_emote_81         9, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    9, 0
    camera_set_72          0, 0x80, 0x2000, 0
    wait_camera_73         0
    actor_spawn_53         0xBB, 0, 0xB, 0x183, 3, 0, 7, 2, 0, 0, 0
    actor_place_77         0xB, -1, 0xB9, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x664    ;= "Asuka, big bro, Patamon's calling for us to hurry up...! You'll both be left behind if you keep messing around, you know?"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xA, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x665    ;= "Okay! I'll be right there, after I've taught this idiot a lesson!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x666    ;= "I can see right through your lies, you know. Your voice trembles, your eyes dart all over the place... If you're up to something again, I swear... I'll beat you so hard your hair'll turn straight, got that?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         0xA, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x667    ;= "You're so mean, Asuka! I have no clue what you mean! You're making my poor little imagination run wild, accusing me..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_set_72          0, 0x80, 0x2000, 0
    wait_camera_73         0
    actor_emote_81         0xB, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    actor_spawn_53         0xBB, 0, 0xC, 0x184, 3, 0, 7, 2, 0, 0, 0
    actor_place_77         0xC, -1, 0xBA, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x668    ;= "What's wrong, Yui? Has Hiroyuki done something again?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x669    ;= "Ummmmm... sort of..? Seems like he did somethiing, but it's not my problem this time! Shall we just get going?"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x66A    ;= "Okay Asuka, big bro, you two take your time! We're going to go and board the Digiship first♪"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         0xC, -1, 0xBB, 0x2000, 0
    actor_place_77         0xB, -1, 0xBB, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_remove_83        0xC, 0
    wait_actor_idle_78     0xB, 0
    actor_remove_83        0xB, 0
    actor_place_77         0xA, -1, 0xB7, 0x2000, 0
    actor_place_77         9, -1, 0xB7, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0xB8, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0xB8, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0xBA, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0xB9, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x66B    ;= "Terriermon and the others don't seems to be waking up..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x66C    ;= "We don't have time to stick around and wait... If we stay too much longer, Yui's DigiComa might return again, right?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x66D    ;= "Well, that's what AncientWisemon told us, at least. They said it should be fine once we return to the Real World."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x66E    ;= "Gatomon, Renamon, Terriermon... Thank you for everything you've done for us... Let's meet again someday... ........................ okay?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x66F    ;= "We've caused them a lot of trouble and they helped us out so much. At the very least, I figured we should leave them a present. I've prepared something that should wake them up♪"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0xBB, 0x2000, 0
    actor_place_77         9, -1, 0xBB, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        0xA, 0
    wait_actor_idle_78     9, 0
    actor_remove_83        9, 0
    camera_set_72          0x62, 0x4A, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0x78
    sound_play_43          0x77    ;= "se351"
    camera_set_72          0x6A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x5A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x6A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x5A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x6A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x5A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x6A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x5A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x6A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x5A, 0x4A, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x62, 0x4A, 0x8000, 0
    wait_camera_73         0
    sound_wait_44          0x77    ;= "se351"
    actor_emote_81         0xD, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    actor_emote_81         0xE, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xE, 0
    wait_frames_11         0xF
    actor_emote_81         0xF, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xF, 0
    wait_frames_11         0x3C
    sound_play_43          0x5C    ;= "se324"
    wait_frames_11         0xB4
    sound_play_43          0x276C    ;= "stop se324"
    sound_play_43          0x5D    ;= "se325"
    wait_frames_11         0x28
    sound_play_43          0x66    ;= "se334"
    wait_frames_11         0x3C
    wait_frames_11         0xF
    actor_emote_81         0xD, 0, 0
    actor_emote_81         0xE, 0, 0
    actor_emote_81         0xF, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    actor_wait_emote_82    0xE, 0
    actor_wait_emote_82    0xF, 0
    wait_frames_11         0xF
    sound_play_43          0x5C    ;= "se324"
    wait_frames_11         0xB4
    sound_play_43          0x276C    ;= "stop se324"
    sound_play_43          0x5D    ;= "se325"
    wait_frames_11         0x28
    sound_play_43          0x66    ;= "se334"
    wait_frames_11         0x3C
    actor_set_frame_79     0xD, 0x2A, -1, 0
    actor_set_frame_79     0xE, 0x31, -1, 0
    actor_set_frame_79     0xF, 0x2A, -1, 0
    actor_wait_anim_80     0xD, 0
    actor_wait_anim_80     0xE, 0
    actor_wait_anim_80     0xF, 0
    wait_frames_11         0xF
    sound_play_43          0x5C    ;= "se324"
    wait_frames_11         0xB4
    sound_play_43          0x276C    ;= "stop se324"
    sound_play_43          0x5D    ;= "se325"
    wait_frames_11         0x28
    sound_play_43          0x66    ;= "se334"
    wait_frames_11         0x3C
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_pose_114     0xE, 3, 1, 0
    actor_set_pose_114     0xF, 3, 3, 0
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    actor_emote_81         0xF, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xF, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x670    ;= "Wha?! W-w-w-what was that?! Is the DigiBase under attack again?!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x671    ;= "Don't fret, Terriermon, that's impossible. After all, ^P defeated the Selectors, remember?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x672    ;= "B-but don't you hear that?! Those bangs and explosions?! Quick, Gatomon, check the system!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_emote_81         0xF, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xF, 0
    actor_set_pose_114     0xF, 3, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1A5, 0x673    ;= "It's not the Selectors, nor is it an issue within the system. We're not under attack or in any kind of trouble, but... I've seen this in the database... What was it called again...?"
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    wait_frames_11         0xF
    sound_play_43          0x5C    ;= "se324"
    wait_frames_11         0xB4
    sound_play_43          0x276C    ;= "stop se324"
    sound_play_43          0x5D    ;= "se325"
    wait_frames_11         0x28
    sound_play_43          0x66    ;= "se334"
    wait_frames_11         0x3C
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x674    ;= "W-w-w-why are you so casual about this?! We need to run, or hide, or counterattack, right now!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x675    ;= "Calm down, Terriermon, everything's alright. It's just... uhmm... it's 'that'... you know... 'That'!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x676    ;= "I-I-I-I-I'm totally calm, can't you see that?!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_emote_81         0xD, 2, 0
    actor_emote_81         0xF, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    actor_wait_emote_82    0xF, 0
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    wait_frames_11         0x1E
    actor_spawn_53         0xB5, 0, 0x10, 0x1A6, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0x10, 3, -1, 0
    camera_look_at_74      0x10, 0, 0, 0x3000, 0
    wait_camera_73         0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_pose_114     0xE, 3, 3, 0
    actor_set_pose_114     0xF, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0x10, 4, -1, 0
    say_93                 0x10, 0x1A6, 0x677    ;= "Renamon, Terriermon, Gatomon! Are you awake, Calu? Come watch the fireworks with everyone, Calu! They're so bright and beautiful, Calu...♪"
    textbox_close_92
    actor_set_pose_114     0x10, 3, -1, 0
    actor_place_77         0x10, -1, 0xB4, 0x2000, 0
    wait_actor_idle_78     0x10, 0
    camera_look_at_74      0xE, 0, 0, 0x3000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x678    ;= ".......................... ...Fireworks?"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x679    ;= "That's it! I finally remembered! In the Real World, they make those explosions during celebrations."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_emote_81         0xE, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xE, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xE, 3, 7, 0
    actor_set_pose_114     0xF, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x67A    ;= "Explosions during celebrations?! Isn't that like harassment?! Why on earth would anyone do something like that?!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_emote_81         0xD, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xE, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1A5, 0x67B    ;= "They're not normal explosions, they're extremely beautiful. They're made from carbon, sodium, lithium, and they mix them, and... ...well, you'll understand when you see them. Shall we go watch?"
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    actor_place_77         0xD, -1, 0xBF, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0xBE, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0xBD, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0xBC, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0xB9, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0xB8, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0xB7, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xE, 3, 7, 0
    actor_set_frame_79     0xE, 0x2F, -1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xE, 3, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x195, 0x67C    ;= "H-hey, wait, Renamon! Wait for me!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_place_77         0xE, -1, 0xBF, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0xBE, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0xBD, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0xBC, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0xB9, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0xB8, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0xB7, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_emote_81         0xF, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xF, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    actor_remove_83        0xF, 0
    actor_remove_83        0x10, 0
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                0x15E, 0, 0    ;= "Heritage Cape, map 6500"
    ret_7
L75D8:
    if_flag_47             L7620, 0x44E, 1    ;= "story part 1"
    if_flag_47             L7604, 0x479, 0
    set_handler_55         L7640
    run_handler_56
L7604:
    if_flag_47             L7620, 0x479, 1
    set_handler_55         L7970
    run_handler_56
L7620:
    if_flag_47             L763C, 0x44E, 0    ;= "story part 1"
    set_handler_55         L7C28
    run_handler_56
L763C:
    exit_0
L7640:
    control_off_58
    flag_set_45            0x479
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    wait_frames_11         0xF
    actor_place_77         0, -1, 0xA5, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x1A6, 0x7A4    ;= "No unauthorized personnel allowed here, Calu!"
    textbox_close_92
    actor_place_77         0, -1, 0xA7, 0x1000, 0
    actor_set_frame_79     0, 0xA, -1, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    actor_spawn_53         0xA6, 0, 9, 0x1A6, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 5, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0xA5, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x7A5    ;= "Just beyond here is the DigiLab, We're checking the Evolution System, so you can't enter, Calu!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_emote_81         0, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x7A6    ;= "What's the DigiLab, you ask...? In the DigiLab, you can have your Digimon Digivolve or Degenerate, As well as check the Evolution Tree and convert your scan data... In other words, it's the most important place in the DigiBase! We're close to finishing the Evolution Tree, so we're very busy! It's dangerous right now, so you can't enter, Calu!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     9, 3, 1, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0xA6, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    wait_frames_11         0xF
    actor_remove_83        9, 0
    actor_set_pose_114     0, 1, 5, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    control_on_57
    set_handler_55         0
    ret_7
L7970:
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
    actor_place_77         0, -1, 0xA5, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    textbox_open_90        0, 2, 0
    say_93                 0, 0x1A6, 0x7A8    ;= "No unauthorized personnel allowed here, Calu!"
    textbox_close_92
    actor_place_77         0, -1, 0xA7, 0x1000, 0
    actor_set_frame_79     0, 0xA, -1, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    actor_spawn_53         0xA6, 0, 9, 0x1A6, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 5, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0xA5, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A6, 0x7A9    ;= "Just beyond here is the DigiLab, We're close to finishing the Evolution Tree, so we're very busy! It's dangerous right now, so you can't enter, Calu!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_pose_114     9, 3, 1, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0xA6, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 1, 0
    wait_frames_11         0xF
    actor_remove_83        9, 0
    actor_set_pose_114     0, 1, 5, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    wait_frames_11         0xF
    party_actors_place_125
    control_on_57
    set_handler_55         0
    ret_7
L7C28:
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
    actor_place_77         0, -1, 0xA6, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    field_screen_153       3, 0
    lab_open_151           0
    music_play_41          8    ;= "bm100: DigiBase rooms"
    screen_fade_86         0, 0, 0x1E
    wait_fade_87           0
    field_screen_153       0, 0
    actor_place_77         0, -1, 0xA7, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    set_handler_55         0
    ret_7
L7D94:
    set_handler_55         L7DA4
    run_handler_56
    exit_0
L7DA4:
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
    actor_place_77         0, -1, 0xAB, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    field_screen_153       3, 0
    farm_open_152          0
    music_play_41          8    ;= "bm100: DigiBase rooms"
    screen_fade_86         0, 0, 0x1E
    wait_fade_87           0
    field_screen_153       0, 0
    actor_place_77         0, -1, 0xAC, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 5, 0
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    set_handler_55         0
    ret_7
L7F10:
    if_flag_47             L7F3C, 0x44E, 1    ;= "story part 1"
    if_flag_47             L7F3C, 0xAA1, 0
    set_handler_55         L8010
    run_handler_56
L7F3C:
    if_flag_47             L7F68, 0x44E, 1    ;= "story part 1"
    if_flag_47             L7F68, 0xAA1, 1
    set_handler_55         L8078
    run_handler_56
L7F68:
    if_flag_47             L7FA4, 0x453, 1    ;= "story finished"
    if_flag_47             L7FA4, 0x546, 0
    if_flag_47             L7FA4, 0x465, 0    ;= "Tamer Rank 5"
    set_handler_55         L80E0
    run_handler_56
L7FA4:
    if_flag_47             L7FE0, 0x453, 1    ;= "story finished"
    if_flag_47             L7FE0, 0x546, 1
    if_flag_47             L7FE0, 0x465, 0    ;= "Tamer Rank 5"
    set_handler_55         L8140
    run_handler_56
L7FE0:
    if_flag_47             L800C, 0x453, 1    ;= "story finished"
    if_flag_47             L800C, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L81A0
    run_handler_56
L800C:
    exit_0
L8010:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x195, 0xBBF    ;= "How are you feeling since coming to the Digital World? Occasionally those who come here will become over-excited, Others may completely zone out. So be careful, okay?"
    textbox_close_92
    flag_set_45            0xAA1
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L8078:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x195, 0xBC0    ;= "If there's anything you want to know about this DigiBase, Just ask Gatomon, who's over there by the moniter. When it comes to Evoluton and States, talk to Calumon. Though he's currently busy repairing the Evolution Tree. But he's usually in Yggdrasil Room just next door, So why don't you have a chat with him when you return?"
    textbox_close_92
    flag_clear_46          0xAA1
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L80E0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x195, 0xECC    ;= "A lot has been going on in the Digital World, lately. I feel like everything's moving in a positive direction. And of course, it's all thanks to your hard work, ^P♪ From now on, we Digimon also need to lend our strength... In order to make this world a better place. We can't always rely on a single savior, after all!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L8140:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x195, 0xECD    ;= "I received a message from someone at the new Tamer Union. It sounds like they want you to head over to the Colosseum? Saying they want you to participate in a Legend Tamer match. But... Where have I heard that voice before...?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L81A0:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x195, 0xECE    ;= "What?! Legend Tamer?! When did this happen?! Then that means... you've become a living legend?! Sorry, I should have been paying more attention to the monitor!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L8200:
    set_handler_55         L8210
    run_handler_56
    exit_0
L8210:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x7F4    ;= "I can tell you more about the DigiLab, DigiFarm, and various other features of the DigiBase."
    textbox_close_92
    var_set_19             0, 3
    var_set_19             1, 2
    var_set_19             2, 3
    var_set_19             3, 3
    var_set_19             4, 2
    var_set_19             5, 3
L8294:
    choice_110             v0, 0, 8, 0x7F5, 0x7F6, 0x7F7, 0x7F8    ;= "Tell me about the Digilab." | "Tell me about the DigiFarm." | "Tell me something else." | "I have no questions"
    if_var_21              L84DC, 0, 0
L82C4:
    choice_110             v1, 1, 4, 0x7F9, 0x7FA, 0x7FB, 0x7F9    ;= "I want to fix the Evolution Tree." | "I want to make my Digimon stronger." | "Back" | "I want to fix the Evolution Tree."
    if_var_21              L83D0, 1, 0
L82F4:
    choice_110             v2, 2, 8, 0x7FC, 0x7FD, 0x7FE, 0x7FF    ;= "Tell me about Repairing" | "Tell me about DigiPlates" | "Tell me about the Evolution Tree" | "Back"
    if_var_21              L8348, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x804    ;= "'Repairing' refers to when you fix Bug Plates. You can clean the Plate with the Cleaner, fix holes with Putty, And remove crystal bugs with the Mega Laser. By doing that, a clean, repaired DigiPlate will be produced. However, if you damage your DigiPlate too much, Its HP will deplete, and once it's empty, the plate will break. Also, when the Repairing begins... The viruses that block the system will also multiply. If you don't hurry, the Repairing will be forced to stop."
    textbox_close_92
L8348:
    if_var_21              L837C, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x805    ;= "DigiPlates are clumps of data that are inserted into the Evolution Tree. Each plate holds the data of a different Digimon. So the Tamer now holds the fate of that Digimon in their hands. Why's that? Because the DigiPlate itself is a chance for Digivolution. The parameters will also change depending on how well it's repaired. If the Plate is still dirty, the Digimon will be weaker. So make sure to take Repairing seriously, okay?"
    textbox_close_92
L837C:
    if_var_21              L83B0, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x806    ;= "The Evolution Tree governs the Digivolution of a Digimon. That's why we repair the plates that have fallen from the Tree, In order to return them to their original state. When a DigiPlate is set into the Evolution Tree... A Digimon's Digivolution and Degeneration path will unlock. In other words, depending on the Evolution Condition, You'll be able to Digivolve or Degenerate your Partner Digimon. You will also be able to DigiConvert the Digimon, too!♪"
    textbox_close_92
L83B0:
    if_var_21              L83C8, 2, 3
    jump_2                 L83D0
L83C8:
    jump_1                 L82F4
L83D0:
    if_var_21              L84BC, 1, 1
L83E0:
    choice_110             v2, 2, 8, 0x800, 0x801, 0x802, 0x803    ;= "Tell me about DigiConverting" | "Tell me about Digivolution and Degeneration" | "Tell me about Digimon Loading" | "Back"
    if_var_21              L8434, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x807    ;= "If you DigiConvert the data that you scanned during battle, you will be able to materialize that Digimon from that data. But the scanned data has to be greater than 100% or it's no use. If the scan data is higher than 100%... Then that excess data will increase the parameters of the Digimon!"
    textbox_close_92
L8434:
    if_var_21              L8468, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x808    ;= "If you Digivolve a Digimon, their parameters will be increased♪ However if you don't satisfy the Digivolution condition, Or you don't have the next form of that Digimon inserted in the Tree, Then you won't be able to Digivolve that Digimon, so watch out. Similarly, you also have to put the Digimon's prior form into the Evolution Tree, too, or it won't be able to Degenerate. DigiPlates are very important, so take care of them, okay?"
    textbox_close_92
L8468:
    if_var_21              L849C, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x809    ;= "Digimon Load is used to strengthen a single Digimon, By having that Digimon absorb the data of other Digimon. When using Digimon Load, a Digimon's Parameters change, So try it out sometime! However, if both Digimon don't have 100% friendship, Then you can't perform Digimon Load. Keep that in mind."
    textbox_close_92
L849C:
    if_var_21              L84B4, 2, 3
    jump_2                 L84BC
L84B4:
    jump_1                 L83E0
L84BC:
    if_var_21              L84D4, 1, 2
    jump_2                 L84DC
L84D4:
    jump_1                 L82C4
L84DC:
    if_var_21              L8840, 0, 1
L84EC:
    choice_110             v1, 1, 4, 0x80A, 0x80B, 0x80C, 0x80A    ;= "Tell me about Farm Islands" | "Tell me about the Digimon List" | "Back" | "Tell me about Farm Islands"
    if_var_21              L8734, 1, 0
L851C:
    choice_110             v4, 4, 4, 0x80D, 0x80E, 0x80F, 0x80D    ;= "I want to play with my Digimon." | "I want to tinker with my Farm Island." | "Back" | "I want to play with my Digimon."
    if_var_21              L8628, 4, 0
L854C:
    choice_110             v3, 3, 8, 0x814, 0x815, 0x816, 0x817    ;= "Tell me about Talking" | "Tell me about Training" | "Tell me about Jobs" | "Back"
    if_var_21              L85A0, 3, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81F    ;= "Conversing with your Digimon is very important, you know? Friendship parameters increase the more you talk with them. If a partner Digimon doesn't have enough friendship... They may not listen to you during battle... Friendship is also required for properly using DigiLoad, So be sure to talk with your Digimon often, okay?"
    textbox_close_92
L85A0:
    if_var_21              L85D4, 3, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x820    ;= "By setting Farm Goods into the Farm Island, Digimon will be able to train and raise their parameters. Depending on the Farm Goods, a different parameter will change. There are a total of seven parameters that can be increased! HP, MP, Strength, Defense, Speed, Friendship, and EXP! When a Digimon runs out of stamina, you can recover with 'DigiMeal'."
    textbox_close_92
L85D4:
    if_var_21              L8608, 3, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x821    ;= "When you've decided on a Farm Good to place on your farm, You will be able to have Digimon do jobs! If they are successful in their jobs, their parameters will increase! They can also make Weapons and Armor not sold in shops♪"
    textbox_close_92
L8608:
    if_var_21              L8620, 3, 3
    jump_2                 L8628
L8620:
    jump_1                 L854C
L8628:
    if_var_21              L8714, 4, 1
L8638:
    choice_110             v3, 3, 8, 0x818, 0x819, 0x81A, 0x81B    ;= "Tell me about Farm Information" | "Tell me about setting Farm Goods" | "Tell me about Terrain and BGM" | "Back"
    if_var_21              L868C, 3, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x822    ;= "A Tamer can keep up to four Farm Islands. And in each Farm Island, You can place up to eight Digimon, And up to six Farm Goods♪ You can check everything through the Farm Information, Such as Digimon and Farm Goods in the farm, as well as set Boards. On top of that, you can also see how much EXP is gained per day! It's a very important resource, so be sure to check it out!"
    textbox_close_92
L868C:
    if_var_21              L86C0, 3, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x823    ;= "You can set up to six Farm Goods in each Farm Island. You can buy Farm Goods at various shops... As well as receive them as rewards for completing requests♪ It's best you look into what Parameters you want to increase, and then set your Farm Goods accordingly."
    textbox_close_92
L86C0:
    if_var_21              L86F4, 3, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x824    ;= "When it comes to Terrain Boards and BGM Boards, They determine how much EXP a Digimon earns per day! There are Boards ideal for each species of Digimon, And each Terrain Board and BGM Board has 9 different types. But you can only set one Terrain Board, And one BGM Board at a time. So be sure to select the best board for the farm Digimon!"
    textbox_close_92
L86F4:
    if_var_21              L870C, 3, 3
    jump_2                 L8714
L870C:
    jump_1                 L8638
L8714:
    if_var_21              L872C, 4, 2
    jump_2                 L8734
L872C:
    jump_1                 L851C
L8734:
    if_var_21              L8820, 1, 1
L8744:
    choice_110             v2, 2, 8, 0x810, 0x811, 0x812, 0x813    ;= "Tell me about my Party" | "Tell me about the DigiBank" | "Tell me about Exploration Teams" | "Back"
    if_var_21              L8798, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81C    ;= "You can have up to six Digimon in your party. Only the three Digimon at the front can participate in battle. You can change the positions of your Digimon via two methods. During battle, you can use a specific command to switch out. And outside of battle you can open the menu with 'Start' or 'X'♪ After battle, all Digimon will get the same amount of EXP, regardless of their position or participation in battle."
    textbox_close_92
L8798:
    if_var_21              L87CC, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81D    ;= "The DigiBank is a place where you can store your Digimon. You can switch out your party Digimon, or rearrange them. It's useful for when you don't know where to put a Digimon, Since a Tamer can only have up to 40 Digimon Partners at a time."
    textbox_close_92
L87CC:
    if_var_21              L8800, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81E    ;= "You can set up to eight Digimon for the 'Expedition Team'! Expedition Team Digimon will find various items for you. The higher their friendship is, the more variety of items they'll find. Also, a Digimon's level and generation also affects this rate! The higher their level or generation, the better the items!♪ You can take a look at the items the team has found By checking out the 'Expedition Team's Report'!"
    textbox_close_92
L8800:
    if_var_21              L8818, 2, 3
    jump_2                 L8820
L8818:
    jump_1                 L8744
L8820:
    if_var_21              L8838, 1, 2
    jump_2                 L8840
L8838:
    jump_1                 L84EC
L8840:
    if_var_21              L892C, 0, 2
L8850:
    choice_110             v5, 5, 8, 0x825, 0x826, 0x827, 0x828    ;= "Tell me about Saving" | "Tell me about HP & MP Recovery" | "Tell me about the Quest PC" | "Back"
    if_var_21              L88A4, 5, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x829    ;= "Whenever you need to save, just press the X or Start button! Once you've opened up the menu... You can save at any time, anywhere you want!"
    textbox_close_92
L88A4:
    if_var_21              L88D8, 5, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x82A    ;= "Any HP and MP lost during battle... Will be fully replenished whenever your Digimon levels up. Outside of that, there's also the bed in your Private Room, Just press the A button in front of the bed. You can also ask for MarineAngemon's help, but... That'll cost you a few Bits."
    textbox_close_92
L88D8:
    if_var_21              L890C, 5, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x82B    ;= "Hey ^P, did you notice in your Private Room, Next to Lopmon, there's a Quest PC there? Using the Quest PC, you can accept quests from Digimon. They're listed in the PC as 'Requests'. ...You're saying haven't received any quests yet...? Hey don't worry about it. I'm sure as your name gets out, And other Digimon see how reliable you are, You'll receive all sorts of quests! So be sure to take a look at the Quest PC often, okay?"
    textbox_close_92
L890C:
    if_var_21              L8924, 5, 3
    jump_2                 L892C
L8924:
    jump_1                 L8850
L892C:
    if_var_21              L8944, 0, 3
    jump_2                 L894C
L8944:
    jump_1                 L8294
L894C:
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L8970:
    if_flag_47             L89B8, 0x44E, 1    ;= "story part 1"
    if_flag_47             L899C, 0x4CB, 0
    set_handler_55         L89D8
    run_handler_56
L899C:
    if_flag_47             L89B8, 0x4CB, 1
    set_handler_55         L8A38
    run_handler_56
L89B8:
    if_flag_47             L89D4, 0x44E, 0    ;= "story part 1"
    set_handler_55         L8A98
    run_handler_56
L89D4:
    exit_0
L89D8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0xBC3    ;= "If you were a reliable Tamer, ^P The Digimon here would do anything for you! For a Tamer to support the Digital World... In turn, the Tamer also supports the Digimon in it! You could call it a give-and-take relationship."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L8A38:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0xBC4    ;= "Now the first thing we'd like you to do, ^P... ...Is to find the DigiShip! It should be in parts spread out across Patch Prairie. So could you get the addresses of those parts' locations? Don't worry, you won't have to carry it all back."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L8A98:
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    image_show_68          1, 3, 0x10, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x862    ;= "Would you like to know about Repairing?"
    textbox_close_92
    var_set_19             0, 3
    var_set_19             1, 2
    var_set_19             2, 3
    if_flag_47             L8B60, 0x49D, 0
    var_set_19             3, 2
L8B60:
    if_flag_47             L8B7C, 0x49D, 1
    var_set_19             3, 3
L8B7C:
    choice_110             v0, 0, 8, 0x863, 0x869, 0x87C, 0x87B    ;= "What is Repairing?" | "What are Repairing Tools?" | "Tell me about setting DigiPlates" | "I have no questions"
    if_var_21              L8CA4, 0, 0
L8BAC:
    choice_110             v1, 1, 4, 0x864, 0x865, 0x866, 0x864    ;= "How does Repairing work?" | "Anything important to know?" | "Back" | "How does Repairing work?"
    if_var_21              L8C28, 1, 0
    image_show_68          1, 0, 0x7C, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x867    ;= "Repairing is used to clean up dirty Bug Plates, And turn them into DigiBlocks, or 'DigiPlates' for the Evolution Tree. When you want to initiate Repairing, just enter the DigiLab, And select the 'Repairing' option. Repairing uses the Tools from the Tool Menu... To clean up the Bug Plate. But if you make a mistake and damage the plate too much, The plate will explode, so be careful. When you begin the Repairing process... The Bugs on the Plate will begin to move, blocking the data. If the Bugs manage to block the data completely, You won't be able to continue, so finish Repairing quickly, okay?"
    textbox_close_92
    image_show_68          1, 0, -1, 0
L8C28:
    if_var_21              L8C84, 1, 1
    image_show_68          1, 0, 0x7B, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x868    ;= "When you want to change Tools during the process, Just touch the Tool icon on the Tool Menu, okay? When you succeed in Repairing, you'll receive a score, And for the Digimon of the plate you've just finished repairing, That score has a very important meaning to it. It will affect the number of Techniques it can learn, As well as change what is written in the Digimon Record. Once you've successfully repaired that Digimon's plate once, You can select the 'Auto Repair' option, you know? Lopmon will take over the repair process in your place. It's much more casual, plus your score will increase!♪ Also, if you redo a Repair, but it doesn't go well, Or the score you receive isn't as good as your top score, That DigiPlate will turn into a 'Spare Plate'. You can sell these Spare Plates at any shop, But it might be better to find Octomon, instead. After all, I heard that with Octomon... You can trade your Spare Plates for some good items♪"
    textbox_close_92
    image_show_68          1, 0, -1, 0
L8C84:
    if_var_21              L8C9C, 1, 2
    jump_2                 L8CA4
L8C9C:
    jump_1                 L8BAC
L8CA4:
    if_var_21              L9024, 0, 1
L8CB4:
    choice_110             v1, 1, 4, 0x86A, 0x86B, 0x86C, 0x86A    ;= "What Tools can destroy Crystal Bugs?" | "What Tools can fix a DigiPlate?" | "Back" | "What Tools can destroy Crystal Bugs?"
    if_var_21              L8EA0, 1, 0
L8CE4:
    if_flag_47             L8D14, 0x49D, 0
    choice_110             v3, 3, 4, 0x86D, 0x86E, 0x870, 0x86D    ;= "Tell me about the Mega Laser" | "Tell me about the Giga Pick" | "Back" | "Tell me about the Mega Laser"
L8D14:
    if_flag_47             L8D44, 0x49D, 1
    choice_110             v3, 3, 8, 0x86D, 0x86E, 0x86F, 0x870    ;= "Tell me about the Mega Laser" | "Tell me about the Giga Pick" | "Tell me about the Tera Hammer" | "Back"
L8D44:
    if_var_21              L8DA0, 3, 0
    image_show_68          1, 0, 0x7A, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x875    ;= "The Mega Laser is a tool that uses heat to destroy whatever you touch. When using it, just touch the spot you want to destory. It's best used to remove small Crystal Bugs with precision, Or to remove small but complex parts."
    textbox_close_92
    image_show_68          1, 0, -1, 0
L8DA0:
    if_var_21              L8DFC, 3, 1
    image_show_68          1, 0, 0x80, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x876    ;= "The Giga Pick uses vibration to destroy the spot you touch, As well as damage the surrounding area. You can use it by holding your touch on a spot for a long time, But its range is quite large, so be careful when using it, okay?"
    textbox_close_92
    image_show_68          1, 0, -1, 0
L8DFC:
    if_var_21              L8E80, 3, 2
    if_flag_47             L8E24, 0x49D, 0
    jump_2                 L8EA0
L8E24:
    if_flag_47             L8E80, 0x49D, 1
    image_show_68          1, 0, 0x79, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x877    ;= "The Tera Hammer is a tool that causes heavy damage, Not only to wherever you touch, but also a wide surrounding area. It's especially useful when you have large areas to destroy. It destroys Bugs with a bang in a single hit. But if you use it too much, you'll smash the Plate to pieces..."
    textbox_close_92
    image_show_68          1, 0, -1, 0
L8E80:
    if_var_21              L8E98, 3, 3
    jump_2                 L8EA0
L8E98:
    jump_1                 L8CE4
L8EA0:
    if_var_21              L9004, 1, 1
L8EB0:
    choice_110             v2, 2, 8, 0x871, 0x872, 0x873, 0x874    ;= "Tell me about Putty" | "Tell me about the File" | "Tell me about the Cleaner" | "Back"
    if_var_21              L8F2C, 2, 0
    image_show_68          1, 0, 0x7E, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x878    ;= "Putty is used to fix any damage on a DigiPlate. Just touch the damaged area and the Putty will be applied. But remember what I'm about to tell you, okay? After using the Putty, you must use the File to clean it up. Just don't use too much Putty, or you'll be in trouble."
    textbox_close_92
    image_show_68          1, 0, -1, 0
L8F2C:
    if_var_21              L8F88, 2, 1
    image_show_68          1, 0, 0x7F, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x879    ;= "The File is used to remove the Putty after you've used it. You can polish the Putty cleanly if you scrape it with the File. But don't scrape along the DigiPlate, okay? If you do, then the DigiPlate will end up getting damaged again."
    textbox_close_92
    image_show_68          1, 0, -1, 0
L8F88:
    if_var_21              L8FE4, 2, 2
    image_show_68          1, 0, 0x7D, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x87A    ;= "The Cleaner is used to remove the dirt from a DigiPlate. Just touch the dirt and slide across it slowly... And the dirt will be gone in an instant! Be sure to remove all the dirt, make it sparkle!♪"
    textbox_close_92
    image_show_68          1, 0, -1, 0
L8FE4:
    if_var_21              L8FFC, 2, 3
    jump_2                 L9004
L8FFC:
    jump_1                 L8EB0
L9004:
    if_var_21              L901C, 1, 2
    jump_2                 L9024
L901C:
    jump_1                 L8CB4
L9024:
    if_var_21              L90A8, 0, 2
    image_show_68          1, 1, 0x83, 8
    image_show_68          1, 0, 0x84, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x87D    ;= "In the DigiLab, if you chose the 'DigiPlate' option, You can then set a DigiPlate into the Evolution Tree. First, select what Plate you want to set from the available Plates. Then select the correct Evolution Tree for the Plate. Then the DigiPlate you have selected will be in the tray, Just touch and slide the Plate into the correct slot in the Tree. If you choose the wrong slot, you won't be able to set it. The Digimon's silhouette is displayed on the slot as a hint♪"
    textbox_close_92
    image_show_68          1, 0, -1, 0
    image_show_68          1, 1, -1, 0
L90A8:
    if_var_21              L90C0, 0, 3
    jump_2                 L90C8
L90C0:
    jump_1                 L8B7C
L90C8:
    actor_set_pose_114     0x14, 1, 5, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 3, -1, 0
    field_screen_153       0, 0
    control_on_57
    set_handler_55         0
    ret_7
L9124:
    set_handler_55         L9134
    run_handler_56
    exit_0
L9134:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x16, 0x1A7, 0xBDB    ;= "Welcome to the Item Shop! Are you short on anything?"
    textbox_close_92
    field_screen_153       3, 0
    shop_open_120          0
    music_play_41          8    ;= "bm100: DigiBase rooms"
    field_screen_153       0, 0
    control_on_57
    actor_set_pose_114     0x16, 1, 5, 0
    set_handler_55         0
    ret_7
L91BC:
    if_flag_47             L91F8, 0x453, 1    ;= "story finished"
    if_flag_47             L91F8, 0x546, 0
    if_flag_47             L91F8, 0x465, 0    ;= "Tamer Rank 5"
    set_handler_55         L9264
    run_handler_56
L91F8:
    if_flag_47             L9234, 0x453, 1    ;= "story finished"
    if_flag_47             L9234, 0x546, 1
    if_flag_47             L9234, 0x465, 0    ;= "Tamer Rank 5"
    set_handler_55         L92C4
    run_handler_56
L9234:
    if_flag_47             L9260, 0x453, 1    ;= "story finished"
    if_flag_47             L9260, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L9324
    run_handler_56
L9260:
    exit_0
L9264:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xED2    ;= "Yo, Sailor! Amazing! Superb! I knew you could! My treasured buddy!♪"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L92C4:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xED3    ;= "You said before that you got a challenge from the DigiColosseum, And that you'd have a chance to become a Legend Tamer. Sounds like fun! You should go!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L9324:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xED4    ;= "Oh, ^P! The Legend! Incredible! You're a legend! What a great legend! ...But what does that mean, again? ...Oh, I know! You're a Sailor! Right?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L9384:
    if_flag_47             L93C0, 0x453, 1    ;= "story finished"
    if_flag_47             L93C0, 0x546, 0
    if_flag_47             L93C0, 0x465, 0    ;= "Tamer Rank 5"
    set_handler_55         L942C
    run_handler_56
L93C0:
    if_flag_47             L93FC, 0x453, 1    ;= "story finished"
    if_flag_47             L93FC, 0x546, 1
    if_flag_47             L93FC, 0x465, 0    ;= "Tamer Rank 5"
    set_handler_55         L948C
    run_handler_56
L93FC:
    if_flag_47             L9428, 0x453, 1    ;= "story finished"
    if_flag_47             L9428, 0x465, 1    ;= "Tamer Rank 5"
    set_handler_55         L94EC
    run_handler_56
L9428:
    exit_0
L942C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xED5    ;= "Oh, if it isn't the Digital World's Super Platinum Real Tamer. Also known as the Real Platinum Death Tamer!... Right, ^P? ......... Hm? What's with that weird face? Well, I thought it was a cute name..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L948C:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xED6    ;= "Hey, is it true you're going to take on the Legend Tamer match? ...Hm? What, you haven't heard? But I thought they were waiting for you to enter at the Colosseum...? ^P! You gotta work hard and conquer this thing! I've already thought of a cool title for when you rank up! ...Come on now, there's no need to be so modest♪"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L94EC:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xED7    ;= "You did it, ^P! You made it to Legend Rank!? You're the Digital World's Super Legendary Rock 'n Roll Tamer! Also known as the Rock 'n Death Tamer!... Right, ^P? ......... ...What's with that look? I thought it was a cool title..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L954C:
    set_handler_55         L9558
    exit_0
L9558:
    call_6                 L97F4
    map_unload_51          0
    warp_70                7, 1, 0    ;= "Private Room, map 1001"
L9578:
    set_handler_55         L9584
    exit_0
L9584:
    call_6                 L97F4
    map_unload_51          0
    warp_70                8, 1, 0    ;= "Yggdrasil Room, map 1002"
L95A4:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L95BC:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L965C, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L963C, 0, 0
    digireport_175         1
    jump_5                 L9644
L963C:
    digireport_175         0
L9644:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L965C:
    wait_frames_11         0
    jump_1                 L95BC
L966C:
    set_handler_55         L9678
    exit_0
L9678:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L96BC, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L96CC
L96BC:
    control_on_57
    set_handler_55         0
    ret_7
L96CC:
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
    spawn_slot_22          0, LC6C0
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L97F4
    if_flag_47             L97CC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L97CC:
    if_flag_47             L97F4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L97F4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L9810:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L9844:
    set_handler_55         L9850
    exit_0
L9850:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L9DE0, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L9D18, 0x577, 1
    if_flag_47             L9D18, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L9D18:
    if_flag_47             L9DB8, 0x453, 0    ;= "story finished"
    if_flag_47             L9D50, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L9D50:
    if_flag_47             L9D78, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L9D78:
    if_flag_47             L9DA0, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L9DA0:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L9DB8:
    if_flag_47             L9DE0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L9DE0:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L9E04:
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
    if_var_21              L9EF0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L9EF0:
    if_var_21              L9F2C, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L9F2C:
    if_var_21              LA024, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, LB048
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 LAB50
LA024:
    set_handler_55         0
    ret_7
LA030:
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
    if_var_21              LA11C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LA11C:
    if_var_21              LA2EC, 0x5000, -1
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
    spawn_slot_22          0, LB088
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LA2BC, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LA294, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LA294:
    if_flag_47             LA2BC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LA2BC:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LAB50
LA2EC:
    set_handler_55         0
    ret_7
LA2F8:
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
    if_var_21              LA3E4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LA3E4:
    if_var_21              LA5B4, 0x5000, -1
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
    spawn_slot_22          0, LB0C8
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LA584, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LA55C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LA55C:
    if_flag_47             LA584, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LA584:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LAB50
LA5B4:
    set_handler_55         0
    ret_7
LA5C0:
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
    if_var_21              LA6AC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LA6AC:
    if_var_21              LA87C, 0x5000, -1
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
    spawn_slot_22          0, LB108
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LA84C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LA824, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LA824:
    if_flag_47             LA84C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LA84C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LAB50
LA87C:
    set_handler_55         0
    ret_7
LA888:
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
    if_var_21              LA974, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LA974:
    if_var_21              LAB44, 0x5000, -1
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
    spawn_slot_22          0, LB108
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LAB14, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LAAEC, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LAAEC:
    if_flag_47             LAB14, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LAB14:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LAB50
LAB44:
    set_handler_55         0
    ret_7
LAB50:
    var_set_19             1, 0
    music_save_97
    if_var_21              LAB88, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
LAB88:
    if_var_21              LABB0, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
LABB0:
    field_screen_153       0, 0
    if_var_21              LABFC, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
LABFC:
    if_var_21              LAC5C, 1, 0
    if_flag_47             LAC34, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LAC34:
    if_flag_47             LAC5C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LAC5C:
    if_var_21              LAC84, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
LAC84:
    if_var_21              LACAC, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
LACAC:
    if_var_21              LACD4, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
LACD4:
    if_var_21              LACFC, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
LACFC:
    if_var_21              LAD24, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
LAD24:
    if_var_21              LAD4C, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
LAD4C:
    if_var_21              LAD74, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
LAD74:
    if_var_21              LAD9C, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
LAD9C:
    if_var_21              LADC4, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
LADC4:
    if_var_21              LADEC, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
LADEC:
    if_var_21              LAE14, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
LAE14:
    if_var_21              LAE3C, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
LAE3C:
    if_var_21              LAE64, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
LAE64:
    if_var_21              LAE8C, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
LAE8C:
    if_var_21              LAEB4, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
LAEB4:
    if_var_21              LAEDC, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
LAEDC:
    if_var_21              LAF04, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
LAF04:
    if_var_21              LAF2C, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
LAF2C:
    if_var_21              LAF54, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
LAF54:
    if_var_21              LAF7C, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
LAF7C:
    if_var_21              LAFA4, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
LAFA4:
    if_var_21              LAFCC, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
LAFCC:
    if_var_21              LAFF4, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
LAFF4:
    if_var_21              LB01C, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
LB01C:
    if_var_21              LB044, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
LB044:
    ret_7
LB048:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LB088:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LB0C8:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LB108:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LB148:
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
LB220:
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
LB2F8:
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
LB3D0:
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
LB4A8:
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
LB580:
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
LB658:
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
LB730:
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
LB808:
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
LB8E0:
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
LB9B8:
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
LBA90:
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
LBB68:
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
LBCFC:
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
LBE90:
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
    spawn_slot_22          0, LBF8C
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
LBF8C:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LBFC8:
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
    spawn_slot_22          0, LC0C4
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
LC0C4:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LC100:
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
    spawn_slot_22          0, LC368
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
LC368:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
LC3A4:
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
    spawn_slot_22          0, LC60C
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
LC60C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
LC648:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
LC684:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
LC6C0:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LC710:
    exit_0
.data
.points  ; id, x, y
    .point 400, 176, 360
    .point 196, 192, 288
    .point 195, 128, 232
    .point 194, 240, 184
    .point 193, 224, 176
    .point 192, 208, 168
    .point 191, 192, 160
    .point 190, 176, 168
    .point 189, 160, 176
    .point 188, 128, 208
    .point 187, 64, 208
    .point 186, 80, 216
    .point 185, 96, 224
    .point 184, 112, 232
    .point 183, 144, 264
    .point 182, 288, 336
    .point 181, 304, 344
    .point 180, 448, 416
    .point 172, 432, 312
    .point 171, 464, 296
    .point 170, 448, 304
    .point 167, 336, 264
    .point 166, 368, 248
    .point 165, 352, 256
    .point 157, 272, 327
    .point 156, 256, 352
    .point 155, 240, 345
    .point 154, 320, 319
    .point 153, 304, 312
    .point 152, 320, 351
    .point 151, 448, 416
    .point 150, 320, 335
    .point 149, 288, 351
    .point 148, 304, 343
    .point 147, 272, 344
    .point 146, 256, 336
    .point 145, 304, 327
    .point 144, 288, 319
    .point 143, 288, 335
    .point 142, 144, 263
    .point 141, 112, 231
    .point 140, 64, 208
    .point 136, 400, 392
    .point 135, 416, 320
    .point 134, 256, 336
    .point 133, 272, 344
    .point 132, 288, 352
    .point 131, 288, 320
    .point 130, 304, 328
    .point 129, 176, 360
    .point 128, 192, 160
    .point 127, 208, 168
    .point 126, 224, 256
    .point 125, 336, 344
    .point 124, 320, 304
    .point 123, 256, 272
    .point 122, 240, 280
    .point 121, 448, 304
    .point 120, 352, 352
    .point 119, 336, 360
    .point 118, 320, 336
    .point 117, 304, 344
    .point 116, 352, 320
    .point 115, 288, 336
    .point 114, 272, 296
    .point 113, 336, 264
    .point 112, 144, 264
    .point 111, 112, 232
    .point 110, 80, 216
    .point 109, 416, 400
    .point 108, 240, 344
    .point 107, 272, 360
    .point 106, 320, 352
    .point 105, 224, 176
    .point 104, 304, 312
    .point 103, 336, 328
    .point 102, 224, 384
    .point 101, 192, 364
    .point 100, 256, 320
    .point 0, 80, 216
    .point 1, 336, 264
    .point 2, 432, 312
    .point 3, 416, 400
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 5,  400, 312,  416, 304,  448, 320,  432, 328
    .area 4,  368, 408,  432, 376,  447, 384,  384, 416
    .area 3,  400, 424,  463, 392,  496, 408,  432, 440
    .area 2,  496, 296,  465, 312,  432, 296,  464, 280
    .area 1,  400, 248,  369, 264,  336, 248,  368, 232
    .area 0,  24, 204,  56, 188,  80, 200,  48, 216
