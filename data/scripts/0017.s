; script source, see tools/script_asm.py
; header
    .word 0x68656164, 0x20, 0x5860, 0x58F8, 0x2710, 0x3E9, 0x6, 0x7
L0020:
    op88                   0, 0
    op50                   0, 0x15, 0, 0
    op95                   0x3C
    op41                   9
    op69                   L27B8
    flag_goto_47           L0080, 0x44E, 1
    flag_goto_47           L0080, 0x48B, 0
    call_6                 L00C0
L0080:
    flag_goto_47           L00B8, 0x452, 1
    flag_goto_47           L00B8, 0x539, 1
    flag_goto_47           L00B8, 0x53A, 0
    call_6                 L0714
L00B8:
    goto_10                L26F0
L00C0:
    op88                   3, 0x1F
    actor_spawn_53         0x64, 0, 8, 0x17B, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6C, 0, 9, 0x184, 7, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x6D, 0, 0xA, 0x183, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x68, 0, 0xB, 0x182, 5, 0, 7, 2, 0, 0, 0
    flag_set_45            0x48B
    op58
    camera_set_72          0, 0, 0, 0
    draw_68                1, 0, 6, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    actor_place_77         8, -1, 0x65, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_frame_79     9, 0x29, -1, 0
    op80                   9, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     9, 4, 7, 0
    say_93                 9, 0x184, 0x12
    textbox_close_92
    actor_set_pose_114     9, 1, 7, 0
    actor_set_frame_79     0xB, 0x28, -1, 0
    op80                   0xB, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     0xB, 4, 5, 0
    say_93                 0xB, 0x182, 0x13
    textbox_close_92
    actor_set_pose_114     0xB, 1, 5, 0
    actor_set_frame_79     0xA, 0x2A, -1, 0
    op80                   0xA, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, 5, 0
    say_93                 0xA, 0x183, 0x14
    textbox_close_92
    actor_set_pose_114     0xA, 1, 5, 0
    actor_place_77         8, -1, 0x67, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     9, 1, 5, 0
    actor_place_77         9, -1, 0x6E, 0x1000, 0
    wait_actor_idle_78     9, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xA, 1, 1, 0
    actor_set_pose_114     0xB, 1, 1, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x184, 0x15
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    actor_place_77         0xA, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    op83                   0xA, 0
    actor_set_frame_79     9, 0x2A, -1, 0
    op80                   9, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     9, 4, 5, 0
    say_93                 9, 0x184, 0x16
    textbox_close_92
    actor_set_pose_114     9, 1, 5, 0
    actor_place_77         9, -1, 0x6A, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     9, 0
    op83                   9, 0
    actor_place_77         0xB, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 7, 0
    wait_frames_11         0x1E
    op81                   0xB, 2, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    wait_frames_11         0x1E
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, 7, 0
    say_93                 0xB, 0x182, 0x17
    textbox_close_92
    actor_set_pose_114     0xB, 1, 7, 0
    actor_place_77         0xB, -1, 0x6B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    op83                   0xB, 0
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x69, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 7, 0
    actor_place_77         8, -1, 0x6B, 0x1000, 0
    wait_frames_11         0x2D
    screen_fade_86         1, 3, 0x10
    wait_fade_87           3
    draw_68                1, 0, -1, 0
    op41                   -1
    wait_frames_11         5
    op95                   -1
    obj_destroy_51         0
    warp_70                0x12, 0x64, 0
    ret_7
L0714:
    op88                   3, 0x1F
    op58
    draw_68                1, 0, 0x10, 0
    op19                   0, 0
    actor_spawn_53         0x85, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x85, 0, 9, 0x181, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x85, 0, 0xA, 0x182, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x85, 0, 0xB, 0x183, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x85, 0, 0xC, 0x184, 5, 0, 7, 2, 0, 0, 0
    actor_spawn_53         0x85, 0, 0xD, 0x1A4, 5, 0, 7, 2, 0, 0, 0
    actor_set_pose_114     0xD, 3, -1, 0
    op177                  0, 8, 0
    op177                  0, 9, 0
    op177                  0, 0xA, 0
    op177                  0, 0xB, 0
    op177                  0, 0xC, 0
    op177                  0, 0xD, 0
    actor_show_134         0, 8, 0
    actor_show_134         0, 9, 0
    actor_show_134         0, 0xA, 0
    actor_show_134         0, 0xB, 0
    actor_show_134         0, 0xC, 0
    actor_show_134         0, 0xD, 0
    flag_set_45            0x53A
    flag_clear_46          0x452
    flag_set_45            0x453
    camera_set_72          0, 0, 0, 0
    screen_fade_86         0, 3, 0x10
    wait_fade_87           3
    wait_frames_11         0xF
    sound_play_43          0x78
    sound_wait_44          0x78
    spawn_slot_22          0, L2538
    wait_frames_11         0x78
    spawn_slot_22          1, L25F0
    op177                  0, 0xC, 1
    actor_show_134         0, 0xC, 1
    op27                   1
    actor_place_77         0xC, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x7E, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 1, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L25F0
    op177                  0, 0xB, 1
    actor_show_134         0, 0xB, 1
    op27                   1
    actor_place_77         0xB, -1, 0x7D, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x7C, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_set_pose_114     0xB, 1, 1, 0
    wait_frames_11         0xF
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 7, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x67D
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_set_frame_79     0xB, 0x29, -1, 0
    op80                   0xB, 0
    actor_set_pose_114     0xB, 1, 3, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x67E
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     0xC, 0x2C, -1, 0
    wait_frames_11         0x78
    actor_set_pose_114     0xC, 1, 7, 0
    wait_frames_11         0x1E
    actor_set_frame_79     0xC, 0x28, -1, 0
    op80                   0xC, 0
    actor_set_pose_114     0xC, 1, 7, 0
    spawn_slot_22          1, L25F0
    op177                  0, 0xA, 1
    actor_show_134         0, 0xA, 1
    op27                   1
    wait_frames_11         0xF
    actor_set_frame_79     0xA, 0x2C, -1, 0
    op80                   0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xC, 1, 1, 0
    actor_set_pose_114     0xB, 1, 1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x67F
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     0xA, 1, 5, 0
    wait_frames_11         0x1E
    actor_place_77         0xA, -1, 0x79, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_place_77         0xA, -1, 0x7A, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L25F0
    op177                  0, 9, 1
    actor_show_134         0, 9, 1
    op27                   1
    actor_set_frame_79     9, 0x28, -1, 0
    op80                   9, 0
    actor_set_pose_114     9, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x680
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xA, 2, 0
    op81                   0xB, 2, 0
    op81                   0xC, 2, 0
    sound_play_43          0x6A
    op82                   0xA, 0
    op82                   0xB, 0
    op82                   0xC, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x681
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x682
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     9, 0x2C, -1, 0
    wait_frames_11         0x78
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0x1E
    actor_place_77         9, -1, 0x79, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_set_pose_114     9, 1, 1, 0
    spawn_slot_22          1, L25F0
    op177                  0, 8, 1
    actor_show_134         0, 8, 1
    op27                   1
    actor_place_77         8, -1, 0x79, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 1, 0
    wait_frames_11         0xF
    spawn_slot_22          1, L25F0
    op177                  0, 0xD, 1
    actor_show_134         0, 0xD, 1
    op27                   1
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1A4, 0x683
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x684
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1A4, 0x685
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x686
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     8, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x687
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     9, 1, 7, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x688
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xB, 4, 0
    sound_play_43          0x6A
    op82                   0xB, 0
    actor_set_pose_114     0xB, 1, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xB, 0x2A, -1, 0
    op80                   0xB, 0
    actor_set_pose_114     0xB, 1, 5, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x689
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_set_frame_79     8, 0x2E, -1, 0
    actor_set_frame_79     0xA, 0x2C, -1, 0
    actor_set_frame_79     0xB, 0x2A, -1, 0
    actor_set_frame_79     0xC, 0x29, -1, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    actor_set_frame_79     9, 0x28, -1, 0
    op80                   9, 0
    actor_set_pose_114     9, 1, 5, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 1, 0
    actor_set_pose_114     0xC, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x68A
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    op81                   0xD, 2, 0
    sound_play_43          0x6A
    op82                   0xD, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1A4, 0x68B
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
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
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x68C
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x68D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x68E
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x68F
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1A4, 0x690
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    actor_set_frame_79     8, 0x28, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x691
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x692
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x693
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x694
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 0, 0
    actor_set_pose_114     0xD, 4, -1, 0
    say_93                 0xD, 0x1A4, 0x695
    textbox_close_92
    actor_set_pose_114     0xD, 3, -1, 0
    spawn_slot_22          1, L25F0
    op83                   0xD, 0
    op27                   1
    sound_play_43          0x77
    wait_frames_11         0x1E
    op19                   0, 2
    wait_frames_11         0x78
    op26                   0
    op26                   1
    actor_set_frame_79     8, 0x37, -1, 0
    sound_play_43          0x6E
    sound_wait_44          0x6E
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     9, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 0, 0
    say_93                 0, 0x1A4, 0x696
    textbox_close_92
    wait_frames_11         0xF
    op95                   0x20
    textbox_open_90        0, 0xC, 1, 0, 0x12
    sound_play_43          0x7F
    give_item_121          0x364, 1
    say_93                 0, 0, 0x697
    sound_wait_44          0x7F
    textbox_close_92
    op95                   0x3C
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    actor_set_pose_114     8, 1, 5, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x698
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x699
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x69A
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x69B
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0x3C
    op81                   9, 4, 0
    sound_play_43          0x6A
    op82                   9, 0
    wait_frames_11         0xF
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x69C
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 1, 0
    actor_set_pose_114     9, 1, 1, 0
    actor_set_pose_114     0xA, 1, 1, 0
    textbox_open_90        0, 9, 0
    actor_set_pose_114     9, 4, -1, 0
    say_93                 9, 0x181, 0x69D
    textbox_close_92
    actor_set_pose_114     9, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_set_pose_114     0xA, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_place_77         9, -1, 0x81, 0x2000, 0
    wait_actor_idle_78     9, 0
    actor_place_77         9, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     9, 0
    op83                   9, 0
    op81                   8, 2, 0
    op81                   0xA, 2, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    wait_frames_11         0xF
    actor_place_77         8, -1, 0x78, 0x2000, 0
    actor_place_77         0xA, -1, 0x79, 0x2000, 0
    actor_place_77         0xB, -1, 0x7F, 0x2000, 0
    actor_place_77         0xC, -1, 0x80, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 3, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 3, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x7B, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    wait_actor_idle_78     0xC, 0
    actor_set_pose_114     0xC, 1, 3, 0
    actor_set_pose_114     0xB, 1, 3, 0
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xB, 4, -1, 0
    say_93                 0xB, 0x183, 0x69E
    textbox_close_92
    actor_set_pose_114     0xB, 1, -1, 0
    actor_place_77         0xB, -1, 0x81, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    actor_place_77         0xB, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     0xB, 0
    op83                   0xB, 0
    textbox_open_90        0, 7, 0
    actor_set_pose_114     0xC, 4, -1, 0
    say_93                 0xC, 0x184, 0x69F
    textbox_close_92
    actor_set_pose_114     0xC, 1, -1, 0
    actor_place_77         0xC, -1, 0x82, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    actor_place_77         0xC, -1, 0x84, 0x2000, 0
    wait_actor_idle_78     0xC, 0
    op83                   0xC, 0
    wait_frames_11         0x1E
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    op81                   8, 1, 0
    op81                   0xA, 1, 0
    sound_play_43          0x6A
    op82                   8, 0
    op82                   0xA, 0
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0xF
    actor_set_frame_79     0xA, 0x29, -1, 0
    wait_frames_11         0x2D
    actor_set_frame_79     8, 0x30, -1, 0
    wait_frames_11         0xB4
    actor_set_pose_114     8, 1, 5, 0
    actor_set_pose_114     0xA, 1, 1, 0
    wait_frames_11         0x2D
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6A0
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_frame_79     8, 0x2A, -1, 0
    op80                   8, 0
    actor_set_pose_114     8, 1, 5, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6A1
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_set_pose_114     8, 1, 3, 0
    actor_place_77         0xA, -1, 0x81, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    actor_set_pose_114     0xA, 1, 7, 0
    wait_frames_11         0xF
    textbox_open_90        0, 2, 0
    actor_set_pose_114     0xA, 4, -1, 0
    say_93                 0xA, 0x182, 0x6A2
    textbox_close_92
    actor_set_pose_114     0xA, 1, -1, 0
    actor_place_77         0xA, -1, 0x83, 0x2000, 0
    wait_actor_idle_78     0xA, 0
    op83                   0xA, 0
    wait_frames_11         0x3C
    actor_place_77         8, -1, 0x82, 0x2000, 0
    wait_actor_idle_78     8, 0
    actor_place_77         8, -1, 0x84, 0x2000, 0
    wait_actor_idle_78     8, 0
    op83                   8, 0
    screen_fade_86         1, 3, 0xB4
    spawn_slot_22          2, L262C
    sound_play_43          0x5C
    wait_frames_11         0x5A
    sound_play_43          0x276C
    sound_play_43          0x5D
    wait_frames_11         0x28
    sound_play_43          0x66
    wait_frames_11         0x1E
    wait_fade_87           3
    op26                   2
    draw_68                0, 0, 0x82, 0xD
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    wait_frames_11         0x78
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    draw_68                0, 0, -1, 0
    draw_68                0, 1, 0x12, 0xF
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    msg_setup_110          0, 1, 1, 0x6A4, 0x6A5, 0x6A4, 0x6A3
    if_var_goto_21         L2478, 1, 0
    flag_set_45            0x99
    flag_set_45            0x9A
    op189                  0
L2478:
    if_var_goto_21         L24D0, 1, 1
    msg_setup_110          0, 2, 1, 0x6A7, 0x6A8, 0x6A7, 0x6A6
    if_var_goto_21         L24D0, 2, 0
    flag_set_45            0x99
    flag_set_45            0x9A
    op189                  0
L24D0:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    wait_frames_11         5
    op95                   -1
    op88                   3, 0
    draw_68                1, 0, -1, 0
    draw_68                0, 1, -1, 0
    obj_destroy_51         0
    exit_0
L2538:
    obj_create_59          0, 0x9D9, 1, 0xB0, 0x68, 0xD, 0, 0x3C, 3, 0
L2564:
    op29                   0, 0
    if_var_goto_21         L25A0, 0, 0
    wait_frames_11         0x3C
    op60                   0, 0
    op28                   0, 1
L25A0:
    if_var_goto_21         L25B0, 0, 1
L25B0:
    if_var_goto_21         L25DC, 0, 2
    op60                   2, 1
    op61
    op100
    branch2_2              L25EC
L25DC:
    wait_frames_11         0
    jump_1                 L2564
L25EC:
    exit_0
L25F0:
    obj_create_128         0, 0x9D5, 0, 0x85, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L262C:
    op95                   0x37
    wait_frames_11         0xC
    op95                   0x32
    wait_frames_11         0xC
    op95                   0x2D
    wait_frames_11         0xC
    op95                   0x28
    wait_frames_11         0xC
    op95                   0x23
    wait_frames_11         0xC
    op95                   0x1E
    wait_frames_11         0xC
    op95                   0x19
    wait_frames_11         0xC
    op95                   0x14
    wait_frames_11         0xC
    op95                   0xF
    wait_frames_11         0xC
    op95                   0xA
    wait_frames_11         0xC
    op95                   5
    wait_frames_11         0xC
    op95                   0
    op41                   -1
    exit_0
L26F0:
    op158
    op153                  0, 0
    op176
    op57
L2708:
    run_handler_56
    flag_test_192          0x6A, 0
    flag_goto_47           L27A8, 0xBE, 1
    op58
    sound_play_43          0x1B
    sound_wait_44          0x1B
    msg_setup_110          0, 0, 1, 0x8F6, 0x8F7, 0x8F6, 0x8F5
    op153                  3, 0
    if_var_goto_21         L2788, 0, 0
    op175                  1
    branch5_5              L2790
L2788:
    op175                  0
L2790:
    flag_clear_46          0xBE
    op153                  0, 0
    op57
L27A8:
    wait_frames_11         0
    jump_1                 L2708
L27B8:
    set_handler_55         L27C4
    exit_0
L27C4:
    wait_frames_11         1
    sound_play_43          5
    op153                  3, 0
    op146
    op153                  0, 0
    flag_goto_47           L2808, 0x77, 1
    goto_10                L2818
L2808:
    op57
    set_handler_55         0
    ret_7
L2818:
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
    spawn_slot_22          0, L580C
    wait_frames_11         0x5A
    op26                   0
    call_6                 L2940
    flag_goto_47           L2918, 0x453, 0
    obj_destroy_51         0
    warp_70                0xA, 0x68, 0
L2918:
    flag_goto_47           L2940, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x68, 0
L2940:
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    ret_7
L295C:
    op153                  0, 0
    op88                   0, 0x1F
    screen_fade_86         0, 0, 0x10
    wait_fade_87           0
    ret_7
L2990:
    set_handler_55         L299C
    exit_0
L299C:
    sound_play_43          0xA
    op97
    op153                  3, 2
    flag_clear_46          0x74
    encounter_start_96
    flag_goto_47           L2F2C, 0x65, 1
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
    flag_goto_47           L2E64, 0x577, 1
    flag_goto_47           L2E64, 0x580, 0
    obj_destroy_51         0
    warp_70                0x15A, 0x64, 0
L2E64:
    flag_goto_47           L2F04, 0x453, 0
    flag_goto_47           L2E9C, 0x492, 0
    obj_destroy_51         0
    warp_70                0x16, 0x64, 0
L2E9C:
    flag_goto_47           L2EC4, 0x495, 0
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2EC4:
    flag_goto_47           L2EEC, 0x4B8, 0
    obj_destroy_51         0
    warp_70                0x1D, 0x64, 0
L2EEC:
    obj_destroy_51         0
    warp_70                0xA, 0x64, 0
L2F04:
    flag_goto_47           L2F2C, 0x453, 1
    obj_destroy_51         0
    warp_70                7, 0x64, 0
L2F2C:
    op153                  0, 0
    spawn_task_109
    op98
    op57
    set_handler_55         0
    ret_7
L2F50:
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
    if_var_goto_21         L303C, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L303C:
    if_var_goto_21         L3078, 0, 0
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3078:
    if_var_goto_21         L3170, 0x2000, 0
    actor_spawn_53         0xC8, 0, 8, 0x17B, 5, 0, 7, 2, 0, 0, 0
    wait_frames_11         0xA
    op84
    actor_place_77         8, -1, 0xC9, 0x1000, 0
    wait_actor_idle_78     8, 0
    actor_set_pose_114     8, 1, 4, 0
    wait_frames_11         0xF
    op19                   2, 0xB2
    op19                   3, 0x12A
    spawn_slot_22          0, L4194
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    call_6                 L3C9C
L3170:
    set_handler_55         0
    ret_7
L317C:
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
    if_var_goto_21         L3268, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3268:
    if_var_goto_21         L3438, 0x5000, -1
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
    spawn_slot_22          0, L41D4
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3408, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L33E0, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L33E0:
    flag_goto_47           L3408, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3408:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3C9C
L3438:
    set_handler_55         0
    ret_7
L3444:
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
    if_var_goto_21         L3530, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3530:
    if_var_goto_21         L3700, 0x5000, -1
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
    spawn_slot_22          0, L4214
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L36D0, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L36A8, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L36A8:
    flag_goto_47           L36D0, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L36D0:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3C9C
L3700:
    set_handler_55         0
    ret_7
L370C:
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
    if_var_goto_21         L37F8, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L37F8:
    if_var_goto_21         L39C8, 0x5000, -1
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
    spawn_slot_22          0, L4254
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3998, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3970, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3970:
    flag_goto_47           L3998, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3998:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3C9C
L39C8:
    set_handler_55         0
    ret_7
L39D4:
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
    if_var_goto_21         L3AC0, 0, -1
    actor_place_77         0, -1, 0xCA, 0x1000, 0
    wait_actor_idle_78     0, 0
    party_actors_place_125
    op57
L3AC0:
    if_var_goto_21         L3C90, 0x5000, -1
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
    spawn_slot_22          0, L4254
    op83                   8, 0
    wait_frames_11         0x3C
    op26                   0
    if_var_goto_21         L3C60, 0, 0
    screen_fade_86         1, 0, 0x10
    wait_fade_87           0
    op100
    flag_goto_47           L3C38, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3C38:
    flag_goto_47           L3C60, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3C60:
    screen_fade_86         1, 0, 0x10
    op153                  3, 0
    wait_fade_87           0
    op100
    call_6                 L3C9C
L3C90:
    set_handler_55         0
    ret_7
L3C9C:
    op19                   1, 0
    op97
    if_var_goto_21         L3CD4, 0, 1
    op153                  3, 0
    spawn_task_116         1, 0
L3CD4:
    if_var_goto_21         L3CFC, 0, 2
    op153                  3, 0
    spawn_task_116         1, 1
L3CFC:
    op153                  0, 0
    if_var_goto_21         L3D48, 1, -1
    op54                   4, 0xCA, 0
    screen_fade_86         0, 0, 0x10
    op98
    wait_fade_87           0
    op57
L3D48:
    if_var_goto_21         L3DA8, 1, 0
    flag_goto_47           L3D80, 0x453, 0
    obj_destroy_51         0
    warp_70                0xD, 0xCA, 0
L3D80:
    flag_goto_47           L3DA8, 0x453, 1
    obj_destroy_51         0
    warp_70                0xC, 0xCA, 0
L3DA8:
    if_var_goto_21         L3DD0, 1, 1
    obj_destroy_51         0
    warp_70                0x23, 0xCA, 0
L3DD0:
    if_var_goto_21         L3DF8, 1, 2
    obj_destroy_51         0
    warp_70                0x29, 0xCA, 0
L3DF8:
    if_var_goto_21         L3E20, 1, 3
    obj_destroy_51         0
    warp_70                0x2E, 0xCA, 0
L3E20:
    if_var_goto_21         L3E48, 1, 4
    obj_destroy_51         0
    warp_70                0x34, 0xCA, 0
L3E48:
    if_var_goto_21         L3E70, 1, 5
    obj_destroy_51         0
    warp_70                0x41, 0xCA, 0
L3E70:
    if_var_goto_21         L3E98, 1, 6
    obj_destroy_51         0
    warp_70                0x47, 0xCA, 0
L3E98:
    if_var_goto_21         L3EC0, 1, 7
    obj_destroy_51         0
    warp_70                0x18, 0xCA, 0
L3EC0:
    if_var_goto_21         L3EE8, 1, 8
    obj_destroy_51         0
    warp_70                0x55, 0xCA, 0
L3EE8:
    if_var_goto_21         L3F10, 1, 9
    obj_destroy_51         0
    warp_70                0x5C, 0xCA, 0
L3F10:
    if_var_goto_21         L3F38, 1, 0xA
    obj_destroy_51         0
    warp_70                0x6A, 0xCA, 0
L3F38:
    if_var_goto_21         L3F60, 1, 0xB
    obj_destroy_51         0
    warp_70                0x70, 0xCA, 0
L3F60:
    if_var_goto_21         L3F88, 1, 0xC
    obj_destroy_51         0
    warp_70                0x76, 0xCA, 0
L3F88:
    if_var_goto_21         L3FB0, 1, 0xD
    obj_destroy_51         0
    warp_70                0x86, 0xCA, 0
L3FB0:
    if_var_goto_21         L3FD8, 1, 0xE
    obj_destroy_51         0
    warp_70                0x89, 0xCA, 0
L3FD8:
    if_var_goto_21         L4000, 1, 0xF
    obj_destroy_51         0
    warp_70                0x99, 0xCA, 0
L4000:
    if_var_goto_21         L4028, 1, 0x10
    obj_destroy_51         0
    warp_70                0x9B, 0xCA, 0
L4028:
    if_var_goto_21         L4050, 1, 0x11
    obj_destroy_51         0
    warp_70                0xAB, 0xCA, 0
L4050:
    if_var_goto_21         L4078, 1, 0x12
    obj_destroy_51         0
    warp_70                0xBE, 0xCA, 0
L4078:
    if_var_goto_21         L40A0, 1, 0x13
    obj_destroy_51         0
    warp_70                0xAE, 0xCA, 0
L40A0:
    if_var_goto_21         L40C8, 1, 0x14
    obj_destroy_51         0
    warp_70                0xD7, 0xCA, 0
L40C8:
    if_var_goto_21         L40F0, 1, 0x15
    obj_destroy_51         0
    warp_70                0xCF, 0xCA, 0
L40F0:
    if_var_goto_21         L4118, 1, 0x16
    obj_destroy_51         0
    warp_70                0xC0, 0xCA, 0
L4118:
    if_var_goto_21         L4140, 1, 0x17
    obj_destroy_51         0
    warp_70                0xE2, 0xCA, 0
L4140:
    if_var_goto_21         L4168, 1, 0x18
    obj_destroy_51         0
    warp_70                0xEB, 0xCA, 0
L4168:
    if_var_goto_21         L4190, 1, 0x19
    obj_destroy_51         0
    warp_70                0xF1, 0xCA, 0
L4190:
    ret_7
L4194:
    obj_create_59          0, 0x9D5, 0, 0xB2, 0x12A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L41D4:
    obj_create_59          0, 0x9D5, 0, 0x170, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4214:
    obj_create_59          0, 0x9D5, 0, 0x92, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4254:
    obj_create_59          0, 0x9D5, 0, 0x150, 0x6A, 0xF, 0, 0xF, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L4294:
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
L436C:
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
L4444:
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
L451C:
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
L45F4:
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
L46CC:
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
L47A4:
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
L487C:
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
L4954:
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
L4A2C:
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
L4B04:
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
L4BDC:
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
L4CB4:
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
L4E48:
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
L4FDC:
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
    spawn_slot_22          0, L50D8
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L50D8:
    obj_create_128         0, 0x9D5, 0, 0x384, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L5114:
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
    spawn_slot_22          0, L5210
    op83                   0, 0
    wait_frames_11         0x3C
    op26                   0
    ret_7
L5210:
    obj_create_128         0, 0x9D5, 0, 0x385, 0xF, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L524C:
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
    spawn_slot_22          0, L54B4
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L54B4:
    obj_create_128         0, 0x9EA, 0, 0x384, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    sound_wait_44          0x81
    exit_0
L54F0:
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
    spawn_slot_22          0, L5758
    op83                   0, 0
    wait_frames_11         0x5A
    op26                   0
    ret_7
L5758:
    obj_create_128         0, 0x9EA, 0, 0x385, 0xE, 0, 0, 0, 0
    sound_play_43          0x81
    wait_frames_11         0x5A
    exit_0
L5794:
    obj_create_128         0, 0x9E8, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7A
    wait_frames_11         0x5A
    exit_0
L57D0:
    obj_create_128         0, 0x9E9, 0, 0x321, 0xD, 0, 0, 0, 0
    sound_play_43          0x7B
    wait_frames_11         0x5A
    exit_0
L580C:
    op182                  0, 1
    op84
    obj_create_59          0, 0x9E1, 0, v0, v1, 0xE, 0, 0, 0, 0
    sound_play_43          0x65
    sound_wait_44          0x65
    exit_0
L585C:
    exit_0
.data
; data tables
    .word 0xB00085, 0x840068, 0xA000F0, 0xF00083, 0x8200B8, 0x9000E0, 0xD00081, 0x800098
    .word 0x7800B0, 0x90007F, 0x7E0088, 0x840088, 0x80007D, 0x7C0080, 0x7C0078, 0xA0007B
    .word 0x7A0080, 0x700080, 0x900079, 0x780078, 0x7000A0, 0x88006E, 0x6B0064, 0x780010
    .word 0x38006A, 0x69008C, 0x980050, 0x60006D, 0x680078, 0x840078, 0xA8006C, 0x670054
    .word 0x7000A0, 0xB00066, 0x650078, 0x9000E0, 0xF00064, 0xFFFF00A0
    .byte 0xFF, 0xFF
