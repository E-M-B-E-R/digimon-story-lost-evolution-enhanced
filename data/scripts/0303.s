; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x23C, 0x2BC, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op162                  0x228
    op161                  0
    op160                  0
    op167                  1, -1, 0, 0, 0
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
    op81                   8, 0, 1
    op82                   8, 1
    wait_frames_11         0xF
    textbox_open_90        1, 5, 0x14
    op159                  1, 8, 0x7D, 0x4000
    op91                   0
    wait_frames_11         0x78
    op81                   8, 5, 1
    op82                   8, 1
    wait_frames_11         0x1E
    actor_set_pose_114     8, 0, 5, 1
    textbox_open_90        1, 5, 0x14
    op159                  1, 8, 0x7E, 0x4000
    op91                   0
    wait_frames_11         0x3C
    textbox_open_90        1, 0xC, 0x17, 0, 0x12
    op159                  1, 0, 0x96, 0
    wait_frames_11         0x78
    textbox_close_92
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
