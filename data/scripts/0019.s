; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x7D60, 0x7E70, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op50                   0, 0x17, 0, 0
    op41                   0x16
    op69                   L4CB8
    flag_goto_47           L006C, 0x48D, 0
    flag_goto_47           L006C, 0x44E, 1
    call_6                 L0074
L006C:
    goto_10                L4BF0
L0074:
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x75, 0, 9, 0x181, 3, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6E, 0, 0xA, 0x184, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6F, 0, 0xB, 0x183, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x70, 0, 0xC, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x82, 0, 0xD, 0x196, 1, 0, 7, 2, 0, 0, 0
    op75                   0xD, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xD, 0
    actor_spawn_53         0x87, 0, 0xE, 0x185, 5, 0, 7, 2, 0, 0, 0
    op75                   0xE, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xE, 0
    actor_spawn_53         0x80, 0, 0xF, 0x186, 5, 0, 7, 2, 0, 0, 0
    op75                   0xF, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xF, 0
    op19                   0, 0
    op19                   1, 0
    op19                   2, 0
    op19                   3, 0
    op19                   4, 0
    op19                   6, 0
    op19                   7, 0
    spawn_slot_22          0, L3DA4
    spawn_slot_22          7, L4BA0
    spawn_slot_22          2, L4054
    flag_set_45            0x48D
    op58
    camera_set_72          0, 0, 0, 0
    draw_68                1, 3, 9, 0
    draw_68                1, 2, 0xA, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x183, 0x19
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x1A
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_place_77         8, -1, 0x73, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x74, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0x1B
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x1C
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x1D
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     9, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0x1E
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    op81                   8, 2, 0
    op81                   0xA, 2, 0
    op81                   0xB, 2, 0
    op81                   0xC, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x1F
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x20
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    op81                   8, 6, 0
    op81                   0xA, 6, 0
    op81                   0xC, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    op82                   0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x21
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x183, 0x22
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x23
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x24
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x25
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     9, 1, 3, 0
    op81                   9, 2, 0
    sound_play_43          0x6A
    op82                   9, 0
    actor_set_frame_79     8, 0x30, -1, 0
    actor_set_frame_79     0xA, 0x2B, -1, 0
    actor_set_frame_79     0xB, 0x2B, -1, 0
    wait_frames_11         0x78
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x26
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x27
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    op41                   -1
    op19                   0, 1
    op81                   0xC, 4, 0
    sound_play_43          0x6A
    op82                   0xC, 0
    wait_frames_11         0x3C
    actor_set_pose_114     0xC, 1, 5, 0
    wait_frames_11         0x3C
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x28
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xA, 1, 5, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_pose_114     0xC, 1, 5, 0
    op19                   0, 1
    op81                   8, 4, 0
    op81                   9, 4, 0
    op81                   0xA, 4, 0
    op81                   0xB, 4, 0
    op81                   0xC, 4, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    wait_frames_11         0x3C
    op41                   0x32
    op75                   0xD, 0x1E, 0x40, 0x98, 0, 0
    actor_set_frame_79     0xD, 0x28, -1, 0
    wait_actor_idle_78     0xD, 0
    wait_frames_11         0x1E
    actor_place_77         0xD, 0x28, 0x83, 0x4CD, 0
    actor_set_frame_79     0xD, 0x28, -1, 0
    wait_actor_idle_78     0xD, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xD, 0x29, -1, 0
    op80                   0xD, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xD, 0x2A, -1, 0
    op80                   0xD, 0
    wait_frames_11         0x3C
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    op81                   0xB, 0, 0
    op81                   0xC, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x29
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x2A
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x2B
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x181, 0x2C
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xC, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x182, 0x2D
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_place_77         0xD, -1, 0x72, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 5, 0
    say_93                 0xA, 0x184, 0x2E
    textbox_close_92
    actor_set_pose_114     0xA, 1, 5, 0
    actor_place_77         0xA, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 7, 0
    actor_set_frame_79     0xD, 0x2A, -1, 0
    op80                   0xD, 0
    op81                   0xB, 5, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x183, 0x2F
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    actor_place_77         0xB, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    op81                   0xB, 5, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    actor_place_77         0xC, -1, 0x6F, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x30
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x196, 0x31
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    op81                   0xB, 0, 0
    op81                   0xC, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x32
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x196, 0x33
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 5, 0
    say_93                 0xC, 0x182, 0x34
    textbox_close_92
    actor_set_pose_114     0xC, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x196, 0x35
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x183, 0x36
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x196, 0x37
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x183, 0x38
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_frame_79     0xD, 0x2B, -1, 0
    op80                   0xD, 0
    wait_frames_11         0x3C
    actor_set_pose_114     0xD, 3, 1, 0
    sound_play_43          0x60
    sound_wait_44          0x60
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    op81                   0xB, 0, 0
    op81                   0xC, 0, 0
    op81                   0xD, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    op82                   0xD, 0
    actor_place_77         0xB, -1, 0x6A, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_place_77         0xD, -1, 0x84, 0x1000, 0
    actor_place_77         8, -1, 0x72, 0x1000, 0
    actor_place_77         9, -1, 0x74, 0x1000, 0
    actor_place_77         0xC, -1, 0x6D, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    wait_actor_idle_78     8, 0
    wait_actor_idle_78     9, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     0xC, 1, 7, 0
    op41                   -1
    op19                   2, 1
    wait_frames_11         0x78
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x184, 0x39
    textbox_close_92
    actor_set_pose_114     0xA, 1, 7, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xA, 0, 0
    op81                   0xB, 0, 0
    op81                   0xC, 0, 0
    op81                   0xD, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    op82                   0xD, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x3A
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     0xD, 3, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x196, 0x3B
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xD, 3, 7, 0
    op41                   0x2D
    op75                   0xE, 5, 0x50, 0x50, 0, 0
    wait_actor_idle_78     0xE, 0
    actor_set_frame_79     0xE, 6, -1, 0
    actor_place_77         0xE, -1, 0x7D, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    actor_set_pose_114     0xE, 1, 1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xB, 0, 0
    op81                   0xC, 0, 0
    op81                   0xD, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xB, 0
    op82                   0xC, 0
    op82                   0xD, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x183, 0x3C
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    actor_set_pose_114     0xB, 1, 3, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 1, 3, 0
    actor_place_77         0xA, -1, 0x65, 0x2000, 0
    wait_frames_11         0xF
    actor_place_77         0xB, -1, 0x66, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    op83                   0xA, 0
    wait_actor_idle_78     0xB, 0
    op83                   0xB, 0
    wait_frames_11         0x14
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 1, 0
    say_93                 0xE, 0x185, 0x3D
    textbox_close_92
    actor_set_pose_114     0xE, 1, 1, 0
    op75                   0xF, 5, 0x50, 0x50, 0, 0
    wait_actor_idle_78     0xF, 0
    actor_place_77         0xF, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0xF, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, 5, 0
    say_93                 0xF, 0x186, 0x3E
    textbox_close_92
    actor_set_pose_114     0xF, 1, 5, 0
    actor_set_frame_79     0xE, 0x28, -1, 0
    op80                   0xE, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 1, 0
    say_93                 0xE, 0x185, 0x3F
    actor_set_pose_114     0xF, 1, 1, 0
    say_93                 0xE, 0x185, 0x40
    textbox_close_92
    actor_set_pose_114     0xE, 1, 1, 0
    op81                   0xD, 4, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x196, 0x41
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    op81                   0xE, 1, 0
    op81                   0xF, 1, 0
    sound_play_43          0x6A
    op82                   0xE, 0
    op82                   0xF, 0
    actor_set_pose_114     0xF, 1, 5, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, 5, 0
    say_93                 0xF, 0x186, 0x42
    textbox_close_92
    actor_set_pose_114     0xF, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 1, 0
    say_93                 0xE, 0x185, 0x43
    textbox_close_92
    actor_set_pose_114     0xE, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, 5, 0
    say_93                 0xF, 0x186, 0x44
    textbox_close_92
    actor_set_pose_114     0xF, 1, 7, 0
    actor_place_77         0xF, -1, 0x78, 0x1000, 0
    wait_actor_idle_78     0xF, 0
    op75                   0xF, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xF, 0
    wait_frames_11         0x3C
    actor_spawn_53         0x78, 0, 0xA, 0x199, 5, 0, 7, 2, 0, 0, 0
    actor_set_frame_79     0xA, 0x16, -1, 0
    op81                   8, 0, 0
    op81                   9, 0, 0
    op81                   0xC, 0, 0
    op81                   0xD, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   9, 0
    op82                   0xC, 0
    op82                   0xD, 0
    actor_place_77         0xA, -1, 0x7C, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x80, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x45
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x46
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_place_77         9, -1, 0x73, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_set_pose_114     0xC, 1, 5, 0
    actor_place_77         9, -1, 0x66, 0x2000, 0
    actor_place_77         0xC, -1, 0x64, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    op75                   0xC, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     9, 0
    op75                   9, 0, -32, -32, 0, 0
    wait_actor_idle_78     9, 0
    op83                   0xC, 0
    actor_spawn_53         0x78, 0, 0xB, 0x187, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xB, 1, 5, 0
    actor_place_77         0xB, -1, 0x7B, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    op75                   0xF, 5, 0x50, 0x50, 0, 0
    wait_actor_idle_78     0xF, 0
    actor_place_77         0xF, -1, 0x79, 0x1000, 0
    wait_actor_idle_78     0xF, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x187, 0x47
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 1, 0
    say_93                 0xE, 0x185, 0x48
    textbox_close_92
    actor_set_pose_114     0xE, 1, 1, 0
    op81                   0xB, 1, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x187, 0x49
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x187, 0x4A
    textbox_close_92
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xE, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x185, 0x4B
    textbox_close_92
    actor_set_pose_114     0xE, 1, 3, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xA, 4, 7, 0
    say_93                 0xA, 0x199, 0x4C
    textbox_close_92
    actor_set_pose_114     0xA, 3, 7, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 1, 0
    say_93                 0xD, 0x196, 0x4D
    textbox_close_92
    actor_set_pose_114     0xD, 3, 1, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         0xD, -1, 0x85, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x86, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x196, 0x4E
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    op81                   0xE, 0, 0
    op81                   0xF, 0, 0
    op81                   0xB, 0, 0
    op81                   0xA, 0, 0
    sound_play_43          0x6A
    op82                   0xE, 0
    op82                   0xF, 0
    op82                   0xB, 0
    op82                   0xA, 0
    actor_set_pose_114     0xE, 1, 3, 0
    actor_set_pose_114     0xF, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xA, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, 3, 0
    say_93                 0xF, 0x186, 0x4F
    textbox_close_92
    actor_set_pose_114     0xF, 1, 3, 0
    actor_place_77         0xA, -1, 0x77, 0x1000, 0
    actor_place_77         0xE, -1, 0x7E, 0x1000, 0
    actor_place_77         0xB, -1, 0x7C, 0x1000, 0
    actor_place_77         0xF, -1, 0x7A, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xE, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xF, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xF, 1, 3, 0
    actor_place_77         0xE, -1, 0x7F, 0x1000, 0
    wait_actor_idle_78     0xE, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x196, 0x50
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x185, 0x51
    textbox_close_92
    actor_set_pose_114     0xE, 1, 3, 0
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x52
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    op81                   8, 6, 0
    sound_play_43          0x6A
    op82                   8, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x185, 0x53
    textbox_close_92
    actor_set_pose_114     0xE, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x54
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    op81                   8, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
L2894:
    msg_setup_110          1, 6, 1, 0x56, 0x57, 0x56, 0x55
    if_var_goto_21         L28CC, 6, 0
    branch2_2              L2930
L28CC:
    if_var_goto_21         L2928, 6, 1
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x58
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
L2928:
    jump_1                 L2894
L2930:
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    flag_set_45            0xC8
    scan_rate_set_142      0x4D, 0x64
    give_digimon_143       0x4D, 1
    op145
    op157                  0x64
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x59
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_frame_79     8, 0x2B, -1, 0
    op80                   8, 0
    wait_frames_11         0x3C
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_frame_79     8, 0x32, -1, 0
    actor_set_frame_79     0xD, 0x2C, -1, 0
    wait_frames_11         0x5A
    sound_play_43          0xA
    op97
    op105
    op101                  -1, -1, 0, -1, -1
    op103                  0x27
    op104                  0
    op102                  8
    op102                  0x10
    op102                  0x40
    op153                  3, 0
    encounter_start_96
    draw_68                1, 3, 9, 0
    draw_68                1, 2, 0xA, 0
    spawn_slot_22          0, L3DA4
    spawn_slot_22          1, L3E44
    spawn_slot_22          2, L4054
    op19                   2, 3
    op98
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     0xA, 3, 3, 0
    actor_set_frame_79     0xA, 0x28, -1, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    flag_set_45            0x48E
    op138
    wait_frames_11         0x28
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x5A
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    actor_set_frame_79     8, 0x31, 3, 0
    op80                   8, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x185, 0x5B
    textbox_close_92
    actor_set_pose_114     0xE, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x187, 0x5C
    textbox_close_92
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xF, 4, 3, 0
    say_93                 0xF, 0x186, 0x5D
    textbox_close_92
    actor_set_pose_114     0xF, 1, 3, 0
    actor_set_pose_114     0xF, 1, 1, 0
    actor_place_77         0xF, -1, 0x7A, 0x2000, 0
    wait_actor_idle_78     0xF, 0
    actor_place_77         0xF, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0xF, 0
    op75                   0xF, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xF, 0
    op83                   0xF, 0
    wait_frames_11         0x28
    op75                   9, 7, 0xE0, 0xB7, 0, 0
    wait_actor_idle_78     9, 0
    wait_frames_11         0x1E
    actor_place_77         9, -1, 0x6D, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x5E
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         9, -1, 0x8C, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x84, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x5F
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x196, 0x60
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    op81                   0xE, 3, 0
    sound_play_43          0x6A
    op82                   0xE, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x185, 0x61
    textbox_close_92
    actor_set_pose_114     0xE, 1, 3, 0
    actor_set_frame_79     0xB, 0x28, -1, 0
    op80                   0xB, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, 3, 0
    say_93                 0xB, 0x187, 0x62
    textbox_close_92
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xB, 1, 7, 0
    actor_place_77         0xB, -1, 0x7C, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    op75                   0xB, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xB, 0
    op83                   0xB, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xE, 4, 3, 0
    say_93                 0xE, 0x185, 0x63
    textbox_close_92
    actor_set_pose_114     0xE, 1, 3, 0
    actor_set_pose_114     0xE, 1, 7, 0
    actor_place_77         0xE, -1, 0x7E, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    actor_place_77         0xE, -1, 0x78, 0x2000, 0
    wait_actor_idle_78     0xE, 0
    op75                   0xE, 0, -32, -32, 0, 0
    wait_actor_idle_78     0xE, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x181, 0x64
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    op81                   9, 0, 0
    sound_play_43          0x6A
    op82                   9, 0
    actor_place_77         9, -1, 0x87, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x80, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 3, 0
    actor_place_77         9, -1, 0x88, 0x1000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0x65
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    op81                   8, 2, 0
    op81                   0xD, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xD, 0
    actor_spawn_53         0x64, 0, 0xC, 0x182, 7, 0, 7, 2, 0, 0, 0
    actor_place_77         0xC, -1, 0x6D, 0x1000, 0
    wait_frames_11         0xF
    actor_spawn_53         0x66, 0, 0xF, 0x184, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x65, 0, 0xB, 0x183, 7, 0, 7, 2, 0, 0, 0
    actor_place_77         0xF, -1, 0x69, 0x1000, 0
    actor_place_77         0xB, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     0xA, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_set_frame_79     8, 4, -1, 0
    actor_place_77         0xD, -1, 0x8B, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x74, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xC, 4, 7, 0
    say_93                 0xC, 0x182, 0x66
    textbox_close_92
    actor_set_pose_114     0xC, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xF, 4, 7, 0
    say_93                 0xF, 0x184, 0x67
    textbox_close_92
    actor_set_pose_114     0xF, 1, 7, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x68
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x183, 0x69
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 3, 0
    say_93                 0xD, 0x196, 0x6A
    textbox_close_92
    actor_set_pose_114     0xD, 3, 3, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x183, 0x6B
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    actor_place_77         0xB, -1, 0x89, 0x2000, 0
    wait_frames_11         0xF
    actor_place_77         0xF, -1, 0x8A, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 1, 0
    wait_actor_idle_78     0xF, 0
    actor_set_pose_114     0xF, 1, 5, 0
    actor_place_77         0xC, -1, 0x8C, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x84, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 7, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_set_pose_114     0xD, 3, 7, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xF, 4, 5, 0
    say_93                 0xF, 0x184, 0x6C
    textbox_close_92
    actor_set_pose_114     0xF, 1, 5, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xB, 4, 1, 0
    say_93                 0xB, 0x183, 0x6D
    textbox_close_92
    actor_set_pose_114     0xB, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 3, 0
    say_93                 9, 0x181, 0x6E
    textbox_close_92
    actor_set_pose_114     9, 1, 3, 0
    sound_play_43          0x60
    sound_wait_44          0x60
    op81                   8, 0, 0
    op81                   0xD, 0, 0
    op81                   0xC, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xD, 0
    op82                   0xC, 0
    actor_place_77         0xC, -1, 0x8D, 0x1000, 0
    actor_place_77         8, -1, 0x8D, 0x1000, 0
    actor_place_77         0xD, -1, 0x8D, 0x1000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x8F, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x8E, 0x1000, 0
    wait_actor_idle_78     0xD, 0
    wait_actor_idle_78     0xC, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     0xD, 3, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    op19                   1, 1
    wait_frames_11         0x384
    spawn_slot_22          3, L4148
    spawn_slot_22          6, L42B0
    wait_frames_11         0x3C
    op83                   9, 0
    op83                   0xA, 0
    op83                   0xB, 0
    op83                   0xF, 0
    spawn_slot_22          4, L4224
    wait_frames_11         0x3C
    op81                   8, 0, 0
    sound_play_43          0x6A
    op82                   8, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xC, 4, 1, 0
    say_93                 0xC, 0x182, 0x6F
    textbox_close_92
    actor_set_pose_114     0xC, 1, 1, 0
    actor_place_77         0xC, -1, 0x77, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    op83                   0xC, 0
    spawn_slot_22          4, L4224
    wait_frames_11         0x28
    actor_set_pose_114     0xD, 3, 7, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xD, 4, 7, 0
    say_93                 0xD, 0x196, 0x70
    textbox_close_92
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_frame_79     8, 0x29, -1, 0
    op80                   8, 0
    actor_set_pose_114     0xD, 3, 7, 0
    actor_set_pose_114     8, 1, 7, 0
    wait_frames_11         0x1E
    actor_place_77         0xD, -1, 0x82, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x90, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    actor_place_77         0xD, -1, 0x77, 0x2000, 0
    wait_actor_idle_78     0xD, 0
    op83                   0xD, 0
    spawn_slot_22          4, L4224
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x8F, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x77, 0x2000, 0
    wait_actor_idle_78     8, 0
    op83                   8, 0
    spawn_slot_22          4, L4224
    wait_frames_11         0x28
    op19                   3, 2
    op19                   6, 2
    wait_frames_11         0x60
    wait_frames_11         0x3C
    op19                   1, 5
    wait_frames_11         0x78
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    draw_68                1, 3, -1, 0
    draw_68                1, 2, -1, 0
    sound_play_43          0x277B
    op26                   0
    op26                   1
    op26                   2
    op26                   3
    op26                   4
    op26                   5
    op26                   6
    op26                   7
    op41                   -1
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
    ret_7
L3DA4:
    obj_create_59          0, 0x9DE, 0, 0x30, 0x9C, 0, 0, 0xC, 1, 0
L3DD0:
    op29                   0, 0
    if_var_goto_21         L3DF4, 0, 0
    wait_frames_11         0
L3DF4:
    if_var_goto_21         L3E38, 0, 1
    op60                   1, 2
    sound_play_43          0x5F
    op61
    sound_wait_44          0x5F
    op28                   0, 0
    wait_frames_11         0
L3E38:
    jump_1                 L3DD0
L3E40:
    exit_0
L3E44:
    obj_create_59          0, 0x9DA, 0, 0x80, 0x60, 3, 0, 0xA, 1, 0
L3E70:
    op29                   1, 1
    if_var_goto_21         L3E94, 1, 0
    wait_frames_11         0
L3E94:
    if_var_goto_21         L3F30, 1, 1
    sound_play_43          0x62
    op60                   5, 1
    op61
    sound_play_43          0x63
    op60                   1, 0
    sound_wait_44          0x63
    sound_play_43          0x6B
    op63                   0x90, 0x68, 0x333
    op65
    op63                   0x90, 0x58, 0x333
    op65
    op63                   0x60, 0x70, 0x333
    op65
    op28                   1, 2
    wait_frames_11         0
L3F30:
    if_var_goto_21         L3F54, 1, 2
    wait_frames_11         0
    op28                   1, 3
L3F54:
    if_var_goto_21         L3FFC, 1, 3
    op63                   0x50, 0x50, 0x333
    op65
    sound_play_43          0x277B
    sound_play_43          0x68
    wait_frames_11         0x1E
    op60                   4, 1
    wait_frames_11         8
    op60                   2, 1
    wait_frames_11         0x14
    op60                   6, 1
    op61
    op60                   3, 0
    op63                   0x50, 0x40, 0x333
    op65
    op28                   1, 4
    wait_frames_11         0
L3FFC:
    if_var_goto_21         L4014, 1, 4
    wait_frames_11         0
L4014:
    if_var_goto_21         L4048, 1, 5
    sound_play_43          0x6B
    op63                   0x48, 0x20, 0x333
    op65
    wait_frames_11         0
L4048:
    jump_1                 L3E70
L4050:
    exit_0
L4054:
    obj_create_59          0, 0x9DB, 0, 0x60, 0x38, 7, 0, 0x1E, 2, 0
L4080:
    op29                   2, 2
    if_var_goto_21         L40A4, 2, 0
    wait_frames_11         0
L40A4:
    if_var_goto_21         L40F0, 2, 1
    op60                   1, 1
    sound_play_43          0x61
    op61
    op28                   2, 2
    op60                   2, 1
    op61
    wait_frames_11         0
L40F0:
    if_var_goto_21         L4108, 2, 2
    wait_frames_11         0
L4108:
    if_var_goto_21         L413C, 2, 3
    op60                   2, 1
    op61
    op28                   2, 2
    wait_frames_11         0
L413C:
    jump_1                 L4080
L4144:
    exit_0
L4148:
    wait_frames_11         3
    obj_create_59          0, 0x9D6, 0, 0x50, 0x70, 5, 0, 0x14, 2, 0
    op61
    op60                   1, 0
    op19                   0, 0
L4198:
    op29                   3, 3
    op29                   4, 4
    if_var_goto_21         L41D8, 3, 0
    op60                   1, 0
    op28                   3, 1
L41D8:
    if_var_goto_21         L41E8, 3, 1
L41E8:
    if_var_goto_21         L4210, 3, 2
    op60                   2, 1
    op61
    branch2_2              L4220
L4210:
    wait_frames_11         0
    jump_1                 L4198
L4220:
    exit_0
L4224:
    obj_create_59          0, 0x9D5, 0, 0x50, 0x70, 6, 0, 0xF, 1, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4264:
    op19                   0, 0x168
L4270:
    op15                   0
    if_var_goto_21         L429C, 0, 0x17C
    sound_play_43          0x5E
    op19                   0, 0
L429C:
    wait_frames_11         0
    jump_1                 L4270
L42AC:
    exit_0
L42B0:
    op107                  0x15
    op34                   0, 2, 0x3D, 0x50, 0x28
L42D0:
    op29                   6, 6
    if_var_goto_21         L4640, 6, 0
    sound_play_43          0x64
    draw_89                0, 1, 0x15, 8, 0xC, 8, 4, 8, 8, 7
    wait_frames_11         2
    draw_89                0, 1, 0x15, 8, 0x10, 8, 4, 8, 8, 7
    wait_frames_11         2
    draw_89                0, 1, 0x15, 8, 0x14, 8, 4, 8, 8, 7
    wait_frames_11         2
    draw_89                0, 1, 0x15, 8, 0x18, 8, 4, 8, 8, 7
    wait_frames_11         2
    draw_89                0, 1, 0x15, 8, 0x1C, 8, 4, 8, 8, 7
    wait_frames_11         2
    draw_89                0, 1, 0x15, 8, 0, 0x10, 4, 8, 8, 7
    wait_frames_11         2
    draw_89                0, 1, 0x15, 8, 4, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    draw_89                0, 1, 0x15, 8, 8, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    draw_89                0, 1, 0x15, 8, 0xC, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    draw_89                0, 1, 0x15, 8, 0x10, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    draw_89                0, 1, 0x15, 8, 0x14, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    draw_89                0, 1, 0x15, 8, 0x18, 0x10, 4, 8, 8, 7
    wait_frames_11         4
    draw_89                0, 1, 0x15, 8, 0x1C, 0x10, 4, 8, 8, 7
    wait_frames_11         4
    draw_89                0, 1, 0x15, 8, 0, 0x18, 4, 8, 8, 7
    wait_frames_11         4
    draw_89                0, 1, 0x15, 8, 4, 0x18, 4, 8, 8, 7
    wait_frames_11         4
    draw_89                0, 1, 0x15, 8, 8, 0x18, 4, 8, 8, 7
    wait_frames_11         4
    op28                   6, 1
L4640:
    if_var_goto_21         L47F0, 6, 1
    draw_89                0, 1, 0x15, 8, 0xC, 0, 4, 8, 8, 7
    wait_frames_11         0xC
    draw_89                0, 1, 0x15, 8, 0x10, 0, 4, 8, 8, 7
    wait_frames_11         0xC
    draw_89                0, 1, 0x15, 8, 0x14, 0, 4, 8, 8, 7
    wait_frames_11         0xC
    draw_89                0, 1, 0x15, 8, 0x18, 0, 4, 8, 8, 7
    wait_frames_11         0xC
    draw_89                0, 1, 0x15, 8, 0x1C, 0, 4, 8, 8, 7
    wait_frames_11         0xC
    draw_89                0, 1, 0x15, 8, 0, 8, 4, 8, 8, 7
    wait_frames_11         0xC
    draw_89                0, 1, 0x15, 8, 4, 8, 4, 8, 8, 7
    wait_frames_11         0xC
    draw_89                0, 1, 0x15, 8, 8, 8, 4, 8, 8, 7
    wait_frames_11         0xC
L47F0:
    if_var_goto_21         L4B8C, 6, 2
    sound_play_43          0x64
    draw_89                0, 1, 0x15, 8, 8, 0x18, 4, 8, 8, 7
    wait_frames_11         4
    draw_89                0, 1, 0x15, 8, 4, 0x18, 4, 8, 8, 7
    wait_frames_11         4
    draw_89                0, 1, 0x15, 8, 0, 0x18, 4, 8, 8, 7
    wait_frames_11         4
    draw_89                0, 1, 0x15, 8, 0x1C, 0x10, 4, 8, 8, 7
    wait_frames_11         4
    draw_89                0, 1, 0x15, 8, 0x18, 0x10, 4, 8, 8, 7
    wait_frames_11         4
    draw_89                0, 1, 0x15, 8, 0x14, 0x10, 4, 8, 8, 7
    wait_frames_11         4
    draw_89                0, 1, 0x15, 8, 0x10, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    draw_89                0, 1, 0x15, 8, 0xC, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    draw_89                0, 1, 0x15, 8, 8, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    draw_89                0, 1, 0x15, 8, 4, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    draw_89                0, 1, 0x15, 8, 0, 0x10, 4, 8, 8, 7
    wait_frames_11         3
    draw_89                0, 1, 0x15, 8, 0x1C, 8, 4, 8, 8, 7
    wait_frames_11         2
    draw_89                0, 1, 0x15, 8, 0x18, 8, 4, 8, 8, 7
    wait_frames_11         2
    draw_89                0, 1, 0x15, 8, 0x14, 8, 4, 8, 8, 7
    wait_frames_11         2
    draw_89                0, 1, 0x15, 8, 0x10, 8, 4, 8, 8, 7
    wait_frames_11         2
    draw_89                0, 1, 0x15, 8, 0xC, 8, 4, 8, 8, 7
    wait_frames_11         2
    draw_89                0, 1, -1, 0, 0, 0, 4, 8, 8, 7
    op108                  0x15
    op35                   0
    branch2_2              L4B9C
L4B8C:
    wait_frames_11         0
    jump_1                 L42D0
L4B9C:
    exit_0
L4BA0:
    obj_create_59          0, 0x9DA, 0, 0x80, 0x60, 3, 0, 0xA, 2, 0
L4BCC:
    if_var_goto_21         L4BE4, 1, 0
    wait_frames_11         0
L4BE4:
    jump_1                 L4BCC
L4BEC:
    exit_0
L4BF0:
    op158
    op153                  0, 0
    op176
    op57
L4C08:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L4CA8, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L4C88, 0, 0
    op175                  1
    branch5_5              L4C90
L4C88:
    op175                  0
L4C90:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L4CA8:
    wait_frames_11         0
    jump_1                 L4C08
L4CB8:
    set_handler_55         L4CC4
    exit_0
L4CC4:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L4D08, 0x77, 1
    goto_10                L4D18
L4D08:
    op57
    set_handler_55         0
    ret_7
L4D18:
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    op71                   0, 0
    spawn_slot_22          0, L7D0C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L4E40
    flag_goto_47           L4E18, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L4E18:
    flag_goto_47           L4E40, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L4E40:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L4E5C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L4E90:
    set_handler_55         L4E9C
    exit_0
L4E9C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L542C, 0x65, 1
    draw_68                1, 0, 0x10, 0
    op126
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x18, 0, 0
    op132                  0, 0, 0x17B, 1, 0, 7, 2
    actor_set_frame_79     0, 0x35, -1, 0
    actor_show_134         0, 0, 0
    screen_fade_86         0, 1, 0x10
    spawn_task_109
    wait_frames_11         0x1E
    sound_play_43          0x8A
    sound_wait_44          0x8A
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x16, 0, 1
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x14, 0, 2
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x12, 0, 3
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0x10, 0, 4
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0xE, 0, 5
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0xC, 0, 6
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 0xA, 0, 7
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 8, 0, 8
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 6, 0, 9
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 4, 0, 0xA
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    draw_89                0, 0, -1, 0, 0, 0, 0x20, 2, 0, 0xB
    wait_frames_11         4
    draw_68                0, 0, 0x12, 0xF
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    draw_68                0, 0, -1, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    draw_68                1, 0, -1, 0
    flag_set_45            0x68
    flag_goto_47           L5364, 0x577, 1
    flag_goto_47           L5364, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L5364:
    flag_goto_47           L5404, 0x453, 0
    flag_goto_47           L539C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L539C:
    flag_goto_47           L53C4, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L53C4:
    flag_goto_47           L53EC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L53EC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L5404:
    flag_goto_47           L542C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L542C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L5450:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L553C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L553C:
    if_var_goto_21         L5578, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5578:
    if_var_goto_21         L5670, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L6694
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L619C
L5670:
    set_handler_55         0
    ret_7
L567C:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L5768, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5768:
    if_var_goto_21         L5938, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    obj_create_59          0, 0x9D9, 0, 0x1F2, 0x28, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F
    op63                   0x170, 0x6A, 0x2000
    op60                   1, 1
    op65
    op60                   0, 0
    sound_play_43          0x277F
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L66D4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5908, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L58E0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L58E0:
    flag_goto_47           L5908, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5908:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L619C
L5938:
    set_handler_55         0
    ret_7
L5944:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L5A30, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5A30:
    if_var_goto_21         L5C00, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    obj_create_59          0, 0x9D9, 0, 0x140, 0x10, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F
    op63                   0x92, 0x6A, 0x2000
    op60                   1, 1
    op65
    op60                   0, 0
    sound_play_43          0x277F
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L6714
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5BD0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5BA8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5BA8:
    flag_goto_47           L5BD0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5BD0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L619C
L5C00:
    set_handler_55         0
    ret_7
L5C0C:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L5CF8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5CF8:
    if_var_goto_21         L5EC8, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    obj_create_59          0, 0x9D9, 0, 0x1E6, 0x18, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F
    op63                   0x150, 0x6A, 0x2000
    op60                   1, 1
    op65
    op60                   0, 0
    sound_play_43          0x277F
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L6754
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L5E98, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L5E70, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L5E70:
    flag_goto_47           L5E98, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L5E98:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L619C
L5EC8:
    set_handler_55         0
    ret_7
L5ED4:
    op58
    op19                   0, 0
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0xC8, 0x1000, 0
    wait_actor_idle_78     0, 0
    spawn_task_119         0
    if_var_goto_21         L5FC0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L5FC0:
    if_var_goto_21         L6190, 0x5000, -1
    actor_spawn_53         0xC8, 0, 8, 0x17B, 1, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    obj_create_59          0, 0x9D9, 0, 0x1C0, 0x30, 0xE, 0, 0x48, 2, 0
    sound_play_43          0x6F
    op63                   0x150, 0x6A, 0x2000
    op60                   1, 1
    op65
    op60                   0, 0
    sound_play_43          0x277F
    wait_frames_11         0xF
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    spawn_slot_22          0, L6754
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L6160, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L6138, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6138:
    flag_goto_47           L6160, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L6160:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L619C
L6190:
    set_handler_55         0
    ret_7
L619C:
    op19                   1, 0
    op97
    if_var_goto_21         L61D4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L61D4:
    if_var_goto_21         L61FC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L61FC:
    op153                  0, 0
    if_var_goto_21         L6248, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L6248:
    if_var_goto_21         L62A8, 1, 0
    flag_goto_47           L6280, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L6280:
    flag_goto_47           L62A8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L62A8:
    if_var_goto_21         L62D0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L62D0:
    if_var_goto_21         L62F8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L62F8:
    if_var_goto_21         L6320, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L6320:
    if_var_goto_21         L6348, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L6348:
    if_var_goto_21         L6370, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L6370:
    if_var_goto_21         L6398, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L6398:
    if_var_goto_21         L63C0, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L63C0:
    if_var_goto_21         L63E8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L63E8:
    if_var_goto_21         L6410, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L6410:
    if_var_goto_21         L6438, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L6438:
    if_var_goto_21         L6460, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L6460:
    if_var_goto_21         L6488, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L6488:
    if_var_goto_21         L64B0, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L64B0:
    if_var_goto_21         L64D8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L64D8:
    if_var_goto_21         L6500, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L6500:
    if_var_goto_21         L6528, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L6528:
    if_var_goto_21         L6550, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L6550:
    if_var_goto_21         L6578, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L6578:
    if_var_goto_21         L65A0, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L65A0:
    if_var_goto_21         L65C8, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L65C8:
    if_var_goto_21         L65F0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L65F0:
    if_var_goto_21         L6618, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L6618:
    if_var_goto_21         L6640, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L6640:
    if_var_goto_21         L6668, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L6668:
    if_var_goto_21         L6690, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L6690:
    ret_7
L6694:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L66D4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6714:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6754:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L6794:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L686C:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L6944:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L6A1C:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L6AF4:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -32, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L6BCC:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x20, 0x800, 0
    actor_set_frame_79     0, 0x28, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L6CA4:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -64, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L6D7C:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x40, 0x800, 0
    actor_set_frame_79     0, 0x29, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L6E54:
    actor_move_rel_76      0, -1, 8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x2A, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 1, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L6F2C:
    actor_move_rel_76      0, -1, 8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, 0x18, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L7004:
    actor_move_rel_76      0, -1, -8, -4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, -48, 0x800, 0
    actor_set_frame_79     0, 0x2B, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, -12, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 7, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L70DC:
    actor_move_rel_76      0, -1, -8, 4, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 0
    actor_move_rel_76      0, -1, 0, 0x30, 0x800, 0
    actor_set_frame_79     0, 0x2A, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    actor_move_rel_76      0, -1, -24, 0xC, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 5, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L71B4:
    actor_set_pose_114     0, 1, 3, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0, 0x2C, -1, 0
    op80                   0, 0
    actor_show_134         0, 0, 0
    sound_play_43          0x1C
    actor_move_rel_76      0, -1, 8, -4, 0x2000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 8, 4, 0x2000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 0, 0x38, 0x3000, 0
    actor_set_frame_79     0, 0x31, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    sound_play_43          0x72
    actor_set_frame_79     0, 0x2F, 1, 0
    op80                   0, 0
    actor_move_rel_76      0, -1, 0x10, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L7348:
    actor_set_pose_114     0, 1, 5, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0, 0x2D, -1, 0
    op80                   0, 0
    actor_show_134         0, 0, 0
    sound_play_43          0x1C
    actor_move_rel_76      0, -1, -8, -4, 0x2000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, -8, 4, 0x2000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_move_rel_76      0, -1, 0, 0x38, 0x3000, 0
    actor_set_frame_79     0, 0x32, -1, 0
    wait_actor_idle_78     0, 0
    actor_show_134         0, 0, 1
    sound_play_43          0x72
    actor_set_frame_79     0, 0x30, 1, 0
    op80                   0, 0
    actor_move_rel_76      0, -1, -16, 8, 0x1000, 0
    wait_actor_idle_78     0, 0
    op132                  0, 0, -1, 3, 0, 7, 2
    party_actors_place_125
    op57
    ret_7
L74DC:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x384, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L75D8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L75D8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L7614:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x385, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    spawn_slot_22          0, L7710
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L7710:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L774C:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x384, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         5
    spawn_slot_22          0, L79B4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L79B4:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L79F0:
    op58
    op129
    actor_move_to_part_127 1, -1, 0, 0x1333, 0
    actor_move_to_part_127 2, -1, 0, 0x1333, 0
    actor_move_to_part_127 3, -1, 0, 0x1333, 0
    wait_actor_idle_78     1, 0
    wait_actor_idle_78     2, 0
    wait_actor_idle_78     3, 0
    op126
    actor_place_77         0, -1, 0x385, 0x1000, 0
    wait_actor_idle_78     0, 0
    actor_set_pose_114     0, 1, 4, 0
    camera_look_at_74      0, 0, 0, 0x1000, 0
    wait_camera_73         0
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         0xF
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         0xA
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 2, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 0, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 6, 0
    wait_frames_11         5
    actor_set_pose_114     0, 1, 4, 0
    wait_frames_11         5
    spawn_slot_22          0, L7C58
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L7C58:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L7C94:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L7CD0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L7D0C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L7D5C:
    exit_0
.data
; data tables
    .word 0x200090, 0x8E0088, 0x8C0038, 0x28008F, 0x8D0084, 0x940048, 0x20007E, 0x7D0068
    .word 0x640028, 0x30007C, 0x7B0060, 0x5C0038, 0x40007A, 0x790058, 0x540048, 0x500078
    .word 0x870050, 0x700030, 0x400080, 0x7F0068, 0x780040, 0x480089, 0x770074, 0x700050
    .word 0x580083, 0x84008C, 0x880060, 0x680071, 0x720083, 0x800070, 0x780073, 0x67007C
    .word 0x940088, 0x900068, 0x69008F, 0x8B0098, 0xD80065, 0x6400BC, 0xB700E0, 0x70008B
    .word 0x8A0070, 0x6C0058, 0x480088, 0x85006C, 0x800050, 0x70008C, 0x860090, 0x780060
    .word 0x400082, 0x810098, 0x680060, 0xA0006A, 0x6D0087, 0x870080, 0xB0006C, 0x6B007F
    .word 0x7700C0, 0xE80066, 0x6E00B3, 0x7F0090, 0x900075, 0x6F006F, 0x7700A0, 0x800074
    .word 0x700077, 0x6F00B0, 0xA00076, 0xFFFF0067
    .byte 0xFF, 0xFF
