; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0xC98, 0x13A0, 0x1420, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    obj_create_59          1, 0x61, 0, 0x40, 0x80, 0, 0, 0, 0, 1
    obj_wait_anim_61
    spawn_slot_22          0, L00CC
    wait_frames_11         4
    spawn_slot_22          1, L0160
    wait_frames_11         4
    spawn_slot_22          2, L01F4
    wait_frames_11         4
    spawn_slot_22          3, L0288
    wait_frames_11         4
    spawn_slot_22          4, L031C
    wait_frames_11         4
    spawn_slot_22          5, L03B0
    slot_wait_27           5
    exit_0
L00CC:
    obj_create_59          1, 0x61, 1, 0x40, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, 0x32, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L0160:
    obj_create_59          1, 0x61, 9, 0x58, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, 0x32, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L01F4:
    obj_create_59          1, 0x61, 0xA, 0x70, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, 0x32, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L0288:
    obj_create_59          1, 0x61, 0xB, 0x88, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, 0x32, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L031C:
    obj_create_59          1, 0x61, 0xC, 0xA0, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, 0x32, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L03B0:
    obj_create_59          1, 0x61, 4, 0xB8, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, 0x32, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, 0xD, 0, 0
    wait_frames_11         0x3C
    exit_0
L0448:
    obj_create_59          1, 0x61, 0, 0x40, 0x80, 0, 0, 0, 0, 1
    obj_wait_anim_61
    spawn_slot_22          0, L04F4
    wait_frames_11         4
    spawn_slot_22          1, L0588
    wait_frames_11         4
    spawn_slot_22          2, L061C
    wait_frames_11         4
    spawn_slot_22          3, L06B0
    wait_frames_11         4
    spawn_slot_22          4, L0744
    wait_frames_11         4
    spawn_slot_22          5, L07D8
    slot_wait_27           5
    exit_0
L04F4:
    obj_create_59          1, 0x61, 1, 0x40, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, 0x32, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L0588:
    obj_create_59          1, 0x61, 2, 0x58, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, 0x32, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L061C:
    obj_create_59          1, 0x61, 2, 0x70, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, 0x32, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L06B0:
    obj_create_59          1, 0x61, 3, 0x88, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, 0x32, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L0744:
    obj_create_59          1, 0x61, 4, 0xA0, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, 0x32, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L07D8:
    obj_create_59          1, 0x61, 4, 0xB0, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, 0x32, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, 0xD, 0, 0
    wait_frames_11         0x3C
    exit_0
L0870:
    obj_create_59          1, 0x61, 0, 0x40, 0x80, 0, 0, 0, 0, 1
    obj_wait_anim_61
    spawn_slot_22          0, L091C
    wait_frames_11         4
    spawn_slot_22          1, L09B0
    wait_frames_11         4
    spawn_slot_22          2, L0A44
    wait_frames_11         4
    spawn_slot_22          3, L0AD8
    wait_frames_11         4
    spawn_slot_22          4, L0B6C
    wait_frames_11         4
    spawn_slot_22          5, L0C00
    slot_wait_27           5
    exit_0
L091C:
    obj_create_59          1, 0x61, 5, 0x40, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, -50, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, -13, 0, 0
    wait_frames_11         -1
L09B0:
    obj_create_59          1, 0x61, 6, 0x58, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, -50, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, -13, 0, 0
    wait_frames_11         -1
L0A44:
    obj_create_59          1, 0x61, 7, 0x70, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, -50, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, -13, 0, 0
    wait_frames_11         -1
L0AD8:
    obj_create_59          1, 0x61, 8, 0x88, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, -50, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, -13, 0, 0
    wait_frames_11         -1
L0B6C:
    obj_create_59          1, 0x61, 8, 0x98, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, -50, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, -13, 0, 0
    wait_frames_11         -1
L0C00:
    obj_create_59          1, 0x61, 8, 0xA8, 0x80, 0, 0, 0, 0, 1
    obj_move_curve_64      0x10, 0, -100, 0, 0
    obj_move_curve_64      0x10, 0, -50, 0, 0
    obj_move_curve_64      0x10, 0, -25, 0, 0
    obj_move_curve_64      0x10, 0, -13, 0, 0
    wait_frames_11         0x3C
    exit_0
L0C98:
    nop_162                0x138C
    field_screen_actors_161 0
    field_screen_panel_160 0
    camera_look_at_point_167 1, -1, 0x18, -8, 0
    actor_spawn_53         -1, 0, 9, 0x2CC, 0, 2, 0xC, 2, 1, 0, 0
    actor_spawn_53         -1, 0, 8, 0x2E6, 1, 1, 7, 2, 1, -48, 0x18
    actor_move_rel_76      8, 1, 8, -8, 0x1000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    actor_emote_81         8, 0, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0xF
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x8B, 0x4000    ;= "Oh, this is a Tree Stump, right?"
    textbox_clear_91       0
    wait_frames_11         0x3C
    camera_look_at_74      9, 0, 8, 0x800, 1
    actor_move_rel_76      8, 1, 0x10, -8, 0x1000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    actor_move_rel_76      8, 1, 0xE, -22, 0x4CD, 1
    actor_shadow_134       1, 8, 0
    wait_actor_idle_78     8, 1
    actor_shadow_134       1, 8, 1
    wait_frames_11         0x1E
    actor_emote_81         8, 4, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0x1E
    actor_move_rel_76      8, 1, 0xE, -4, 0x2000, 1
    wait_actor_idle_78     8, 1
    actor_move_rel_76      9, 1, 1, 1, 0x1800, 1
    wait_actor_idle_78     9, 1
    actor_move_rel_76      9, 1, -2, -2, 0x1800, 1
    wait_actor_idle_78     9, 1
    actor_move_rel_76      9, 1, 2, 2, 0x1800, 1
    wait_actor_idle_78     9, 1
    actor_move_rel_76      9, 1, -2, -2, 0x1800, 1
    wait_actor_idle_78     9, 1
    actor_move_rel_76      9, 1, 1, 1, 0x1800, 1
    wait_actor_idle_78     9, 1
    actor_move_rel_76      8, 1, -14, 4, 0x1000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0xA
    actor_move_rel_76      8, 1, 0xE, -4, 0x2000, 1
    wait_actor_idle_78     8, 1
    actor_move_rel_76      9, 1, 1, 1, 0x1800, 1
    wait_actor_idle_78     9, 1
    actor_move_rel_76      9, 1, -2, -2, 0x1800, 1
    wait_actor_idle_78     9, 1
    actor_move_rel_76      9, 1, 2, 2, 0x1800, 1
    wait_actor_idle_78     9, 1
    actor_move_rel_76      9, 1, -2, -2, 0x1800, 1
    wait_actor_idle_78     9, 1
    actor_move_rel_76      9, 1, 1, 1, 0x1800, 1
    wait_actor_idle_78     9, 1
    actor_move_rel_76      8, 1, -6, 2, 0x1000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 3, 3, 1
    wait_frames_11         5
    actor_set_pose_114     8, 3, 5, 1
    wait_frames_11         5
    actor_set_pose_114     8, 3, 7, 1
    wait_frames_11         5
    actor_set_pose_114     8, 3, 1, 1
    wait_frames_11         5
    actor_set_pose_114     8, 3, 3, 1
    wait_frames_11         5
    actor_set_pose_114     8, 3, 5, 1
    wait_frames_11         5
    actor_set_pose_114     8, 3, 7, 1
    wait_frames_11         5
    actor_set_pose_114     8, 3, 1, 1
    wait_frames_11         5
    actor_set_pose_114     8, 3, 3, 1
    wait_frames_11         5
    actor_set_pose_114     8, 3, 5, 1
    wait_frames_11         0x3C
    if_flag_47             L11E0, 0x7A, 1    ;= "Farm Goods result: low (inferred)"
    spawn_slot_22          0, L0020
L11E0:
    if_flag_47             L11FC, 0x7B, 1    ;= "Farm Goods result: middle (inferred)"
    spawn_slot_22          0, L0448
L11FC:
    if_flag_47             L1218, 0x7C, 1    ;= "Farm Goods result: high (inferred)"
    spawn_slot_22          0, L0870
L1218:
    slot_wait_27           0
    if_flag_47             L129C, 0x7A, 1    ;= "Farm Goods result: low (inferred)"
    wait_frames_11         0x1E
    actor_emote_81         8, 5, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 0, 5, 1
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x8C, 0x4000    ;= "Standing up high on a Tree Stump is so fun! My EXP went up!"
    textbox_clear_91       0
L129C:
    if_flag_47             L1318, 0x7B, 1    ;= "Farm Goods result: middle (inferred)"
    wait_frames_11         0x1E
    actor_emote_81         8, 5, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 0, 5, 1
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x8C, 0x4000    ;= "Standing up high on a Tree Stump is so fun! My EXP went up!"
    textbox_clear_91       0
L1318:
    if_flag_47             L1380, 0x7C, 1    ;= "Farm Goods result: high (inferred)"
    wait_frames_11         0x1E
    actor_emote_81         8, 2, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0x1E
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x8D, 0x4000    ;= "Hrmmm... This turned out much more boring than I expected..."
    textbox_clear_91       0
L1380:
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
