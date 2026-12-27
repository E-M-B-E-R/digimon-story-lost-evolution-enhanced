; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0xC98, 0x18CC, 0x194C, 0x2710, 0x3E9, 0x6, 0x7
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
    nop_162                0x18B8
    field_screen_actors_161 0
    field_screen_panel_160 0
    camera_look_at_point_167 1, -1, 0x18, -8, 0
    actor_spawn_53         -1, 0, 9, 0x29C, 0, 2, 0xC, 2, 1, 0, 0
    actor_spawn_53         -1, 0, 8, 0x2E6, 1, 1, 7, 2, 1, -48, 0x18
    actor_move_rel_76      8, 1, 0x1C, -10, 0x1000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    actor_emote_81         8, 0, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0xF
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x24, 0x4000    ;= "This is Side Stepping training, huh? I'll give it a try!"
    textbox_clear_91       0
    wait_frames_11         0x3C
    actor_move_rel_76      8, -1, 0x10, -8, 0x1000, 1
    wait_frames_11         8
    actor_shadow_134       1, 8, 0
    wait_actor_idle_78     8, 1
    actor_set_pose_114     8, 3, 5, 1
    wait_frames_11         0xF
    actor_move_rel_76      8, 5, -10, -6, 0x2000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 5, 0xA, 6, 0x2000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 5, 0xA, 6, 0x2000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 5, -10, -6, 0x2000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 5, -10, -6, 0x2000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 5, 0xA, 6, 0x2000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 5, 0xA, 6, 0x2000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 5, -10, -6, 0x2000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 5, -10, -6, 0x2000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 5, 0xA, 6, 0x2000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 5, 0xA, 6, 0x2000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         5
    actor_move_rel_76      8, 5, -10, -6, 0x2000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x3C
    if_flag_47             L1068, 0x7A, 1    ;= "Farm Goods result: low (inferred)"
    spawn_slot_22          0, L0020
L1068:
    if_flag_47             L1084, 0x7B, 1    ;= "Farm Goods result: middle (inferred)"
    spawn_slot_22          0, L0448
L1084:
    if_flag_47             L10A0, 0x7C, 1    ;= "Farm Goods result: high (inferred)"
    spawn_slot_22          0, L0870
L10A0:
    slot_wait_27           0
    if_flag_47             L13EC, 0x7A, 1    ;= "Farm Goods result: low (inferred)"
    actor_move_rel_76      8, 5, -10, -6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, 0xA, 6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, 0xA, 6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, -10, -6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, -10, -6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, 0xA, 6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, 0xA, 6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, -10, -6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, -10, -6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, 0xA, 6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, 0xA, 6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, -10, -6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    wait_frames_11         0xF
    actor_move_rel_76      8, -1, -30, 0xE, 0x1000, 1
    wait_frames_11         0xF
    actor_shadow_134       1, 8, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    actor_emote_81         8, 5, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 0, 5, 1
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x25, 0x4000    ;= "Something like this is easy for me! My Speed went up a little."
    textbox_clear_91       0
    wait_frames_11         0x3C
    textbox_open_90        1, 0xC, 0x17, 0, 0x12
    digimon_say_159        1, 0, 0x95, 0    ;= "Speed went up! ^6 → ^7"
    wait_frames_11         0x78
    textbox_close_92
L13EC:
    if_flag_47             L1730, 0x7B, 1    ;= "Farm Goods result: middle (inferred)"
    actor_move_rel_76      8, 5, -10, -6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, 0xA, 6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, 0xA, 6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, -10, -6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, -10, -6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, 0xA, 6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, 0xA, 6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, -10, -6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, -10, -6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, 0xA, 6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, 0xA, 6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    actor_move_rel_76      8, 5, -10, -6, 0x4000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         2
    wait_frames_11         0xF
    actor_move_rel_76      8, -1, -30, 0xE, 0x1000, 1
    wait_frames_11         0xF
    actor_shadow_134       1, 8, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    actor_emote_81         8, 5, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 0, 5, 1
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x25, 0x4000    ;= "Something like this is easy for me! My Speed went up a little."
    textbox_clear_91       0
    wait_frames_11         0x3C
    textbox_open_90        1, 0xC, 0x17, 0, 0x12
    digimon_say_159        1, 0, 0x95, 0    ;= "Speed went up! ^6 → ^7"
    wait_frames_11         0x78
    textbox_close_92
L1730:
    if_flag_47             L18AC, 0x7C, 1    ;= "Farm Goods result: high (inferred)"
    actor_move_rel_76      8, 5, -10, -6, 0x1000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    actor_move_rel_76      8, 5, 0xA, 6, 0x1000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    actor_move_rel_76      8, 5, 0xA, 6, 0x1000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    actor_move_rel_76      8, 5, -10, -6, 0x1000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    actor_move_rel_76      8, -1, -30, 0xE, 0x800, 1
    wait_frames_11         0xF
    actor_shadow_134       1, 8, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    actor_emote_81         8, 2, 1
    actor_wait_emote_82    8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 5, 4, 1
    textbox_open_90        1, 5, 0x14
    digimon_say_159        1, 8, 0x26, 0x4000    ;= "Haaah... haaah... I'm so tired... No more, please...!"
    textbox_clear_91       0
L18AC:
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
