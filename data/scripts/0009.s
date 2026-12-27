; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0xF8B8, 0xFA16, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    layers_show_88         0, 0
    map_load_50            0, 0xD, 0, 0
    if_flags_all_48        L006C, 2, 0x44F, 1, 0x4B7, 0    ;= "story part 2" | "?"
    music_play_41          0x2D    ;= "bm500"
    jump_5                 L0074
L006C:
    music_play_41          8    ;= "bm100: DigiBase rooms"
L0074:
    if_flag_47             L00AC, 0x44F, 1    ;= "story part 2"
    if_flag_47             L00AC, 0x4B0, 1
    if_flag_47             L00AC, 0x4B1, 0
    music_play_41          -1    ;= "stop"
L00AC:
    menu_script_69         LC810
    if_flag_47             L0234, 0x44F, 1    ;= "story part 2"
    if_flag_47             L00EC, 0x4B0, 1
    if_flag_47             L00EC, 0x4B1, 0
    call_6                 L05A8
L00EC:
    if_flag_47             L0114, 0x4B6, 1
    if_flag_47             L0114, 0x4B7, 0
    call_6                 L0EF0
L0114:
    if_flag_47             L013C, 0x4B8, 1
    if_flag_47             L013C, 0x4B9, 0    ;= "opens an entry of the tamer menu"
    call_6                 L20A0
L013C:
    if_flag_47             L01E4, 0x4B9, 1    ;= "opens an entry of the tamer menu"
    if_flag_47             L01E4, 0x4BA, 0    ;= "later wild Digimon in the first areas"
    var_get_info_133       6, 0, 0x21E
    var_get_info_133       0, 1, 0x21E
    var_get_info_133       1, 2, 0x121
    var_get_info_133       2, 3, 0x121
    if_var_21              L01E4, 0x5000, 0
    if_var_21              L01E4, 1, 0
    if_var_21              L01E4, 2, 0
    if_var_21              L01E4, 0x5003, 0
    call_6                 L4A84
L01E4:
    if_flag_47             L020C, 0x4C4, 1
    if_flag_47             L020C, 0x4C5, 0
    call_6                 L5370
L020C:
    if_flag_47             L0234, 0x4C7, 1
    if_flag_47             L0234, 0x4C8, 0    ;= "quest counter visited"
    call_6                 L5A84
L0234:
    if_flag_47             L026C, 0x450, 1    ;= "story part 3"
    if_flag_47             L026C, 0x4E8, 1
    if_flag_47             L026C, 0x4E9, 0
    call_6                 L670C
L026C:
    if_flag_47             L02CC, 0x451, 1    ;= "story part 4"
    if_flag_47             L02A4, 0x520, 1
    if_flag_47             L02A4, 0x521, 0    ;= "got: Graphics Board Central Address"
    call_6                 L7710
L02A4:
    if_flag_47             L02CC, 0x526, 1
    if_flag_47             L02CC, 0x529, 0
    call_6                 L8CEC
L02CC:
    call_6                 L0540
    call_6                 L02FC
    player_place_54        4, 0, 0
    call_6                 LC9B4
    goto_10                LC748
L02FC:
    if_flag_47             L033C, 0x4B9, 1    ;= "opens an entry of the tamer menu"
    actor_spawn_53         0x7B, L99E4, 0x12, 0x195, 5, 1, 7, 2, 0, 0, 0
L033C:
    if_flag_47             L037C, 0x4B9, 1    ;= "opens an entry of the tamer menu"
    actor_spawn_53         0x69, LA7E4, 0x13, 0x1A5, 1, 1, 7, 2, 0, 0, 0
L037C:
    if_flag_47             L03BC, 0x4B9, 1    ;= "opens an entry of the tamer menu"
    actor_spawn_53         0x74, LAF54, 0x14, 0x1AA, 5, 1, 7, 2, 0, 0, 0
L03BC:
    if_flag_47             L03FC, 0x4B9, 1    ;= "opens an entry of the tamer menu"
    actor_spawn_53         0x81, LB5F0, 0x16, 0x1A7, 5, 1, 7, 2, 0, 0, 0
L03FC:
    if_flag_47             L046C, 0x44F, 1    ;= "story part 2"
    if_flag_47             L046C, 0x4B9, 1    ;= "opens an entry of the tamer menu"
    var_get_info_133       5, 0, -1
    if_var_21              L046C, 0x3000, 2
    actor_spawn_53         0x89, LB714, 0x15, 0x181, 1, 1, 7, 2, 0, 0, 0
L046C:
    if_flag_47             L04BC, 0x451, 1    ;= "story part 4"
    if_flag_47             L04BC, 0x4FA, 0
    actor_spawn_53         0x89, LB714, 0x15, 0x181, 1, 1, 7, 2, 0, 0, 0
L04BC:
    if_flag_47             L04FC, 0x4FA, 1
    actor_spawn_53         0x8E, LB714, 0x17, 0x181, 5, 1, 7, 2, 0, 0, 0
L04FC:
    if_flag_47             L053C, 0x4FA, 1
    actor_spawn_53         0x89, LBFC8, 0x18, 0x182, 1, 1, 7, 2, 0, 0, 0
L053C:
    ret_7
L0540:
    area_trigger_52        0, LC6F0, 1, 0
    area_trigger_52        1, L96A4, 1, 0
    area_trigger_52        2, L9868, 1, 0
    area_trigger_52        3, LC71C, 1, 0
    area_trigger_52        4, L4E54, 1, 0
    ret_7
L05A8:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x80, 0, 8, 0x189, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6D, 0, 9, 0x189, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 0xA, 0x1A5, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_spawn_53         0x75, 0, 0xB, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_spawn_53         0x66, 0, 0xC, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 7, 0
    flag_set_45            0x4B1
    camera_look_at_74      0xB, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       0xB, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x16C    ;= "I managed to get in contact with ^P and the others!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x1A5, 0x16D    ;= "It'd be great if they could hurry back, but at this rate... I have a bad feeling about this..."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1AA, 0x16E    ;= "It appears the ones who sent the virus were the Selectors, but... I just don't understand what their objective is."
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    wait_frames_11         0xF
    music_play_41          0x33    ;= "bm506"
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x77, 0x2000, 0
    actor_place_77         9, -1, 0x76, 0x2000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0x3C
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x6C, 0x1000, 0
    actor_place_77         9, -1, 0x6B, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    camera_set_72          0x70, 0xF6, 0x1000, 0
    actor_emote_81         0xA, 0, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xC, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    actor_set_pose_114     0xA, 3, 1, 0
    actor_set_pose_114     0xB, 3, 1, 0
    actor_set_pose_114     0xC, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x16F    ;= "...Oh no! Those guys are from the Selectors...!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     8, 4, -1, 0
    say_93                 8, 0x189, 0x170    ;= "Digimon encountered. Digimon encountered."
    textbox_close_92
    actor_set_pose_114     8, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x189, 0x171    ;= "Checking erase list. Verifying types of Keep Digimon. Gatomon untouchable. Terriermon untouchable. Renamon untouchable. Unauthorized to erase. Freeze until the implementation of Operation Defrag Phase 3."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     8, 4, -1, 0
    say_93                 8, 0x189, 0x172    ;= "Freeze. Freeze."
    textbox_close_92
    actor_set_pose_114     8, 1, -1, 0
    actor_set_frame_79     8, 0x2D, -1, 0
    actor_set_frame_79     9, 0x2D, -1, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2F, -1, 0
    actor_set_frame_79     9, 0x2F, -1, 0
    sound_play_43          0x74    ;= "se348"
    wait_frames_11         0x3C
    spawn_slot_22          0, L0E48
    spawn_slot_22          1, L0E80
    spawn_slot_22          2, L0EB8
    wait_frames_11         0x14
    actor_set_frame_79     0xA, 0x28, -1, 0
    actor_set_frame_79     0xB, 0x30, -1, 0
    actor_set_frame_79     0xC, 0x28, -1, 0
    slot_wait_27           0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     8, 4, 5, 0
    say_93                 8, 0x189, 0x173    ;= "Gatomon, Terriermon, Renamon confirmed frozen."
    textbox_close_92
    actor_set_pose_114     8, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     8, 4, -1, 0
    say_93                 8, 0x189, 0x174    ;= "Destroy the Evolution Tree. Amend the program. Destroy the Evolution Tree. Amend the program."
    textbox_close_92
    actor_set_pose_114     8, 1, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x79, 0x1000, 0
    actor_place_77         9, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_remove_83        8, 0
    wait_actor_idle_78     9, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    image_show_68          1, 0, -1, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
    ret_7
L0E48:
    obj_create_59          0, 0x9E0, 0, 0xD0, 0x178, 0xF, 0, 0x28, 1, 0
    wait_frames_11         0x46
    exit_0
L0E80:
    obj_create_59          0, 0x9E0, 0, 0xC0, 0x170, 0xF, 0, 0x3C, 1, 0
    wait_frames_11         0x46
    exit_0
L0EB8:
    obj_create_59          0, 0x9E0, 0, 0xE0, 0x180, 0xF, 0, 0x14, 1, 0
    wait_frames_11         0x46
    exit_0
L0EF0:
    layers_show_88         3, 0x1F
    actor_spawn_53         0x6D, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x72, 0, 0xB, 0x1A6, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 1, 0
    actor_spawn_53         0x65, 0, 0xC, 0x1A5, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 3, 0
    actor_spawn_53         0x75, 0, 0xD, 0x195, 0, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xD, 0x30, -1, 0
    actor_spawn_53         0x66, 0, 0xE, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 7, 0
    flag_set_45            0x4B7
    control_off_58
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x1A6, 0x19C    ;= "If I don't hurry, it'll... it'll be too late, won't it?!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_place_77         0xB, -1, 0x7A, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_at_75      0xB, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xB, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         8, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_spawn_53         0x73, 0, 9, 0x182, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x73, 0, 0xA, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_place_77         9, -1, 0x77, 0x1000, 0
    actor_place_77         0xA, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    camera_look_at_74      0xD, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0xD, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x19D    ;= "Hey, Terriermon, wake up already!"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xC, 0x1AA, 0x19E    ;= "This isn't the time to be lazing around!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x19F    ;= "Terriermon! Wake up! Come on!"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x1A0    ;= "Snap out of it, Terriermon!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_set_frame_79     0xD, 0x31, -1, 0
    actor_wait_anim_80     0xD, 0
    actor_set_pose_114     0xD, 3, 0, 0
    music_volume_95        0x3C
    wait_frames_11         0xA
    music_volume_95        0x32
    wait_frames_11         0xA
    music_volume_95        0x28
    wait_frames_11         0xA
    music_volume_95        0x1E
    wait_frames_11         0xA
    music_volume_95        0x14
    wait_frames_11         0xA
    music_volume_95        0xA
    wait_frames_11         0xA
    music_volume_95        0
    music_play_41          -1    ;= "stop"
    wait_frames_11         0x1E
    actor_emote_81         0xD, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0x1E
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x1A1    ;= "O-Oh! Are you guys alright?! Those guys from earlier..."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1A2    ;= "They're called Erasers. They're soldiers of the Selectors. It appears they've managed to destroy the Evolution System."
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_set_frame_79     0xD, 0x2F, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x1A3    ;= "But it's strange... It looks like they only destroyed the Evolution System and nothing else."
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_place_77         0xD, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_set_pose_114     0xE, 3, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x1A4    ;= "You say that like it's not a huge deal, but doesn't that mean we're no longer able to Digivolve?!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_emote_81         0xD, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    actor_place_77         0xD, -1, 0x7C, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x1A5    ;= "^P, what do we do now?! You'll fix it for us, won't you?!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0xF
    actor_place_77         0xC, -1, 0x7E, 0x1000, 0
    actor_place_77         0xE, -1, 0x7D, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_set_pose_114     0xE, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1A6    ;= "Is everyone ok?! They didn't hurt you or anything?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x1A7    ;= "We're fine, they just stunned us temporarily."
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1A8    ;= "Didn't those Eraser guys say some weird stuff? Something about not having permission to erase us..."
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1A9    ;= "Regardless, we're glad everyone's alright. Machines and buildings can be easily rebuilt."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1AA    ;= "But can you really fix it? Calumon was making a pretty big fuss. He was saying that the Evolution System's busted beyond repair or something..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     0xD, 0x2E, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xD, 3, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x1AB    ;= "That does seem to be the case... Even though we were so close to fully repairing the Evolution Tree... But if all the DigiPlates are brought back and connected... Then all Digimon will regain the ability to Digivolve."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xC, 3, 3, 0
    actor_set_pose_114     0xE, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1AC    ;= "Calm down, Terriermon. Everything will be alright. If we do our best, I'm sure we'll be able to fix it."
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x1AD    ;= "No matter how difficult, no matter how much time it takes... We must dedicate ourselves to fixing it, no matter what."
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1AE    ;= "That's right! Cheer up, Terriermon! We'll lend you guys a hand, too!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1AF    ;= "Right, ^P?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L1B70:
    choice_110             1, 0, 1, 0x1B1, 0x1B2, 0x1B1, 0x1B0    ;= "Of course I'll help!" | "Let me think about it..." | "Of course I'll help!" | "Will you help repair the Evolution system?"
    if_var_21              L1BB8, 0, 0
    music_volume_95        -1
    music_play_41          0x2F    ;= "bm502"
    jump_2                 L1C40
L1BB8:
    if_var_21              L1C38, 0, 1
    actor_emote_81         9, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1B3    ;= "^P?! What's with that reply? Everyone is counting on you, you know!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
L1C38:
    jump_1                 L1B70
L1C40:
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1B4    ;= "As expected of you, ^P! You're more reliable than someone I know♪"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1B5    ;= "Yup, yup, as expected of one of my best friends. You're as reliable as I am♪"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         9, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x1B6    ;= "Thank you, everyone!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1B7    ;= "Alright, everyone. Let's split up and check the damage to the Base."
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x1B8    ;= "Hmm... Asuka, can you join me in checking the DigiFarm? ^P, can you go with Terriermon and check the DigiLab? And... Gatomon, can you and Hiroyuki do a System Check?"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1B9    ;= "Don't let Hiroyuki near any switches Gatomon! He'll end up pressing them left and right!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1BA    ;= "You're so mean, Asuka! You make it sound like I'm stupid!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1BB    ;= "Sound like...? More like you're 100% pure stupid."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x30, -1, 0
    actor_set_frame_79     0xD, 0x33, -1, 0
    actor_set_frame_79     0xC, 0x29, -1, 0
    actor_set_frame_79     0xE, 0x29, -1, 0
    wait_frames_11         0x3C
    actor_emote_81         9, 3, 0
    actor_emote_81         0xA, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    image_show_68          1, 0, -1, 0
    music_play_41          -1    ;= "stop"
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
    ret_7
L20A0:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x6E, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x76, 0, 9, 0x182, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x73, 0, 0xA, 0x181, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x84, 0, 0xB, 0x195, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_spawn_53         0x69, 0, 0xC, 0x1A5, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_spawn_53         0x83, 0, 0xD, 0x1AA, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 5, 0
    flag_set_45            0x4B9    ;= "opens an entry of the tamer menu"
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x77, 0x1000, 0
    wait_actor_idle_78     8, 0
    wait_camera_73         0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1C0    ;= "...Hey, Bug Plates are just dirty and broken DigiPlates, right...? I understand that much, but what exactly are DigiPlates themselves?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1C1    ;= "DigiPlates are just clusters of data of various Digimon. A Digimon's Digivolution is controlled by the Evolution Tree. Originally the Tree contained DigiPlates for every Digimon. However, now, about half of those plates are broken or missing... That's why, right now, many Digimon are unable to Digivolve. Until the Tree is fixed, Digimon will be stuck as they are."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         9, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1C2    ;= "While I don't quite understand it fully... That's not good news, is it?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x1C3    ;= "For Digimon, Digivolution is vital to their existence and survival."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1C4    ;= "Y...you'll be able to fix it, right? If we all do our best, it'll work out, right?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1C5    ;= "...Yeah, it will. You're right. We just need to gather the Bug Plates and repair them. Returning fixed Plates will help the Evolution Tree return to normal."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x1C6    ;= "Sometimes you'll get a Bug Plate from fighting Digimon. Not necessarily that particular Digimon's plate, But it could be one of their Digivolutions or Degenerations. Any one of them has a chance of being dropped after a battle."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1C7    ;= "In other words, in order to repair the Evolution Tree... We need to go out and fight a range of different Digimon, right?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1C8    ;= "Then we need to hurry and become Tamers, too! That way we can defeat lots of different Digimon and collect Plates!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1C9    ;= "You just watch, ^P! I'll surpass you and become a Super Tamer!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1CA    ;= "Don't go saying stuff like that so casually. Besides, don't you need to be acknowledged by a Digimon as its Tamer to receive a Digivice?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1CB    ;= "Huh? Is that right? Then I'll work my absolute hardest to be recognized!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1CC    ;= "Don't you dare! You working hard will just mean you'll make a mess of things! Just be quiet, stay in the DigiBase, and mop the floors!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x30, -1, 0
    actor_set_frame_79     0xB, 0x33, -1, 0
    actor_set_frame_79     0xD, 0x29, -1, 0
    wait_frames_11         0x78
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xD, 3, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1CD    ;= "Thank you, everyone. With all your support, I believe everything will work out okay!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x1CE    ;= "Yeah... To be honest, I felt concerned with just us Digimon. But with a Tamer on our side, I feel much more relieved."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    camera_look_at_74      0xC, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0xC, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1CF    ;= "Hey, ^P... We have a small problem... You remember that DigiShip you found earlier? Well, a part known as the 'Black Box' was missing from it. It's an important part used for giving the ship directions. Without it, there's no way the ship could ever get to South Bridge."
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_place_77         0xA, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6F, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x86, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x87, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x88, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x89, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x7F, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xC, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1D0    ;= "Huh?! That's no good! Then how are we gonna find Yui and Takuto?! Please, we'll help however we can, but you gotta figure something out!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1D1    ;= "I get what you're asking, but I can't just program another Black Box from nothing... There might be one somewhere around North Bridge, so why don't we start searching for it?"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1D2    ;= "Somewhere? Like where? Don't you have any other clues?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1D3    ;= "Hmmm... Let me think......... Oh, I know! Have you tried searching Packet Coast yet? It's the path on your right as you exit the DigiBase, that Sukamon and the others were blocking. Behind them, there were unmovable Virus Blocks... But it seems the Blocks are gone now, so you should be able to go. Why don't we try searching around Packet Coast first?"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0xC, 3, 3, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1D4    ;= "OK! So just to the right after exiting the DigiBase, right? We'll find the Black Box, don't worry. Hiroyuki, you stay here and do some chores or something. But if you end up causing more trouble to everyone... It'll be you doing the fighting instead of the Digimon!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x1D5    ;= "Yes, ma'am... I'll stay right here and support Gatomon with everything I've got!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xC, 3, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x1D6    ;= "I, uh... really don't need any help, but... Just don't go touching anything without asking, alright...?"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    camera_look_at_74      0xB, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_place_77         8, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1D7    ;= "Alright, ^P, let's head to Packet Coast! First we need to focus on finding that Black Box. While we're at it, we can also gather some Bug Plates! Does that sound good?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1D8    ;= "Oh, wait a second, ^P! Before you go, there's a Digimon I'd like you to meet."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    wait_frames_11         0xF
    actor_spawn_53         0x6D, 0, 0xE, 0x1A7, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 7, 0
    camera_look_at_74      0xE, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1A7, 0x1D9    ;= "Hey there, Gatomon!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    actor_place_77         0xE, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_set_pose_114     0xE, 3, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1A7, 0x1DA    ;= "An ally of justice! Pandamon is here! I heard the DigiBase was in a pinch, so I came to lend a hand!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1DB    ;= "I've been waiting for you, Pandamon! Thanks for coming!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1DC    ;= "Pandamon is a very reliable Digimon who runs an Item Shop. They carry many items that are very useful for Tamers. We don't have any shops nearby, so we're always calling Pandamon."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1DD    ;= "An item shop, huh... So you're like a shopkeeper, Pandamon?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1A7, 0x1DE    ;= "Indeed. A shopkeeper and an ally of justice! I heard some terrible rumors and hurried over here immediately. Hey, is it true that Sukamon and the others were erased?"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_emote_81         0xB, 0, 0
    actor_emote_81         0xD, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xD, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1DF    ;= "Yeah, it's true... The DigiBase was attacked by Erasers... They destroyed the Evolution Tree, and lots of Digimon were erased. Sukamon, Geremon, Raremon, Mushroomon, Vegiemon... I've yet to check further, but I'm sure we lost many more."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1E0    ;= "Erased from the EvolutionTree... So they can't be returned?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xD, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x1E1    ;= "Probably not... If they're not on the Evolution Tree... Then no one can Digivolve into that Digimon anymore."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1E2    ;= "There may still be some survivors hidden somewhere. However, if there aren't any of a particular species left... Then they may as well be considered extinct..."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1E3    ;= "How could they... This is absolutely unforgivable! Just what on earth are these Eraser creatures?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1E4    ;= "Well... We don't know for sure, but what we do know is... They're subordinates of beings known as Selectors."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x1E5    ;= "A long time ago, Tamers suddenly disappeared from this world. The Bandits and Erasers began appearing around then, too. They were probably responsible for the Tamers' disappearance... They did end up invading the Tamer Union after all."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1A7, 0x1E6    ;= "Hmph! Doesn't matter who or what those guys are! We still have allies on our side that haven't been erased! If we can fix the Evolution Tree, those Selectors will be no problem! Plus, we have reliable Tamers here to fight by our side!"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1E7    ;= "That's right, we'll lend them our strength. Right, ^P? We won't allow those guys to just do whatever they want anymore!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x29, -1, 0
    actor_wait_anim_80     8, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1E8    ;= "Alright, we're off, everyone! We'll definitely find the Black Box! And we'll bring back some Bug Plates, too!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         0xB, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1E9    ;= "W-wait a moment, you guys! Before you go, I'd like you to try out the Repair Console."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         8, 6, 0
    actor_emote_81         9, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x1EA    ;= "Digimon drop Bug Plates. These DigiPlates are in a bad condition and are full of bugs. You need to clean up the Plates in the DigiLab. And that's where the Repair Console comes in handy!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1EB    ;= "If you fail to fix a Bug Plate in the Repair Console, it'll break. But if you do well, it'll turn into a DigiPlate. Once you put the DigiPlate into the Evolution Tree... That Digimon's Digivolution will become available once more."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x1EC    ;= "I see... What should we do if it breaks then..?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1ED    ;= "I'll give you a Bug Plate I have on me right now to practice on, so why don't you give it a try?"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x21E, 1    ;= "Greymon"
    say_93                 0, 0, 0x1EE    ;= "Bug Plate obtained! ？？？？？？？？"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1EF    ;= "Now I'll give you the Tools you need for the Repair Console!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x374, 1    ;= "Mega Laser"
    say_93                 0, 0, 0x1F0    ;= "Obtained a Key Item! ^i"
    textbox_close_92
    textbox_open_90        0, 0xC, 1, 0, 0x12
    give_item_121          0x377, 1    ;= "Putty"
    say_93                 0, 0, 0x1F1    ;= "Obtained a Key Item! ^i"
    textbox_close_92
    textbox_open_90        0, 0xC, 1, 0, 0x12
    give_item_121          0x379, 1    ;= "File"
    say_93                 0, 0, 0x1F2    ;= "Obtained a Key Item! ^i"
    textbox_close_92
    textbox_open_90        0, 0xC, 1, 0, 0x12
    give_item_121          0x37A, 1    ;= "Cleaner"
    say_93                 0, 0, 0x1F3    ;= "Obtained a Key Item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1F4    ;= "Just enter the DigiLab and select the 'Repair Console'. Then the Repair Console will open. When you have a repaired DigiPlate, select the 'DigiPlate' option. Then set that DigiPlate into its slot on the Evolution Tree! Good luck!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0xF
    actor_place_77         9, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_remove_83        9, 0
    actor_place_77         8, -1, 0x8A, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         0xB, -1, 0x8B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xB, 3, 1, 0
    camera_set_72          0xB8, 0xAE, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x1F5    ;= "If you want to know more on the Repair Console before you start, Go and talk to Renamon, alright? After you've used the Console, Renamon will tell you about how to set repaired DigiPlates into the Evolution Tree."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_place_77         0xD, -1, 0x74, 0x1000, 0
    actor_place_77         0xB, -1, 0x7B, 0x1000, 0
    actor_place_77         0xE, -1, 0x92, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0x81, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xE, 3, 5, 0
    actor_place_77         8, -1, 0x72, 0x1000, 0
    wait_frames_11         0x5A
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                9, 0x72, 0    ;= "Entrance Room, map 1006"
    ret_7
L3E50:
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     0x16, 3, -1, 0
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
    actor_place_77         0, -1, 0x80, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_change_sprite_132 0, 0, 0x17B, 7, 0, 7, 2
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0x12, 0
    actor_emote_81         0x12, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x12, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x195, 0x1F6    ;= "Hey ^P, give the Repair Console a try, alright? Just enter the DigiLab and select the 'Repair Console' option. Then the Repair Console will open. When you have a repaired DigiPlate, select the 'DigiPlate' option. Then set that DigiPlate into its slot on the Evolution Tree! If you get confused about anything, just ask Renamon for help!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 7, 0
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 5, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                9, 0x64, 0    ;= "Entrance Room, map 1006"
    ret_7
L4224:
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     0x16, 3, -1, 0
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
    actor_place_77         0, -1, 0x80, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_change_sprite_132 0, 0, 0x17B, 7, 0, 7, 2
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0x12, 0
    actor_emote_81         0x12, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x12, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x195, 0x1F7    ;= "Oh no, did you mess up, ^P? That's alright, I'll give you another one so you can try again. Just enter the DigiLab and select the 'Repair Console', Then you can try repairing it again! When you have a repaired DigiPlate, select the 'DigiPlate' option. Then set that DigiPlate into its slot on the Evolution Tree! If you get confused about anything, just ask Renamon for help!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     0, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x21E, 1    ;= "Greymon"
    say_93                 0, 0, 0x1F8    ;= "Bug Plate obtained! ？？？？？？？？"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 7, 0
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 5, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                9, 0x64, 0    ;= "Entrance Room, map 1006"
    ret_7
L46A4:
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     0x16, 3, -1, 0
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
    actor_place_77         0, -1, 0x80, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_change_sprite_132 0, 0, 0x17B, 7, 0, 7, 2
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0x12, 0
    actor_emote_81         0x12, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0x12, 0
    wait_frames_11         0xF
    actor_place_77         0, -1, 0x64, 0x1000, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x195, 0x1F9    ;= "Hey ^P, since you've finished repairing a Plate, Why don't you set it into the Evolution Tree? When you have a repaired DigiPlate, select the 'DigiPlate' option. Then set that DigiPlate into its slot on the Evolution Tree! If you get confused about anything, just ask Renamon for help!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    actor_wait_anim_80     0, 0
    actor_set_pose_114     0, 1, 7, 0
    actor_set_pose_114     0, 1, 7, 0
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 5, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                9, 0x64, 0    ;= "Entrance Room, map 1006"
    ret_7
L4A84:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x7A, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7F, 0, 9, 0x181, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7B, 0, 0xA, 0x195, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_spawn_53         0x69, 0, 0xB, 0x1A5, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 1, 0
    actor_spawn_53         0x74, 0, 0xC, 0x1AA, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 5, 0
    actor_spawn_53         0x81, 0, 0xD, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 5, 0
    flag_set_45            0x4BA    ;= "later wild Digimon in the first areas"
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x71, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_emote_81         0xA, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x8C, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x1FA    ;= "Congratulations! You did so well, ^P! It was pretty simple, wasn't it?"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 5, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                9, 1, 0    ;= "Entrance Room, map 1006"
    ret_7
L4E54:
    if_flag_47             L4F84, 0x44F, 1    ;= "story part 2"
    if_flag_47             L4F84, 0x4B9, 1    ;= "opens an entry of the tamer menu"
    if_flag_47             L4F84, 0x4BA, 0    ;= "later wild Digimon in the first areas"
    var_get_info_133       6, 0, 0x21E
    var_get_info_133       0, 1, 0x21E
    var_get_info_133       1, 2, 0x121
    var_get_info_133       2, 3, 0x121
    if_var_21              L4F68, 0x5000, 0
    if_var_21              L4EF0, 0x5001, 0
    set_handler_55         L3E50
    run_handler_56
L4EF0:
    if_var_21              L4F2C, 1, 0
    if_var_21              L4F2C, 2, 0
    if_var_21              L4F2C, 3, 0
    set_handler_55         L4224
    run_handler_56
L4F2C:
    if_var_21              L4F68, 1, 0
    if_var_21              L4F68, 0x5002, 0
    if_var_21              L4F68, 3, 0
    set_handler_55         L46A4
    run_handler_56
L4F68:
    if_var_21              L4F84, 0, 0
    set_handler_55         L4F88
    run_handler_56
L4F84:
    exit_0
L4F88:
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_set_pose_114     0x12, 3, -1, 0
    actor_set_pose_114     0x13, 3, -1, 0
    actor_set_pose_114     0x14, 3, -1, 0
    actor_set_pose_114     0x16, 3, -1, 0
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
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x195, 0x2D9    ;= "Hey, wait a minute, ^P!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    actor_place_77         0, -1, 0x80, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    camera_look_at_74      0x12, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0x12, 0
    actor_place_77         0, -1, 0x64, 0x1000, 0
    actor_place_77         0x12, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 3, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0x12, 4, -1, 0
    say_93                 0x12, 0x195, 0x2DA    ;= "Why don't you give the Repair Console a try? If you don't repair Plates through the Repair Console... We won't ever be able to fix the Evolution Tree!"
    textbox_close_92
    actor_set_pose_114     0x12, 3, -1, 0
    camera_look_at_74      0, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       0, 0
    actor_place_77         0x12, -1, 0x8C, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_place_77         0x12, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0x12, 0
    actor_set_pose_114     0x12, 3, 5, 0
    wait_frames_11         0xF
    actor_change_sprite_132 0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    control_on_57
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    actor_set_pose_114     0x12, 1, -1, 0
    actor_set_pose_114     0x13, 1, -1, 0
    actor_set_pose_114     0x14, 1, -1, 0
    actor_set_pose_114     0x16, 1, -1, 0
    ret_7
L5370:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x90, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x8D, 0, 9, 0x181, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x84, 0, 0xB, 0x195, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_spawn_53         0x83, 0, 0xC, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 7, 0
    actor_spawn_53         0x69, 0, 0xD, 0x1A5, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_spawn_53         0x81, 0, 0xE, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 5, 0
    flag_set_45            0x4C5
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     8, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_spawn_53         0x73, 0, 0xA, 0x182, 1, 0, 7, 2, 0, 0, 0
    actor_place_77         0xA, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xC, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xA, 0x195, 0x282    ;= "Oh, ^P! Asuka! Great timing! I was just about to call you through the Digivice!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x283    ;= "What's wrong? What's happened?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xA, 0x1AA, 0x284    ;= "An ally of ours has gotten into a fight with the Bandits! They're at Login Mountain! Please, you need to go help them!"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x285    ;= "Oh, and as for the Black Box you brought back, we managed to install it into the DigiShip. It's all ready to go! You can use it to get to places with open DigiPorts now."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 4, 0
    actor_emote_81         0xA, 4, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x286    ;= "Hey, wait a second. 'We'? As in, including you, Hiroyuki??? What are you doing messing with the DigiShip?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x287    ;= "Heheh... Haven't you noticed yet? I'm of a different class to the likes of you... Because I am a Super Multi Operator Supporter...!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 6, 0
    actor_emote_81         0xA, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xA, 0x195, 0x288    ;= "Well, Hiroyuki might call himself 'Super' something, but in reality he's just a helper to Gatomon and Patamon. Don't worry, we're keeping an eye on him."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x289    ;= "Well, I guess at least it's not as dangerous as his 'Tamer dream'? Alright then, we'll leave it to you!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_place_77         0xA, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                9, 0x73, 0    ;= "Entrance Room, map 1006"
    ret_7
L5A84:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x90, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x8D, 0, 9, 0x181, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x84, 0, 0xB, 0x195, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_spawn_53         0x83, 0, 0xC, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 7, 0
    actor_spawn_53         0x69, 0, 0xD, 0x1A5, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_spawn_53         0x81, 0, 0xE, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 5, 0
    flag_set_45            0x4C8    ;= "quest counter visited"
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    camera_look_at_74      8, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_spawn_53         0x73, 0, 0xA, 0x182, 1, 0, 7, 2, 0, 0, 0
    actor_place_77         0xA, -1, 0x77, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xC, 3, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xA, 0x195, 0x2A7    ;= "Welcome back, ^P. We're currently checking the data within the Black Box."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2A8    ;= "And... how is it? Can we use it?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    camera_look_at_74      0xD, 0, 0, 0x2000, 0
    wait_camera_73         0
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1A5, 0x2A9    ;= "Honestly, I can't say for sure yet. I need more time to study it. I'll do my best to hurry, but please wait just a little longer!"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     0xD, 3, 1, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2AA    ;= "Wait a moment! Terriermon, even without the Black Box... the DigiShip can still fly, right?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x2AB    ;= "Only to locations within North Bridge, with DigiPorts open. Until we can safely install the Black Box... the DigiShip is unable to go beyond this island."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2AC    ;= "In other words, it's still impossible for us to reach South Bridge... Alright, then while we wait, what should we do...?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x2AD    ;= "How about you clean the DigiLab?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2AE    ;= "As I recall, that's YOUR job now! Quit slacking off and get back to it!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         9, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1AA, 0x2AF    ;= "Actually, I may have an idea. That is, if you don't mind hearing me out."
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_emote_81         8, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1AA, 0x2B0    ;= "You see, there are many Digimon who put out requests for help. They post these in the form of 'Quests' for others to take. You can read and accept these Quests on the PC in your room. So perhaps... we could ask you to help those Digimon for now? If you do, more and more Digimon will start to open up to you."
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x2B1    ;= "That's a good idea! After all, we want them to trust us."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2B2    ;= "Then why don't you take on some of those Quests? If you do, I might be able to bring myself to trust YOU for once."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_emote_81         9, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1AA, 0x2B3    ;= "Hey, it's not that no one trusts you guys, so don't fret there. It's just that Digimon are very shy when it comes to meeting others. But if you help them, you'll be able to make more and more friends."
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x2B4    ;= "Plus... we can gather more information that way, too."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2B5    ;= "That's also very important, isn't it... Alright, we'll do what we can to help them trust us."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x2B6    ;= "Please do! And good luck! I'm sure all the Digimon will really grow to like you!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x2B7    ;= "That's right! They'll really like you!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 1, 0
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2B8    ;= "Somehow it's more irritating when its coming from you, Hiroyuki."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x2B9    ;= "Leave Mr.Super-something to us! And we'll work on repairing the Evolution System and DigiShip too!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2BA    ;= "Got it."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x2BB    ;= "Let's go, ^P！"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0, 0, 0
    wait_actor_idle_78     0xA, 0
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                9, 0x73, 0    ;= "Entrance Room, map 1006"
    ret_7
L670C:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x76, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7D, 0, 9, 0x181, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xA, 0x195, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_spawn_53         0x74, 0, 0xB, 0x1AA, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_spawn_53         0x81, 0, 0xC, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 5, 0
    flag_set_45            0x4E9
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0x1E
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x3A7    ;= "Great job, ^P! We'll start investigating this Graphics Board Continent address!"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3A8    ;= "More importantly, about that Kernel guy... Don't you think there was something... off about him?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x3A9    ;= "Wasn't he fighting against the Selectors too, though? Even if he is a bit strange, I don't think he's any threat to us..."
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3AA    ;= "Enemy or not, there's something about him that creeps me out! It felt like he didn't truly mean anything he was saying... All the while giving that polite smile. It was totally weird, wasn't it?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         0xA, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3AB    ;= "However, I am interested in this Graphics Board Continent... It sounded like there were quite a few Tamers there. If what he was saying is true... Does that mean Asuka, Yui and Takuto are there, too?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x3AC    ;= "We'll do our best to investigate things further. Can you wait a little longer?"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x3AD    ;= "Yeah, that's alright with us. In the meantime, why don't we do some Quests? We probably won't get a chance to do more for a little while."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         0xA, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x195, 0x3AE    ;= "Then why don't you go check the Quest PC?"
    textbox_close_92
    actor_set_pose_114     0xA, 3, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_place_77         0xA, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 5, 0
    actor_place_77         9, -1, 0x76, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0, 0, 0
    wait_actor_idle_78     9, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                9, 0x7D, 0    ;= "Entrance Room, map 1006"
    ret_7
L6EAC:
    layers_show_88         3, 0x1F
    actor_spawn_53         0x73, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x84, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xA, 0x182, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x8D, 0, 0xB, 0x195, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_spawn_53         0x83, 0, 0xC, 0x1AA, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 5, 0
    actor_spawn_53         0x81, 0, 0xD, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 5, 0
    flag_set_45            0x4FA
    control_off_58
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1AA, 0x3FE    ;= "I'm so glad you're back safe, Asuka! You're not hurt, are you?"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x3FF    ;= "I'm fine... my head's still a little groggy, that's all. That aside, who's this 'Kernel' guy everyone's talking about?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x400    ;= "He's the leader of the Tamers gathered on Graphics Board. Weren't you a part of the Tamers that he gathered, Asuka?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x401    ;= "I don't know... I don't remember anything..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x402    ;= "If we go to Graphics Board, I think we'd be able to meet him... Plus, it sounds like Yui and Takuto are there, too... Do you think we should go take a look?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xB, 3, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x403    ;= "Absolutely not!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x404    ;= "Why not?! Are you telling me NOT to go look for those two??"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x405    ;= "Look, I know ^P wouldn't stop you, but... You'll just get in the way, Hiroyuki, so you really shouldn't go! Haven't you caused us enough trouble as it is?!"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         9, 2, 0
    actor_emote_81         0xA, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x406    ;= "Not only that, after doing some investigating on Kernel... We've found that he's not a normal human being."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x407    ;= "I knew that much..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xB, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x408    ;= "It's nothing to do with his odd personality. It appears Kernel was a legendary person in the past... And that, together with his friends, he created the Digital World."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x409    ;= "In the past...?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x40A    ;= "Yes, an extremely long time ago. It seems he is no longer alive in the real world."
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_emote_81         8, 0, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x40B    ;= "You're saying he's... a ghost?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x40C    ;= "Not exactly, I believe that what we've seen is simply an avatar. In other words, a copy of himself left in the form of digital data. We'll continue to investigate more into the situation... We'd like to ask Asuka and Hiroyuki to help us out in that regard. So could you go search for Yui and Takuto, ^P?"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                9, 0x7D, 0    ;= "Entrance Room, map 1006"
    ret_7
L7710:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x73, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x84, 0, 9, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x8D, 0, 0xA, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7E, 0, 0xB, 0x184, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x77, 0, 0xC, 0x183, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x7C, 0, 0xD, 0x195, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_spawn_53         0x83, 0, 0xE, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 7, 0
    actor_spawn_53         0x81, 0, 0xF, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xF, 3, 5, 0
    flag_set_45            0x521    ;= "got: Graphics Board Central Address"
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    textbox_open_90        0, 2, 0
    textbox_shake_124      4, 0x20000000
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x505    ;= "YUIIIIIIIII!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x506    ;= "I'm so glad you're okkk! (snifffffff) I was so worried about youuu! (sniff-sniffffffff)"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x507    ;= "You're so annoying! And gross! Can't you blow your nose instead of letting snot drip everywhere?!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         9, 2, 0
    actor_emote_81         0xB, 2, 0
    actor_emote_81         0xC, 2, 0
    actor_emote_81         0xD, 2, 0
    actor_emote_81         0xE, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    actor_wait_emote_82    0xE, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x508    ;= "But I'm so glad to see you two back safe and sound."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x183, 0x509    ;= "It was thanks to everyone supporting and helping Takuto!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x50A    ;= "I know a lot has happened, but I'm glad you can relax now. Looks like Takuto's unexpectedly reliable when push comes to shove."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x184, 0x50B    ;= "That's not... true at all... I was constantly scared... I had no clue what was going on around me, and in the end... I ended up becoming unable to trust anyone around me... I'm so sorry, everyone..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     8, 0x39, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x50C    ;= "That reminds me... We know what happened with Takuto, And we found out Yui suffered from a DigiComa... But what on earth caused Asuka to go all weird earlier...?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x50D    ;= "Hmmm... I have no clue... I have absolutely no memories of that time... I guess I suffered the same as what happened to Yui? After all... my heart is pure too!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         0xB, 2, 0
    actor_emote_81         0xC, 2, 0
    actor_emote_81         0xD, 2, 0
    actor_emote_81         0xE, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    actor_wait_emote_82    0xD, 0
    actor_wait_emote_82    0xE, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x50E    ;= "H-hey, what's up with this change in atmosphere...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xE, 3, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x50F    ;= "While it was similar to DigiComa... It was also completely different... It's most likely you became synchronised with your Digimon..."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x510    ;= "Ummm.. That was... I..."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xE, 3, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x511    ;= "Hmm... call it purity... or maybe simplicity...? Or maybe it's just that she has a personality similar to a Digimon...?"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_emote_81         9, 0, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x30, -1, 0
    actor_set_frame_79     0xA, 0x2B, -1, 0
    actor_set_frame_79     0xB, 0x2B, -1, 0
    actor_set_frame_79     0xC, 0x2B, -1, 0
    actor_set_frame_79     0xD, 0x33, -1, 0
    actor_set_frame_79     0xE, 0x29, -1, 0
    wait_frames_11         0x78
    actor_set_pose_114     8, 1, 4, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xE, 3, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E    ;= "se342: character reacts (inferred)"
    sound_wait_44          0x6E    ;= "se342: character reacts (inferred)"
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    say_93                 0, 0x188, 0x512    ;= "Congratulations! That was marvelous, ^P! You've finally managed to defeat the Champion of North City! Truly a spectacular effort! ^P, I'm sure you've got potential to be a powerful Tamer! You must come to Graphics Board Central. Everyone's waiting for you! That is, the strongest Tamers, and best Digimon are waiting there! Farewell!♪"
    textbox_close_92
    wait_frames_11         0xF
    music_volume_95        0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F    ;= "se359: got an item"
    give_item_121          0x3A5, 1    ;= "Graphics Board Central Address"
    say_93                 0, 0, 0x513    ;= "Obtained a Key Item! ^i"
    sound_wait_44          0x7F    ;= "se359: got an item"
    textbox_close_92
    music_volume_95        -1
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x514    ;= "Hey, ^P, does this mean... You've been invited to the Championship...?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x515    ;= "The Colosseum's a pretty incredible place, right? Since everyone's safe and sound, with nothing else to worry about... Why not enter the competition after all?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x516    ;= "It'd be the ideal place to test your skills as a Tamer. You really should go!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xE, 4, -1, 0
    say_93                 0xE, 0x1AA, 0x517    ;= "After all those battles against the Selectors, It's pretty clear that you have natural talent as a Tamer. It makes you wonder just how far those skills can take you, right? Everyone's keen to see that♪"
    textbox_close_92
    actor_set_pose_114     0xE, 3, -1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x518    ;= "That Kernel guy seems pretty hooked on the idea, too. Why don't you give it a try, ^P?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_emote_81         8, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    wait_frames_11         0xF
    actor_set_frame_79     8, 0x2A, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     0xE, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x519    ;= "Yeah! That's the spirit! Would it be OK for us to go to the Colosseum, too?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x195, 0x51A    ;= "It looks like it's restricted to invited Tamers and Digimon only. But if I can build a link to the Graphics Board Continent server, I think we should be able to watch the competition from here?"
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x51B    ;= "That's great! We'll all be cheering for you!♪"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x183, 0x51C    ;= "I've got no doubt you can win this, ^P!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x184, 0x51D    ;= "I think so too! Good luck out there, ^P!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xE, 3, 7, 0
    actor_emote_81         0xA, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xA, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x51E    ;= "Now that that's sorted... Yui! Takuto!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x183, 0x51F    ;= "What's wrong, big bro? What's with that weird look on your face?"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_emote_81         0xB, 6, 0
    actor_emote_81         0xC, 6, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x520    ;= "You two must be exhausted, right? You should go take a nap! I can even sing you a lullaby!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         0xB, 2, 0
    actor_emote_81         0xC, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x184, 0x521    ;= "I think it'd be impossible to fall asleep to your voice, Hiroyuki... That noisy and off-tune voice of yours would drive us nuts..."
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x181, 0x522    ;= "No excuses! Come on, let's go!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_place_77         0xA, -1, 0x8F, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x87, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_frame_79     0xC, 0x28, 1, 0
    wait_frames_11         0x2D
    actor_set_pose_114     0xC, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x183, 0x523    ;= "Ohhhh big bro, you haven't changed a bit...!"
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_place_77         0xC, -1, 0x70, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x184, 0x524    ;= "H-hey, hold on...! If Yui's going, then I'm going, too!"
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         0xB, -1, 0x85, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         0xA, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x525    ;= "It looks like Takuto's finally back to his old self, isn't he?"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x182, 0x526    ;= "You must be tired too, right? Why don't you take a break? You really saved all of us, after all. It must have been tough... Thank you, ^P. And I'm sure it's not just us who're thankful, either. I'm sure other Digimon and Tamers also feel the same♪"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_frame_79     8, 0x31, 3, 0
    actor_set_frame_79     0xA, 0x29, -1, 0
    actor_set_frame_79     0xD, 0x33, -1, 0
    actor_set_frame_79     0xE, 0x29, -1, 0
    actor_wait_anim_80     8, 0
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
    music_play_41          -1    ;= "stop"
    map_unload_51          0
    warp_70                0xA, 0x6C, 0    ;= "Private Room, map 1007"
    ret_7
L8CEC:
    layers_show_88         3, 0x1F
    control_off_58
    field_screen_153       3, 0
    layers_show_88         1, 0x1F
    image_show_68          1, 0, 0x10, 0
    actor_spawn_53         0x6E, 0, 8, 0x17B, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x84, 0, 9, 0x181, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x89, 0, 0xA, 0x182, 1, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x8D, 0, 0xB, 0x195, 3, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 3, 3, 0
    actor_spawn_53         0x69, 0, 0xC, 0x1A5, 1, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_spawn_53         0x83, 0, 0xD, 0x1AA, 7, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_spawn_53         0x81, 0, 0xE, 0x1A7, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xE, 3, 5, 0
    flag_set_45            0x529
    camera_look_at_74      8, 0, 0, 0, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    wait_frames_11         5
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 3, 1, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xD, 3, 5, 0
    camera_look_at_74      8, 0, 0, 0x1800, 0
    wait_camera_73         0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x60C    ;= "^P! I'm so glad! I knew you'd be fine! I know you wouldn't be defeated by the likes of those Selectors! We figured you'd want to go and find those guys right away, So Asuka and the others are tracing that Ship's escape route."
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    camera_look_at_74      0xA, 0, 0, 0x2000, 0
    wait_camera_73         0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x60D    ;= "There's no doubt they were headed in this direction, right...? But isn't there just some tiny islands there...?"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         0xC, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x60E    ;= "What does that mean? It's gotta be one of these islands, right? So where? Here? There? How about over there? Gatomon??"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_emote_81         0xC, 1, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    textbox_shake_124      4, 0x20000000
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x60F    ;= "Gaaatooomooon!"
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xC, 3, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    textbox_shake_124      4, 0x20000000
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x610    ;= "Be quuuiiieeettt!"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    textbox_shake_124      4, 0x20000000
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x1A5, 0x611    ;= "We can't go there directly because there's no DigiPort around there! I'm looking into the data now, so please just be quiet!"
    textbox_close_92
    actor_set_pose_114     0xC, 3, -1, 0
    actor_set_pose_114     0xC, 3, 1, 0
    actor_emote_81         0xC, 3, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    0xC, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x612    ;= "I-I'm sorry..."
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xB, 3, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    camera_look_at_74      8, 0, 0, 0x2000, 0
    wait_camera_73         0
    camera_follow_71       8, 0
    actor_emote_81         8, 2, 0
    actor_emote_81         9, 2, 0
    actor_emote_81         0xB, 2, 0
    actor_emote_81         0xD, 2, 0
    sound_play_43          0x6A    ;= "se338: emote"
    actor_wait_emote_82    8, 0
    actor_wait_emote_82    9, 0
    actor_wait_emote_82    0xB, 0
    actor_wait_emote_82    0xD, 0
    wait_frames_11         0xF
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xB, 3, 5, 0
    actor_set_pose_114     0xD, 3, 5, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x613    ;= "H-hey now, it'll be okay... We'll definitely figure it out!"
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1AA, 0x614    ;= "That's right! Gatomon's skills are exceptional, after all. However... They get troubled easy, so it may take some time."
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x195, 0x615    ;= "Hmmm... It does look like it may take a while... ............................. ............................. I know! Hey, ^P, Remember the Quest PC? Why don't you do some 'Quests' in the meantime?"
    textbox_close_92
    actor_set_pose_114     0xB, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    actor_wait_anim_80     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x70, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x6E, 0x1000, 0
    wait_frames_11         0x1E
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    actor_remove_83        8, 0
    actor_remove_83        9, 0
    actor_remove_83        0xA, 0
    actor_remove_83        0xB, 0
    actor_remove_83        0xC, 0
    actor_remove_83        0xD, 0
    actor_remove_83        0xE, 0
    image_show_68          1, 0, -1, 0
    field_screen_153       0, 0
    map_unload_51          0
    warp_70                0xA, 1, 0    ;= "Private Room, map 1007"
    ret_7
L96A4:
    if_flag_47             L96C0, 0x44E, 0    ;= "story part 1"
    set_handler_55         L96C4
    run_handler_56
L96C0:
    exit_0
L96C4:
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
    if_flag_47             L97D0, 0x4B9, 1    ;= "opens an entry of the tamer menu"
    if_flag_47             L97D0, 0x4BA, 0    ;= "later wild Digimon in the first areas"
    map_unload_51          0
    warp_70                9, 0x71, 0    ;= "Entrance Room, map 1006"
L97D0:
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
L9868:
    set_handler_55         L9878
    run_handler_56
    exit_0
L9878:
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
L99E4:
    if_flag_47             L9B78, 0x44F, 1    ;= "story part 2"
    if_flag_47             L9A10, 0x4BA, 0    ;= "later wild Digimon in the first areas"
    set_handler_55         L9E74
    run_handler_56
L9A10:
    if_flag_47             L9A4C, 0x4BA, 1    ;= "later wild Digimon in the first areas"
    if_flag_47             L9A4C, 0x4C0, 0
    if_flag_47             L9A4C, 0xAB5, 0
    set_handler_55         L9ED4
    run_handler_56
L9A4C:
    if_flag_47             L9A88, 0x4BA, 1    ;= "later wild Digimon in the first areas"
    if_flag_47             L9A88, 0x4C0, 0
    if_flag_47             L9A88, 0xAB5, 1
    set_handler_55         L9F3C
    run_handler_56
L9A88:
    var_get_info_133       2, 6, 0x122
    if_flag_47             L9AC4, 0x4C0, 1
    if_var_21              L9AC4, 6, 0
    set_handler_55         L9F9C
    run_handler_56
L9AC4:
    if_flag_47             L9B00, 0x4C0, 1
    if_flag_47             L9B00, 0x4C4, 0
    if_var_21              L9B00, 0x5006, 0
    set_handler_55         L9FFC
    run_handler_56
L9B00:
    if_flag_47             L9B3C, 0x4C0, 1
    if_flag_47             L9B3C, 0x4C4, 1
    if_flag_47             L9B3C, 0x4C8, 0    ;= "quest counter visited"
    set_handler_55         LA05C
    run_handler_56
L9B3C:
    if_flag_47             L9B78, 0x4C0, 1
    if_flag_47             L9B78, 0x4C4, 1
    if_flag_47             L9B78, 0x4C8, 1    ;= "quest counter visited"
    set_handler_55         LA0BC
    run_handler_56
L9B78:
    if_flag_47             L9C18, 0x450, 1    ;= "story part 3"
    if_flag_47             L9BA4, 0x4D6, 0
    set_handler_55         LA11C
    run_handler_56
L9BA4:
    if_flag_47             L9BD0, 0x4D6, 1
    if_flag_47             L9BD0, 0x4DA, 0
    set_handler_55         LA17C
    run_handler_56
L9BD0:
    if_flag_47             L9BFC, 0x4DA, 1
    if_flag_47             L9BFC, 0x4E9, 0
    set_handler_55         LA1DC
    run_handler_56
L9BFC:
    if_flag_47             L9C18, 0x4E9, 1
    set_handler_55         LA23C
    run_handler_56
L9C18:
    if_flag_47             L9DC0, 0x451, 1    ;= "story part 4"
    if_flag_47             L9C44, 0x4FA, 0
    set_handler_55         LA29C
    run_handler_56
L9C44:
    if_flag_47             L9C70, 0x4FA, 1
    if_flag_47             L9C70, 0x50C, 0
    set_handler_55         LA2FC
    run_handler_56
L9C70:
    if_flag_47             L9C9C, 0x50C, 1
    if_flag_47             L9C9C, 0x517, 0
    set_handler_55         LA35C
    run_handler_56
L9C9C:
    if_flag_47             L9CC8, 0x517, 1
    if_flag_47             L9CC8, 0x522, 0
    set_handler_55         LA3BC
    run_handler_56
L9CC8:
    if_flag_47             L9CF4, 0x522, 1
    if_flag_47             L9CF4, 0x523, 0
    set_handler_55         LA41C
    run_handler_56
L9CF4:
    if_flag_47             L9D20, 0x523, 1
    if_flag_47             L9D20, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         LA47C
    run_handler_56
L9D20:
    if_flag_47             L9D4C, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             L9D4C, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         LA4DC
    run_handler_56
L9D4C:
    if_flag_47             L9D78, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             L9D78, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         LA53C
    run_handler_56
L9D78:
    if_flag_47             L9DA4, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             L9DA4, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         LA59C
    run_handler_56
L9DA4:
    if_flag_47             L9DC0, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         LA5FC
    run_handler_56
L9DC0:
    if_flag_47             L9E70, 0x452, 1    ;= "story part 5"
    if_flag_47             L9DFC, 0x533, 0
    if_flag_47             L9DFC, 0xB04, 0
    set_handler_55         LA65C
    run_handler_56
L9DFC:
    if_flag_47             L9E28, 0x533, 0
    if_flag_47             L9E28, 0xB04, 1
    set_handler_55         LA6C4
    run_handler_56
L9E28:
    if_flag_47             L9E54, 0x533, 1
    if_flag_47             L9E54, 0x535, 0
    set_handler_55         LA724
    run_handler_56
L9E54:
    if_flag_47             L9E70, 0x535, 1
    set_handler_55         LA784
    run_handler_56
L9E70:
    exit_0
L9E74:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBCF    ;= "You can do Repairing over at the DigiLab. If you want to know more about Repairing, just ask Renamon. They'll teach you all about how to set DigiPlates into the Tree. So don't hesitate if you need to know anything!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L9ED4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBD0    ;= "This is kind of eerie... After the Erasers appeared... Tamers throughout the Digital World began to disappear... I really don't want to think about it... I wonder if they've been erased, too..."
    textbox_close_92
    flag_set_45            0xAB5
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L9F3C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBD1    ;= "For now, I want you to find the most important part of a DigiShip, Which is called the Black Box. I believe it may be somewhere over in Packet Coast... Exit the DigiBase and turn left... From there, go straight, Continue onwards for a while, and you'll reach Packet Coast."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L9F9C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBD2    ;= "Oh, ^P! I've been waiting for you! Please set Devimon's plate into the Evolution Tree!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
L9FFC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBD3    ;= "DemiDevimon still has the Black Box...? Then we have no choice but to get him to hand it over... Fortunately, Login Port is now open so getting there should be a breeze. You can just fly straight there!♪ But once you get there, the rest'll be up to you, okay?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA05C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBD4    ;= "A friend of mine is in trouble! He's fighting the Bandits! Hurry to Login Mountain and help him out! This might be your chance to catch the Bandits, too!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA0BC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBD5    ;= "Hey, ^P, did you check out the Quest PC? It's just next to Lopmon, go stand in front of the PC and press A! In the Quest PC, you can see requests from various Digimon. By completing those requests, you'll make the Digimon very happy. Your skills as a Tamer will also increase♪ Once you accept a Quest, the requester will be next to Calumon. So if you want to check the quest details, just at them. You can check your quest progress by opening the menu. You can open the menu with the Start or X buttons♪"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA11C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBF4    ;= "Oh, ^P, did you find Hiroyuki? If you don't know the way to South Bridge... You can always ask Armadillomon over at Login Mountain."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA17C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBF5    ;= "Not only have you not found Hiroyuki but you lost Asuka as well?! Hmm... Mmm... This is bad..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA1DC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBF6    ;= "In any case, thank goodness you found Hiroyuki! Now you've just gotta hurry and find Asuka..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA23C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xBF7    ;= "Kernel... ...Kernel...? I've heard that name before... But where..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA29C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC30    ;= "What do you think of Graphics Board Continent? You haven't met with any trouble, have you? Though I'm sure you'd be fine if you did, ^P... Just be careful, okay?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA2FC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC31    ;= "I'm so relieved we managed to find Asuka unharmed... But something weird happened over on Graphics Board Continent, huh? If you weren't there, ^P, things may not have worked out..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA35C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC32    ;= "So the Champions of South City were the Bandits... And they managed to help the Numemon escape the Selectors? But aren't the Bandits the minions of the Selectors...? Hmmm... I just don't get it..."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA3BC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC33    ;= "BanchoLeomon? Yeah, I've heard that name before. It's that noisy Digimon that's looking for his Tamer, right? He's the type who's always raising the tension around him. I hear when he returns home, he's so tense, he tears at his mane. What? He found his Partner? That's great!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA41C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC34    ;= "Hiroyuki... Asuka... Yui... Takuto... You're all back! And it's thanks to ^P♪ Not to mention you found DemiDevimon and BanchoLeomon! If anyone else gets lost, we know we can count on you, ^P!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA47C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC35    ;= "Hey, the DigiColosseum really looks incredible, doesn't it? Though I've only seen it through a monitor and not for myself... Many Digimon long to go there!"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA4DC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC36    ;= "So you're a Bronze Tamer now, ^P... This is just the beginning. Now you can work your way up the ranks♪"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA53C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC37    ;= "I think Silver fits you better than Bronze, ^P. But Gold would suit you even more!♪"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA59C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC38    ;= "Congratulations on becoming a Gold Tamer!♪ But when I think about your abilities... I think becoming a Gold Tamer was a given, ^P."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA5FC:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xC39    ;= "I know everyone's been bothering you to help them, ^P. But we don't have anyone else we can rely on, haha! Joking aside, really, there isn't anyone else besides you."
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA65C:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xE59    ;= "I thought there were no humans on Archive Island, but... There's a response from a Digivice deep inside there. It seems there are people there... and there's a lot of them. Could it be... the kidnapped Tamers...?"
    textbox_close_92
    flag_set_45            0xB04
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA6C4:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xE5A    ;= "The DigiPort on Archive Island is called Risk Port, But the Port has been opened since the moment the island was found. The islands been hidden for so long, yet the Port was left open... Isn't that... a little strange...?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA724:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xE5B    ;= "The video being streamed sure is clear, but... Who's streaming it...? Could it be one of your fans...?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA784:
    control_off_58
    actor_face_actor_106   0x12, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x12, 0x195, 0xE5C    ;= "Hey, ^P... I've got a bad feeling about this... Please be careful, okay?"
    textbox_close_92
    actor_set_pose_114     0x12, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LA7E4:
    set_handler_55         LA7F4
    run_handler_56
    exit_0
LA7F4:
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
LA878:
    choice_110             v0, 0, 8, 0x7F5, 0x7F6, 0x7F7, 0x7F8    ;= "Tell me about the Digilab." | "Tell me about the DigiFarm." | "Tell me something else." | "I have no questions"
    if_var_21              LAAC0, 0, 0
LA8A8:
    choice_110             v1, 1, 4, 0x7F9, 0x7FA, 0x7FB, 0x7F9    ;= "I want to fix the Evolution Tree." | "I want to make my Digimon stronger." | "Back" | "I want to fix the Evolution Tree."
    if_var_21              LA9B4, 1, 0
LA8D8:
    choice_110             v2, 2, 8, 0x7FC, 0x7FD, 0x7FE, 0x7FF    ;= "Tell me about Repairing" | "Tell me about DigiPlates" | "Tell me about the Evolution Tree" | "Back"
    if_var_21              LA92C, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x804    ;= "'Repairing' refers to when you fix Bug Plates. You can clean the Plate with the Cleaner, fix holes with Putty, And remove crystal bugs with the Mega Laser. By doing that, a clean, repaired DigiPlate will be produced. However, if you damage your DigiPlate too much, Its HP will deplete, and once it's empty, the plate will break. Also, when the Repairing begins... The viruses that block the system will also multiply. If you don't hurry, the Repairing will be forced to stop."
    textbox_close_92
LA92C:
    if_var_21              LA960, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x805    ;= "DigiPlates are clumps of data that are inserted into the Evolution Tree. Each plate holds the data of a different Digimon. So the Tamer now holds the fate of that Digimon in their hands. Why's that? Because the DigiPlate itself is a chance for Digivolution. The parameters will also change depending on how well it's repaired. If the Plate is still dirty, the Digimon will be weaker. So make sure to take Repairing seriously, okay?"
    textbox_close_92
LA960:
    if_var_21              LA994, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x806    ;= "The Evolution Tree governs the Digivolution of a Digimon. That's why we repair the plates that have fallen from the Tree, In order to return them to their original state. When a DigiPlate is set into the Evolution Tree... A Digimon's Digivolution and Degeneration path will unlock. In other words, depending on the Evolution Condition, You'll be able to Digivolve or Degenerate your Partner Digimon. You will also be able to DigiConvert the Digimon, too!♪"
    textbox_close_92
LA994:
    if_var_21              LA9AC, 2, 3
    jump_2                 LA9B4
LA9AC:
    jump_1                 LA8D8
LA9B4:
    if_var_21              LAAA0, 1, 1
LA9C4:
    choice_110             v2, 2, 8, 0x800, 0x801, 0x802, 0x803    ;= "Tell me about DigiConverting" | "Tell me about Digivolution and Degeneration" | "Tell me about Digimon Loading" | "Back"
    if_var_21              LAA18, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x807    ;= "If you DigiConvert the data that you scanned during battle, you will be able to materialize that Digimon from that data. But the scanned data has to be greater than 100% or it's no use. If the scan data is higher than 100%... Then that excess data will increase the parameters of the Digimon!"
    textbox_close_92
LAA18:
    if_var_21              LAA4C, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x808    ;= "If you Digivolve a Digimon, their parameters will be increased♪ However if you don't satisfy the Digivolution condition, Or you don't have the next form of that Digimon inserted in the Tree, Then you won't be able to Digivolve that Digimon, so watch out. Similarly, you also have to put the Digimon's prior form into the Evolution Tree, too, or it won't be able to Degenerate. DigiPlates are very important, so take care of them, okay?"
    textbox_close_92
LAA4C:
    if_var_21              LAA80, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x809    ;= "Digimon Load is used to strengthen a single Digimon, By having that Digimon absorb the data of other Digimon. When using Digimon Load, a Digimon's Parameters change, So try it out sometime! However, if both Digimon don't have 100% friendship, Then you can't perform Digimon Load. Keep that in mind."
    textbox_close_92
LAA80:
    if_var_21              LAA98, 2, 3
    jump_2                 LAAA0
LAA98:
    jump_1                 LA9C4
LAAA0:
    if_var_21              LAAB8, 1, 2
    jump_2                 LAAC0
LAAB8:
    jump_1                 LA8A8
LAAC0:
    if_var_21              LAE24, 0, 1
LAAD0:
    choice_110             v1, 1, 4, 0x80A, 0x80B, 0x80C, 0x80A    ;= "Tell me about Farm Islands" | "Tell me about the Digimon List" | "Back" | "Tell me about Farm Islands"
    if_var_21              LAD18, 1, 0
LAB00:
    choice_110             v4, 4, 4, 0x80D, 0x80E, 0x80F, 0x80D    ;= "I want to play with my Digimon." | "I want to tinker with my Farm Island." | "Back" | "I want to play with my Digimon."
    if_var_21              LAC0C, 4, 0
LAB30:
    choice_110             v3, 3, 8, 0x814, 0x815, 0x816, 0x817    ;= "Tell me about Talking" | "Tell me about Training" | "Tell me about Jobs" | "Back"
    if_var_21              LAB84, 3, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81F    ;= "Conversing with your Digimon is very important, you know? Friendship parameters increase the more you talk with them. If a partner Digimon doesn't have enough friendship... They may not listen to you during battle... Friendship is also required for properly using DigiLoad, So be sure to talk with your Digimon often, okay?"
    textbox_close_92
LAB84:
    if_var_21              LABB8, 3, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x820    ;= "By setting Farm Goods into the Farm Island, Digimon will be able to train and raise their parameters. Depending on the Farm Goods, a different parameter will change. There are a total of seven parameters that can be increased! HP, MP, Strength, Defense, Speed, Friendship, and EXP! When a Digimon runs out of stamina, you can recover with 'DigiMeal'."
    textbox_close_92
LABB8:
    if_var_21              LABEC, 3, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x821    ;= "When you've decided on a Farm Good to place on your farm, You will be able to have Digimon do jobs! If they are successful in their jobs, their parameters will increase! They can also make Weapons and Armor not sold in shops♪"
    textbox_close_92
LABEC:
    if_var_21              LAC04, 3, 3
    jump_2                 LAC0C
LAC04:
    jump_1                 LAB30
LAC0C:
    if_var_21              LACF8, 4, 1
LAC1C:
    choice_110             v3, 3, 8, 0x818, 0x819, 0x81A, 0x81B    ;= "Tell me about Farm Information" | "Tell me about setting Farm Goods" | "Tell me about Terrain and BGM" | "Back"
    if_var_21              LAC70, 3, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x822    ;= "A Tamer can keep up to four Farm Islands. And in each Farm Island, You can place up to eight Digimon, And up to six Farm Goods♪ You can check everything through the Farm Information, Such as Digimon and Farm Goods in the farm, as well as set Boards. On top of that, you can also see how much EXP is gained per day! It's a very important resource, so be sure to check it out!"
    textbox_close_92
LAC70:
    if_var_21              LACA4, 3, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x823    ;= "You can set up to six Farm Goods in each Farm Island. You can buy Farm Goods at various shops... As well as receive them as rewards for completing requests♪ It's best you look into what Parameters you want to increase, and then set your Farm Goods accordingly."
    textbox_close_92
LACA4:
    if_var_21              LACD8, 3, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x824    ;= "When it comes to Terrain Boards and BGM Boards, They determine how much EXP a Digimon earns per day! There are Boards ideal for each species of Digimon, And each Terrain Board and BGM Board has 9 different types. But you can only set one Terrain Board, And one BGM Board at a time. So be sure to select the best board for the farm Digimon!"
    textbox_close_92
LACD8:
    if_var_21              LACF0, 3, 3
    jump_2                 LACF8
LACF0:
    jump_1                 LAC1C
LACF8:
    if_var_21              LAD10, 4, 2
    jump_2                 LAD18
LAD10:
    jump_1                 LAB00
LAD18:
    if_var_21              LAE04, 1, 1
LAD28:
    choice_110             v2, 2, 8, 0x810, 0x811, 0x812, 0x813    ;= "Tell me about my Party" | "Tell me about the DigiBank" | "Tell me about Exploration Teams" | "Back"
    if_var_21              LAD7C, 2, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81C    ;= "You can have up to six Digimon in your party. Only the three Digimon at the front can participate in battle. You can change the positions of your Digimon via two methods. During battle, you can use a specific command to switch out. And outside of battle you can open the menu with 'Start' or 'X'♪ After battle, all Digimon will get the same amount of EXP, regardless of their position or participation in battle."
    textbox_close_92
LAD7C:
    if_var_21              LADB0, 2, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81D    ;= "The DigiBank is a place where you can store your Digimon. You can switch out your party Digimon, or rearrange them. It's useful for when you don't know where to put a Digimon, Since a Tamer can only have up to 40 Digimon Partners at a time."
    textbox_close_92
LADB0:
    if_var_21              LADE4, 2, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x81E    ;= "You can set up to eight Digimon for the 'Expedition Team'! Expedition Team Digimon will find various items for you. The higher their friendship is, the more variety of items they'll find. Also, a Digimon's level and generation also affects this rate! The higher their level or generation, the better the items!♪ You can take a look at the items the team has found By checking out the 'Expedition Team's Report'!"
    textbox_close_92
LADE4:
    if_var_21              LADFC, 2, 3
    jump_2                 LAE04
LADFC:
    jump_1                 LAD28
LAE04:
    if_var_21              LAE1C, 1, 2
    jump_2                 LAE24
LAE1C:
    jump_1                 LAAD0
LAE24:
    if_var_21              LAF10, 0, 2
LAE34:
    choice_110             v5, 5, 8, 0x825, 0x826, 0x827, 0x828    ;= "Tell me about Saving" | "Tell me about HP & MP Recovery" | "Tell me about the Quest PC" | "Back"
    if_var_21              LAE88, 5, 0
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x829    ;= "Whenever you need to save, just press the X or Start button! Once you've opened up the menu... You can save at any time, anywhere you want!"
    textbox_close_92
LAE88:
    if_var_21              LAEBC, 5, 1
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x82A    ;= "Any HP and MP lost during battle... Will be fully replenished whenever your Digimon levels up. Outside of that, there's also the bed in your Private Room, Just press the A button in front of the bed. You can also ask for MarineAngemon's help, but... That'll cost you a few Bits."
    textbox_close_92
LAEBC:
    if_var_21              LAEF0, 5, 2
    textbox_open_90        0, 9, 0
    say_93                 0x13, 0x1A5, 0x82B    ;= "Hey ^P, did you notice in your Private Room, Next to Lopmon, there's a Quest PC there? Using the Quest PC, you can accept quests from Digimon. They're listed in the PC as 'Requests'. ...You're saying haven't received any quests yet...? Hey don't worry about it. I'm sure as your name gets out, And other Digimon see how reliable you are, You'll receive all sorts of quests! So be sure to take a look at the Quest PC often, okay?"
    textbox_close_92
LAEF0:
    if_var_21              LAF08, 5, 3
    jump_2                 LAF10
LAF08:
    jump_1                 LAE34
LAF10:
    if_var_21              LAF28, 0, 3
    jump_2                 LAF30
LAF28:
    jump_1                 LA878
LAF30:
    actor_set_pose_114     0x13, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LAF54:
    set_handler_55         LAF64
    run_handler_56
    exit_0
LAF64:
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
    if_flag_47             LB02C, 0x49D, 0
    var_set_19             3, 2
LB02C:
    if_flag_47             LB048, 0x49D, 1
    var_set_19             3, 3
LB048:
    choice_110             v0, 0, 8, 0x863, 0x869, 0x87C, 0x87B    ;= "What is Repairing?" | "What are Repairing Tools?" | "Tell me about setting DigiPlates" | "I have no questions"
    if_var_21              LB170, 0, 0
LB078:
    choice_110             v1, 1, 4, 0x864, 0x865, 0x866, 0x864    ;= "How does Repairing work?" | "Anything important to know?" | "Back" | "How does Repairing work?"
    if_var_21              LB0F4, 1, 0
    image_show_68          1, 0, 0x7C, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x867    ;= "Repairing is used to clean up dirty Bug Plates, And turn them into DigiBlocks, or 'DigiPlates' for the Evolution Tree. When you want to initiate Repairing, just enter the DigiLab, And select the 'Repairing' option. Repairing uses the Tools from the Tool Menu... To clean up the Bug Plate. But if you make a mistake and damage the plate too much, The plate will explode, so be careful. When you begin the Repairing process... The Bugs on the Plate will begin to move, blocking the data. If the Bugs manage to block the data completely, You won't be able to continue, so finish Repairing quickly, okay?"
    textbox_close_92
    image_show_68          1, 0, -1, 0
LB0F4:
    if_var_21              LB150, 1, 1
    image_show_68          1, 0, 0x7B, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x868    ;= "When you want to change Tools during the process, Just touch the Tool icon on the Tool Menu, okay? When you succeed in Repairing, you'll receive a score, And for the Digimon of the plate you've just finished repairing, That score has a very important meaning to it. It will affect the number of Techniques it can learn, As well as change what is written in the Digimon Record. Once you've successfully repaired that Digimon's plate once, You can select the 'Auto Repair' option, you know? Lopmon will take over the repair process in your place. It's much more casual, plus your score will increase!♪ Also, if you redo a Repair, but it doesn't go well, Or the score you receive isn't as good as your top score, That DigiPlate will turn into a 'Spare Plate'. You can sell these Spare Plates at any shop, But it might be better to find Octomon, instead. After all, I heard that with Octomon... You can trade your Spare Plates for some good items♪"
    textbox_close_92
    image_show_68          1, 0, -1, 0
LB150:
    if_var_21              LB168, 1, 2
    jump_2                 LB170
LB168:
    jump_1                 LB078
LB170:
    if_var_21              LB4F0, 0, 1
LB180:
    choice_110             v1, 1, 4, 0x86A, 0x86B, 0x86C, 0x86A    ;= "What Tools can destroy Crystal Bugs?" | "What Tools can fix a DigiPlate?" | "Back" | "What Tools can destroy Crystal Bugs?"
    if_var_21              LB36C, 1, 0
LB1B0:
    if_flag_47             LB1E0, 0x49D, 0
    choice_110             v3, 3, 4, 0x86D, 0x86E, 0x870, 0x86D    ;= "Tell me about the Mega Laser" | "Tell me about the Giga Pick" | "Back" | "Tell me about the Mega Laser"
LB1E0:
    if_flag_47             LB210, 0x49D, 1
    choice_110             v3, 3, 8, 0x86D, 0x86E, 0x86F, 0x870    ;= "Tell me about the Mega Laser" | "Tell me about the Giga Pick" | "Tell me about the Tera Hammer" | "Back"
LB210:
    if_var_21              LB26C, 3, 0
    image_show_68          1, 0, 0x7A, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x875    ;= "The Mega Laser is a tool that uses heat to destroy whatever you touch. When using it, just touch the spot you want to destory. It's best used to remove small Crystal Bugs with precision, Or to remove small but complex parts."
    textbox_close_92
    image_show_68          1, 0, -1, 0
LB26C:
    if_var_21              LB2C8, 3, 1
    image_show_68          1, 0, 0x80, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x876    ;= "The Giga Pick uses vibration to destroy the spot you touch, As well as damage the surrounding area. You can use it by holding your touch on a spot for a long time, But its range is quite large, so be careful when using it, okay?"
    textbox_close_92
    image_show_68          1, 0, -1, 0
LB2C8:
    if_var_21              LB34C, 3, 2
    if_flag_47             LB2F0, 0x49D, 0
    jump_2                 LB36C
LB2F0:
    if_flag_47             LB34C, 0x49D, 1
    image_show_68          1, 0, 0x79, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x877    ;= "The Tera Hammer is a tool that causes heavy damage, Not only to wherever you touch, but also a wide surrounding area. It's especially useful when you have large areas to destroy. It destroys Bugs with a bang in a single hit. But if you use it too much, you'll smash the Plate to pieces..."
    textbox_close_92
    image_show_68          1, 0, -1, 0
LB34C:
    if_var_21              LB364, 3, 3
    jump_2                 LB36C
LB364:
    jump_1                 LB1B0
LB36C:
    if_var_21              LB4D0, 1, 1
LB37C:
    choice_110             v2, 2, 8, 0x871, 0x872, 0x873, 0x874    ;= "Tell me about Putty" | "Tell me about the File" | "Tell me about the Cleaner" | "Back"
    if_var_21              LB3F8, 2, 0
    image_show_68          1, 0, 0x7E, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x878    ;= "Putty is used to fix any damage on a DigiPlate. Just touch the damaged area and the Putty will be applied. But remember what I'm about to tell you, okay? After using the Putty, you must use the File to clean it up. Just don't use too much Putty, or you'll be in trouble."
    textbox_close_92
    image_show_68          1, 0, -1, 0
LB3F8:
    if_var_21              LB454, 2, 1
    image_show_68          1, 0, 0x7F, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x879    ;= "The File is used to remove the Putty after you've used it. You can polish the Putty cleanly if you scrape it with the File. But don't scrape along the DigiPlate, okay? If you do, then the DigiPlate will end up getting damaged again."
    textbox_close_92
    image_show_68          1, 0, -1, 0
LB454:
    if_var_21              LB4B0, 2, 2
    image_show_68          1, 0, 0x7D, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x87A    ;= "The Cleaner is used to remove the dirt from a DigiPlate. Just touch the dirt and slide across it slowly... And the dirt will be gone in an instant! Be sure to remove all the dirt, make it sparkle!♪"
    textbox_close_92
    image_show_68          1, 0, -1, 0
LB4B0:
    if_var_21              LB4C8, 2, 3
    jump_2                 LB4D0
LB4C8:
    jump_1                 LB37C
LB4D0:
    if_var_21              LB4E8, 1, 2
    jump_2                 LB4F0
LB4E8:
    jump_1                 LB180
LB4F0:
    if_var_21              LB574, 0, 2
    image_show_68          1, 1, 0x83, 8
    image_show_68          1, 0, 0x84, 8
    textbox_open_90        0, 9, 0
    say_93                 0x14, 0x1AA, 0x87D    ;= "In the DigiLab, if you chose the 'DigiPlate' option, You can then set a DigiPlate into the Evolution Tree. First, select what Plate you want to set from the available Plates. Then select the correct Evolution Tree for the Plate. Then the DigiPlate you have selected will be in the tray, Just touch and slide the Plate into the correct slot in the Tree. If you choose the wrong slot, you won't be able to set it. The Digimon's silhouette is displayed on the slot as a hint♪"
    textbox_close_92
    image_show_68          1, 0, -1, 0
    image_show_68          1, 1, -1, 0
LB574:
    if_var_21              LB58C, 0, 3
    jump_2                 LB594
LB58C:
    jump_1                 LB048
LB594:
    actor_set_pose_114     0x14, 1, 5, 0
    screen_fade_86         1, 1, 0x10
    wait_fade_87           1
    image_show_68          1, 3, -1, 0
    field_screen_153       0, 0
    control_on_57
    set_handler_55         0
    ret_7
LB5F0:
    if_flag_47             LB60C, 0x4BA, 0    ;= "later wild Digimon in the first areas"
    set_handler_55         LB62C
    run_handler_56
LB60C:
    if_flag_47             LB628, 0x4BA, 1    ;= "later wild Digimon in the first areas"
    set_handler_55         LB68C
    run_handler_56
LB628:
    exit_0
LB62C:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1A7, 0xBDA    ;= "Not only can you purchase HP and MP restoration items, But also Weapons, Armor, and other consumable items! Isn't it great? But before you go buying anything... You should do some Repairing!"
    textbox_close_92
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LB68C:
    control_off_58
    actor_face_actor_106   0x16, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x16, 0x1A7, 0xBDB    ;= "Welcome to the Item Shop! Are you short on anything?"
    textbox_close_92
    field_screen_153       3, 0
    shop_open_120          0
    music_play_41          8    ;= "bm100: DigiBase rooms"
    field_screen_153       0, 0
    actor_set_pose_114     0x16, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LB714:
    if_flag_47             LB75C, 0x44F, 1    ;= "story part 2"
    if_flag_47             LB740, 0xABE, 0
    set_handler_55         LB9B8
    run_handler_56
LB740:
    if_flag_47             LB75C, 0xABE, 1
    set_handler_55         LBA20
    run_handler_56
LB75C:
    if_flag_47             LB904, 0x451, 1    ;= "story part 4"
    if_flag_47             LB788, 0x4FA, 0
    set_handler_55         LBA80
    run_handler_56
LB788:
    if_flag_47             LB7B4, 0x4FA, 1
    if_flag_47             LB7B4, 0x50C, 0
    set_handler_55         LBAE0
    run_handler_56
LB7B4:
    if_flag_47             LB7E0, 0x50C, 1
    if_flag_47             LB7E0, 0x517, 0
    set_handler_55         LBB40
    run_handler_56
LB7E0:
    if_flag_47             LB80C, 0x517, 1
    if_flag_47             LB80C, 0x522, 0
    set_handler_55         LBBA0
    run_handler_56
LB80C:
    if_flag_47             LB838, 0x522, 1
    if_flag_47             LB838, 0x523, 0
    set_handler_55         LBC00
    run_handler_56
LB838:
    if_flag_47             LB864, 0x523, 1
    if_flag_47             LB864, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         LBC60
    run_handler_56
LB864:
    if_flag_47             LB890, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             LB890, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         LBCC0
    run_handler_56
LB890:
    if_flag_47             LB8BC, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             LB8BC, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         LBD20
    run_handler_56
LB8BC:
    if_flag_47             LB8E8, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             LB8E8, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         LBD80
    run_handler_56
LB8E8:
    if_flag_47             LB904, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         LBDE0
    run_handler_56
LB904:
    if_flag_47             LB9B4, 0x452, 1    ;= "story part 5"
    if_flag_47             LB940, 0x533, 0
    if_flag_47             LB940, 0xB07, 0
    set_handler_55         LBE40
    run_handler_56
LB940:
    if_flag_47             LB96C, 0x533, 0
    if_flag_47             LB96C, 0xB07, 1
    set_handler_55         LBEA8
    run_handler_56
LB96C:
    if_flag_47             LB998, 0x533, 1
    if_flag_47             LB998, 0x535, 0
    set_handler_55         LBF08
    run_handler_56
LB998:
    if_flag_47             LB9B4, 0x535, 1
    set_handler_55         LBF68
    run_handler_56
LB9B4:
    exit_0
LB9B8:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x181, 0xBD8    ;= "Oh, ^P, how have you been? The repairs on our end have been going smoothly! Haha... we sure are busy!"
    textbox_close_92
    flag_set_45            0xABE
    actor_set_pose_114     0x15, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LBA20:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x181, 0xBD9    ;= "You just focus on your job as a Tamer, ^P! Leave the DigiBase to me!"
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LBA80:
    control_off_58
    actor_face_actor_106   0x15, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x15, 0x181, 0xC44    ;= "I had no idea Asuka had gone missing too... If I had known, I wouldn't have been wasting time here... ......Maybe... But the Ship was gone, and I had no way of returning, so..."
    textbox_close_92
    actor_set_pose_114     0x15, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LBAE0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC45    ;= "I'm glad both you and Asuka returned back safely! You know everyone's been worried this whole time. Though you may not believe me when I say that..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBB40:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC46    ;= "The Local Champion of South City is Tres? What are the Bandits doing on Graphics Board Continent? But they were originally calling themselves part of the Selectors. Maybe they got fired...?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBBA0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC47    ;= "So the Local Champion of West City is Ace? He's that hot shot Tamer from Tamer Town, isn't he? So... was he cool? What? He was some hermit?? That's disappointing..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBC00:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC48    ;= "Thank you for saving Yui and Takuto, ^P. Not to mention saving me and Asuka. We really are grateful. Let's do it again, sometime♪ ...That was a joke. We don't want to cause you trouble again."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBC60:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC49    ;= "Hm? Weren't you off to the DigiColosseum? Did you forget something?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBCC0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC4A    ;= "Hey, ^P! Congrats on the Bronze Rank! Must be nice... I wish I was as cool as you...!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBD20:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC4B    ;= "You did it, ^P! You're a Silver Tamer! To compare to sushi, you'd be a high-grade Konoshiro Shad! Hm? You don't get it? Me neither, to be honest!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBD80:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC4C    ;= "Whoa! You're a Gold Tamer now, ^P!? I have no idea where that is on the scale of awesomeness, but... In any case, that's really cool!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBDE0:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xC4D    ;= "This is rough... Those kidnapped Tamers... They must be fairly strong if they were fighting the Selectors, right? Then how could they have been defeated so easily...? Not to mention they even had their leader, Kernel, with them... Hmmm... This is the worst..."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBE40:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xE61    ;= "There's still so much we don't know about the Digital World. It's kinda exciting... But this isn't the time to be acting so casually! Don't lose your focus, ^P!"
    textbox_close_92
    flag_set_45            0xB07
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBEA8:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xE62    ;= "The DigiPort for Archive Island seems to be called Risk Port. When I asked what that meant, I was told it meant 'dangerous'. I don't know who named it, but it's clearly suspicious. Be careful out there, ^P."
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBF08:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xE63    ;= "While we're thankful for the video being streamed for us to see... Just who is streaming it...?"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBF68:
    control_off_58
    actor_face_actor_106   0x17, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x17, 0x181, 0xE64    ;= "It's almost time, ^P! I wanted to go, too! But I'll leave this to you! Good luck!"
    textbox_close_92
    actor_set_pose_114     0x17, 1, 5, 0
    control_on_57
    set_handler_55         0
    ret_7
LBFC8:
    if_flag_47             LC154, 0x451, 1    ;= "story part 4"
    if_flag_47             LC004, 0x4FA, 1
    if_flag_47             LC004, 0x50C, 0
    set_handler_55         LC208
    run_handler_56
LC004:
    if_flag_47             LC030, 0x50C, 1
    if_flag_47             LC030, 0x517, 0
    set_handler_55         LC268
    run_handler_56
LC030:
    if_flag_47             LC05C, 0x517, 1
    if_flag_47             LC05C, 0x522, 0
    set_handler_55         LC2C8
    run_handler_56
LC05C:
    if_flag_47             LC088, 0x522, 1
    if_flag_47             LC088, 0x523, 0
    set_handler_55         LC328
    run_handler_56
LC088:
    if_flag_47             LC0B4, 0x523, 1
    if_flag_47             LC0B4, 0x461, 0    ;= "Tamer Rank 1"
    set_handler_55         LC388
    run_handler_56
LC0B4:
    if_flag_47             LC0E0, 0x461, 1    ;= "Tamer Rank 1"
    if_flag_47             LC0E0, 0x462, 0    ;= "Tamer Rank 2"
    set_handler_55         LC3E8
    run_handler_56
LC0E0:
    if_flag_47             LC10C, 0x462, 1    ;= "Tamer Rank 2"
    if_flag_47             LC10C, 0x463, 0    ;= "Tamer Rank 3"
    set_handler_55         LC448
    run_handler_56
LC10C:
    if_flag_47             LC138, 0x463, 1    ;= "Tamer Rank 3"
    if_flag_47             LC138, 0x464, 0    ;= "Tamer Rank 4"
    set_handler_55         LC4A8
    run_handler_56
LC138:
    if_flag_47             LC154, 0x464, 1    ;= "Tamer Rank 4"
    set_handler_55         LC508
    run_handler_56
LC154:
    if_flag_47             LC204, 0x452, 1    ;= "story part 5"
    if_flag_47             LC190, 0x533, 0
    if_flag_47             LC190, 0xB08, 0
    set_handler_55         LC568
    run_handler_56
LC190:
    if_flag_47             LC1BC, 0x533, 0
    if_flag_47             LC1BC, 0xB08, 1
    set_handler_55         LC5D0
    run_handler_56
LC1BC:
    if_flag_47             LC1E8, 0x533, 1
    if_flag_47             LC1E8, 0x535, 0
    set_handler_55         LC630
    run_handler_56
LC1E8:
    if_flag_47             LC204, 0x535, 1
    set_handler_55         LC690
    run_handler_56
LC204:
    exit_0
LC208:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC4E    ;= "Thank you, ^P. I don't remember much, but... If you hadn't come to that city... I probably would have been lost and confused there forever..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC268:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC4F    ;= "So the Local Champion of South City is that Tres kid... A Numemon city? What? A city packed with Numemon?? Whoa... ......... That kid had always had a Numemon from the start, huh... Maybe she intended to protect it from the Selectors?"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC2C8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC50    ;= "What? You also beat the Local Champion of West City? Amazing, ^P! You're really moving up!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC328:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC51    ;= "Great job, ^P! This sure is a big achievement♪ Not only did you find and bring Yui and Takuto back... But you also defeated all of the Local Champions!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC388:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC52    ;= "Say, is the DigiColosseum really such a great place? I mean, the Digimon get excited just hearing its name... If it's as incredible as they say, I'd like to go there, myself."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC3E8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC53    ;= "Congratulations, ^P! You're a Brozen Tamer now, huh? I'm kinda jealous♪ Keep at it and continue rising higher!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC448:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC54    ;= "Wow! Incredible! You're a Silver Tamer!♪ Congratulations, ^P♪ You do have that kind of Silver Tamer aura about you, now... Hahahaha...♪"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC4A8:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC55    ;= "Whoa, you're Gold Tamer now?! Great job, ^P!♪ Nothing scares you now, huh? Kyaaa♪ How cool!"
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC508:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xC56    ;= "Now may not be the time... Actually, it's the perfect time. Congratulations on ranking up to Platinum Tamer! You're become a truly incredible Tamer! That's why everyone showers you in praise and expectations! And that's why... The only one who can save those kidnapped Tamers... Is you."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC568:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xE65    ;= "No matter what, this is clearly a trap, isn't it? Still, you're going to go and rescue everyone, ^P? It's tough, having to save the world..."
    textbox_close_92
    flag_set_45            0xB08
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC5D0:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xE66    ;= "Hey, ^P, don't overdo it, okay? If things get dangerous, come straight back here."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC630:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xE67    ;= "You looked SO cool out there, ^P! You destroyed them with a bang! ...But is it really okay...? It seemed like the Erasers looked straight at the camera..."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC690:
    control_off_58
    actor_face_actor_106   0x18, 0, 4, 0
    textbox_open_90        0, 9, 0
    say_93                 0x18, 0x182, 0xE68    ;= "Now you've made it this far, you've gotta reach the end! Though if it were me, I'd just go and freeze up."
    textbox_close_92
    actor_set_pose_114     0x18, 1, 1, 0
    control_on_57
    set_handler_55         0
    ret_7
LC6F0:
    set_handler_55         LC6FC
    exit_0
LC6FC:
    call_6                 LC998
    map_unload_51          0
    warp_70                0xA, 1, 0    ;= "Private Room, map 1007"
LC71C:
    set_handler_55         LC728
    exit_0
LC728:
    call_6                 LC998
    map_unload_51          0
    warp_70                0xB, 1, 0    ;= "Yggdrasil Room, map 1008"
LC748:
    resume_done_158
    field_screen_153       0, 0
    place_name_show_176
    control_on_57
LC760:
    run_handler_56
    wait_flag_192          0x6A, 0    ;= "the player is moving the map picture with the stylus (inferred)"
    if_flag_47             LC800, 0xBE, 1    ;= "a DigiReport has arrived"
    control_off_58
    sound_play_43          0x1B    ;= "se104: DigiReport arrives"
    sound_wait_44          0x1B    ;= "se104: DigiReport arrives"
    choice_110             0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5    ;= "Yes" | "No" | "Yes" | "Your DigiReport has arrived! Would you like to see it?"
    field_screen_153       3, 0
    if_var_21              LC7E0, 0, 0
    digireport_175         1
    jump_5                 LC7E8
LC7E0:
    digireport_175         0
LC7E8:
    flag_clear_46          0xBE    ;= "a DigiReport has arrived"
    field_screen_153       0, 0
    control_on_57
LC800:
    wait_frames_11         0
    jump_1                 LC760
LC810:
    set_handler_55         LC81C
    exit_0
LC81C:
    wait_frames_11         1
    sound_play_43          5    ;= "se006: menu opens"
    field_screen_153       3, 0
    menu_open_146
    field_screen_153       0, 0
    if_flag_47             LC860, 0x77, 1    ;= "an item was used in the menu (Gate Disk)"
    goto_10                LC870
LC860:
    control_on_57
    set_handler_55         0
    ret_7
LC870:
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
    spawn_slot_22          0, LF864
    wait_frames_11         0x5A
    slot_stop_26           0
    call_6                 LC998
    if_flag_47             LC970, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xA, 0x68, 0    ;= "Private Room, map 1007"
LC970:
    if_flag_47             LC998, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x68, 0    ;= "Private Room, map 1001"
LC998:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
LC9B4:
    field_screen_153       0, 0
    layers_show_88         0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
LC9E8:
    set_handler_55         LC9F4
    exit_0
LC9F4:
    sound_play_43          0xA    ;= "se011: battle begins"
    music_save_97
    field_screen_153       3, 2
    flag_clear_46          0x74    ;= "cleared by every map script, never set"
    encounter_start_96
    if_flag_47             LCF84, 0x65, 1    ;= "battle lost"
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
    if_flag_47             LCEBC, 0x577, 1
    if_flag_47             LCEBC, 0x580, 0
    map_unload_51          0
    warp_70                0x15A, 0x64, 0    ;= "Pallet Amazon, map 6181"
LCEBC:
    if_flag_47             LCF5C, 0x453, 0    ;= "story finished"
    if_flag_47             LCEF4, 0x492, 0
    map_unload_51          0
    warp_70                0x16, 0x64, 0    ;= "Heritage Cape, map 1102"
LCEF4:
    if_flag_47             LCF1C, 0x495, 0
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
LCF1C:
    if_flag_47             LCF44, 0x4B8, 0
    map_unload_51          0
    warp_70                0x1D, 0x64, 0    ;= "Patch Prairie, map 2002"
LCF44:
    map_unload_51          0
    warp_70                0xA, 0x64, 0    ;= "Private Room, map 1007"
LCF5C:
    if_flag_47             LCF84, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                7, 0x64, 0    ;= "Private Room, map 1001"
LCF84:
    field_screen_153       0, 0
    fade_on_player_109
    music_restore_98
    control_on_57
    set_handler_55         0
    ret_7
LCFA8:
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
    if_var_21              LD094, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LD094:
    if_var_21              LD0D0, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LD0D0:
    if_var_21              LD1C8, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    player_remove_84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    var_set_19             2, 0xB2
    var_set_19             3, 0x12A
    spawn_slot_22          0, LE1EC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    call_6                 LDCF4
LD1C8:
    set_handler_55         0
    ret_7
LD1D4:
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
    if_var_21              LD2C0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LD2C0:
    if_var_21              LD490, 0x5000, -1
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
    spawn_slot_22          0, LE22C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LD460, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LD438, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LD438:
    if_flag_47             LD460, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LD460:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LDCF4
LD490:
    set_handler_55         0
    ret_7
LD49C:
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
    if_var_21              LD588, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LD588:
    if_var_21              LD758, 0x5000, -1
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
    spawn_slot_22          0, LE26C
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LD728, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LD700, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LD700:
    if_flag_47             LD728, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LD728:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LDCF4
LD758:
    set_handler_55         0
    ret_7
LD764:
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
    if_var_21              LD850, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LD850:
    if_var_21              LDA20, 0x5000, -1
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
    spawn_slot_22          0, LE2AC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LD9F0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LD9C8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LD9C8:
    if_flag_47             LD9F0, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LD9F0:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LDCF4
LDA20:
    set_handler_55         0
    ret_7
LDA2C:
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
    if_var_21              LDB18, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    control_on_57
LDB18:
    if_var_21              LDCE8, 0x5000, -1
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
    spawn_slot_22          0, LE2AC
    actor_remove_83        8, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    if_var_21              LDCB8, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    obj_remove_100
    if_flag_47             LDC90, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LDC90:
    if_flag_47             LDCB8, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LDCB8:
    screen_fade_86         1, 0, 0x10
    field_screen_153       3, 0
    wait_fade_87           0
    obj_remove_100
    call_6                 LDCF4
LDCE8:
    set_handler_55         0
    ret_7
LDCF4:
    var_set_19             1, 0
    music_save_97
    if_var_21              LDD2C, 0, 1
    field_screen_153       3, 0
    area_map_116           1, 0
LDD2C:
    if_var_21              LDD54, 0, 2
    field_screen_153       3, 0
    area_map_116           1, 1
LDD54:
    field_screen_153       0, 0
    if_var_21              LDDA0, 1, -1
    player_place_54        4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    music_restore_98
    wait_fade_87           0
    control_on_57
LDDA0:
    if_var_21              LDE00, 1, 0
    if_flag_47             LDDD8, 0x453, 0    ;= "story finished"
    map_unload_51          0
    warp_70                0xD, 0xCA, 0    ;= "Digibase Port, map 1013"
LDDD8:
    if_flag_47             LDE00, 0x453, 1    ;= "story finished"
    map_unload_51          0
    warp_70                0xC, 0xCA, 0    ;= "Digibase Port, map 1012"
LDE00:
    if_var_21              LDE28, 1, 1
    map_unload_51          0
    warp_70                0x23, 0xCA, 0    ;= "Login Mountain Port, map 2024"
LDE28:
    if_var_21              LDE50, 1, 2
    map_unload_51          0
    warp_70                0x29, 0xCA, 0    ;= "Chip Forest Port, map 2060"
LDE50:
    if_var_21              LDE78, 1, 3
    map_unload_51          0
    warp_70                0x2E, 0xCA, 0    ;= "Label Forest Port, map 2080"
LDE78:
    if_var_21              LDEA0, 1, 4
    map_unload_51          0
    warp_70                0x34, 0xCA, 0    ;= "Loop Swamp Port, map 2120"
LDEA0:
    if_var_21              LDEC8, 1, 5
    map_unload_51          0
    warp_70                0x41, 0xCA, 0    ;= "Magnet Mine Port, map 2160"
LDEC8:
    if_var_21              LDEF0, 1, 6
    map_unload_51          0
    warp_70                0x47, 0xCA, 0    ;= "Pallet Amazon Port, map 2180"
LDEF0:
    if_var_21              LDF18, 1, 7
    map_unload_51          0
    warp_70                0x18, 0xCA, 0    ;= "Tamer Town Port, map 1200"
LDF18:
    if_var_21              LDF40, 1, 8
    map_unload_51          0
    warp_70                0x55, 0xCA, 0    ;= "Register Jungle Port, map 2206"
LDF40:
    if_var_21              LDF68, 1, 9
    map_unload_51          0
    warp_70                0x5C, 0xCA, 0    ;= "Limit Valley Port, map 2226"
LDF68:
    if_var_21              LDF90, 1, 0xA
    map_unload_51          0
    warp_70                0x6A, 0xCA, 0    ;= "Pixel Desert Port, map 2280"
LDF90:
    if_var_21              LDFB8, 1, 0xB
    map_unload_51          0
    warp_70                0x70, 0xCA, 0    ;= "Shadow Hell Port, map 2320"
LDFB8:
    if_var_21              LDFE0, 1, 0xC
    map_unload_51          0
    warp_70                0x76, 0xCA, 0    ;= "Task Canyon North Port, map 2340"
LDFE0:
    if_var_21              LE008, 1, 0xD
    map_unload_51          0
    warp_70                0x86, 0xCA, 0    ;= "Task Canyon South Port, map 2356"
LE008:
    if_var_21              LE030, 1, 0xE
    map_unload_51          0
    warp_70                0x89, 0xCA, 0    ;= "Thriller Ruins East Port, map 2360"
LE030:
    if_var_21              LE058, 1, 0xF
    map_unload_51          0
    warp_70                0x99, 0xCA, 0    ;= "Thriller Ruins West Port, map 2376"
LE058:
    if_var_21              LE080, 1, 0x10
    map_unload_51          0
    warp_70                0x9B, 0xCA, 0    ;= "Access Glacier South Port, map 2380"
LE080:
    if_var_21              LE0A8, 1, 0x11
    map_unload_51          0
    warp_70                0xAB, 0xCA, 0    ;= "Access Glacier North Port, map 2396"
LE0A8:
    if_var_21              LE0D0, 1, 0x12
    map_unload_51          0
    warp_70                0xBE, 0xCA, 0    ;= "Proxy Island West Port, map 2416"
LE0D0:
    if_var_21              LE0F8, 1, 0x13
    map_unload_51          0
    warp_70                0xAE, 0xCA, 0    ;= "Proxy Island East Port, map 2400"
LE0F8:
    if_var_21              LE120, 1, 0x14
    map_unload_51          0
    warp_70                0xD7, 0xCA, 0    ;= "Angler Tunnel Port, map 2467"
LE120:
    if_var_21              LE148, 1, 0x15
    map_unload_51          0
    warp_70                0xCF, 0xCA, 0    ;= "Wizard Temple Port, map 2446"
LE148:
    if_var_21              LE170, 1, 0x16
    map_unload_51          0
    warp_70                0xC0, 0xCA, 0    ;= "Graphics Board Central Port, map 2420"
LE170:
    if_var_21              LE198, 1, 0x17
    map_unload_51          0
    warp_70                0xE2, 0xCA, 0    ;= "Risk Factory Port, map 2520"
LE198:
    if_var_21              LE1C0, 1, 0x18
    map_unload_51          0
    warp_70                0xEB, 0xCA, 0    ;= "Chrome Mine Port, map 2560"
LE1C0:
    if_var_21              LE1E8, 1, 0x19
    map_unload_51          0
    warp_70                0xF1, 0xCA, 0    ;= "Class Desert Port, map 2580"
LE1E8:
    ret_7
LE1EC:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LE22C:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LE26C:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LE2AC:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LE2EC:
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
LE3C4:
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
LE49C:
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
LE574:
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
LE64C:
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
LE724:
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
LE7FC:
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
LE8D4:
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
LE9AC:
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
LEA84:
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
LEB5C:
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
LEC34:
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
LED0C:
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
LEEA0:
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
LF034:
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
    spawn_slot_22          0, LF130
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
LF130:
    obj_create_at_point_128 0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LF16C:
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
    spawn_slot_22          0, LF268
    actor_remove_83        0, 0
    wait_frames_11         0x3C
    slot_stop_26           0
    ret_7
LF268:
    obj_create_at_point_128 0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LF2A4:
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
    spawn_slot_22          0, LF50C
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
LF50C:
    obj_create_at_point_128 0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    sound_wait_44          0x81    ;= "se361"
    exit_0
LF548:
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
    spawn_slot_22          0, LF7B0
    actor_remove_83        0, 0
    wait_frames_11         0x5A
    slot_stop_26           0
    ret_7
LF7B0:
    obj_create_at_point_128 0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81    ;= "se361"
    wait_frames_11         0x5A
    exit_0
LF7EC:
    obj_create_at_point_128 0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A    ;= "se354"
    wait_frames_11         0x5A
    exit_0
LF828:
    obj_create_at_point_128 0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B    ;= "se355"
    wait_frames_11         0x5A
    exit_0
LF864:
    player_get_position_182 0, 1
    player_remove_84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65    ;= "se333"
    sound_wait_44          0x65    ;= "se333"
    exit_0
LF8B4:
    exit_0
.data
.points  ; id, x, y
    .point 400, 176, 360
    .point 172, 432, 312
    .point 171, 464, 296
    .point 170, 448, 304
    .point 167, 336, 264
    .point 166, 368, 248
    .point 165, 352, 256
    .point 146, 176, 280
    .point 145, 384, 384
    .point 144, 64, 208
    .point 143, 160, 256
    .point 142, 320, 304
    .point 141, 288, 320
    .point 140, 288, 288
    .point 139, 256, 304
    .point 138, 240, 312
    .point 137, 192, 160
    .point 136, 160, 176
    .point 135, 128, 208
    .point 134, 96, 224
    .point 133, 128, 272
    .point 132, 304, 328
    .point 131, 320, 336
    .point 130, 336, 344
    .point 129, 224, 256
    .point 128, 400, 392
    .point 127, 208, 168
    .point 125, 288, 352
    .point 124, 272, 344
    .point 126, 256, 336
    .point 123, 256, 272
    .point 122, 368, 248
    .point 121, 208, 328
    .point 120, 240, 360
    .point 119, 272, 328
    .point 118, 304, 344
    .point 117, 208, 376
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
    .point 101, 192, 368
    .point 100, 256, 320
    .point 0, 80, 216
    .point 1, 336, 264
    .point 2, 432, 312
    .point 3, 416, 400
.areas  ; id, then the x, y of 4 corners, clockwise
    .area 4,  368, 408,  432, 376,  448, 384,  384, 416
    .area 3,  400, 424,  463, 392,  496, 408,  432, 440
    .area 2,  496, 296,  465, 312,  432, 296,  464, 280
    .area 1,  400, 248,  369, 264,  336, 248,  368, 232
    .area 0,  24, 204,  56, 188,  80, 200,  48, 216
