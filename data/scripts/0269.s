; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0xC98, 0x18CC, 0x194C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    obj_create_59          1, 0x61, 0, 0x40, 0x80, 0, 0, 0, 0, 1
    op61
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
    op27                   5
    exit_0
L00CC:
    obj_create_59          1, 0x61, 1, 0x40, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, 0x32, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L0160:
    obj_create_59          1, 0x61, 9, 0x58, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, 0x32, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L01F4:
    obj_create_59          1, 0x61, 0xA, 0x70, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, 0x32, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L0288:
    obj_create_59          1, 0x61, 0xB, 0x88, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, 0x32, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L031C:
    obj_create_59          1, 0x61, 0xC, 0xA0, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, 0x32, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L03B0:
    obj_create_59          1, 0x61, 4, 0xB8, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, 0x32, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, 0xD, 0, 0
    wait_frames_11         0x3C
    exit_0
L0448:
    obj_create_59          1, 0x61, 0, 0x40, 0x80, 0, 0, 0, 0, 1
    op61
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
    op27                   5
    exit_0
L04F4:
    obj_create_59          1, 0x61, 1, 0x40, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, 0x32, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L0588:
    obj_create_59          1, 0x61, 2, 0x58, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, 0x32, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L061C:
    obj_create_59          1, 0x61, 2, 0x70, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, 0x32, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L06B0:
    obj_create_59          1, 0x61, 3, 0x88, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, 0x32, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L0744:
    obj_create_59          1, 0x61, 4, 0xA0, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, 0x32, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, 0xD, 0, 0
    wait_frames_11         -1
L07D8:
    obj_create_59          1, 0x61, 4, 0xB0, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, 0x32, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, 0xD, 0, 0
    wait_frames_11         0x3C
    exit_0
L0870:
    obj_create_59          1, 0x61, 0, 0x40, 0x80, 0, 0, 0, 0, 1
    op61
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
    op27                   5
    exit_0
L091C:
    obj_create_59          1, 0x61, 5, 0x40, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, -50, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, -13, 0, 0
    wait_frames_11         -1
L09B0:
    obj_create_59          1, 0x61, 6, 0x58, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, -50, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, -13, 0, 0
    wait_frames_11         -1
L0A44:
    obj_create_59          1, 0x61, 7, 0x70, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, -50, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, -13, 0, 0
    wait_frames_11         -1
L0AD8:
    obj_create_59          1, 0x61, 8, 0x88, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, -50, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, -13, 0, 0
    wait_frames_11         -1
L0B6C:
    obj_create_59          1, 0x61, 8, 0x98, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, -50, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, -13, 0, 0
    wait_frames_11         -1
L0C00:
    obj_create_59          1, 0x61, 8, 0xA8, 0x80, 0, 0, 0, 0, 1
    op64                   0x10, 0, -100, 0, 0
    op64                   0x10, 0, -50, 0, 0
    op64                   0x10, 0, -25, 0, 0
    op64                   0x10, 0, -13, 0, 0
    wait_frames_11         0x3C
    exit_0
L0C98:
    op162                  0x18B8
    op161                  0
    op160                  0
    op167                  1, -1, 0x18, -8, 0
    actor_spawn_53         -1, 0, 9, 0x29C, 0, 2, 0xC, 2, 1, 0, 0
    actor_spawn_53         -1, 0, 8, 0x2E6, 1, 1, 7, 2, 1, -48, 0x18
    actor_move_rel_76      8, 1, 0x1C, -10, 0x1000, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    op81                   8, 0, 1
    op82                   8, 1
    wait_frames_11         0xF
    textbox_open_90        1, 5, 0x14
    op159                  1, 8, 0x24, 0x4000
    op91                   0
    wait_frames_11         0x3C
    actor_move_rel_76      8, -1, 0x10, -8, 0x1000, 1
    wait_frames_11         8
    actor_show_134         1, 8, 0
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
    flag_goto_47           L1068, 0x7A, 1
    spawn_slot_22          0, L0020
L1068:
    flag_goto_47           L1084, 0x7B, 1
    spawn_slot_22          0, L0448
L1084:
    flag_goto_47           L10A0, 0x7C, 1
    spawn_slot_22          0, L0870
L10A0:
    op27                   0
    flag_goto_47           L13EC, 0x7A, 1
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
    actor_show_134         1, 8, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    op81                   8, 5, 1
    op82                   8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 0, 5, 1
    textbox_open_90        1, 5, 0x14
    op159                  1, 8, 0x25, 0x4000
    op91                   0
    wait_frames_11         0x3C
    textbox_open_90        1, 0xC, 0x17, 0, 0x12
    op159                  1, 0, 0x95, 0
    wait_frames_11         0x78
    textbox_close_92
L13EC:
    flag_goto_47           L1730, 0x7B, 1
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
    actor_show_134         1, 8, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    op81                   8, 5, 1
    op82                   8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 0, 5, 1
    textbox_open_90        1, 5, 0x14
    op159                  1, 8, 0x25, 0x4000
    op91                   0
    wait_frames_11         0x3C
    textbox_open_90        1, 0xC, 0x17, 0, 0x12
    op159                  1, 0, 0x95, 0
    wait_frames_11         0x78
    textbox_close_92
L1730:
    flag_goto_47           L18AC, 0x7C, 1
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
    actor_show_134         1, 8, 1
    wait_actor_idle_78     8, 1
    wait_frames_11         0x1E
    op81                   8, 2, 1
    op82                   8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 5, 4, 1
    textbox_open_90        1, 5, 0x14
    op159                  1, 8, 0x26, 0x4000
    op91                   0
L18AC:
    wait_frames_11         0x5A
    textbox_close_92
    op160                  1
    op161                  1
    exit_0
.data
; data tables
    .word 0x1700131, 0x1300108, 0x12800F0, 0x80012F, 0x12E0100, 0x700160, 0xE0012D, 0x12C00A0
    .word 0x700080, 0x1A000CD, 0xCC00F0, 0x1100120, 0xB000CB, 0xCA00E8, 0x580190, 0x11000C9
    .word 0xC80088, 0x5800B0, 0x150006B, 0x6A0088, 0xD80150, 0x1700069, 0x680138, 0x7800B0
    .word 0xE00067, 0x6600A0, 0xE000E0, 0xA00065, 0x640110, 0x14000A0, 0xD00000, 0xFFFF0128
    .byte 0xFF, 0xFF
