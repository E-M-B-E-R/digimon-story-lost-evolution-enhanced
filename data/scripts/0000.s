; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x338, 0x338, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   3, 0
    mode_change_32         2
    op88                   3, 0
    op183
L0044:
    op149                  1
    if_var_goto_21         L0064, 1, 3
    goto_10                L0044
L0064:
    mode_change_32         2
    screen_fade_86         1, 3, 1
    wait_fade_87           3
    flag_goto_47           L00BC, 0x9A, 1
    flag_clear_46          0x9A
    flag_clear_46          0x75
    spawn_file_slot_23     0, 0xC, 0x8000000
    branch5_5              L00E0
L00BC:
    if_var_goto_21         L00D0, 1, 0
    op198
L00D0:
    spawn_file_slot_23     0, 0xE, 0x8000000
L00E0:
    op27                   0
    goto_10                L0044
L00F0:
    op88                   3, 0
    op183
L0100:
    op88                   3, 0x1F
    draw_68                1, 0, 0x86, 0
    draw_68                0, 1, 0x87, 0
    spawn_slot_22          1, L02F8
    screen_fade_86         2, 3, 0x10
    wait_fade_87           3
    op41                   1
L0160:
    op13                   L0184, 0xFFF
    sound_play_43          1
    sound_wait_44          1
    branch2_2              L01C4
L0184:
    touch_112              L01B4, 0, 0, 0x100, 0xC0
    sound_play_43          1
    sound_wait_44          1
    branch2_2              L01C4
L01B4:
    wait_frames_11         0
    jump_1                 L0160
L01C4:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op26                   1
    draw_68                0, 1, -1, 0
    draw_68                0, 1, 0x88, 0
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
L0224:
    op13                   L0248, 1
    sound_play_43          1
    sound_wait_44          1
    branch2_2              L0288
L0248:
    touch_112              L0278, 0xA6, 0xA0, 0x100, 0xB6
    sound_play_43          1
    sound_wait_44          1
    branch2_2              L0288
L0278:
    wait_frames_11         0
    jump_1                 L0224
L0288:
    nop_190
    exit_0
L0290:
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    draw_68                1, 0, -1, 0
    draw_68                0, 1, -1, 0
    op41                   -1
    spawn_file_slot_23     0, 0x15A, 0x8000000
    op27                   0
    goto_10                L0100
L02F8:
    obj_create_59          0, 0xBCF, 0, 0x80, 0x70, 0, 0, 0x3C, 0, 1
L0324:
    wait_frames_11         0
    jump_1                 L0324
L0334:
    exit_0
.data
