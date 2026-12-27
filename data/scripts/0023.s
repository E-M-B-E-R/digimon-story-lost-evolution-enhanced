; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x8F10, 0x902C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0x1B, 0, 0
    if_flags_all_48        L006C, 2, 0x44F, 1, 0x4B7, 0    ;= "story part 2" | "?"
    music_play_41          0x2D    ;= "bm500"
    jump_5                 L0074
L006C:
    music_play_41          0x14    ;= "bm200: prairie and coast"
L0074:
    if_flag_47             L00AC, 0x44F, 1    ;= "story part 2"
    if_flag_47             L00AC, 0x4B2, 1    ;= "got: Crash Site Address"
    if_flag_47             L00AC, 0x4B3, 0
    music_play_41          0x2E    ;= "bm501"
L00AC:
    menu_script_69         L5E68
    if_flag_47             L0104, 0x44F, 1    ;= "story part 2"
    if_flag_47             L00DC, 0x4B0, 0
    call_6                 L0548
L00DC:
    if_flag_47             L0104, 0x4B2, 1    ;= "got: Crash Site Address"
    if_flag_47             L0104, 0x4B3, 0
    call_6                 L28B4
L0104:
    stage_trigger_99       -1, L6040
    call_6                 L04F4
    call_6                 L0140
    player_place_54        4, 0, 0
    call_6                 L600C
    goto_10                L5DA0
L0140:
    if_flag_47             L01D8, 0xB9C, 1    ;= "quest 48 started: Password Quest: UlforceVeedramon!"
    if_flag_47             L01D8, 0xB9D, 0    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    if_flag_47             L01A8, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x86, L48F8, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    jump_5                 L01D8
L01A8:
    actor_spawn_53         0x86, L3D24, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L01D8:
    if_flag_47             L0270, 0xBA3, 1    ;= "quest 49 started: Password Quest: Craniamon!"
    if_flag_47             L0270, 0xBA4, 0    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    if_flag_47             L0240, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x86, L48F8, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    jump_5                 L0270
L0240:
    actor_spawn_53         0x86, L3D24, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L0270:
    if_flag_47             L0308, 0xBAA, 1    ;= "quest 50 started: Password Quest: Examon!"
    if_flag_47             L0308, 0xBAB, 0    ;= "quest 50 step 2 done: Password Quest: Examon!"
    if_flag_47             L02D8, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x86, L48F8, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    jump_5                 L0308
L02D8:
    actor_spawn_53         0x86, L3D24, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L0308:
    if_flag_47             L03A0, 0xBB1, 1    ;= "quest 51 started: Password Quest: Aegisdramon!"
    if_flag_47             L03A0, 0xBB2, 0    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    if_flag_47             L0370, 0x97, 1    ;= "the player is the girl"
    actor_spawn_53         0x86, L48F8, 0x1A, 0x17D, 7, 1, 7, 2, 0, 0, 0
    jump_5                 L03A0
L0370:
    actor_spawn_53         0x86, L3D24, 0x1A, 0x17C, 7, 1, 7, 2, 0, 0, 0
L03A0:
    if_flag_47             L03E0, 0x5E1, 1    ;= "quest 0 finished: Tanemon's Important Lost Goods"
    actor_spawn_53         0x191, L54CC, 0x12, 0x1B4, 3, 1, 7, 2, 0, 0, 0
L03E0:
    if_flag_47             L0420, 0x679, 1    ;= "quest 15 finished: Desert Apple Discovery Operation?"
    actor_spawn_53         0x190, L5784, 0x13, 0x1CB, 5, 1, 7, 2, 0, 0, 0
L0420:
    if_flag_47             L0460, 0x742, 1    ;= "quest 38 finished: The big family gathering? Chicchimon's family."
    actor_spawn_53         0x192, L59B0, 0x14, 0x1D8, 7, 1, 7, 2, 0, 0, 0
L0460:
    if_flag_47             L04A0, 0x749, 1    ;= "quest 36 finished: Sending a reply! Mermaidmon's feelings!"
    actor_spawn_53         0x193, L5B50, 0x15, 0x1F5, 3, 1, 7, 2, 0, 0, 0
L04A0:
    if_flag_47             L04F0, 0x44F, 1    ;= "story part 2"
    if_flag_47             L04F0, 0x4B9, 0    ;= "opens an entry of the tamer menu"
    actor_spawn_53         3, L8F0C, 0x16, 0x26C, 1, 1, 7, 2, 0, 0, 0
L04F0:
    ret_7
L04F4:
    area_trigger_52        0, L5D1C, 1, 0
    area_trigger_52        1, L5CF0, 1, 0
    area_trigger_52        2, L5D48, 1, 0
    area_trigger_52        3, L5D74, 1, 0
    ret_7
L0548:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x81, 0, 8, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x81, 0, 9, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x81, 0, 0xA, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x81, 0, 0xB, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x81, 0, 0xC, 0x189, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 0xD, 0x1AD, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_spawn_53         0x74, 0, 0xE, 0x1AE, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 1, 0
    actor_spawn_53         0x77, 0, 0xF, 0x1AF, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xF, 3, 5, 0
    actor_spawn_53         3, L8F0C, 0x16, 0x26C, 5, 1, 7, 2, 0, 0, 0
    var_set_19             0, 0
    var_set_19             1, 0
    var_set_19             2, 0
    var_set_19             3, 0
    var_set_19             4, 0
    var_set_19             5, 0
    var_set_19             6, 0
    var_set_19             7, 0
    flag_set_45            0x4B0
    camera_look_at_74      0xE, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       0xE, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AD, 0x158    ;= "Hey boss, that was one heck of a shockwave, wasn't it?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AE, 0x159    ;= "Yeah, it was. Earthquakes like that don't often occur in the Digital World, do they?"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1AF, 0x15A    ;= "That's right, it certainly gave me quite the shock."
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    actor_set_pose_114     0xE, 3, 5, 0
    camera_look_at_74      0x16, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1AF, 0x15B    ;= "This weird thing suddenly sprouted out from the ground... Just what on earth is it?"
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AD, 0x15C    ;= "What was it, again... I've seen it somewhere before..."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AE, 0x15D    ;= "It doesn't matter, it has nothing to do with us. They may as well just be pebbles on the sidewalk."
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    camera_look_at_74      0xE, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0xE, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AD, 0x15E    ;= "Wow, boss! You're not bothered in the slightest, are you?! How cool!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1AF, 0x15F    ;= "You really are one to be admired!"
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    music_play_41          -1    ;= "stop"
    sound_volume_150       0
    sound_play_43          0x6F    ;= "se343"
    sound_volume_150       5
    wait_frames_11         0xA
    sound_volume_150       0xA
    wait_frames_11         0xA
    sound_volume_150       0xF
    wait_frames_11         0xA
    sound_volume_150       0x14
    wait_frames_11         0xA
    sound_volume_150       0x19
    wait_frames_11         0xA
    sound_volume_150       0x1E
    wait_frames_11         0xA
    sound_volume_150       0x23
    wait_frames_11         0xA
    sound_volume_150       0x28
    wait_frames_11         0xA
    sound_volume_150       0x2D
    wait_frames_11         0xA
    sound_volume_150       0x32
    wait_frames_11         0xA
    sound_volume_150       0x37
    wait_frames_11         0xA
    sound_volume_150       0x3C
    wait_frames_11         0xA
    sound_volume_150       0x41
    wait_frames_11         0xA
    sound_volume_150       0x46
    wait_frames_11         0xA
    sound_volume_150       0x4B
    wait_frames_11         0xA
    sound_volume_150       0x50
    wait_frames_11         0xA
    sound_volume_150       0x55
    wait_frames_11         0xA
    sound_volume_150       0x5A
    wait_frames_11         0xA
    sound_volume_150       0x64
    actor_emote_81         0xD, 0, 0
    actor_emote_81         0xE, 0, 0
    actor_emote_81         0xF, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    actor_wait_emote_82    0xE, 0
    actor_wait_emote_82    0xF, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xF, 3, 1, 0
    camera_set_72          0x120, 0xC4, 0x2000, 0
    wait_camera_73         0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    image_show_68          1, 3, 0xF, 0
    music_play_41          0x33    ;= "bm506"
    spawn_slot_22          2, L1E40
    spawn_slot_22          1, L1C78
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    spawn_slot_22          0, L1BC8
    sound_play_43          0x277F    ;= "stop se343"
    sound_volume_150       -1
    sound_play_43          0x6B    ;= "se339"
    wait_frames_11         0x168
    sound_play_43          0x277B    ;= "stop se339"
    actor_shadow_134       0, 8, 0
    actor_shadow_134       0, 9, 0
    actor_shadow_134       0, 0xA, 0
    actor_shadow_134       0, 0xB, 0
    actor_shadow_134       0, 0xC, 0
    spawn_slot_22          3, L1F60
    spawn_slot_22          4, L2120
    spawn_slot_22          5, L22E0
    spawn_slot_22          6, L24A0
    spawn_slot_22          7, L2660
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_set_frame_79     9, 0x2B, -1, 0
    actor_set_frame_79     0xA, 0x2B, -1, 0
    actor_set_frame_79     0xB, 0x2B, -1, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    wait_frames_11         0x2D0
    actor_place_77         8, 4, 0x69, 0x3000, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    wait_actor_idle_78     8, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_wait_anim_80     8, 0
    actor_shadow_134       0, 8, 1
    actor_place_77         8, -1, 0x7C, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0x3C
    actor_place_77         9, 4, 0x69, 0x3000, 0
    actor_set_frame_79     9, 0x2B, -1, 0
    wait_actor_idle_78     9, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_wait_anim_80     9, 0
    actor_shadow_134       0, 9, 1
    actor_place_77         9, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0x5A
    actor_place_77         0xA, 4, 0x69, 0x3000, 0
    actor_set_frame_79     0xA, 0x2B, -1, 0
    wait_actor_idle_78     0xA, 0
    actor_set_frame_79     0xA, 0x2A, -1, 0
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_wait_anim_80     0xA, 0
    actor_shadow_134       0, 0xA, 1
    actor_place_77         0xA, -1, 0x7E, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0x5A
    actor_place_77         0xB, 4, 0x69, 0x3000, 0
    actor_set_frame_79     0xB, 0x2B, -1, 0
    wait_actor_idle_78     0xB, 0
    actor_set_frame_79     0xB, 0x2A, -1, 0
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_wait_anim_80     0xB, 0
    actor_shadow_134       0, 0xB, 1
    actor_place_77         0xB, -1, 0x7F, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 5, 0
    wait_frames_11         0x5A
    actor_place_77         0xC, 4, 0x69, 0x3000, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    wait_actor_idle_78     0xC, 0
    actor_set_frame_79     0xC, 0x2A, -1, 0
    sound_play_43          0x72    ;= "se346: landing after a jump (inferred)"
    actor_wait_anim_80     0xC, 0
    actor_shadow_134       0, 0xC, 1
    actor_set_pose_114     0xC, 1, 5, 0
    var_set_19             2, 3
    var_set_19             1, 3
    wait_frames_11         0x78
    var_set_19             0, 2
    sound_play_43          0x6B    ;= "se339"
    wait_frames_11         0x5A
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_set_position_131 1, 1, 0, 0
    image_show_68          1, 1, -1, 0
    image_show_68          1, 3, -1, 0
    image_show_68          1, 0, 0x10, 0
    sound_play_43          0x277B    ;= "stop se339"
    slot_stop_26           0
    slot_stop_26           1
    slot_stop_26           3
    slot_stop_26           4
    slot_stop_26           5
    slot_stop_26           6
    slot_stop_26           7
    screen_fade_86         0, 1, 0x10
    wait_fade_87           1
    wait_frames_11         0x3C
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x160    ;= "Operation Defrag Phase 2 Commencing mission. Eraser Team A Erase the Lost Digimon. Eraser Team B Destroy the Evolution Tree. ...Erase!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     8, 4, -1, 0
    say_93                 8, 0x189, 0x161    ;= "Erase!"
    textbox_close_92
    actor_set_pose_114     8, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x189, 0x161    ;= "Erase!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x189, 0x161    ;= "Erase!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x161    ;= "Erase!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         0xD, -1, 0x79, 0x2000, 0
    actor_place_77         0xE, -1, 0x78, 0x2000, 0
    actor_place_77         0xF, -1, 0x7A, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    wait_actor_idle_78     0xF, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xF, 3, 1, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xE, 3, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    camera_look_at_74      9, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AD, 0x162    ;= "H-hey, what's up with you guys? What do you think you're doing?!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, -1, 0
    say_93                 0xF, 0x1AF, 0x163    ;= "This here is the DigiBase, where Evolution is supervised. We won't have anyone loitering around here without permission!"
    textbox_close_92
    actor_set_pose_114     0xF, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AE, 0x164    ;= "Now, now, calm down for a second Geremon, Mushroomon. Don't you think we should give these guys a chance to run, first? Ya catch my drift? If you hurry and disappear, you'll be saved from a world of hurt."
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x165    ;= "Selectors select, Erasers erase. We're built for, and solely exist for that purpose alone."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x166    ;= "We do not require your mercy or forgiveness. We have no need to escape. We have no need to disappear."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x189, 0x167    ;= "Checking erase list. Confirming Lost Digimon type. Erase Sukamon. Erase Geremon. Erase Mushroomon."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         0xD, 6, 0
    actor_emote_81         0xE, 6, 0
    actor_emote_81         0xF, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    actor_wait_emote_82    0xE, 0
    actor_wait_emote_82    0xF, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AE, 0x168    ;= "Erased...? What are ya going on about?"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_set_frame_79     8, 0x2D, -1, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 9, 0
    say_93                 8, 0x189, 0x169    ;= "Erase!"
    textbox_close_92
    actor_set_frame_79     8, 0x2F, -1, 0
    sound_play_43          0x74    ;= "se348"
    wait_frames_11         0x3C
    spawn_slot_22          1, L280C
    spawn_slot_22          2, L2844
    spawn_slot_22          3, L287C
    wait_frames_11         0xA
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    actor_remove_83        0xF, 0
    sound_wait_44          0x74    ;= "se348"
    slot_wait_27           1
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     8, 4, -1, 0
    say_93                 8, 0x189, 0x16A    ;= "Erasure complete."
    textbox_close_92
    actor_set_pose_114     8, 1, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x16B    ;= "Eraser Team A, Shift into three-manned formation. Locate the listed Lost Digimon and erase them."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_place_77         8, -1, 0x74, 0x2000, 0
    actor_place_77         9, -1, 0x74, 0x2000, 0
    actor_place_77         0xA, -1, 0x74, 0x2000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    camera_look_at_74      0xC, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xC, 0
    actor_place_77         0xB, -1, 0x70, 0x2000, 0
    actor_place_77         0xC, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x71, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x71, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x72, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_remove_83        0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_remove_83        0xC, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0x16, 0
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                9, 0, 0    ;= "Entrance Room, map 1006"
    ret_7
L1BC8:
    obj_create_59          0, 0x9D9, 1, 0x1A0, 0x130, 0xF, 0, 0x5A, 2, 0
L1BF4:
    parent_var_get_29      0, 0
    if_var_21              L1C30, 0, 0
    wait_frames_11         0x3C
    obj_set_anim_60        0, 0
    parent_var_set_28      0, 1
L1C30:
    if_var_21              L1C40, 0, 1
L1C40:
    if_var_21              L1C64, 0, 2
    obj_set_anim_60        2, 1
    obj_wait_anim_61
    obj_remove_100
L1C64:
    wait_frames_11         0
    jump_1                 L1BF4
L1C74:
    ret_7
L1C78:
    obj_create_59          1, 0x9E5, 0, 0x80, -96, 0xC, 0, 5, 0, 1
L1CA4:
    parent_var_get_29      1, 1
    if_var_21              L1CE0, 1, 0
    obj_move_63            0x80, 0x60, 0x800
    obj_wait_move_65
    parent_var_set_28      1, 1
L1CE0:
    if_var_21              L1D68, 1, 1
    obj_set_anim_60        1, 1
    sound_play_43          0x70    ;= "se344"
    obj_wait_anim_61
    obj_set_anim_60        2, 1
    parent_var_set_28      1, 2
    parent_var_set_28      2, 2
    parent_var_set_28      3, 2
    parent_var_set_28      4, 1
    parent_var_set_28      5, 1
    parent_var_set_28      6, 1
    parent_var_set_28      7, 1
L1D68:
    if_var_21              L1DB0, 1, 2
    obj_move_63            0x80, 0x68, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x60, 0x333
    obj_wait_move_65
    wait_frames_11         1
L1DB0:
    if_var_21              L1DFC, 1, 3
    obj_set_anim_60        3, 1
    sound_play_43          0x70    ;= "se344"
    obj_wait_anim_61
    obj_set_anim_60        0, 1
    parent_var_set_28      1, 4
    parent_var_set_28      2, 4
L1DFC:
    if_var_21              L1E2C, 1, 4
    obj_move_63            0x80, -96, 0x800
    obj_wait_move_65
    obj_remove_100
    jump_2                 L1E3C
L1E2C:
    wait_frames_11         0
    jump_1                 L1CA4
L1E3C:
    exit_0
L1E40:
    image_show_68          1, 1, 0xE, 1
    image_set_position_131 1, 1, 0, -192
L1E68:
    parent_var_get_29      2, 2
    if_var_21              L1EA8, 2, 0
    image_move_130         1, 1, 0, 0, 0x800
    parent_var_set_28      2, 1
L1EA8:
    if_var_21              L1EB8, 2, 1
L1EB8:
    if_var_21              L1EF8, 2, 2
    image_move_130         1, 1, 0, 8, 0x333
    image_move_130         1, 1, 0, 0, 0x333
L1EF8:
    if_var_21              L1F08, 2, 3
L1F08:
    if_var_21              L1F4C, 2, 4
    image_move_130         1, 1, 0, -64, 0x800
    image_show_68          1, 1, -1, 0
    jump_2                 L1F5C
L1F4C:
    wait_frames_11         0
    jump_1                 L1E68
L1F5C:
    exit_0
L1F60:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0xA, 1, 1
L1F8C:
    parent_var_get_29      3, 3
    if_var_21              L1FA8, 3, 0
L1FA8:
    if_var_21              L1FF0, 3, 1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
L1FF0:
    if_var_21              L2050, 3, 2
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      3, 4
L2050:
    if_var_21              L20B0, 3, 3
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      3, 4
L20B0:
    if_var_21              L210C, 3, 4
    obj_set_anim_60        2, 1
    sound_play_43          0x71    ;= "se345"
    obj_wait_anim_61
    obj_move_63            0x80, 0xF0, 0x3000
    wait_frames_11         0x1E
    parent_var_set_28      4, 2
    obj_wait_move_65
    obj_remove_100
    jump_2                 L211C
L210C:
    wait_frames_11         0
    jump_1                 L1F8C
L211C:
    exit_0
L2120:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0x14, 1, 1
L214C:
    parent_var_get_29      4, 4
    if_var_21              L2168, 4, 0
L2168:
    if_var_21              L21B0, 4, 1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
L21B0:
    if_var_21              L2210, 4, 2
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      4, 4
L2210:
    if_var_21              L2270, 4, 3
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      4, 4
L2270:
    if_var_21              L22CC, 4, 4
    obj_set_anim_60        2, 1
    sound_play_43          0x71    ;= "se345"
    obj_wait_anim_61
    obj_move_63            0x80, 0xF0, 0x3000
    wait_frames_11         0x1E
    parent_var_set_28      5, 2
    obj_wait_move_65
    obj_remove_100
    jump_2                 L22DC
L22CC:
    wait_frames_11         0
    jump_1                 L214C
L22DC:
    exit_0
L22E0:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0x1E, 1, 1
L230C:
    parent_var_get_29      5, 5
    if_var_21              L2328, 5, 0
L2328:
    if_var_21              L2370, 5, 1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
L2370:
    if_var_21              L23D0, 5, 2
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      5, 4
L23D0:
    if_var_21              L2430, 5, 3
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      5, 4
L2430:
    if_var_21              L248C, 5, 4
    obj_set_anim_60        2, 1
    sound_play_43          0x71    ;= "se345"
    obj_wait_anim_61
    obj_move_63            0x80, 0xF0, 0x3000
    wait_frames_11         0x1E
    parent_var_set_28      6, 2
    obj_wait_move_65
    obj_remove_100
    jump_2                 L249C
L248C:
    wait_frames_11         0
    jump_1                 L230C
L249C:
    exit_0
L24A0:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0x1E, 1, 1
L24CC:
    parent_var_get_29      6, 6
    if_var_21              L24E8, 6, 0
L24E8:
    if_var_21              L2530, 6, 1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
L2530:
    if_var_21              L2590, 6, 2
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      6, 4
L2590:
    if_var_21              L25F0, 6, 3
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      6, 4
L25F0:
    if_var_21              L264C, 6, 4
    obj_set_anim_60        2, 1
    sound_play_43          0x71    ;= "se345"
    obj_wait_anim_61
    obj_move_63            0x80, 0xF0, 0x3000
    wait_frames_11         0x1E
    parent_var_set_28      7, 2
    obj_wait_move_65
    obj_remove_100
    jump_2                 L265C
L264C:
    wait_frames_11         0
    jump_1                 L24CC
L265C:
    exit_0
L2660:
    obj_create_59          1, 0x9E6, 0, 0x80, 0x8C, 0xB, 0, 0x1E, 1, 1
L268C:
    parent_var_get_29      7, 7
    if_var_21              L26A8, 7, 0
L26A8:
    if_var_21              L26F0, 7, 1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
L26F0:
    if_var_21              L2750, 7, 2
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      7, 4
L2750:
    if_var_21              L27B0, 7, 3
    obj_set_anim_60        1, 0
    obj_move_63            0x80, 0x8C, 0x333
    obj_wait_move_65
    wait_frames_11         1
    obj_move_63            0x80, 0x94, 0x333
    obj_wait_move_65
    wait_frames_11         1
    parent_var_set_28      7, 4
L27B0:
    if_var_21              L27F8, 7, 4
    obj_set_anim_60        2, 1
    sound_play_43          0x71    ;= "se345"
    obj_wait_anim_61
    obj_move_63            0x80, 0xF0, 0x3000
    obj_wait_move_65
    obj_remove_100
    jump_2                 L2808
L27F8:
    wait_frames_11         0
    jump_1                 L268C
L2808:
    exit_0
L280C:
    obj_create_59          0, 0x9E0, 0, 0x150, 0x158, 0xE, 0, 0x28, 1, 0
    wait_frames_11         0x46
    exit_0
L2844:
    obj_create_59          0, 0x9E0, 0, 0x140, 0x150, 0xE, 0, 0x3C, 1, 0
    wait_frames_11         0x46
    exit_0
L287C:
    obj_create_59          0, 0x9E0, 0, 0x160, 0x160, 0xE, 0, 0x14, 1, 0
    wait_frames_11         0x46
    exit_0
L28B4:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x83, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         3, L8F0C, 0x16, 0x26C, 5, 1, 7, 2, 0, 0, 0
    flag_set_45            0x4B3
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_spawn_53         0x6B, 0, 9, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6B, 0, 0xA, 0x181, 7, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x82, 0x1000, 0
    actor_place_77         0xA, -1, 0x84, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x17A    ;= "I don't see any strange guys around here or anything, but..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_set_frame_79     9, 0x28, -1, 0
    actor_set_frame_79     0xA, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    actor_wait_anim_80     9, 0
    actor_wait_anim_80     0xA, 0
    camera_set_72          0x70, 0x118, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    say_93                 9, 0x182, 0x17B    ;= "I also don't see any Digimon, either..."
    textbox_close_92
    textbox_open_90        0, 9, 0
    say_93                 0xA, 0x181, 0x17C    ;= "Could they have been startled by that earthquake and ran away?"
    textbox_close_92
    camera_set_72          0x60, 0x40, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    say_93                 9, 0x182, 0x17D    ;= "As for the DigiBase... It's a little shaken up, but it seems to still be in one piece."
    textbox_close_92
    textbox_open_90        0, 0, 0
    say_93                 0xA, 0x181, 0x17E    ;= "Those Bandits really made me worried for a moment, there!"
    textbox_close_92
    textbox_open_90        0, 9, 0
    say_93                 9, 0x182, 0x17F    ;= "Wait a minute! Something's coming from inside the DigiBase..."
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    music_play_41          -1    ;= "stop"
    actor_spawn_53         0x72, 0, 0xB, 0x189, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x88, 0, 0xC, 0x189, 3, 0, 7, 2, 0, 0, 0
    music_play_41          0x33    ;= "bm506"
    camera_look_at_74      0xB, 0, 0, 0x1000, 0
    wait_camera_73         0
    camera_follow_71       0xB, 0
    actor_place_77         0xB, -1, 0x71, 0x2000, 0
    actor_place_77         0xC, -1, 0x89, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xB, -1, 0x70, 0x2000, 0
    actor_place_77         0xC, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xB, -1, 0x7F, 0x2000, 0
    actor_place_77         0xC, -1, 0x8B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_pose_114     0xC, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x180    ;= "Eraser Team B Mission complete. Evolution Tree destroyed, program amended."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         8, -1, 0x86, 0x2000, 0
    actor_place_77         9, -1, 0x85, 0x2000, 0
    actor_place_77         0xA, -1, 0x87, 0x2000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    camera_set_72          0x120, 0xC2, 0x1000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x181    ;= "Wait right there! You guys are... Could you be the Selectors aiming to destroy this world?! What are you doing here?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x182    ;= "If you laid even a finger on those Digimon, I won't forgive you!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x183    ;= "Selectors are beings who select what is necessary. We, the Erasers, are beings who erase the unnecessary."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x184    ;= "Checking erase list. Checking erase list."
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x185    ;= "Could it be... the Digimon in the DigiBase..? No way... Did you erase them?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x186    ;= "Looks like they're looking to erase us next...!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xC, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x187    ;= "Digivice detected! Undercover Tamer discovered! Digivice detected! Undercover Tamer discovered!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x188    ;= "Confirm Tamer's ability. Initiate battle! Confirm Tamer's ability. Initiate battle!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_set_frame_79     0xB, 0x2C, -1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x189    ;= "Undercover... Tamer? What are you talking about? We're not exactly hiding from you guys..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x18A    ;= "Looks like these guys are lookin' for a fight! Good luck, ^P! Kick their butts!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_place_77         8, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_frame_79     8, 0x32, -1, 0
    wait_frames_11         0x3C
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0xB, -1, 0xC, -1    ;= "-" | "Leomon" | "-" | "Ogremon" | "-"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    if_flag_47             L33E4, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4B3
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L33E4:
    music_restore_98
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4B4
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x18B    ;= "I'm sure that was enough to get a taste of ^P's strength."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x18C    ;= "They're not some Tamer who's going to listen to orders. So I suggest you back off and never show yourselves again."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x189, 0x18D    ;= "Confirm Tamer's ability. Ability is of Rank G+. Confirm Tamer's ability. Ability is of Rank G+."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x189, 0x18E    ;= "P-Rank check begin. Removing limiter! P-Rank check begin. Removing limiter!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    spawn_slot_22          0, L3C44
    spawn_slot_22          1, L3C7C
    sound_play_43          0x75    ;= "se349"
    actor_place_at_75      0xB, 0, -32, -32, 0, 0
    actor_place_at_75      0xC, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    wait_frames_11         0x1E
    actor_spawn_53         0x7F, 0, 0xD, 0x18A, 3, 0, 0xC, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_spawn_53         0x8B, 0, 0xE, 0x18A, 3, 0, 0xC, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 3, 0
    sound_wait_44          0x75    ;= "se349"
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x18F    ;= "W...what's with these guys?! They got even weirder-looking?!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    slot_stop_26           0
    slot_stop_26           1
    actor_set_frame_79     0xD, 0x28, -1, 0
    actor_set_frame_79     0xE, 0x28, -1, 0
    wait_frames_11         0x3C
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    battle_enemies_101     -1, 0xD, -1, 0xE, -1    ;= "-" | "Shift Eraser" | "-" | "Shift Eraser" | "-"
    battle_music_103       0x27    ;= "bm304: story battle (inferred)"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_pose_114     0xE, 3, 3, 0
    if_flag_47             L3804, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    flag_clear_46          0x4B3
    flag_clear_46          0x4B4
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L3804:
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x4B5
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x190    ;= "You guys can't win against us, don't you get that already? So just hurry up and leave here. Tell your boss this: If you do anything to these Digimon, we won't show mercy next time!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x191    ;= "If you continue like this, you'll be the ones who end up being erased."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x18A, 0x192    ;= "P-Rank potential is 58%. Report to the Selectors. P-Rank potential is 58%. Report to the Selectors."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x18A, 0x193    ;= "Erasers, retreat. Erasers, retreat."
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    spawn_slot_22          2, L3CB4
    spawn_slot_22          3, L3CEC
    sound_play_43          0x65    ;= "se333"
    actor_place_at_75      0xD, 0, -32, -32, 0, 0
    actor_place_at_75      0xE, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xD, 0
    wait_actor_idle_78     0xE, 0
    sound_wait_44          0x65    ;= "se333"
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x194    ;= "Looks like... they hadn't really accepted their defeat, had they?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x195    ;= "They're probably going to return at some point..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x196    ;= "We'll worry about that when we need to, let's hurry inside!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x69, 0x1000, 0
    actor_place_77         0xA, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    actor_remove_83        0x16, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0x17, 0x69, 0    ;= "Digibase Front, map 1103"
    ret_7
L3C44:
    obj_create_59          0, 0x9E4, 0, 0x190, 0x128, 0xF, 0, 0x5A, 2, 0
    wait_frames_11         0xB4
    exit_0
L3C7C:
    obj_create_59          0, 0x9E4, 0, 0x180, 0x130, 0xF, 0, 0x50, 2, 0
    wait_frames_11         0xB4
    exit_0
L3CB4:
    obj_create_59          0, 0x9E1, 0, 0x190, 0x128, 0xE, 0, 0x5A, 2, 0
    wait_frames_11         0x5A
    exit_0
L3CEC:
    obj_create_59          0, 0x9E1, 0, 0x180, 0x130, 0xE, 0, 0x50, 2, 0
    wait_frames_11         0x5A
    exit_0
L3D24:
    if_flag_47             L3D50, 0xB9C, 1    ;= "quest 48 started: Password Quest: UlforceVeedramon!"
    if_flag_47             L3D50, 0xB9D, 0    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    set_handler_55         L3E48
    run_handler_56
L3D50:
    if_flag_47             L3D6C, 0xB9D, 1    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    set_handler_55         L4094
    run_handler_56
L3D6C:
    if_flag_47             L3D98, 0xBA3, 1    ;= "quest 49 started: Password Quest: Craniamon!"
    if_flag_47             L3D98, 0xBA4, 0    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    set_handler_55         L40F4
    run_handler_56
L3D98:
    if_flag_47             L3DB4, 0xBA4, 1    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    set_handler_55         L4340
    run_handler_56
L3DB4:
    if_flag_47             L3DE0, 0xBAA, 1    ;= "quest 50 started: Password Quest: Examon!"
    if_flag_47             L3DE0, 0xBAB, 0    ;= "quest 50 step 2 done: Password Quest: Examon!"
    set_handler_55         L43A0
    run_handler_56
L3DE0:
    if_flag_47             L3DFC, 0xBAB, 1    ;= "quest 50 step 2 done: Password Quest: Examon!"
    set_handler_55         L45EC
    run_handler_56
L3DFC:
    if_flag_47             L3E28, 0xBB1, 1    ;= "quest 51 started: Password Quest: Aegisdramon!"
    if_flag_47             L3E28, 0xBB2, 0    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    set_handler_55         L464C
    run_handler_56
L3E28:
    if_flag_47             L3E44, 0xBB2, 1    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    set_handler_55         L4898
    run_handler_56
L3E44:
    exit_0
L3E48:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB1D    ;= "Hey, ^P. I heard you had completed all your training up until now. Before we battle, I have one thing I'd like to warn you about... I am no longer the Shuu you once knew! There is something I've come to realize about battle... Everything relies on raw speed!"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L3ED8, 0x4EA, 0
    battle_enemies_101     0x180, -1, -1, 0x184, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L3ED8:
    if_flag_47             L3F10, 0x4EA, 1
    if_flag_47             L3F10, 0x517, 0
    battle_enemies_101     0x181, -1, -1, 0x185, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L3F10:
    if_flag_47             L3F48, 0x517, 1
    if_flag_47             L3F48, 0x52A, 0
    battle_enemies_101     0x182, -1, -1, 0x186, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L3F48:
    if_flag_47             L3F70, 0x52A, 1
    battle_enemies_101     0x183, -1, -1, 0x187, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L3F70:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L4008, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L3FE0, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L3FE0:
    if_flag_47             L4008, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L4008:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB1E    ;= "That was amazing! Well done, ^P! Hm? How to restore UFVeedramon? You should look for the Blue Patch in Patch Prarie. Once you've found it, hand it over to UFVeedramon."
    textbox_close_92
    flag_set_45            0xB9D    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L4094:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB1F    ;= "I can't believe it... I thought with raw speed, I could win everything... I just feel devastated to lose like this..."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L40F4:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB29    ;= "Hey, ^P. If you were born anew, would you still choose me? I got some iron-clad defensive skills, after all! Such strong defense is extremely useful during battle, you know! But I'm sure you've heard all about the importance of defense, right?"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L4184, 0x4EA, 0
    battle_enemies_101     -1, 0x18C, 0x188, 0x190, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L4184:
    if_flag_47             L41BC, 0x4EA, 1
    if_flag_47             L41BC, 0x517, 0
    battle_enemies_101     -1, 0x18D, 0x189, 0x191, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L41BC:
    if_flag_47             L41F4, 0x517, 1
    if_flag_47             L41F4, 0x52A, 0
    battle_enemies_101     -1, 0x18E, 0x18A, 0x192, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L41F4:
    if_flag_47             L421C, 0x52A, 1
    battle_enemies_101     -1, 0x18F, 0x18B, 0x193, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L421C:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L42B4, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L428C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L428C:
    if_flag_47             L42B4, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L42B4:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB2A    ;= "Not bad... You really destroyed me. Hm? You want to know how to restore Craniamon? In that case, I suggest you go and find a Black Patch! In order to find one, you first gotta go to Login Mountain, Then you'll find a deep tunnel, in there should be the Patch! Once you find it, hand it over to Craniamon!"
    textbox_close_92
    flag_set_45            0xBA4    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L4340:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB2B    ;= "No matter how tough the defense... If they can't fight back, they may as well just be some boulder, eh?"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L43A0:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB35    ;= "Hey, ^P! Perfect timing! I've been hoping to show you this new technique I got! And now I'll get to beat you with it! No-one can escape it, this super wide-range attack... I dub it... Wide Attack!"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L4430, 0x4EA, 0
    battle_enemies_101     0x198, -1, 0x194, -1, 0x19C    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L4430:
    if_flag_47             L4468, 0x4EA, 1
    if_flag_47             L4468, 0x517, 0
    battle_enemies_101     0x199, -1, 0x195, -1, 0x19D    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L4468:
    if_flag_47             L44A0, 0x517, 1
    if_flag_47             L44A0, 0x52A, 0
    battle_enemies_101     0x19A, -1, 0x196, -1, 0x19E    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L44A0:
    if_flag_47             L44C8, 0x52A, 1
    battle_enemies_101     0x19B, -1, 0x197, -1, 0x19F    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L44C8:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L4560, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L4538, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L4538:
    if_flag_47             L4560, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L4560:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB36    ;= "Why'd I lose...? I bet it's due to the name I gave it. What's that? You want to know how to restore Examon...? Well first I think you should go find the Red Patch at Login Mountain. Then return here and hand it over to Examon. Now where was Login Mountain, again...? Ah... I forgot!"
    textbox_close_92
    flag_set_45            0xBAB    ;= "quest 50 step 2 done: Password Quest: Examon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L45EC:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB37    ;= "Even if you have an attack with such a vast range... It's just some flashy technique if it doesn't have power behind it."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L464C:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB41    ;= "Well if it isn't ^P. You've come all this way... ...Only to face defeat against me. I'm different now, I no longer have any doubts. The best defense is a good offense! I believe in those words, and now I'll prove them to you!"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L46DC, 0x4EA, 0
    battle_enemies_101     -1, 0x1A4, 0x1A0, -1, 0x1A8    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L46DC:
    if_flag_47             L4714, 0x4EA, 1
    if_flag_47             L4714, 0x517, 0
    battle_enemies_101     -1, 0x1A5, 0x1A1, -1, 0x1A9    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L4714:
    if_flag_47             L474C, 0x517, 1
    if_flag_47             L474C, 0x52A, 0
    battle_enemies_101     -1, 0x1A6, 0x1A2, -1, 0x1AA    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L474C:
    if_flag_47             L4774, 0x52A, 1
    battle_enemies_101     -1, 0x1A7, 0x1A3, -1, 0x1AB    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L4774:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L480C, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L47E4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L47E4:
    if_flag_47             L480C, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L480C:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB42    ;= "……… ...How to restore Aegisdramon? In that case you'll need a Yellow Patch. First dive into the fountain over at Packet Coast. Then find the Patch and bring it back to Aegisdramon. That's all."
    textbox_close_92
    flag_set_45            0xBB2    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L4898:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17C, 0xB43    ;= "Even if I focus solely on pure, raw power... Without a good defense, it's useless. I'm still a little stunned..."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L48F8:
    if_flag_47             L4924, 0xB9C, 1    ;= "quest 48 started: Password Quest: UlforceVeedramon!"
    if_flag_47             L4924, 0xB9D, 0    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    set_handler_55         L4A1C
    run_handler_56
L4924:
    if_flag_47             L4940, 0xB9D, 1    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    set_handler_55         L4C68
    run_handler_56
L4940:
    if_flag_47             L496C, 0xBA3, 1    ;= "quest 49 started: Password Quest: Craniamon!"
    if_flag_47             L496C, 0xBA4, 0    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    set_handler_55         L4CC8
    run_handler_56
L496C:
    if_flag_47             L4988, 0xBA4, 1    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    set_handler_55         L4F14
    run_handler_56
L4988:
    if_flag_47             L49B4, 0xBAA, 1    ;= "quest 50 started: Password Quest: Examon!"
    if_flag_47             L49B4, 0xBAB, 0    ;= "quest 50 step 2 done: Password Quest: Examon!"
    set_handler_55         L4F74
    run_handler_56
L49B4:
    if_flag_47             L49D0, 0xBAB, 1    ;= "quest 50 step 2 done: Password Quest: Examon!"
    set_handler_55         L51C0
    run_handler_56
L49D0:
    if_flag_47             L49FC, 0xBB1, 1    ;= "quest 51 started: Password Quest: Aegisdramon!"
    if_flag_47             L49FC, 0xBB2, 0    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    set_handler_55         L5220
    run_handler_56
L49FC:
    if_flag_47             L4A18, 0xBB2, 1    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    set_handler_55         L546C
    run_handler_56
L4A18:
    exit_0
L4A1C:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB20    ;= "Oh, ^P! So you've completed all your training up until now, huh? Before we battle, I have one thing I better warn you about... I am no longer the Kizuna you once knew! There is something I've come to realize when it comes to battle... Everything hinges on raw speed!"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L4AAC, 0x4EA, 0
    battle_enemies_101     0x180, -1, -1, 0x184, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L4AAC:
    if_flag_47             L4AE4, 0x4EA, 1
    if_flag_47             L4AE4, 0x517, 0
    battle_enemies_101     0x181, -1, -1, 0x185, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L4AE4:
    if_flag_47             L4B1C, 0x517, 1
    if_flag_47             L4B1C, 0x52A, 0
    battle_enemies_101     0x182, -1, -1, 0x186, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L4B1C:
    if_flag_47             L4B44, 0x52A, 1
    battle_enemies_101     0x183, -1, -1, 0x187, -1    ;= "Reppamon" | "-" | "-" | "Garudamon" | "-"
L4B44:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L4BDC, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L4BB4, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L4BB4:
    if_flag_47             L4BDC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L4BDC:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB21    ;= "That was amazing! You did well, ^P! Huh? You want to know how to restore UFVeedramon? You should look for the Blue Patch in Patch Prarie! Once you've found it, go hand it over to UFVeedramon."
    textbox_close_92
    flag_set_45            0xB9D    ;= "quest 48 step 2 done: Password Quest: UlforceVeedramon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L4C68:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB22    ;= "I don't believe it... I thought with raw speed, I would win everything... I just feel terrible, losing like this..."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L4CC8:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB2C    ;= "Hey, ^P. If you were reborn, would you still choose me? I got some iron-clad defensive skills, you know! Such strong defense is extremely useful during battle, you see! But I'm sure you've heard all about the importance of defense, right?"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L4D58, 0x4EA, 0
    battle_enemies_101     -1, 0x18C, 0x188, 0x190, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L4D58:
    if_flag_47             L4D90, 0x4EA, 1
    if_flag_47             L4D90, 0x517, 0
    battle_enemies_101     -1, 0x18D, 0x189, 0x191, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L4D90:
    if_flag_47             L4DC8, 0x517, 1
    if_flag_47             L4DC8, 0x52A, 0
    battle_enemies_101     -1, 0x18E, 0x18A, 0x192, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L4DC8:
    if_flag_47             L4DF0, 0x52A, 1
    battle_enemies_101     -1, 0x18F, 0x18B, 0x193, -1    ;= "-" | "Knightmon" | "Digitamamon" | "Knightmon" | "-"
L4DF0:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L4E88, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L4E60, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L4E60:
    if_flag_47             L4E88, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L4E88:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB2D    ;= "You're pretty good... Alright, you got me. Hm? You want to know how to restore Craniamon? In that case, you should go and find a Black Patch! In order to find one, you first need to go to Login Mountain, Then you'll find a deep tunnel, in there should be the Patch! Once you find it, go give it to Craniamon!"
    textbox_close_92
    flag_set_45            0xBA4    ;= "quest 49 step 2 done: Password Quest: Craniamon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L4F14:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB2E    ;= "No matter how tough the defense... If they can't fight back, they're as useful as a stone in a field."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L4F74:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB38    ;= "Hey, ^P! Great timing! I've been hoping to show you this new technique! And now I'll get to beat you with it! This is great! No-one can escape it, this super wide-range attack... I call it... Wide Attack!"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L5004, 0x4EA, 0
    battle_enemies_101     0x198, -1, 0x194, -1, 0x19C    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L5004:
    if_flag_47             L503C, 0x4EA, 1
    if_flag_47             L503C, 0x517, 0
    battle_enemies_101     0x199, -1, 0x195, -1, 0x19D    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L503C:
    if_flag_47             L5074, 0x517, 1
    if_flag_47             L5074, 0x52A, 0
    battle_enemies_101     0x19A, -1, 0x196, -1, 0x19E    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L5074:
    if_flag_47             L509C, 0x52A, 1
    battle_enemies_101     0x19B, -1, 0x197, -1, 0x19F    ;= "Megidramon" | "-" | "IPDramonDM" | "-" | "Plesiomon"
L509C:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L5134, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L510C, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L510C:
    if_flag_47             L5134, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L5134:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB39    ;= "I lost...? It must be the lame name I gave it. What's that? You want to know how to restore Examon...? Well first I think you should go find the Red Patch at Login Mountain. Then return here and hand it over to Examon. Where was Login Mountain, again...? Oops... I forgot!"
    textbox_close_92
    flag_set_45            0xBAB    ;= "quest 50 step 2 done: Password Quest: Examon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L51C0:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB3A    ;= "Even if you have an attack with such a vast range... It's just some flashy technique if it doesn't have power behind it."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L5220:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB44    ;= "Well if it isn't ^P. You've come all this way... ...Only to face defeat against me. I'm different now, you know? I no longer have any doubts. The best defense is a good offense! I believe in those words, and I'll prove it!"
    textbox_close_92
    actor_set_pose_114     0x1A, 1, -1, 0
    wait_frames_11         0x1E
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    battle_init_105
    if_flag_47             L52B0, 0x4EA, 0
    battle_enemies_101     -1, 0x1A4, 0x1A0, -1, 0x1A8    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L52B0:
    if_flag_47             L52E8, 0x4EA, 1
    if_flag_47             L52E8, 0x517, 0
    battle_enemies_101     -1, 0x1A5, 0x1A1, -1, 0x1A9    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L52E8:
    if_flag_47             L5320, 0x517, 1
    if_flag_47             L5320, 0x52A, 0
    battle_enemies_101     -1, 0x1A6, 0x1A2, -1, 0x1AA    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L5320:
    if_flag_47             L5348, 0x52A, 1
    battle_enemies_101     -1, 0x1A7, 0x1A3, -1, 0x1AB    ;= "-" | "Zanbamon" | "GigaSeadramon" | "-" | "ArgomonM"
L5348:
    battle_music_103       0x26    ;= "bm303"
    battle_background_104  0x13
    battle_option_102      0x10
    battle_option_102      0x40
    field_screen_153       3, 0
    encounter_start_96
    if_flag_47             L53E0, 0x65, 1    ;= "battle lost"
    flag_set_45            0x68    ;= "back after a lost battle"
    if_flag_47             L53B8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L53B8:
    if_flag_47             L53E0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L53E0:
    music_restore_98
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    field_screen_153       0, 0
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB45    ;= "……… ...How to restore Aegisdramon? You'll need a Yellow Patch. First dive into the fountain over at Packet Coast. Then find the Patch and bring it back to Aegisdramon. That's all..."
    textbox_close_92
    flag_set_45            0xBB2    ;= "quest 51 step 2 done: Password Quest: Aegisdramon!"
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L546C:
    control_off_58
    actor_face_actor_106   0x1A, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x1A, 0x17D, 0xB46    ;= "Even if I focus solely on pure, raw power... Without a good defense, it's all pointless... I'm still a little speechless..."
    textbox_close_92
    actor_set_pose_114     0x1A, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L54CC:
    if_flag_47             L54E8, 0xB7A, 0
    set_handler_55         L559C
    run_handler_56
L54E8:
    if_flag_47             L5514, 0x44F, 1    ;= "story part 2"
    if_flag_47             L5514, 0xB7A, 1
    set_handler_55         L5604
    run_handler_56
L5514:
    if_flag_47             L5540, 0x450, 1    ;= "story part 3"
    if_flag_47             L5540, 0xB7A, 1
    set_handler_55         L5664
    run_handler_56
L5540:
    if_flag_47             L556C, 0x451, 1    ;= "story part 4"
    if_flag_47             L556C, 0xB7A, 1
    set_handler_55         L56C4
    run_handler_56
L556C:
    if_flag_47             L5598, 0x452, 1    ;= "story part 5"
    if_flag_47             L5598, 0xB7A, 1
    set_handler_55         L5724
    run_handler_56
L5598:
    exit_0
L559C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B4, 0xBF1    ;= "Oh, ^P! We meet again! Have you been using the Farm Goods I gave you? I'm always here, so just ask if you need anything!"
    textbox_close_92
    flag_set_45            0xB7A
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5604:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B4, 0xBF2    ;= "I'm getting new Farm Goods all the time!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5664:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B4, 0xC0B    ;= "Everyone's asking you for help? I'd like to do that, too..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L56C4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B4, 0xC81    ;= "Are you collecting DigiPlates for the Evolution Tree? Apparently you can find Baihumon's Plate on an Expedition. But it seems only a level 70+ Mega Digimon can find it♪"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5724:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x12, 0x1B4, 0xE7F    ;= "If you want to meet strong Digimon you'll need to have Special Skills."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5784:
    if_flag_47             L57A0, 0xB7E, 0
    set_handler_55         L5828
    run_handler_56
L57A0:
    if_flag_47             L57CC, 0x450, 1    ;= "story part 3"
    if_flag_47             L57CC, 0xB7E, 1
    set_handler_55         L5890
    run_handler_56
L57CC:
    if_flag_47             L57F8, 0x451, 1    ;= "story part 4"
    if_flag_47             L57F8, 0xB7E, 1
    set_handler_55         L58F0
    run_handler_56
L57F8:
    if_flag_47             L5824, 0x452, 1    ;= "story part 5"
    if_flag_47             L5824, 0xB7E, 1
    set_handler_55         L5950
    run_handler_56
L5824:
    exit_0
L5828:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1CB, 0xC0C    ;= "Whoa, ^P! This Golden Apple is so delicious it feels like my teeth'll break! I'd better head to a dentist! See you around!"
    textbox_close_92
    flag_set_45            0xB7E
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L5890:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1CB, 0xC0D    ;= "Did you check out the shop? They sell lots of cool stuff!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L58F0:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1CB, 0xC82    ;= "Wrooooah! I'm gonna gain levels, too!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L5950:
    control_off_58
    actor_face_actor_106   0x13, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1CB, 0xE80    ;= "Don't expect any fun facts from me!"
    textbox_close_92
    actor_set_pose_114     0x13, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L59B0:
    if_flag_47             L59CC, 0xB83, 0
    set_handler_55         L5A28
    run_handler_56
L59CC:
    if_flag_47             L59F8, 0x451, 1    ;= "story part 4"
    if_flag_47             L59F8, 0xB83, 1
    set_handler_55         L5A90
    run_handler_56
L59F8:
    if_flag_47             L5A24, 0x452, 1    ;= "story part 5"
    if_flag_47             L5A24, 0xB83, 1
    set_handler_55         L5AF0
    run_handler_56
L5A24:
    exit_0
L5A28:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1D8, 0xC83    ;= "Thank you for your help, ^P. Our family is carefree like always, but I'm feeling tired. I think I'm gonna take a rest here for a little while."
    textbox_close_92
    flag_set_45            0xB83
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L5A90:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1D8, 0xC84    ;= "You came from a different world? Hmm, I'd like to visit that other world someday."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L5AF0:
    control_off_58
    actor_face_actor_106   0x14, 0, 4, 0
    textbox_open_90        0, 7, 0
    say_93                 0x14, 0x1D8, 0xE81    ;= "Please take good care of my family."
    textbox_close_92
    actor_set_pose_114     0x14, 1, 7, 0
    control_on_57
    set_handler_55         0
    ret_7
L5B50:
    if_flag_47             L5B6C, 0xB84, 0
    set_handler_55         L5BC8
    run_handler_56
L5B6C:
    if_flag_47             L5B98, 0x451, 1    ;= "story part 4"
    if_flag_47             L5B98, 0xB84, 1
    set_handler_55         L5C30
    run_handler_56
L5B98:
    if_flag_47             L5BC4, 0x452, 1    ;= "story part 5"
    if_flag_47             L5BC4, 0xB84, 1
    set_handler_55         L5C90
    run_handler_56
L5BC4:
    exit_0
L5BC8:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1F5, 0xC85    ;= "^P... I came here to soothe my soul... Please talk with me regularly, okay...?"
    textbox_close_92
    flag_set_45            0xB84
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5C30:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1F5, 0xC86    ;= "Hey... you're taking requests from everyone, right? I've listed my conditions, so could you please fulfill my request?"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5C90:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x1F5, 0xE82    ;= "I heard that there are two deserts here in the Digital World."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 3, 0
    control_on_57
    set_handler_55         0
    ret_7
L5CF0:
    set_handler_55         L5CFC
    exit_0
L5CFC:
    call_6                 L5FF0
    map_unload_51          0
    warp_70                0x15, 1, 0    ;= "Heritage Cape, map 1101"
L5D1C:
    set_handler_55         L5D28
    exit_0
L5D28:
    call_6                 L5FF0
    map_unload_51          0
    warp_70                0xB, 0, 0    ;= "Yggdrasil Room, map 1008"
L5D48:
    set_handler_55         L5D54
    exit_0
L5D54:
    call_6                 L5FF0
    map_unload_51          0
    warp_70                0x1B, 0, 0    ;= "Patch Prairie, map 2000"
L5D74:
    set_handler_55         L5D80
    exit_0
L5D80:
    call_6                 L5FF0
    map_unload_51          0
    warp_70                0x1F, 0, 0    ;= "Packet Coast, map 2020"
L5DA0:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
L5DB8:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             L5E58, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              L5E38, 0, 0
    digireport_175         1
    jump_5                 L5E40
L5E38:
    digireport_175         0
L5E40:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
L5E58:
    wait_frames_11         0
    jump_1                 L5DB8
L5E68:
    set_handler_55         L5E74
    exit_0
L5E74:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             L5EB8, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                L5EC8
L5EB8:
    control_on_57
    set_handler_55         0
    ret_7
L5EC8:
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
    spawn_slot_22          0, L8EBC
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 L5FF0
    if_flag_47             L5FC8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
L5FC8:
    if_flag_47             L5FF0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
L5FF0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L600C:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L6040:
    set_handler_55         L604C
    exit_0
L604C:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             L65DC, 0x65, 1    ;= "battle lost"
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
    if_flag_47             L6514, 0x577, 1
    if_flag_47             L6514, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
L6514:
    if_flag_47             L65B4, 0x453, 0    ;= "story finished"
    if_flag_47             L654C, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
L654C:
    if_flag_47             L6574, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L6574:
    if_flag_47             L659C, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
L659C:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
L65B4:
    if_flag_47             L65DC, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
L65DC:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
L6600:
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
    if_var_21              L66EC, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L66EC:
    if_var_21              L6728, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L6728:
    if_var_21              L6820, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, L7844
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 L734C
L6820:
    set_handler_55         0
    ret_7
L682C:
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
    if_var_21              L6918, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L6918:
    if_var_21              L6AE8, 0x5000, -1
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
    spawn_slot_22          0, L7884
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L6AB8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L6A90, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6A90:
    if_flag_47             L6AB8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L6AB8:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L734C
L6AE8:
    set_handler_55         0
    ret_7
L6AF4:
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
    if_var_21              L6BE0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L6BE0:
    if_var_21              L6DB0, 0x5000, -1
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
    spawn_slot_22          0, L78C4
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L6D80, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L6D58, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L6D58:
    if_flag_47             L6D80, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L6D80:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L734C
L6DB0:
    set_handler_55         0
    ret_7
L6DBC:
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
    if_var_21              L6EA8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L6EA8:
    if_var_21              L7078, 0x5000, -1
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
    spawn_slot_22          0, L7904
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L7048, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L7020, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L7020:
    if_flag_47             L7048, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L7048:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L734C
L7078:
    set_handler_55         0
    ret_7
L7084:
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
    if_var_21              L7170, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
L7170:
    if_var_21              L7340, 0x5000, -1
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
    spawn_slot_22          0, L7904
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              L7310, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             L72E8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L72E8:
    if_flag_47             L7310, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L7310:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 L734C
L7340:
    set_handler_55         0
    ret_7
L734C:
    var_set_19             1, 0
    music_save_97
    if_var_21              L7384, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
L7384:
    if_var_21              L73AC, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
L73AC:
    field_screen_153       0, 0
    if_var_21              L73F8, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
L73F8:
    if_var_21              L7458, 1, 0
    if_flag_47             L7430, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
L7430:
    if_flag_47             L7458, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
L7458:
    if_var_21              L7480, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
L7480:
    if_var_21              L74A8, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
L74A8:
    if_var_21              L74D0, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
L74D0:
    if_var_21              L74F8, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
L74F8:
    if_var_21              L7520, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
L7520:
    if_var_21              L7548, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
L7548:
    if_var_21              L7570, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
L7570:
    if_var_21              L7598, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
L7598:
    if_var_21              L75C0, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
L75C0:
    if_var_21              L75E8, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
L75E8:
    if_var_21              L7610, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
L7610:
    if_var_21              L7638, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
L7638:
    if_var_21              L7660, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
L7660:
    if_var_21              L7688, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
L7688:
    if_var_21              L76B0, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
L76B0:
    if_var_21              L76D8, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
L76D8:
    if_var_21              L7700, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
L7700:
    if_var_21              L7728, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
L7728:
    if_var_21              L7750, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
L7750:
    if_var_21              L7778, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
L7778:
    if_var_21              L77A0, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
L77A0:
    if_var_21              L77C8, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
L77C8:
    if_var_21              L77F0, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
L77F0:
    if_var_21              L7818, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
L7818:
    if_var_21              L7840, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
L7840:
    ret_7
L7844:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L7884:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L78C4:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L7904:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L7944:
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
L7A1C:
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
L7AF4:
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
L7BCC:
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
L7CA4:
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
L7D7C:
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
L7E54:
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
L7F2C:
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
L8004:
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
L80DC:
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
L81B4:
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
L828C:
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
L8364:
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
L84F8:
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
L868C:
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
    spawn_slot_22          0, L8788
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L8788:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L87C4:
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
    spawn_slot_22          0, L88C0
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
L88C0:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L88FC:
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
    spawn_slot_22          0, L8B64
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L8B64:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
L8BA0:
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
    spawn_slot_22          0, L8E08
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
L8E08:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
L8E44:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
L8E80:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
L8EBC:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
L8F0C:
    exit_0
.data
.points  ; id, x, y
    .point 403, 432, 152
    .point 402, 384, 416
    .point 401, 112, 312
    .point 400, 640, 256
    .point 139, 384, 304
    .point 137, 224, 192
    .point 138, 288, 256
    .point 136, 176, 168
    .point 135, 448, 304
    .point 134, 432, 312
    .point 133, 416, 320
    .point 132, 512, 336
    .point 131, 656, 424
    .point 130, 480, 352
    .point 129, 416, 176
    .point 128, 144, 296
    .point 117, 240, 392
    .point 122, 352, 352
    .point 121, 320, 336
    .point 120, 336, 344
    .point 127, 400, 296
    .point 124, 368, 328
    .point 125, 384, 320
    .point 126, 400, 312
    .point 115, 208, 408
    .point 119, 256, 400
    .point 118, 224, 384
    .point 116, 224, 400
    .point 111, 512, 256
    .point 110, 544, 272
    .point 109, 480, 240
    .point 108, 480, 272
    .point 114, 192, 160
    .point 113, 240, 184
    .point 112, 304, 248
    .point 107, 496, 344
    .point 106, 336, 264
    .point 104, 528, 264
    .point 103, 496, 248
    .point 101, 512, 224
    .point 102, 576, 256
    .point 100, 544, 240
    .point 105, 416, 304
    .point 0, 224, 176
    .point 1, 640, 192
    .point 2, 640, 416
    .point 3, 176, 424
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 0,  143, 168,  206, 136,  239, 152,  175, 184
    .area 1,  719, 168,  688, 184,  655, 168,  687, 152
    .area 2,  720, 440,  689, 456,  656, 440,  688, 424
    .area 3,  176, 440,  145, 456,  112, 440,  144, 424
