; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x294, 0x314, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    nop_162                0x280
    field_screen_actors_161 0
    field_screen_panel_160 0
    camera_look_at_point_167 1, -1, 0, 0, 0
    actor_spawn_53         -1, 0, 9, 0x26B, 0, 2, 2, 2, 1, 0x10, 8
    wait_frames_11         0xA
    actor_spawn_53         -1, 0, 0xA, 0x26B, 0, 2, 2, 2, 1, 0x12, 6
    wait_frames_11         0xA
    actor_spawn_53         -1, 0, 0xB, 0x26B, 0, 2, 2, 2, 1, 0x14, 0xA
    actor_spawn_53         -1, 0, 8, 0x2E6, 3, 1, 7, 2, 1, -48, 0x18
    actor_move_rel_76      8, 1, 0x30, -24, 0x1000, 1
    wait_actor_idle_78     8, 1
    actor_set_pose_114     8, 3, 3, 1
    wait_frames_11         0x1E
    actor_emote_81         8, 0, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0xF
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x7F, 0x4000    ;= "Hmm? What's this?"
    textbox_clear_91       0
    actor_move_rel_76      8, 3, 6, 3, 0x800, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x3C
    actor_remove_83        9, 1
    actor_remove_83        0xA, 1
    actor_remove_83        0xB, 1
    wait_frames_11         0x3C
    actor_emote_81         8, 5, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 0, 5, 1
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x84, 0x4000    ;= "Yay! I found 1000 Bit! 1000!! I need to give this to ^P right away! They're gonna be so happy!"
    textbox_clear_91       0
    wait_frames_11         0x5A
    textbox_close_92
    field_screen_panel_160 1
    field_screen_actors_161 1
    exit_0
.data
.points  ; id, x, y
    .point 305, 368, 264
    .point 304, 240, 296
    .point 303, 128, 256
    .point 302, 352, 112
    .point 301, 224, 160
    .point 300, 128, 112
    .point 205, 416, 240
    .point 204, 288, 272
    .point 203, 176, 232
    .point 202, 400, 88
    .point 201, 272, 136
    .point 200, 176, 88
    .point 107, 336, 136
    .point 106, 336, 216
    .point 105, 368, 312
    .point 104, 176, 120
    .point 103, 224, 160
    .point 102, 224, 224
    .point 101, 160, 272
    .point 100, 160, 320
    .point 0, 208, 296
.areas  ; id, then the x, y of 4 corners, clockwise
