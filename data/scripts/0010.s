; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0xAA1C, 0xAAFC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xE, 0, 0
    if_flag_47             L0068, 0x4B8, 1
    if_flag_47             L0068, 0x521, 0    ;= "got: Graphics Board Central Address"
    music_play_41          8    ;= "bm100: DigiBase rooms"
L0068:
    if_flag_47             L0080, 0x522, 1
    music_play_41          8    ;= "bm100: DigiBase rooms"
L0080:
    if_flag_47             L00B8, 0x451, 1    ;= "story part 4"
    if_flag_47             L00B8, 0x525, 1
    if_flag_47             L00B8, 0x526, 0
    music_play_41          -1    ;= "stop"
L00B8:
    menu_script_69         L7974
    if_flag_47             L00D8, 0x68, 1    ;= "back after a lost battle"
    call_6                 L46F4
L00D8:
    if_flag_47             L0110, 0x44F, 1    ;= "story part 2"
    if_flag_47             L0110, 0x4B7, 1
    if_flag_47             L0110, 0x4B8, 0
    call_6                 L03F0
L0110:
    if_flag_47             L0148, 0x451, 1    ;= "story part 4"
    if_flag_47             L0148, 0x521, 1    ;= "got: Graphics Board Central Address"
    if_flag_47             L0148, 0x522, 0
    call_6                 L3288
L0148:
    if_flag_47             L0180, 0x451, 1    ;= "story part 4"
    if_flag_47             L0180, 0x525, 1
    if_flag_47             L0180, 0x526, 0
    call_6                 L4D3C
L0180:
    if_flag_47             L0198, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    call_6                 L5294
L0198:
    call_6                 L034C
    call_6                 L01C8
    player_place_54        4, 0, 0
    call_6                 L7B18
    goto_10                L78AC
L01C8:
    if_flag_47             L0208, 0x4B8, 1
    actor_spawn_53         0x65, L58FC, 0x12, 0x1A2, 3, 1, 7, 2, 0, 0, 0
L0208:
    if_flag_47             L0268, 0x44F, 1    ;= "story part 2"
    if_flag_47             L0268, 0x4B8, 1
    if_flag_47             L0268, 0x4C0, 0
    actor_spawn_53         0x72, LAA18, 0x16, 0x268, 1, 1, 7, 2, 0, 0, 0
L0268:
    if_flag_47             L02C8, 0x44F, 1    ;= "story part 2"
    if_flag_47             L02C8, 0x4B8, 1
    if_flag_47             L02C8, 0x4C0, 0
    actor_spawn_53         0x6B, L657C, 0x15, 0x1A4, 1, 1, 7, 2, 0, 0, 0
L02C8:
    if_flag_47             L0308, 0x521, 1    ;= "got: Graphics Board Central Address"
    actor_spawn_53         0x76, L66A0, 0x13, 0x183, 1, 1, 7, 2, 0, 0, 0
L0308:
    if_flag_47             L0348, 0x521, 1    ;= "got: Graphics Board Central Address"
    actor_spawn_53         0x77, L6D30, 0x14, 0x184, 5, 1, 7, 2, 0, 0, 0
L0348:
    ret_7
L034C:
    area_trigger_52        0, L73C0, 3, 0
    area_trigger_52        1, L7854, 1, 0
    area_trigger_52        2, L7880, 1, 0
    area_trigger_52        3, L49E8, 3, 0
    area_trigger_52        4, L0948, 1, 0
    area_trigger_52        5, L3A60, 1, 0
    area_trigger_52        6, L3F3C, 1, 0
    area_trigger_52        7, L4418, 1, 0
    ret_7
L03F0:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x1A2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_spawn_53         0x66, 0, 0xA, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xA, 3, 7, 0
    actor_spawn_53         0x6B, 0, 0xB, 0x1A4, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 5, 0
    flag_set_45            0x4B8
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    var_set_19             0, 0
    spawn_slot_22          0, L5624
    sound_play_43          0x5A    ;= "se322"
    sound_wait_44          0x5A    ;= "se322"
    wait_frames_11         0x1E
    music_play_41          8    ;= "bm100: DigiBase rooms"
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    party_heal_138
    var_set_19             0, 1
    wait_frames_11         0x78
    slot_stop_26           0
    actor_set_frame_79     8, 0x2F, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x1BC    ;= "Hmm... About half of the Evolution Tree has been messed up... The Evolution Program itself has also been modified... At this rate, Digimon won't be able to Digivolve or Degenerate."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A2, 0x1BD    ;= "Hey, it'll be okay! We've only just started working on it. There's bound to be plenty of surprises, but for now, all we can do is our best, right, Terriermon?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_set_pose_114     0xA, 3, 3, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         0xA, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x69, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x1BE    ;= "Good morning, ^P. Did you sleep well?"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x1BF    ;= "Asuka and Hiroyuki have already gotten up. They're waiting at the entrance. You should go talk to them."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_place_77         0xA, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
    ret_7
L0948:
    if_flag_47             L09A4, 0x44F, 1    ;= "story part 2"
    if_flag_47             L09A4, 0x4C8, 1    ;= "quest counter visited"
    if_flag_47             L09A4, 0x4C9, 0
    var_get_info_133       5, 2, -1
    if_var_21              L09A4, 0x4002, 3
    set_handler_55         L0A60
    run_handler_56
L09A4:
    if_flag_47             L0A00, 0x450, 1    ;= "story part 3"
    if_flag_47             L0A00, 0x4E9, 1
    if_flag_47             L0A00, 0x4EA, 0
    var_get_info_133       5, 2, -1
    if_var_21              L0A00, 0x4002, 8
    set_handler_55         L21D0
    run_handler_56
L0A00:
    if_flag_47             L0A5C, 0x451, 1    ;= "story part 4"
    if_flag_47             L0A5C, 0x529, 1
    if_flag_47             L0A5C, 0x52A, 0
    var_get_info_133       5, 2, -1
    if_var_21              L0A5C, 0x4002, 0xC
    set_handler_55         L29A8
    run_handler_56
L0A5C:
    exit_0
L0A60:
    flag_set_45            0x4C9
    flag_set_45            0x91A
    flag_clear_46          0x44F    ;= "story part 2"
    flag_set_45            0x450    ;= "story part 3"
    flag_clear_46          0xC0    ;= "other wild battle music (0x23)"
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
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
    actor_place_77         0, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x73, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    actor_emote_81         8, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    sound_play_43          0x77    ;= "se351"
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x13C, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x152, 0xD0, 0x8000, 0
    wait_camera_73         0
    camera_look_at_74      8, 0, 0, 0x8000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    sound_play_43          0x2787    ;= "stop se351"
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_spawn_53         0x68, 0, 9, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_spawn_53         0x72, 0, 0xB, 0x1A4, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 1, 0
    wait_frames_11         0xF
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xB, 0
    actor_place_77         0xB, -1, 0x6D, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 1, 0
    camera_look_at_74      0xB, 0, 0, 0x1000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2BC    ;= "^P! Asuka! T-t-t-this is terrible! Hiroyuki suddenly took off in the DigiShip!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2BD    ;= "That idiot... I bet he's gone off to look for Yui and Takuto. Why couldn't he just wait for us..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2BE    ;= "It's crazy however you look at it! I mean, rumor has it... the Selectors have already taken over South Bridge!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         8, 1, 0
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2BF    ;= "Do you know where Hiroyuki is now?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2C0    ;= "It should be possible to figure out Hiroyuki's location... since the ship emits a signal as it's moving."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    wait_frames_11         0xF
    actor_spawn_53         0x6A, 0, 0xC, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 7, 0
    camera_look_at_74      0xC, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xC, 0
    actor_place_77         0xC, -1, 0x6E, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2C1    ;= "Hey! Patamon! What happened to the DigiShip?! We just received a strange signal coming from South Bridge, but... ...Huh? Wait. If you're here, ^P... who's in the ship?"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xB, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xB, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2C2    ;= "...Hiroyuki. I had just finished setting the address to South Bridge... I only took my eyes off him for a second, and he was gone."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         0xC, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xB, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2C3    ;= "It's not your fault, Patamon! That idiot is always acting like this, always causing trouble without any consideration for others. He goes around causing a fuss and annoying everyone. He never stops to think about how his actions will affect others. It's probably for the best that you took your eyes off of him, Patamon. Otherwise you'd probably be stuck on that ship with him right now!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2C4    ;= "...Hey, does Hiroyuki even know how to pilot the ship? He'll be alright... won't he...?"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_emote_81         8, 1, 0
    actor_emote_81         9, 1, 0
    actor_emote_81         0xB, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0xB, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2C5    ;= "H-he'll be fine, I'm sure! He may be stupid... But he's got some surprisingly good reflexes. If something were to happen, I doubt he'd get hurt."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2C6    ;= "I-is that so...? Well, if push comes to shove, the Autopilot should kick in... As long as nothing else goes wrong..."
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    wait_frames_11         0xF
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xC, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xC, 3, 5, 0
    sound_play_43          0x78    ;= "se352"
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0xF2, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_set_72          0x112, 0xB0, 0x8000, 0
    wait_camera_73         0
    camera_look_at_74      8, 0, 0, 0x8000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    sound_play_43          0x2788    ;= "stop se352"
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2C7    ;= "Wait, that sound... was that the DigiShip returning?!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_place_77         0xB, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xC, -1, 0x71, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x67, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 3, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2C8    ;= "Patamon! Be careful! We don't know what the situation is inside it yet!"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_emote_81         0xC, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0xF
    actor_emote_81         0xC, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 3, 1, 0
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xB, 0
    actor_place_77         0xC, -1, 0x6D, 0x1000, 0
    actor_place_77         0xB, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x74, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 3, 5, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 1, 0
    actor_set_pose_114     0xC, 3, 3, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2C9    ;= "This is terrible... Everything's ruined..."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xC, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2CA    ;= "Huh? Is it broken?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2CB    ;= "Could it have crashed again?"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2CC    ;= "No, no, the ship itself seems fine, but... The location data of South Bridge... all of the access points... They've all been erased from the ship's system... why..?"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2CD    ;= "H-huh?! B-but hey! The ship returned safely at least! So we've managed to avoid the worst possible situation, right?"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2CE    ;= "So... what about Hiroyuki?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2CF    ;= "...There's no one on the ship."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         9, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2D0    ;= "What does he think he's doing, that stupid airhead! ^P! Let's take the ship and follow Hiroyuki! When we find that idiot, we'll have to teach him a lesson!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A4, 0x2D1    ;= "The address has been erased from the DigiShip's system... And the DigiPort in the area is still unopened. Therefore, if you want to go to South Bridge, You'll need to go and open the gate manually before you can fly there."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2D2    ;= "What? So in order to fly to South Bridge, we'd now have to already be there first somehow? That doesn't make any sense... Are you saying it's impossible? Then how are we supposed to go after Hiroyuki...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xC, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0x3C
    actor_emote_81         0xC, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0x3C
    actor_emote_81         0xC, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0x3C
    actor_set_pose_114     0xC, 1, 1, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x195, 0x2D3    ;= "I have an idea! If you can find Armadillomon, I'm sure you can figure something out! You might have heard this before, but... A Digging Digimon on your team can help you reach South Bridge! Why don't you go to Login Mountain and ask Armadillomon about it?"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x2D4    ;= "Alright... ^P! Let's head to Login Mountain and find Armadillomon!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_remove_83        9, 0
    actor_place_77         0xB, -1, 0x72, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_remove_83        0xB, 0
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        0xC, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xD, 0, 0    ;= "Digibase Port, map 1013"
    ret_7
L21D0:
    flag_set_45            0x4EA
    flag_clear_46          0x450    ;= "story part 3"
    flag_set_45            0x451    ;= "story part 4"
    world_unlock_117       2
    area_unlock_118        0xC
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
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
    actor_place_77         0, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x73, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_set_pose_114     8, 1, 3, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    actor_spawn_53         0x6A, 0, 0xB, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 7, 0
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xB, 0
    actor_place_77         0xB, -1, 0x75, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x3AF    ;= "Oh, ^P! Great timing! I have something I'd like to discuss with you, if you don't mind?"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         8, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x68, 0x1000, 0
    actor_place_77         0xB, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xB, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         0xF
    actor_spawn_53         0x68, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x3B0    ;= "Gatomon has checked the Graphics Board Continent address. It appears to be on a different server."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3B1    ;= "A different... server...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x3B2    ;= "Well, to put it simply... it's like a different world. The Digital World itself exists within the Network, so the more servers that are connected, the larger it grows."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3B3    ;= "A different world...? That sounds really amazing... What kind of place is Graphics Board Continent, anyway?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x3B4    ;= "It appears to have copied data from a range of different servers. It contains geographical data found in the Digital World... And has built itself off that data, with small changes here and there. We're not picking up any detectable traps on our scans. On top of that, there are no signs of any Selectors, So at the very least, it doesn't seem to be a Selector trap."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3B5    ;= "So there won't be any nasty surprises waiting for us?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x3B6    ;= "I can't guarantee that. We really don't have enough information. Originally, that server was merely a copy of ours, But when you compare data size, it's much bigger than here. It's so big and vast that anything could be hidden there... It's dangerous for you, Hiroyuki, so why don't you stay here?"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3B7    ;= "Really? Well, if you say so... Good luck, ^P! Be careful!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x3B8    ;= "I'm sure whatever happens, ^P can handle it. After all, they've protected us this entire time, right?"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_place_77         8, -1, 0x72, 0x1000, 0
    wait_frames_11         0x78
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xD, 0, 0    ;= "Digibase Port, map 1013"
    ret_7
L29A8:
    flag_set_45            0x52A
    flag_clear_46          0x451    ;= "story part 4"
    flag_set_45            0x452    ;= "story part 5"
    area_unlock_118        0x17
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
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
    actor_place_77         0, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_spawn_53         0x73, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    actor_spawn_53         0x6A, 0, 9, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, 7, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_place_77         9, -1, 0x75, 0x1000, 0
    wait_actor_idle_78     9, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x616    ;= "^P! We've finally figured it out! The location of the Selectors' Digiship, we've tracked it...! Could you come over here for a second? It's, uh...."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_emote_81         8, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x68, 0x1000, 0
    actor_place_77         9, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x617    ;= "A strange island has appeared south of Graphics Board Continent! Nothing like that is meant to exist on this server, though. We're getting multiple signals from Digivices coming from there though, So it's looking like that island is the Selectors' hideout. We looked further into it, and... ...apparently it's Archive Island."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    camera_set_72          0x102, 0x90, 0x1000, 0
    wait_camera_73         0
    actor_emote_81         0x13, 0, 0
    actor_emote_81         0x14, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x13, 0
    actor_wait_emote_82    0x14, 0
    actor_place_77         0x13, -1, 0x7A, 0x1000, 0
    actor_place_77         0x14, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0x13, 0
    wait_actor_idle_78     0x14, 0
    actor_place_77         0x13, -1, 0x74, 0x1000, 0
    actor_place_77         0x14, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0x13, 0
    wait_actor_idle_78     0x14, 0
    actor_set_pose_114     0x13, 1, 3, 0
    actor_set_pose_114     0x14, 1, 3, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x184, 0x618    ;= "Wait... Archive Island? I've heard that name before... A Digimon from North City was telling me about it. Isn't that the place nobody's ever been to? The phantom island?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x619    ;= "Yes... rumors say it's existed since the birth of the Digital World. Others say it's where deleted Digimon go when destroyed... I've heard many stories, but I never thought it actually existed..."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x183, 0x61A    ;= "Is there supposed to be something important or special there?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x61B    ;= "If I remember correctly... the Ancient Tree is located there... It's said to be the original form of our current Evolution Tree system. They say that all Digimon were originally born on that island... ...and that eventually, they all return there..."
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x14, 4, -1, 0
    say_93                 0x14, 0x184, 0x61C    ;= "Whoa, that sounds amazing! And you get to go see it, ^P! ...oh, sorry. I guess it's not exactly a vacation, huh..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x13, 4, -1, 0
    say_93                 0x13, 0x183, 0x61D    ;= "I'm sure the Selectors are planning something there. But it's too dangerous for us. We'd probably just get in the way. We'd have to be Tamers of your calibre to be of use there... ...isn't that right, ^P?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x61E    ;= "I agree that the Selectors must be up to something. Look, ^P, I know you're a great Tamer, but just... Don't let your guard down, alright?"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x195, 0x61F    ;= "Good luck, ^P! Defeat those Selectors... And save everyone!"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x13, 1, 5, 0
    actor_set_pose_114     0x14, 1, 5, 0
    actor_set_pose_114     9, 3, 5, 0
    actor_place_77         8, -1, 0x72, 0x1000, 0
    wait_frames_11         0x78
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0x12, 0
    actor_remove_83        0x13, 0
    actor_remove_83        0x14, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xD, 0, 0    ;= "Digibase Port, map 1013"
    ret_7
L3288:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x6C, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x78, 0, 9, 0x181, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 0xA, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xB, 0x184, 5, 0, 7, 2, 0, 0, 0
    flag_set_45            0x522
    area_unlock_118        0x16
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    var_set_19             0, 0
    spawn_slot_22          0, L5624
    sound_play_43          0x5A    ;= "se322"
    sound_wait_44          0x5A    ;= "se322"
    wait_frames_11         0x1E
    music_play_41          8    ;= "bm100: DigiBase rooms"
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    var_set_19             0, 1
    wait_frames_11         0x78
    slot_stop_26           0
    actor_set_frame_79     8, 0x2F, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xA, 0
    actor_emote_81         9, 4, 0
    actor_emote_81         0xA, 4, 0
    actor_emote_81         0xB, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x7C, 0x1000, 0
    actor_place_77         0xA, -1, 0x78, 0x1000, 0
    actor_place_77         0xB, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x183, 0x527    ;= "Good morning, ^P, did you sleep well?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x528    ;= "You must have been exhausted. You were out like a light! ...well, I guess that's not much of a surprise, though."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x183, 0x529    ;= "After everything that happened, we're all safe and sound. And it's all thanks to you, all the trouble you went through... ^P, I want to thank you again for everything you did."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x52A    ;= "I gotta thank you for saving Yui and Takuto, too. Thanks, ^P."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x52B    ;= "Okay, it's time! This is your chance to show your strength, ^P. Give it your all at the Colosseum! Don't hold back now!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x183, 0x52C    ;= "Yeah! Do your best, ^P!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x52D    ;= "Asuka and the others have been waiting for you to wake up. Be sure to go check on them at the Entrance later, got it?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_place_77         0xA, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_place_77         0xB, -1, 0x77, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_place_77         9, -1, 0x68, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     9, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
    ret_7
L3A60:
    if_flag_47             L3A9C, 0x44F, 1    ;= "story part 2"
    if_flag_47             L3A9C, 0x4C8, 1    ;= "quest counter visited"
    if_flag_47             L3A9C, 0x4CA, 0
    set_handler_55         L3AA0
    run_handler_56
L3A9C:
    exit_0
L3AA0:
    flag_set_45            0x4CA
    control_off_58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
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
    actor_place_77         0, -1, 0x7D, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_place_77         0x12, -1, 0x83, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x82, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 7, 0
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D5    ;= "Hehehehe. Quests! Quests!♪ Everyone's got 'Quests' for ^P♪ I better hurry and let ^P know!♪"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_emote_81         0x12, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x12, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 3, 0
    wait_frames_11         0x1E
    actor_place_77         0x12, -1, 0x83, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D6    ;= "Hey, ^P! Lookie here!♪ You've already received Quests through the Quest PC!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x82, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 7, 0
    wait_frames_11         0x3C
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D7    ;= "Other Digimon are very curious about you, ^P♪ If you help them out, I'm sure they'll come to like you. That's why I'll leave it to you, ^P! Do your best!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D8    ;= "If you want to know the details of your current Quest... Just press the Start or X Button to open the Menu screen. There, you can see all you need to know♪"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xA, 0x7D, 0    ;= "Private Room, map 1007"
    ret_7
L3F3C:
    if_flag_47             L3F78, 0x44F, 1    ;= "story part 2"
    if_flag_47             L3F78, 0x4C8, 1    ;= "quest counter visited"
    if_flag_47             L3F78, 0x4CA, 0
    set_handler_55         L3F7C
    run_handler_56
L3F78:
    exit_0
L3F7C:
    flag_set_45            0x4CA
    control_off_58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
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
    actor_place_77         0, -1, 0x7E, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    actor_place_77         0x12, -1, 0x83, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x82, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 7, 0
    camera_look_at_74      0x12, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D5    ;= "Hehehehe. Quests! Quests!♪ Everyone's got 'Quests' for ^P♪ I better hurry and let ^P know!♪"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_emote_81         0x12, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x12, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 3, 0
    wait_frames_11         0x1E
    actor_place_77         0x12, -1, 0x83, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D6    ;= "Hey, ^P! Lookie here!♪ You've already received Quests through the Quest PC!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x82, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 7, 0
    wait_frames_11         0x3C
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D7    ;= "Other Digimon are very curious about you, ^P♪ If you help them out, I'm sure they'll come to like you. That's why I'll leave it to you, ^P! Do your best!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0x12, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2D8    ;= "If you want to know the details of your current Quest... Just press the Start or X Button to open the Menu screen. There, you can see all you need to know♪"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xA, 0x7E, 0    ;= "Private Room, map 1007"
    ret_7
L4418:
    if_flag_47             L4454, 0x44F, 1    ;= "story part 2"
    if_flag_47             L4454, 0x4C8, 1    ;= "quest counter visited"
    if_flag_47             L4454, 0x4CA, 0
    set_handler_55         L4458
    run_handler_56
L4454:
    exit_0
L4458:
    flag_set_45            0x4CA
    control_off_58
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, 3, 0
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
    actor_place_77         0, -1, 0x84, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_emote_81         0x12, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x12, 0
    wait_frames_11         0xF
    actor_place_77         0x12, -1, 0x86, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 1, 0
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x1A2, 0x2E0    ;= "Hey, ^P, take a look!♪ You've received more Quests through the Quest PC! The Digimon are growing more and more curious about you! I'm sure if you keep helping, they'll grow quite fond of you. So just do your best, ^P! If you get stuck at any time during a Quest... Just press the X Button or Start Button to open the menu. There you can check the details♪"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0x12, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xA, 0x84, 0    ;= "Private Room, map 1007"
    ret_7
L46F4:
    layers_show_88         3, 0x1F
    music_play_41          -1    ;= "stop"
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x64, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 9, 0x1A2, 1, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     9, 0x12, -1, 0
    if_flag_47             L481C, 0x521, 1    ;= "got: Graphics Board Central Address"
    actor_spawn_53         0x76, 0, 0xA, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xB, 0x184, 5, 0, 7, 2, 0, 0, 0
L481C:
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    var_set_19             0, 0
    spawn_slot_22          0, L5624
    sound_play_43          0x5A    ;= "se322"
    sound_wait_44          0x5A    ;= "se322"
    wait_frames_11         5
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    music_play_41          8    ;= "bm100: DigiBase rooms"
    var_set_19             0, 1
    wait_frames_11         0x78
    slot_stop_26           0
    party_heal_138
    textbox_open_90        0, 2, 0
    actor_set_frame_79     9, 2, -1, 0
    say_93                 9, 0x1A2, 0x706    ;= "Oh, ^P Are you doing okay? Everyone has high hopes for you. Good luck♪"
    textbox_close_92
    actor_set_frame_79     9, 0x12, -1, 0
    actor_place_77         9, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_frame_79     9, 0x14, -1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    flag_clear_46          0x68    ;= "back after a lost battle"
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
    ret_7
L49E8:
    if_facing_115          L4A08, 0, 7, 0
    set_handler_55         L4A0C
    run_handler_56
L4A08:
    exit_0
L4A0C:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    camera_look_at_74      0, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    choice_110             1, 1, 1, 0x710, 0x711, 0x710, 0x70F    ;= "I'd like to rest" | "I won't rest" | "I'd like to rest" | "Do you want to take a rest?"
    if_var_21              L4CCC, 1, 0
    actor_change_sprite_132 0, 0, 0x17E, 1, 0, 7, 2
    actor_place_77         0, -1, 0x6C, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    actor_change_sprite_132 0, 0, 0x17B, 4, 0, 7, 2
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x34, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    music_play_41          -1    ;= "stop"
    var_set_19             0, 0
    spawn_slot_22          0, L5624
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0x5A
    sound_play_43          0x5A    ;= "se322"
    sound_wait_44          0x5A    ;= "se322"
    wait_frames_11         5
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    var_set_19             0, 1
    music_play_41          8    ;= "bm100: DigiBase rooms"
    wait_frames_11         0x64
    slot_stop_26           0
    wait_frames_11         0xF
    textbox_open_90        0, 0xC, 1, 0, 0x12
    party_heal_138
    say_93                 0, 0, 0x712    ;= "Your Digimon's HP and MP were fully restored!"
    textbox_close_92
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
L4CCC:
    if_var_21              L4D10, 1, 1
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
L4D10:
    actor_change_sprite_132 0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    control_on_57
    ret_7
L4D3C:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x6C, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 9, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xA, 0x184, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 0xB, 0x1A2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 3, 0
    flag_set_45            0x526
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    var_set_19             0, 0
    spawn_slot_22          0, L5624
    sound_play_43          0x5A    ;= "se322"
    sound_wait_44          0x5A    ;= "se322"
    wait_frames_11         0x1E
    music_play_41          8    ;= "bm100: DigiBase rooms"
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    var_set_19             0, 1
    wait_frames_11         0x78
    slot_stop_26           0
    actor_place_77         8, -1, 0x64, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2F, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_emote_81         9, 4, 0
    actor_emote_81         0xA, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    actor_place_77         9, -1, 0x78, 0x1000, 0
    actor_place_77         0xA, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x183, 0x607    ;= "Thank goodness you're safe, ^P!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x184, 0x608    ;= "The colosseum was attacked by the Selectors, wasn't it?! We were watching on the monitor, but it all happened so suddenly... We were so scared you might have been kidnapped, too..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x183, 0x609    ;= "Asuka and the others rushed off to try and save you... We tried to stop them, but they just wouldn't listen..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x184, 0x60A    ;= "But then Yui snapped at them, she was all, 'You'll just get in the way, so stay here and wait!' So now they're just sulking."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x183, 0x60B    ;= "Hey, ^P... While I was certain you'd make it out safe and sound... Everyone really was very worried about you, So could you go check on them at the entrance?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         8, -1, 0x68, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6A, 0x1000, 0
    wait_frames_11         0xF0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                9, 0x6E, 0    ;= "Entrance Room, map 1006"
    ret_7
L5294:
    layers_show_88         3, 0x1F
    actor_spawn_53         0x68, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 9, 0x1A2, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     9, 3, -1, 0
    if_flag_47             L5384, 0x521, 1    ;= "got: Graphics Board Central Address"
    actor_spawn_53         0x76, 0, 0xA, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xB, 0x184, 5, 0, 7, 2, 0, 0, 0
L5384:
    control_off_58
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    camera_look_at_74      9, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       9, 0
    actor_emote_81         9, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_place_77         9, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x85, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x1A2, 0x7D8    ;= "Oh, ^P！ Welcome back♪"
    textbox_close_92
    actor_set_pose_114     9, 3, -1, 0
    actor_place_77         9, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x65, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 3, 3, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    flag_clear_46          0x77    ;= "an item was used in the menu (Gate Disk)"
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    if_flag_47             L55E8, 0x521, 1    ;= "got: Graphics Board Central Address"
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
L55E8:
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
    ret_7
L5624:
    image_show_68          0, 1, 0x12, 0xF
L5638:
    parent_var_get_29      0, 0
    if_var_21              L5654, 0, 0
L5654:
    if_var_21              L58E8, 0, 1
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
L58E8:
    wait_frames_11         0
    jump_1                 L5638
L58F8:
    exit_0
L58FC:
    if_flag_47             L5928, 0x44F, 1    ;= "story part 2"
    if_flag_47             L5928, 0x4C8, 0    ;= "quest counter visited"
    set_handler_55         L5D8C
    run_handler_56
L5928:
    if_flag_47             L5964, 0x44F, 1    ;= "story part 2"
    if_flag_47             L5964, 0x4C8, 1    ;= "quest counter visited"
    if_flag_47             L5964, 0xAB9, 0
    set_handler_55         L5DEC
    run_handler_56
L5964:
    if_flag_47             L59A0, 0x44F, 1    ;= "story part 2"
    if_flag_47             L59A0, 0x4C8, 1    ;= "quest counter visited"
    if_flag_47             L59A0, 0xAB9, 1
    set_handler_55         L5E54
    run_handler_56
L59A0:
    if_flag_47             L59CC, 0x450, 1    ;= "story part 3"
    if_flag_47             L59CC, 0x4D6, 0
    set_handler_55         L5EB4
    run_handler_56
L59CC:
    if_flag_47             L5A08, 0x450, 1    ;= "story part 3"
    if_flag_47             L5A08, 0x4D6, 1
    if_flag_47             L5A08, 0x4DA, 0
    set_handler_55         L5F14
    run_handler_56
L5A08:
    if_flag_47             L5A44, 0x450, 1    ;= "story part 3"
    if_flag_47             L5A44, 0x4DA, 1
    if_flag_47             L5A44, 0x4E9, 0
    set_handler_55         L5F74
    run_handler_56
L5A44:
    if_flag_47             L5A70, 0x450, 1    ;= "story part 3"
    if_flag_47             L5A70, 0x4E9, 1
    set_handler_55         L5FD4
    run_handler_56
L5A70:
    if_flag_47             L5A9C, 0x451, 1    ;= "story part 4"
    if_flag_47             L5A9C, 0x4FA, 0
    set_handler_55         L6034
    run_handler_56
L5A9C:
    if_flag_47             L5AD8, 0x451, 1    ;= "story part 4"
    if_flag_47             L5AD8, 0x4FA, 1
    if_flag_47             L5AD8, 0x50C, 0
    set_handler_55         L6094
    run_handler_56
L5AD8:
    if_flag_47             L5B14, 0x451, 1    ;= "story part 4"
    if_flag_47             L5B14, 0x50C, 1
    if_flag_47             L5B14, 0x517, 0
    set_handler_55         L60F4
    run_handler_56
L5B14:
    if_flag_47             L5B50, 0x451, 1    ;= "story part 4"
    if_flag_47             L5B50, 0x517, 1
    if_flag_47             L5B50, 0x522, 0
    set_handler_55         L6154
    run_handler_56
L5B50:
    if_flag_47             L5B8C, 0x451, 1    ;= "story part 4"
    if_flag_47             L5B8C, 0x522, 1
    if_flag_47             L5B8C, 0x523, 0
    set_handler_55         L61B4
    run_handler_56
L5B8C:
    if_flag_47             L5BC8, 0x451, 1    ;= "story part 4"
    if_flag_47             L5BC8, 0x523, 1
    if_flag_47             L5BC8, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L6214
    run_handler_56
L5BC8:
    if_flag_47             L5C04, 0x451, 1    ;= "story part 4"
    if_flag_47             L5C04, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L5C04, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L6274
    run_handler_56
L5C04:
    if_flag_47             L5C40, 0x451, 1    ;= "story part 4"
    if_flag_47             L5C40, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L5C40, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L62D4
    run_handler_56
L5C40:
    if_flag_47             L5C7C, 0x451, 1    ;= "story part 4"
    if_flag_47             L5C7C, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L5C7C, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L6334
    run_handler_56
L5C7C:
    if_flag_47             L5CA8, 0x451, 1    ;= "story part 4"
    if_flag_47             L5CA8, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L6394
    run_handler_56
L5CA8:
    if_flag_47             L5CE4, 0x452, 1    ;= "story part 5"
    if_flag_47             L5CE4, 0x533, 0
    if_flag_47             L5CE4, 0xB09, 0
    set_handler_55         L63F4
    run_handler_56
L5CE4:
    if_flag_47             L5D20, 0x452, 1    ;= "story part 5"
    if_flag_47             L5D20, 0x533, 0
    if_flag_47             L5D20, 0xB09, 1
    set_handler_55         L645C
    run_handler_56
L5D20:
    if_flag_47             L5D5C, 0x452, 1    ;= "story part 5"
    if_flag_47             L5D5C, 0x533, 1
    if_flag_47             L5D5C, 0x535, 0
    set_handler_55         L64BC
    run_handler_56
L5D5C:
    if_flag_47             L5D88, 0x452, 1    ;= "story part 5"
    if_flag_47             L5D88, 0x535, 1
    set_handler_55         L651C
    run_handler_56
L5D88:
    exit_0
L5D8C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBDC    ;= "You're currently in the North Bridge DigiBase! If you get lost, it'd be troublesome for all of us, so listen up! The northern half of the continent is called North Bridge, While the southern half is known as South Bridge. There's one more island, and the two were originally fused. However, many years ago, a mysterious earthquake occured. It split the two continents apart. While we now call it Graphics Board Continent... Really, both are from the same 'root' continent."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5DEC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBDD    ;= "Hey, ^P... Did you check the Quest PC already? Digimon ask Tamers to help them out with various requests, So be sure to listen and help them out, okay?"
    textbox_close_92
    flag_set_45            0xAB9
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5E54:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBDE    ;= "The PC will show different quests available from various Digimon. It's the Tamer's role to fufill these quests, don't you think? If you chip away at these quests, the Digimon will be pleased. Plus they'll become more likely to lend you their strength.♪"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5EB4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBFC    ;= "You look tired, why don't you take a break? You can restore your HP and MP using the bed over there."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5F14:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBFD    ;= "This time Asuka's the one that's gone missing?! I understand you're worried, but try not to overdo it, okay?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5F74:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBFE    ;= "Hiroyuki's back? That's great! You did great, ^P! You just need to focus on finding one person at a time! I know you can do it, ^P♪"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5FD4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xBFF    ;= "I heard you found both Asuka and Takuto, is that true? They were acting weird? But they were Asuka and Takuto, right? They ran away, so you don't know, huh...? Wait... why'd they run away??"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L6034:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC57    ;= "Say, is Graphics Board Continent a good place? Everyone who disappeared from Motherboard are there, right? If no one comes back then... It must be a good place... right?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L6094:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC58    ;= "While I'm happy that Asuka was found and brought back safely... Something bothers me... All those Tamers missing from Motherboard Continent... Did they really turn up on Graphics Board Continent...?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L60F4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC59    ;= "I see, so Yui and Takuto aren't in South City... Hmm... Maybe they're in West City, or possibly North City...?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L6154:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC5A    ;= "Yui and Takuto weren't in West City, either? ......... ......... T-then they must be in North City, right? Right??"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L61B4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC5B    ;= "I'm so glad you found Yui and Takuto♪ It's all thanks to your hard work, ^P♪"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L6214:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC5C    ;= "How was the DigiColosseum? Great? Pretty? Big?? Ahhh, I'm so curious! Even out of those from Motherboard Contient, The only ones who can see the Colosseum are of your caliber!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L6274:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC5D    ;= "So how does it feel to be a Bronze Tamer? Do you feel stronger? Not really? Then how do you feel??"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L62D4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC5E    ;= "So how does it feel to be a Silver Tamer? Do you feel like some sort of chosen Tamer? No??"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L6334:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC5F    ;= "So how does it feel to be a Gold Tamer? Do you think no one can stand up to you? No? Then how do you feel??"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L6394:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xC60    ;= "So how does it feel to be a Platinum Tamer? Being the only person in the Digital World who can save it... ...How does that feel? If I understood that feeling, maybe I could help you... Is what I thought, but even now, I just can't understand anything."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L63F4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xE69    ;= "Thanks for your hard work, ^P. How are you doing?"
    textbox_close_92
    flag_set_45            0xB09
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L645C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xE6A    ;= "Knowing that things'll be fine no matter where you go, That puts me at ease. You're the top Tamer of the Digital World, ^P♪"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L64BC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xE6B    ;= "I got excited seeing you up on the monitor, ^P. Hiroyuki got super jealous, saying... 'Do Platinum Tamers get their own dedicated camera??' But I doubt that's the case, huh?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L651C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1A2, 0xE6C    ;= "Are you ready to go? Nothing forgotten? All psyched up and relaxed at the same time? Alright! Then good luck!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L657C:
    if_flag_47             L65A8, 0x44F, 1    ;= "story part 2"
    if_flag_47             L65A8, 0xABA, 0
    set_handler_55         L65D8
    run_handler_56
L65A8:
    if_flag_47             L65D4, 0x44F, 1    ;= "story part 2"
    if_flag_47             L65D4, 0xABA, 1
    set_handler_55         L6640
    run_handler_56
L65D4:
    exit_0
L65D8:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1A4, 0xBDF    ;= "The DigiPort will be fixed soon. Please wait a bit longer."
    textbox_close_92
    flag_set_45            0xABA
    actor_set_pose_114     0x15, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L6640:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x15, 0x1A4, 0xBE0    ;= "It'll be great once the DigiPort is repaired, won't it? Soon you'll be able to use the DigiShip!♪"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L66A0:
    if_flag_47             L66CC, 0x451, 1    ;= "story part 4"
    if_flag_47             L66CC, 0x522, 0
    set_handler_55         L6908
    run_handler_56
L66CC:
    if_flag_47             L6708, 0x451, 1    ;= "story part 4"
    if_flag_47             L6708, 0x522, 1
    if_flag_47             L6708, 0x523, 0
    set_handler_55         L6968
    run_handler_56
L6708:
    if_flag_47             L6744, 0x451, 1    ;= "story part 4"
    if_flag_47             L6744, 0x523, 1
    if_flag_47             L6744, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L69C8
    run_handler_56
L6744:
    if_flag_47             L6780, 0x451, 1    ;= "story part 4"
    if_flag_47             L6780, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L6780, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L6A28
    run_handler_56
L6780:
    if_flag_47             L67BC, 0x451, 1    ;= "story part 4"
    if_flag_47             L67BC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L67BC, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L6A88
    run_handler_56
L67BC:
    if_flag_47             L67F8, 0x451, 1    ;= "story part 4"
    if_flag_47             L67F8, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L67F8, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L6AE8
    run_handler_56
L67F8:
    if_flag_47             L6824, 0x451, 1    ;= "story part 4"
    if_flag_47             L6824, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L6B48
    run_handler_56
L6824:
    if_flag_47             L6860, 0x452, 1    ;= "story part 5"
    if_flag_47             L6860, 0x533, 0
    if_flag_47             L6860, 0xB0C, 0
    set_handler_55         L6BA8
    run_handler_56
L6860:
    if_flag_47             L689C, 0x452, 1    ;= "story part 5"
    if_flag_47             L689C, 0x533, 0
    if_flag_47             L689C, 0xB0C, 1
    set_handler_55         L6C10
    run_handler_56
L689C:
    if_flag_47             L68D8, 0x452, 1    ;= "story part 5"
    if_flag_47             L68D8, 0x533, 1
    if_flag_47             L68D8, 0x535, 0
    set_handler_55         L6C70
    run_handler_56
L68D8:
    if_flag_47             L6904, 0x452, 1    ;= "story part 5"
    if_flag_47             L6904, 0x535, 1
    set_handler_55         L6CD0
    run_handler_56
L6904:
    exit_0
L6908:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC61    ;= "Huh? Why am I so close to you? I-I'm not that close! I-It's just because it's so narrow here...!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L6968:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC62    ;= "Huh? Why am I so close to you? I-I'm not that close! I-It's just because it's so narrow here...!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L69C8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC63    ;= "Since you're able to participate in the DigiColosseum... Then does that mean your skills have been recognized...? We're all rooting for you! I know you can become the greatest Tamer in the Digital World!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L6A28:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC64    ;= "So you've become a Bronze Tamer? Well done♪ While I don't really understand how awesome that makes you... I do know that you really are awesome, ^P!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L6A88:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC65    ;= "So you've become a Silver Tamer? Well done♪ I saw you on the monitor. You really are strong! I'm seeing you in a whole new light!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L6AE8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC66    ;= "Wow, you're a Gold Tamer now?! Congratulations!♪ Do you know what everyone said when they watched you earlier...? '^P really is the greatest Tamer in the Digital World!'!♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L6B48:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xC67    ;= "Just before the Selectors appeared at the DigiColosseum... I felt a really strange sensation... I thought of helping everyone escape from the Colosseum, but... I wasn't able to do anything..."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L6BA8:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xE6D    ;= "They say theres a tree over on Archive Island, That's the basis for our current Evolution Tree... I wonder how different it is from our Evolution Tree?"
    textbox_close_92
    flag_set_45            0xB0C
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L6C10:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xE6E    ;= "The Evolution Tree over on Archive Island is called the Ancient Tree... But isn't it an island that no Digimon has ever been to...? How can the Tree still work without any Digimon to help it...? Or maybe it hasn't worked in a super long time...?"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L6C70:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xE6F    ;= "I... I'm sorry... The stream was too scary, I just couldn't watch you, ^P... But of course, I wasn't worried about you losing."
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L6CD0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x13, 0x183, 0xE70    ;= "I'm okay! I'm okay! I'm okay! I'm okay! This spell really works♪ When I was told it by Takuto, I knew I'd be okay. So I think you'll be fine, too, ^P.♪"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
L6D30:
    if_flag_47             L6D5C, 0x451, 1    ;= "story part 4"
    if_flag_47             L6D5C, 0x522, 0
    set_handler_55         L6F98
    run_handler_56
L6D5C:
    if_flag_47             L6D98, 0x451, 1    ;= "story part 4"
    if_flag_47             L6D98, 0x522, 1
    if_flag_47             L6D98, 0x523, 0
    set_handler_55         L6FF8
    run_handler_56
L6D98:
    if_flag_47             L6DD4, 0x451, 1    ;= "story part 4"
    if_flag_47             L6DD4, 0x523, 1
    if_flag_47             L6DD4, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         L7058
    run_handler_56
L6DD4:
    if_flag_47             L6E10, 0x451, 1    ;= "story part 4"
    if_flag_47             L6E10, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L6E10, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         L70B8
    run_handler_56
L6E10:
    if_flag_47             L6E4C, 0x451, 1    ;= "story part 4"
    if_flag_47             L6E4C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L6E4C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         L7118
    run_handler_56
L6E4C:
    if_flag_47             L6E88, 0x451, 1    ;= "story part 4"
    if_flag_47             L6E88, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L6E88, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         L7178
    run_handler_56
L6E88:
    if_flag_47             L6EB4, 0x451, 1    ;= "story part 4"
    if_flag_47             L6EB4, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         L71D8
    run_handler_56
L6EB4:
    if_flag_47             L6EF0, 0x452, 1    ;= "story part 5"
    if_flag_47             L6EF0, 0x533, 0
    if_flag_47             L6EF0, 0xB0D, 0
    set_handler_55         L7238
    run_handler_56
L6EF0:
    if_flag_47             L6F2C, 0x452, 1    ;= "story part 5"
    if_flag_47             L6F2C, 0x533, 0
    if_flag_47             L6F2C, 0xB0D, 1
    set_handler_55         L72A0
    run_handler_56
L6F2C:
    if_flag_47             L6F68, 0x452, 1    ;= "story part 5"
    if_flag_47             L6F68, 0x533, 1
    if_flag_47             L6F68, 0x535, 0
    set_handler_55         L7300
    run_handler_56
L6F68:
    if_flag_47             L6F94, 0x452, 1    ;= "story part 5"
    if_flag_47             L6F94, 0x535, 1
    set_handler_55         L7360
    run_handler_56
L6F94:
    exit_0
L6F98:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC68    ;= "What am I doing here? It's... nothing important. I'll just get in everyone's way if I hang around the Entrance... And well... being here... I'm closer to Yui... so... Erm... uhmmm..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L6FF8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC69    ;= "What am I doing here? It's... nothing important. I'll just get in everyone's way if I hang around the Entrance... And well... being here... I'm closer to Yui... so... Erm... uhmmm..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L7058:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC6A    ;= "The DigiColosseum... When I had become the Local Champion of North City... I turned down the chance to enter the DigiColosseum... I don't have any regrets, but... It always felt a little off... I can't quite explain why, though..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L70B8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC6B    ;= "You're a Bronze Tamer? Great job, ^P! But I'm sure you can do even better than that!"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L7118:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC6C    ;= "You're a Silver Tamer? Great! Congratulations! But I think you can do a lot better than this, ^P..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L7178:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC6D    ;= "You're a Gold Tamer? Congratulations! Just as expected! I know you'd be able to at least reach Gold level."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L71D8:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xC6E    ;= "When you defeated the Bandits... Yui mentioned she felt something bad was going to happen... But I don't think anyone expected something like this... We're all shocked..."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L7238:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xE71    ;= "Archive Island seemed to be just a legend according to the Digimon. Just what kind of place is it??"
    textbox_close_92
    flag_set_45            0xB0D
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L72A0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xE72    ;= "If it weren't so dangerous, I'd like to go, too. But it doesn't sound so good when you're here, ^P. Since you just ignore the danger, and push through."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L7300:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xE73    ;= "I saw it on the monitor, but that Archive Island... Doesn't it feel like some illusionary island...?"
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L7360:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x184, 0xE74    ;= "With you, ^P, I think everything will be okay. But still... Be careful out there."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L73C0:
    if_facing_115          L740C, 0, 0xC1, 0
    if_flag_47             L73F0, 0x4C8, 1    ;= "quest counter visited"
    set_handler_55         L7410
    run_handler_56
L73F0:
    if_flag_47             L740C, 0x4C8, 0    ;= "quest counter visited"
    set_handler_55         L767C
    run_handler_56
L740C:
    exit_0
L7410:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_change_sprite_132 0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    choice_110             1, 0, 1, 0x790, 0x791, 0x790, 0x78F    ;= "Yes" | "No" | "Yes" | "Switch on the Quest PC?"
    if_var_21              L7590, 0, 0
    actor_change_sprite_132 0, 0, 0x17B, 7, 0, 7, 2
    actor_set_frame_79     0, 0x2B, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    field_screen_153       3, 0
    quest_counter_140
    music_play_41          8    ;= "bm100: DigiBase rooms"
    field_screen_153       0, 0
L7590:
    if_var_21              L75FC, 0, 1
    actor_change_sprite_132 0, 0, 0x17B, 7, 0, 7, 2
    actor_set_frame_79     0, 0x39, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
L75FC:
    actor_change_sprite_132 0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    set_handler_55         0
    ret_7
L767C:
    control_off_58
    party_trail_reset_129
    actor_move_to_actor_127 1, -1, 0, 0x1333, 0
    actor_move_to_actor_127 2, -1, 0, 0x1333, 0
    actor_move_to_actor_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    party_actors_remove_126
    actor_change_sprite_132 0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 0xC, 1, 0, 0x12
    say_93                 0, 0, 0x792    ;= "Looks like there are no requests you can accept right now."
    textbox_close_92
    actor_change_sprite_132 0, 0, 0x17B, 7, 0, 7, 2
    actor_set_frame_79     0, 0x39, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    actor_change_sprite_132 0, 0, 0x17E, 7, 0, 7, 2
    actor_place_77         0, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     0, 0
    wait_frames_11         0xF
    actor_change_sprite_132 0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    control_on_57
    set_handler_55         0
    ret_7
L7854:
    set_handler_55         L7860
    exit_0
L7860:
    call_6                 L7AFC
    map_unload_51          0
    warp_70                9, 0, 0    ;= "Entrance Room, map 1006"
L7880:
    set_handler_55         L788C
    exit_0
L788C:
    call_6                 L7AFC
    map_unload_51          0
    warp_70                0xD, 0, 0    ;= "Digibase Port, map 1013"
L78AC:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L78C4:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L7964, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L7944, 0, 0
    digireport_175         1
    jump_5                 L794C
L7944:
    digireport_175         0
L794C:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L7964:
    wait_frames_11         0
    jump_1                 L78C4
L7974:
    set_handler_55         L7980
    exit_0
L7980:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L79C4, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L79D4
L79C4:
    control_on_57
    set_handler_55         0
    ret_7
L79D4:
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
    spawn_slot_22          0, LA9C8
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L7AFC
    if_flag_47             L7AD4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L7AD4:
    if_flag_47             L7AFC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L7AFC:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L7B18:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L7B4C:
    set_handler_55         L7B58
    exit_0
L7B58:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L80E8, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L8020, 0x577, 1
    if_flag_47             L8020, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L8020:
    if_flag_47             L80C0, 0x453, 0    ;= "story finished"
    if_flag_47             L8058, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L8058:
    if_flag_47             L8080, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L8080:
    if_flag_47             L80A8, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L80A8:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L80C0:
    if_flag_47             L80E8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L80E8:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L810C:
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
    if_var_21              L81F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L81F8:
    if_var_21              L8234, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L8234:
    if_var_21              L832C, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L9350
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L8E58
L832C:
    set_handler_55         0
    ret_7
L8338:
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
    if_var_21              L8424, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L8424:
    if_var_21              L85F4, 0x5000, -1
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
    spawn_slot_22          0, L9390
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L85C4, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L859C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L859C:
    if_flag_47             L85C4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L85C4:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L8E58
L85F4:
    set_handler_55         0
    ret_7
L8600:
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
    if_var_21              L86EC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L86EC:
    if_var_21              L88BC, 0x5000, -1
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
    spawn_slot_22          0, L93D0
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L888C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L8864, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L8864:
    if_flag_47             L888C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L888C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L8E58
L88BC:
    set_handler_55         0
    ret_7
L88C8:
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
    if_var_21              L89B4, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L89B4:
    if_var_21              L8B84, 0x5000, -1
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
    spawn_slot_22          0, L9410
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L8B54, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L8B2C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L8B2C:
    if_flag_47             L8B54, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L8B54:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L8E58
L8B84:
    set_handler_55         0
    ret_7
L8B90:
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
    if_var_21              L8C7C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L8C7C:
    if_var_21              L8E4C, 0x5000, -1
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
    spawn_slot_22          0, L9410
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L8E1C, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L8DF4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L8DF4:
    if_flag_47             L8E1C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L8E1C:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L8E58
L8E4C:
    set_handler_55         0
    ret_7
L8E58:
    var_set_19             1, 0
    music_save_97
    if_var_21              L8E90, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L8E90:
    if_var_21              L8EB8, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L8EB8:
    field_screen_153       0, 0
    if_var_21              L8F04, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L8F04:
    if_var_21              L8F64, 1, 0
    if_flag_47             L8F3C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L8F3C:
    if_flag_47             L8F64, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L8F64:
    if_var_21              L8F8C, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L8F8C:
    if_var_21              L8FB4, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L8FB4:
    if_var_21              L8FDC, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L8FDC:
    if_var_21              L9004, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L9004:
    if_var_21              L902C, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L902C:
    if_var_21              L9054, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L9054:
    if_var_21              L907C, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L907C:
    if_var_21              L90A4, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L90A4:
    if_var_21              L90CC, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L90CC:
    if_var_21              L90F4, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L90F4:
    if_var_21              L911C, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L911C:
    if_var_21              L9144, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L9144:
    if_var_21              L916C, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L916C:
    if_var_21              L9194, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L9194:
    if_var_21              L91BC, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L91BC:
    if_var_21              L91E4, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L91E4:
    if_var_21              L920C, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L920C:
    if_var_21              L9234, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L9234:
    if_var_21              L925C, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L925C:
    if_var_21              L9284, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L9284:
    if_var_21              L92AC, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L92AC:
    if_var_21              L92D4, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L92D4:
    if_var_21              L92FC, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L92FC:
    if_var_21              L9324, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L9324:
    if_var_21              L934C, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L934C:
    ret_7
L9350:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L9390:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L93D0:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L9410:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L9450:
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
L9528:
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
L9600:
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
L96D8:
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
L97B0:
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
L9888:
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
L9960:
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
L9A38:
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
L9B10:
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
L9BE8:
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
L9CC0:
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
L9D98:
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
L9E70:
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
LA004:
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
LA198:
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
    spawn_slot_22          0, LA294
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
LA294:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LA2D0:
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
    spawn_slot_22          0, LA3CC
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
LA3CC:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LA408:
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
    spawn_slot_22          0, LA670
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
LA670:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
LA6AC:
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
    spawn_slot_22          0, LA914
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
LA914:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
LA950:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
LA98C:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
LA9C8:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LAA18:
    exit_0
.data
.points  ; id, x, y
    .point 201, 336, 248
    .point 200, 312, 236
    .point 134, 304, 264
    .point 133, 368, 264
    .point 132, 336, 248
    .point 131, 320, 240
    .point 130, 312, 236
    .point 126, 320, 304
    .point 125, 512, 336
    .point 124, 408, 260
    .point 123, 416, 240
    .point 122, 392, 252
    .point 121, 408, 236
    .point 120, 384, 248
    .point 119, 384, 224
    .point 118, 360, 236
    .point 117, 464, 312
    .point 116, 352, 272
    .point 115, 448, 304
    .point 114, 240, 344
    .point 113, 368, 296
    .point 112, 336, 280
    .point 111, 368, 264
    .point 110, 400, 280
    .point 109, 368, 280
    .point 108, 440, 244
    .point 107, 272, 328
    .point 106, 608, 384
    .point 104, 384, 272
    .point 105, 400, 264
    .point 103, 352, 288
    .point 102, 320, 272
    .point 101, 288, 256
    .point 100, 424, 252
    .point 0, 416, 248
    .point 1, 560, 360
    .point 2, 272, 328
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 7,  280, 268,  392, 212,  408, 220,  296, 276
    .area 6,  288, 304,  304, 296,  336, 312,  320, 320
    .area 5,  496, 344,  528, 328,  544, 336,  512, 352
    .area 4,  448, 288,  480, 304,  448, 320,  416, 304
    .area 3,  416, 224,  464, 248,  448, 256,  400, 232
    .area 0,  288, 240,  320, 224,  336, 232,  304, 248
    .area 2,  224, 336,  256, 352,  225, 368,  192, 352
    .area 1,  608, 368,  640, 384,  609, 400,  576, 384
