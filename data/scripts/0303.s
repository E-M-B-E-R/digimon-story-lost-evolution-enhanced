; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x23C, 0x2BC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    nop_162                0x228
    field_screen_actors_161 0
    field_screen_panel_160 0
    camera_look_at_point_167 1, -1, 0, 0, 0
    actor_spawn_53         -1, 0, 8, 0x2E6, 1, 1, 7, 2, 1, -48, 0x18
    actor_move_rel_76      8, 1, 0x30, -24, 0xCCD, 1
    wait_actor_idle_78     8, 1
    actor_set_pose_114     8, 3, 3, 1
    wait_frames_11         5
    actor_set_pose_114     8, 3, 5, 1
    wait_frames_11         5
    actor_set_pose_114     8, 3, 7, 1
    wait_frames_11         5
    actor_set_pose_114     8, 3, 1, 1
    wait_frames_11         5
    wait_frames_11         0x1E
    actor_emote_81         8, 0, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0xF
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x7D, 0x4000    ;= "Heheheh, I feel so great today! It's like I could just relax here forever. And we owe all this to ^P! I really want to thank ^P next time I see them!"
    textbox_clear_91       0
    wait_frames_11         0x78
    actor_emote_81         8, 5, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 0, 5, 1
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x7E, 0x4000    ;= "'Dear ^P. Thank you for everything. Everyone here is so thankful for everything you've done.' I really hope my words will reach ^P someday! My Friendship level went up a lot!"
    textbox_clear_91       0
    wait_frames_11         0x3C
    textbox_open_90        1, 0xC, 0x17, 0, 0x12
    digimon_say_159        1, 0, 0x96, 0    ;= "Friendship went up! ^6 → ^7"
    wait_frames_11         0x78
    textbox_close_92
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
