; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x25C, 0x25C, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    flag_test_171          L00A0, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA66, 0
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    op174
    branch5_5              L0258
L00A0:
    flag_test_171          L011C, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA67, 0
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    branch5_5              L0258
L011C:
    flag_test_171          L0258, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA68, 0
    textbox_close_92
    give_item_121          0x33B, -1
    give_item_121          0x33C, -1
    give_item_121          0x33D, -1
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    op172                  0
    op172                  1
    op172                  2
    op172                  3
    op172                  4
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op173
    actor_set_frame_79     v0, 0, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0xA6C, 0
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L0258:
    exit_0
.data
; data tables
    .byte 0xFF, 0xFF
