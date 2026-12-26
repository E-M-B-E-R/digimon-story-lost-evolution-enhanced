; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x340, 0x340, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    flag_test_171          L01A8, 0
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0x9C0, 0
    textbox_close_92
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    give_item_121          0x327, 1
    say_93                 0, 0, 0x9C1
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    give_item_121          0x328, 1
    say_93                 0, 0, 0x9C2
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 9
    sound_play_43          0x7F
    give_item_121          0x329, 1
    say_93                 0, 0, 0x9C3
    sound_wait_44          0x7F
    textbox_close_92
    op95                   -1
    actor_set_frame_79     v0, -1, -1, 0
    op174
    branch5_5              L033C
L01A8:
    flag_test_171          L0224, 1
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0x9C4, 0
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
    branch5_5              L033C
L0224:
    flag_test_171          L033C, 2
    camera_look_at_74      v0, 0, 0x18, 0x8000, 0
    actor_set_frame_79     v0, 0x21, -1, 0
    textbox_open_90        0, 4, 8
    op159                  0, v0, 0x9C5, 0
    textbox_close_92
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
    op159                  0, v0, 0x9C6, 0
    textbox_close_92
    actor_set_frame_79     v0, -1, -1, 0
L033C:
    exit_0
.data
; data tables
    .byte 0xFF, 0xFF
