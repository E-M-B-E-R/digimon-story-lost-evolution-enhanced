; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0xC98, 0x1404, 0x1484, 0x2710, 0x3E9, 0x6, 0x7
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
    nop_162                0x1370
    field_screen_actors_161 0
    field_screen_panel_160 0
    camera_look_at_point_167 1, -1, 0x18, -8, 0
    actor_spawn_53         -1, 0, 9, 0x2C9, 0, 2, 2, 2, 1, 0, 0
    actor_spawn_53         -1, 0, 0xA, 0x2CA, 0, 2, 2, 2, 1, 0, 0
    actor_spawn_53         -1, 0, 8, 0x2E6, 1, 1, 7, 2, 1, -48, 0x18
    wait_frames_11         0x1E
    actor_emote_81         8, 0, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0xF
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x66, 0x4000    ;= "Hm? This looks like a Diving Board! I'd love to try diving off it!"
    textbox_clear_91       0
    wait_frames_11         0x3C
    camera_look_at_74      9, 0, 0xC, 0x4CD, 1
    actor_move_rel_76      8, 1, 0, -24, 0x1000, 1
    wait_actor_idle_78     8, 1
    actor_move_rel_76      8, 1, 0x1C, -14, 0x1000, 1
    wait_actor_idle_78     8, 1
    actor_set_pose_114     8, 3, 3, 1
    wait_frames_11         0x1E
    actor_move_rel_76      8, 3, 0, -7, 0x800, 1
    actor_shadow_134       1, 8, 0
    wait_actor_idle_78     8, 1
    wait_frames_11         0xA
    actor_move_rel_76      8, 3, 0, -7, 0x800, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0xA
    actor_move_rel_76      8, 3, 0, -7, 0x800, 1
    wait_actor_idle_78     8, 1
    actor_remove_83        9, 1
    actor_spawn_53         -1, 0, 9, 0x2C9, 0, 2, 0xC, 2, 1, 0, 0
    actor_move_rel_76      8, 3, 0x10, 8, 0x1000, 1
    actor_shadow_134       1, 8, 1
    wait_actor_idle_78     8, 1
    actor_set_pose_114     8, 3, 3, 1
    wait_frames_11         0x3C
    if_flag_47             L0F80, 0x7A, 1    ;= "Farm Goods result: low (inferred)"
    spawn_slot_22          0, L0020
L0F80:
    if_flag_47             L0F9C, 0x7B, 1    ;= "Farm Goods result: middle (inferred)"
    spawn_slot_22          0, L0448
L0F9C:
    if_flag_47             L0FB8, 0x7C, 1    ;= "Farm Goods result: high (inferred)"
    spawn_slot_22          0, L0870
L0FB8:
    slot_wait_27           0
    if_flag_47             L1154, 0x7A, 1    ;= "Farm Goods result: low (inferred)"
    camera_look_at_74      9, -8, 0, 0x4CD, 1
    actor_move_rel_76      8, 3, 8, -4, 0x1000, 1
    actor_shadow_134       1, 8, 0
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 3, 0, 0x1C, 0x2800, 1
    wait_actor_idle_78     8, 1
    actor_set_pose_114     8, 3, 3, 1
    actor_set_frame_79     0xA, 2, -1, 1
    wait_frames_11         0x78
    actor_move_rel_76      8, 3, 0xE, -4, 0x2000, 1
    wait_actor_idle_78     8, 1
    actor_move_rel_76      8, 3, 0xE, 0x12, 0x2000, 1
    wait_actor_idle_78     8, 1
    actor_shadow_134       1, 8, 1
    wait_frames_11         0x1E
    actor_emote_81         8, 5, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 0, 5, 1
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x67, 0x4000    ;= "Yeah, that was awesome! Felt great, too! My EXP went up a lot!"
    textbox_clear_91       0
    wait_frames_11         0x5A
L1154:
    if_flag_47             L12D0, 0x7B, 1    ;= "Farm Goods result: middle (inferred)"
    actor_move_rel_76      8, 3, 8, -4, 0x1000, 1
    actor_shadow_134       1, 8, 0
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 3, 0, 0x1C, 0x2800, 1
    wait_actor_idle_78     8, 1
    actor_set_pose_114     8, 3, 3, 1
    actor_set_frame_79     0xA, 2, -1, 1
    wait_frames_11         0x78
    actor_move_rel_76      8, 3, 0xE, -4, 0x2000, 1
    wait_actor_idle_78     8, 1
    actor_move_rel_76      8, 3, 0xE, 0x12, 0x2000, 1
    wait_actor_idle_78     8, 1
    actor_shadow_134       1, 8, 1
    wait_frames_11         0x1E
    actor_emote_81         8, 5, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 0, 5, 1
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x67, 0x4000    ;= "Yeah, that was awesome! Felt great, too! My EXP went up a lot!"
    textbox_clear_91       0
    wait_frames_11         0x5A
L12D0:
    if_flag_47             L136C, 0x7C, 1    ;= "Farm Goods result: high (inferred)"
    wait_frames_11         0x1E
    actor_emote_81         8, 2, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0x1E
    var_set_19             0, 0
    spawn_slot_22          0, L1384
    var_set_19             0, 1
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x68, 0x4000    ;= "Nevermind, it looks too scary. Not a great idea."
    textbox_clear_91       0
    wait_frames_11         0x78
    slot_stop_26           0
L136C:
    textbox_close_92
    field_screen_panel_160 1
    field_screen_actors_161 1
    exit_0
L1384:
    parent_var_get_29      0, 0
    if_var_21              L13F0, 0, 1
    actor_move_rel_76      8, 3, 4, 0, 0x1800, 1
    wait_actor_idle_78     8, 1
    actor_move_rel_76      8, 3, -4, 0, 0x1800, 1
    wait_actor_idle_78     8, 1
L13F0:
    wait_frames_11         0
    jump_1                 L1384
L1400:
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
